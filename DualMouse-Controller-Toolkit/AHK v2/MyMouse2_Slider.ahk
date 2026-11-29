#Requires AutoHotkey v2.0
#SingleInstance Force
Persistent()
#Include Lib\AutoHotInterception.ahk

; ================= SETTINGS =================
vJoyDevice  := 1        ; vJoy Device number
axisId      := 0x30     ; 0x30 = X (Steering), 0x31 = Y (Throttle), 0x32 = Z (Brake), 0x36 = Slider
stepSize    := 273      ; Normal 1800° steering (~120 clicks / 5 turns)
centerStep  := 450      ; Center ke paas pehle click ke liye (deadzone todne ke liye)
smoothSpeed := 0.15     ; Ultra-smooth interpolation ("kat-kat" jhatka khatam karne ke liye)
resetVal    := 16384    ; Center position
; ============================================

; vJoy DLL load karein (64-bit)
dllPath := "C:\Program Files\vJoy\x64\vJoyInterface.dll"
if !FileExist(dllPath) {
    MsgBox("vJoyInterface.dll nahi mili! Pehle vJoy install karein.")
    ExitApp
}
DllCall("LoadLibrary", "Str", dllPath, "Ptr")

if !DllCall("vJoyInterface\AcquireVJD", "UInt", vJoyDevice, "Int") {
    MsgBox("vJoy Device 1 connect nahi hua! 'Configure vJoy' me Device 1 enable karein.")
    ExitApp
}
OnExit((*) => DllCall("vJoyInterface\RelinquishVJD", "UInt", vJoyDevice))

; Initial axis position
currentVal := resetVal
targetVal  := resetVal
SetAxis(currentVal)

; Mouse 2 (0x1EA7, 0x0064) subscribe karein
AHI := AutoHotInterception()
mouse2Id := AHI.GetMouseId(0x1EA7, 0x0064)

; Left, Right, Middle Click -> Joystick Buttons 1, 2, 3
AHI.SubscribeMouseButton(mouse2Id, 0, true, (state) => SetBtn(1, state))
AHI.SubscribeMouseButton(mouse2Id, 1, true, (state) => SetBtn(2, state))
AHI.SubscribeMouseButton(mouse2Id, 2, true, (state) => SetBtn(3, state))

; Scroll Wheel -> Smart Smooth 1800° Steering
AHI.SubscribeMouseButton(mouse2Id, 5, true, OnScroll)

; Har 8ms me update taaki movement bilkul makkhan jaisa smooth rahe
SetTimer(UpdateSlider, 8)

OnScroll(state) {
    global targetVal, stepSize, centerStep, resetVal
    ; Agar wheel center ke paas hai toh 450 step, warna 273 step (1800°)
    activeStep := (Abs(targetVal - resetVal) < 500) ? centerStep : stepSize

    if (state == 1) {
        targetVal := Min(32767, targetVal + activeStep)
    } else if (state == -1) {
        targetVal := Max(0, targetVal - activeStep)
    }
}

UpdateSlider() {
    global currentVal, targetVal, smoothSpeed
    diff := targetVal - currentVal
    if (Abs(diff) < 3) {
        if (currentVal != targetVal) {
            currentVal := targetVal
            SetAxis(Round(currentVal))
        }
        return
    }
    currentVal += diff * smoothSpeed
    SetAxis(Round(currentVal))
}

SetAxis(val) {
    global vJoyDevice, axisId
    DllCall("vJoyInterface\SetAxis", "Int", val, "UInt", vJoyDevice, "UInt", axisId, "Int")
}

SetBtn(btnNum, state) {
    global vJoyDevice
    DllCall("vJoyInterface\SetBtn", "Int", state, "UInt", vJoyDevice, "UChar", btnNum, "Int")
}