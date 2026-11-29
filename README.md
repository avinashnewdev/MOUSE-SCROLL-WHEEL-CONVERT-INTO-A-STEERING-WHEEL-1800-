# Mouse Scroll Wheel to 1800° Steering Wheel

Turn a **second mouse** into a virtual steering wheel for PC games.

This project uses the second mouse's scroll wheel to control steering. Your main mouse can still be used normally.

It is made with **AutoHotkey v2, AutoHotInterception, the Interception driver, and vJoy**.

## What Can It Do?

- Use a second mouse as a steering controller.
- Get up to 1800° of steering range with the default settings.
- Move the virtual steering axis smoothly.
- Use the second mouse's left, right, and middle buttons as controller buttons.
- Keep using your main mouse normally.
- Change steering sensitivity and response in the script.

## How the Controls Work

| Second Mouse | Virtual Controller |
|---|---|
| Scroll wheel up/down | Steering (X Axis) |
| Left button | Button 1 |
| Right button | Button 2 |
| Middle button | Button 3 |

## Project Files

The main files are inside `DualMouse-Controller-Toolkit/AHK v2/`.

| File or Folder | What It Does |
|---|---|
| `MyMouse2_Slider.ahk` | Main steering script |
| `Monitor.ahk` | Shows connected mouse and keyboard IDs |
| `Lib/` | AutoHotInterception files and required libraries |
| `test.ahk` | Example script for testing AutoHotInterception |

## What You Need

Before using this project, install:

1. **Windows 10 or Windows 11**
2. [AutoHotkey v2](https://www.autohotkey.com/)
3. [Interception Driver](https://github.com/oblitum/Interception)
4. [vJoy](https://github.com/shauleiz/vJoy)

The AutoHotInterception files are included in the project. See the [AutoHotInterception project](https://github.com/evilC/AutoHotInterception) for information and support.

## Installation

### 1. Download the Project

- [Download the project ZIP](https://github.com/avinashnewdev/MOUSE-SCROLL-WHEEL-CONVERT-INTO-A-STEERING-WHEEL-1800-/archive/refs/heads/main.zip)
- Extract the ZIP file.
- Open the `DualMouse-Controller-Toolkit/AHK v2` folder.

### 2. Install the Interception Driver

1. Download and extract the Interception Driver.
2. Open Command Prompt as Administrator.
3. Go to the driver's command-line installer folder.
4. Run the install command:

```cmd
install-interception.exe /install
```

5. Restart your computer.

Only install drivers from sources you trust. Interception works at the input-driver level and can affect mouse and keyboard input.

### 3. Set Up vJoy

1. Install vJoy.
2. Open **Configure vJoy**.
3. Enable **Device 1**.
4. Enable the **X Axis** and at least 3 buttons.
5. Apply the settings.

The script uses the X Axis for steering and Buttons 1–3 for mouse clicks.

### 4. Find Your Second Mouse ID

1. Open `Monitor.ahk` from the project folder.
2. Find the **Mice** section.
3. Select a mouse in the list.
4. Move or click the mouse you want to use as the steering wheel.
5. Note its VID and PID values.

### 5. Set Your Mouse ID in the Main Script

Open `MyMouse2_Slider.ahk` in a text editor.

Find this line:

```autohotkey
mouse2Id := AHI.GetMouseId(0x1EA7, 0x0064)
```

Replace the example VID and PID with the values for your second mouse.

Save the file.

### 6. Start the Steering Controller

1. Make sure vJoy Device 1 is enabled.
2. Run `MyMouse2_Slider.ahk`.
3. If required, right-click it and choose **Run as administrator**.
4. Use the second mouse's scroll wheel to steer.

Run only one copy of the steering script at a time.

## Test It Before Opening a Game

1. Press `Windows + R`.
2. Type `joy.cpl` and press Enter.
3. Select the vJoy device and open **Properties**.
4. Move the second mouse's scroll wheel.
5. Check whether the X Axis moves.
6. Test the left, right, and middle mouse buttons.

If the controls work here, vJoy is receiving the input.

## Change Steering Settings

Open `MyMouse2_Slider.ahk` and find these settings near the top:

```autohotkey
stepSize    := 273
centerStep  := 450
smoothSpeed := 0.15
resetVal    := 16384
```

| Setting | Meaning |
|---|---|
| `stepSize` | Normal steering movement |
| `centerStep` | Extra movement near the centre |
| `smoothSpeed` | How quickly steering follows the target |
| `resetVal` | Centre position of the steering axis |

The script is set up for a 1800° steering range by default. Changing these values can change the steering feel and range. Make small changes and test with `joy.cpl`.

## Use It in Games

### Euro Truck Simulator 2 (ETS2)

1. Open **Options → Controls**.
2. Select the vJoy device.
3. Set the steering axis to **Joy X Axis**.
4. Move the second mouse scroll wheel when the game asks you to bind the steering axis.
5. Adjust the in-game steering settings to your liking.

Game menus and controller options can change between versions. The game must support the vJoy controller for this setup to work.

### Other PC Games

The controller may also work in other games that support virtual joystick devices. Game compatibility is not guaranteed.

**Note:** Some online games use anti-cheat software that may block input drivers or automation tools. Check the game's rules before using this project online.

## Troubleshooting

**The script does not start**
- Install AutoHotkey v2, not AutoHotkey v1.
- Check that the files inside `Lib` are present.
- Make sure the vJoy installation is working.

**The second mouse does not respond**
- Open `Monitor.ahk` and check the correct VID/PID.
- Update the VID/PID line in `MyMouse2_Slider.ahk`.
- Check that the Interception Driver is installed and the PC has been restarted.

**The vJoy axis does not move**
- Make sure vJoy Device 1 is enabled.
- Check the X Axis setting in Configure vJoy.
- Test again using `joy.cpl`.

**The steering is not smooth**
- Try small changes to `smoothSpeed`.
- Test each change in `joy.cpl`.

## Important Notes

- This project is for Windows.
- It needs the required drivers and software to work.
- It does not include a ready-made EXE installer. Run the `.ahk` script with AutoHotkey v2.
- Always test the controls before using them in a game.
- Use third-party drivers carefully and keep a way to restore normal mouse and keyboard input.

## Author

Created by [avinashnewdev](https://github.com/avinashnewdev).

## Download

[**Download the latest source ZIP**](https://github.com/avinashnewdev/MOUSE-SCROLL-WHEEL-CONVERT-INTO-A-STEERING-WHEEL-1800-/archive/refs/heads/main.zip)

[View this project on GitHub](https://github.com/avinashnewdev/MOUSE-SCROLL-WHEEL-CONVERT-INTO-A-STEERING-WHEEL-1800-)

---

If this project is useful, please give it a ⭐ on GitHub.
