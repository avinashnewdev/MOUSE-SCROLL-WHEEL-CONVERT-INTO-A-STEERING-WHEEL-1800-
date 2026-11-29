# DualMouse-Controller-Toolkit 🖱️🚛🎮

### Transform Your Secondary Mouse into a 1800° Analog Steering Wheel & Virtual Joystick

Turn your secondary mouse into a smooth, customizable analog steering controller for **Euro Truck Simulator 2 (ETS 2), GTA V, and compatible PC games**.

Built with **AutoHotkey v2, AutoHotInterception (AHI), Interception Driver, and vJoy** for Windows 11.

Your primary mouse continues working normally while your secondary mouse acts as a virtual steering wheel.

---

## ✨ Features

- 🚛 **1800° Steering Rotation** – Five complete steering turns.
- 🎮 **Virtual Joystick** – vJoy-based game controller.
- 🖱️ **Independent Mouse Detection** – Control only your secondary mouse.
- 🌊 **Smooth Analog Steering** – Interpolation to reduce scroll jitter.
- 🎯 **Smart Center Deadzone Boost** – Improved steering response near the center.
- 🔘 **Three Joystick Buttons** – Left, right, and middle mouse clicks.
- ⚙️ **Customizable Steering Range** – Adjust rotation and sensitivity.
- 🖥️ **Windows 11 Support**.

---

## 🎮 Controller Mapping

| Secondary Mouse Input | Virtual Controller Output |
|---|---|
| Scroll Wheel Up/Down | Analog X-Axis Steering |
| Left Click | Joystick Button 1 |
| Right Click | Joystick Button 2 |
| Middle Click | Joystick Button 3 |

### Steering Specifications

| Parameter | Default Value |
|---|---|
| Maximum Steering Rotation | 1800° |
| Full Steering Turns | 5 |
| Analog Axis | X-Axis |
| Axis Range | 0–32767 |
| Step Size | 273 |
| Center Step | 450 |
| Smooth Interpolation | 0.15 |

---

## 📁 Repository Structure

```text
DualMouse-Controller-Toolkit/
│
├── AHK v2/
│   ├── Lib/
│   │   ├── AutoHotInterception.ahk
│   │   ├── AutoHotInterception.dll
│   │   ├── x86/
│   │   └── x64/
│   │
│   ├── Monitor.ahk
│   └── MyMouse2_Slider.ahk
│
├── README.md
└── LICENSE
```

| File | Description |
|---|---|
| `Monitor.ahk` | Detect secondary mouse VID/PID |
| `MyMouse2_Slider.ahk` | Main 1800° steering controller |
| `AutoHotInterception.ahk` | Mouse interception library |
| `AutoHotInterception.dll` | AHI DLL dependency |
| `x86 / x64` | Interception architecture libraries |

---

## 📦 Requirements

Install the following software before starting.

| Software | Purpose | Download |
|---|---|---|
| AutoHotkey v2 | Script execution | [Official Website](https://www.autohotkey.com/) |
| Interception Driver | Hardware input detection | [GitHub](https://github.com/oblitum/Interception) |
| AutoHotInterception | Secondary mouse control | [GitHub](https://github.com/evilC/AutoHotInterception) |
| vJoy | Virtual joystick | [GitHub](https://github.com/shauleiz/vJoy) |

**Operating System:** Windows 11

---

# 🛠️ Installation Guide

## Step 1 – Install Interception Driver

1. Download and extract Interception.
2. Open Command Prompt as Administrator.
3. Navigate to the command-line installer directory.
4. Execute:

```cmd
install-interception.exe /install
```

5. Restart your PC.

Restarting is required for the driver to load.

## Step 2 – Install AutoHotInterception

1. Download the latest AutoHotInterception release.
2. Extract the archive.
3. Copy the `AHK v2` folder into your project workspace.
4. Copy `AutoHotInterception.dll` into:

```text
AHK v2/Lib/
```

5. Copy the required `x86` and `x64` libraries into:

```text
AHK v2/Lib/x86/
AHK v2/Lib/x64/
```

6. Place `MyMouse2_Slider.ahk` and `Monitor.ahk` inside the `AHK v2` folder.

Make sure all dependencies are in their correct locations.

## Step 3 – Identify Your Secondary Mouse

1. Run `Monitor.ahk`.
2. Locate the Mice section.
3. Select the mouse checkboxes one by one.
4. Click or move your secondary mouse.
5. Identify its VID and PID.

Example:

```autohotkey
mouse2Id := AHI.GetMouseId(0x1EA7, 0x0064)
```

Replace the example VID/PID with your actual secondary mouse identifiers.

**Important:** Do not use the example identifiers without checking your hardware.

## Step 4 – Configure vJoy

1. Install vJoy.
2. Open Configure vJoy.
3. Select Device 1.
4. Configure:

| Setting | Value |
|---|---|
| X Axis | Enabled |
| Y Axis | Enabled |
| Z Axis | Enabled |
| Slider | Enabled |
| Buttons | 8 or higher |
| POVs | 0 |
| Force Feedback | Disabled |
| Enable vJoy | Enabled |

5. Click Apply.

## Step 5 – Run the Controller

Run:

```text
MyMouse2_Slider.ahk
```

Right-click the script and select **Run as administrator**.

Only one instance of the controller should run at a time.

---

# 🧪 Testing Guide

## Test Virtual Joystick

1. Press `Win + R`.
2. Enter:

```cmd
joy.cpl
```

3. Select your vJoy Device.
4. Open Properties.
5. Move the secondary mouse scroll wheel.
6. Verify the X-Axis movement.
7. Test Buttons 1, 2, and 3.

If the axis and buttons respond correctly, the virtual controller is receiving input.

---

# 🚛 Game Configuration

## Euro Truck Simulator 2 (ETS 2)

1. Open ETS 2.
2. Navigate to:

```text
Options → Controls
```

3. Select Keyboard + vJoy Device.
4. Set Controller Subtype to Wheel.

Recommended settings:

| Setting | Value |
|---|---|
| Steering Sensitivity | 100% |
| Steering Non-linearity | 0% |
| Steering Axis | Joy X-Axis |
| Steering Mode | Centered |
| Deadzone | 0% |

Bind the steering axis by moving your secondary mouse scroll wheel.

### Configure 1800° Steering Animation

For supported game versions:

```text
Options → Gameplay → Steering Animation Range → 1800°
```

**Version Note:** ETS 2 v1.37 may visually display only 900° cabin steering animation even when the steering input supports a larger rotation range.

## GTA V

The virtual joystick can be used with compatible controller configurations.

**Anti-Cheat Warning:** Third-party input drivers and automation tools may be blocked or flagged by anti-cheat systems. Use caution in online multiplayer environments. This project is intended primarily for offline gaming and personal use.

---

# ⚙️ Steering Degree Customization

Open:

```text
MyMouse2_Slider.ahk
```

Find the steering parameters near the beginning of the script.

### Steering Rotation Table

| Steering Range | Full Turns | Step Size |
|---|---:|---:|
| 900° | 2.5 | 546 |
| 1080° | 3 | 455 |
| 1440° | 4 | 341 |
| 1800° | 5 | 273 |

### Default Configuration

```autohotkey
stepSize := 273
smoothSpeed := 0.15
centerStep := 450
```

### Parameter Explanation

- `stepSize`: Controls the steering rotation range.
- `smoothSpeed`: Controls analog interpolation and response.
- `centerStep`: Controls the additional boost near the steering center.

**Recommendation:** Start with the default configuration and adjust gradually.

---

# 🔧 Troubleshooting

### 1. Could Not Close the Previous Instance

The previous script may still be running with Administrator privileges.

**Solution:**

1. Find the green AutoHotkey icon in the System Tray.
2. Right-click it.
3. Select Exit.
4. Restart the controller.

### 2. Could Not Get Mouse with VID/PID

Your mouse may have only one hardware instance.

Try:

```autohotkey
mouse2Id := AHI.GetMouseId(VID, PID)
```

Instead of:

```autohotkey
mouse2Id := AHI.GetMouseId(VID, PID, 2)
```

Use the correct VID/PID detected by Monitor.ahk.

### 3. Script Closes Immediately

Check that the script contains:

```autohotkey
Persistent()
```

Also verify that AutoHotkey v2 and all AHI dependencies are installed.

### 4. Steering Works in joy.cpl but Not in ETS 2

- Check that vJoy is enabled.
- Verify the correct controller is selected in ETS 2.
- Rebind the X-Axis.
- Run the script as Administrator.
- Check game controller compatibility.

### 5. Steering Is Not Smooth

Check:

```autohotkey
smoothSpeed := 0.15
centerStep := 450
```

Adjust the values gradually and test again using `joy.cpl`.

---

# 🔒 Security & Compatibility

- Designed for Windows 11.
- Requires AutoHotkey v2.
- Requires Interception Driver.
- Requires AutoHotInterception.
- Requires vJoy.
- Administrator privileges may be necessary.
- Third-party input drivers can affect system input behavior.
- Test the controller before using it in games.

**Disclaimer:** This is an independent community project and is not affiliated with AutoHotkey, AutoHotInterception, Interception, vJoy, SCS Software, or Rockstar Games.

---

# 👨‍💻 Author

**Created by [avinashnewdev](https://github.com/avinashnewdev)**

GitHub Profile: https://github.com/avinashnewdev

Repository: **DualMouse-Controller-Toolkit**

---

## 📜 License

See the [LICENSE](LICENSE) file for licensing terms.

---

⭐ If you find this project useful, consider giving it a Star!

**One Mouse. 1800°. Complete Steering Control.**
