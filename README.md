# ESP32 TERMINAL

### A new way to control your ESP32 — without reprogramming it every time.

**ESP32 TERMINAL** is a lightweight serial control environment for Microsoft Windows, designed to make ESP32 development, testing and automation easier.

Send commands to your microcontroller directly from a custom terminal, execute automated Batch scripts, control electronic circuits and turn your computer into the logical brain of your projects.

No need to recompile and upload your Arduino sketch every time you want to change something.

[![Windows 10](https://img.shields.io/badge/Windows-10-0078D6?logo=windows)](https://www.microsoft.com/windows)
[![Windows 11](https://img.shields.io/badge/Windows-11-0078D6?logo=windows)](https://www.microsoft.com/windows)
[![Language](https://img.shields.io/badge/Language-English-blue)](#)
[![Platform](https://img.shields.io/badge/Platform-ESP32-E7352C?logo=espressif)](https://www.espressif.com/)
[![Interface](https://img.shields.io/badge/Interface-Windows%20Batch-black)](#)
[![Communication](https://img.shields.io/badge/Communication-Serial-orange)](#)

---

## Table of Contents

- [1. Introduction](#1-introduction)
- [2. How Does It Work?](#2-how-does-it-work)
- [3. Features](#3-features)
- [4. Requirements](#4-requirements)
- [5. Download](#5-download)
- [6. Installation](#6-installation)
- [7. Preparing Your ESP32](#7-preparing-your-esp32)
- [8. First Launch](#8-first-launch)
- [9. Using ESP32 TERMINAL](#9-using-esp32-terminal)
- [10. Built-in Commands](#10-built-in-commands)
- [11. Binary Commands](#11-binary-commands)
- [12. Running Batch Programs](#12-running-batch-programs)
- [13. Included Programs](#13-included-programs)
- [14. Customizing ESP32 TERMINAL](#14-customizing-esp32-terminal)
- [15. SERIAL TRANSMITTER](#15-serial-transmitter)
- [16. SERIAL TRANSMITTER Parameters](#16-serial-transmitter-parameters)
- [17. Using TX in Batch Scripts](#17-using-tx-in-batch-scripts)
- [18. Error Codes](#18-error-codes)
- [19. Understanding Delays](#19-understanding-delays)
- [20. Serial Communication Limitations](#20-serial-communication-limitations)
- [21. Troubleshooting](#21-troubleshooting)
- [22. Project Structure](#22-project-structure)
- [23. Development and Customization](#23-development-and-customization)
- [24. License](#24-license)
- [25. Credits and Author](#25-credits-and-author)

---

## 1. Introduction

Working with microcontrollers often involves a repetitive process: modifying the source code, compiling the sketch, uploading the firmware and testing the hardware.

This process is perfectly reasonable during development, but it can become unnecessarily time-consuming when you only need to change the state of an output, activate a relay or perform a simple hardware test.

**ESP32 TERMINAL offers a different approach.**

Instead of constantly modifying your firmware, you can program your ESP32 once and subsequently control it by sending serial commands from your computer.

The computer becomes responsible for the logical operations, while the ESP32 executes the instructions it receives.

This approach opens up interesting possibilities.

For example, you could:

- Switch LEDs on and off.
- Control relays and electronic circuits.
- Execute sequences of commands.
- Automate hardware tests.
- Monitor the existence of files and folders.
- Trigger electronic devices according to specific conditions.
- Create custom Windows Batch scripts that interact with physical hardware.
- Build notification systems using LEDs, buzzers or displays.

The possibilities depend primarily on the firmware installed on your ESP32 and the commands it supports.

### A different way of thinking about microcontrollers

Traditional approach:

1. Modify the firmware.
2. Compile the sketch.
3. Upload the firmware.
4. Test the hardware.
5. Repeat whenever something changes.

With ESP32 TERMINAL:

1. Upload the firmware once.
2. Send commands whenever necessary.
3. Automate operations using Windows Batch scripts.

**Your computer handles the logic. Your ESP32 handles the hardware.**

---

## 2. How Does It Work?

ESP32 TERMINAL consists of two main software components:

**ESP32 TERMINAL**

An interactive Windows console that allows you to send commands to your microcontroller manually or execute automated programs.

**SERIAL TRANSMITTER (TX)**

A command-line utility responsible for serial communication. It accepts parameters and transmits instructions to the selected serial port.

SERIAL TRANSMITTER is the core component of the project. It can also be used independently of ESP32 TERMINAL and is not limited to ESP32 devices.

### System architecture

```mermaid
flowchart TD
    A["Windows Computer"] --> B["ESP32 TERMINAL"]
    A --> C["Custom Batch Scripts"]
    B --> D["SERIAL TRANSMITTER"]
    C --> D
    D --> E["USB Serial Communication"]
    E --> F["ESP32"]
    F --> G["LEDs"]
    F --> H["Relays"]
    F --> I["Electronic Circuits"]
    F --> J["Other Compatible Hardware"]
```

The communication takes place through a USB connection using the serial interface provided by the ESP32 development board.

The software does not require a network connection, Wi-Fi or Bluetooth.

### The two main components

| Component | Purpose |
|---|---|
| ESP32 TERMINAL.BAT | Interactive serial console |
| TX.BAT | Command-line serial transmitter |
| millisleep.exe | Millisecond delay utility used by TX |
| PROGRAMS | Collection of example Batch programs |
| led_board.ino | Example ESP32 firmware |

---

## 3. Features

### Interactive serial console

Send commands directly to your ESP32 using a convenient command interface.

### Automatic command completion

Use the `TAB` key to navigate through available commands and programs.

### Command history

Use the `UP ARROW` key to recall the last executed command.

### Automatic serial port configuration

Configure your serial port and baud rate during the initial startup procedure.

### Serial port detection

Identify available serial ports using the built-in detection functionality.

### Batch automation

Execute custom Windows Batch scripts to control your hardware automatically.

### One-time and continuous execution

Run a program once or execute it repeatedly.

### Independent command-line utility

Use SERIAL TRANSMITTER directly from the Windows Command Prompt or from your own Batch scripts.

### Logging and diagnostic options

Use the available TX parameters to generate logs and display detailed execution information.

### Customizable command interface

Adapt the terminal to your own firmware and define the commands available through autocomplete.

---

## 4. Requirements

### Hardware

- An ESP32 development board.
- A USB cable compatible with your development board.
- A Windows computer.
- Electronic components compatible with the GPIO pins used by your firmware.

For the example project included in this repository, you will also need:

- One green LED.
- One yellow LED.
- One red LED.
- Three current-limiting resistors.

### Software

| Software | Purpose |
|---|---|
| Microsoft Windows 10 | Operating system |
| Microsoft Windows 11 | Operating system |
| Arduino IDE 2.x | Firmware development and upload |
| ESP32 board support | ESP32 compilation and programming |

**Important:** ESP32 TERMINAL is a Windows Batch application. It is not designed to run natively on Linux or macOS.

---

## 5. Download

Download the latest version directly from GitHub:

**[DOWNLOAD ESP32 TERMINAL](https://github.com/IlFavolosoMondodiLeo/ESP32-TERMINAL)**

Alternatively, download the repository as a ZIP archive:

[Download the latest repository](https://github.com/IlFavolosoMondodiLeo/ESP32-TERMINAL/archive/refs/heads/main.zip)

Extract the archive before proceeding.

---

## 6. Installation

After extracting the archive, you will find the following directory structure:

```text
ESP32-TERMINAL-main/
│
├── ESP32 TERMINAL/
│   │
│   ├── TX.BAT
│   ├── ESP32 TERMINAL.BAT
│   ├── HELP.TXT
│   └── millisleep.exe
│
├── PROGRAMS/
│   │
│   ├── ALARM.BAT
│   ├── BINARY NUMBERS.BAT
│   ├── IF EXIST FILE.BAT
│   ├── TEST.BAT
│   ├── UTF-8 (OPERATING SYSTEM DETECT).BAT
│   └── UTF-8.BAT
│
├── led_board.ino
│
└── README.md
```

### Installing SERIAL TRANSMITTER

SERIAL TRANSMITTER consists of two files:

- `TX.BAT`
- `millisleep.exe`

These files are required for the serial transmission functionality.

To make TX accessible from any Command Prompt window, copy or move both files into:

```text
C:\Windows\System32
```

Administrator privileges may be required.

Alternatively, you can keep both files inside the application directory, provided that they remain accessible through the application's execution environment.

**Important:** Do not delete `millisleep.exe` or `TX.BAT`. Both are required by the serial transmission component.

### Running ESP32 TERMINAL

Once installation is complete, navigate to:

```text
ESP32 TERMINAL/
```

Double-click:

```text
ESP32 TERMINAL.BAT
```

The application will start its initialization procedure.

Before proceeding, you must prepare your ESP32.

---

## 7. Preparing Your ESP32

ESP32 TERMINAL requires firmware capable of receiving and interpreting serial commands.

The repository includes an example Arduino sketch called:

```text
led_board.ino
```

This firmware allows you to control three LEDs using simple text commands.

### 7.1 Hardware connections

Connect the components as follows:

| Component | ESP32 GPIO |
|---|---:|
| Green LED | GPIO 18 |
| Yellow LED | GPIO 19 |
| Red LED | GPIO 21 |

Each LED must have an appropriate current-limiting resistor connected in series.

The resistor value must be selected according to the LED characteristics and the electrical requirements of the circuit.

**Never connect an LED directly to a GPIO pin without suitable current limiting.**

### 7.2 Example wiring diagram

Add your wiring diagram here:

```text
docs/images/led-board-wiring.png
```

Recommended image:

`![ESP32 LED Board Wiring](docs/images/led-board-wiring.png)`

### 7.3 Installing Arduino IDE

Download Arduino IDE from the official website:

https://www.arduino.cc/en/software

Install the ESP32 board package if it is not already available.

Open:

```text
led_board.ino
```

If Arduino IDE asks whether you want to create a new sketch from the file, confirm the operation.

### 7.4 Selecting the ESP32 board

Open:

```text
Tools → Board
```

Select the appropriate ESP32 development board.

For the example configuration, the following board was used:

```text
DOIT ESP32 DEVKIT V1
```

Next, select the serial port associated with your ESP32.

For example:

```text
Tools → Port → COM3
```

Your actual COM port may be different.

### 7.5 Uploading the firmware

The example sketch communicates at:

```text
115200 baud
```

Upload the firmware to your ESP32.

After programming, the microcontroller will be ready to receive serial commands.

It will also print the following initialization message:

```text
READY TO RECEIVE COMMANDS
```

You can now close Arduino IDE.

**Important:** Close Arduino IDE and any other serial monitoring application before launching ESP32 TERMINAL. A serial port generally cannot be used simultaneously by multiple applications.

---

## 8. First Launch

Run:

```text
ESP32 TERMINAL.BAT
```

During the first startup, the application will ask you to configure the serial connection.

### 8.1 Selecting the serial port

Enter the COM port associated with your ESP32.

For example:

```text
COM3
```

Press `ENTER` to confirm.

### 8.2 Selecting the baud rate

Specify the communication speed:

```text
115200
```

Press `ENTER`.

**Remember:** The baud rate configured in ESP32 TERMINAL must match the baud rate used by the firmware.

### 8.3 Default configuration

If no values are supplied, ESP32 TERMINAL uses:

| Parameter | Default value |
|---|---|
| Serial port | COM3 |
| Baud rate | 115200 |

The configuration is saved in `CONFIGURATION.BAT`.

The initialization procedure is normally performed only during the first launch or when the previously configured serial port is no longer available.

To repeat the configuration procedure, close the application and delete:

```text
CONFIGURATION.BAT
```

Restart ESP32 TERMINAL to configure the connection again.

### 8.4 Main interface

Once initialization is complete, the application will display the current configuration.

Press any key to access the main interface.

Recommended screenshots:

```text
docs/images/terminal-configuration.png
docs/images/terminal-main-screen.png
```

---

## 9. Using ESP32 TERMINAL

The main interface allows you to send commands directly to your ESP32.

You can enter commands manually or use the autocomplete functionality.

### 9.1 Command autocomplete

Press:

```text
TAB
```

to navigate through the available commands.

When the desired command is displayed, press `ENTER` to execute it.

### 9.2 Command history

Press:

```text
UP ARROW
```

to recall the last executed command.

This is particularly useful when performing repeated tests.

### 9.3 Sending your first command

Enter:

```text
all_led_on
```

Press `ENTER`.

All three LEDs should turn on.

Now enter:

```text
all_led_off
```

All LEDs should turn off.

Congratulations! You have successfully established communication between your computer and your ESP32.

### 9.4 Example terminal commands

Try the following instructions:

```text
green_led_on
yellow_led_on
red_led_on
```

You can also toggle individual LEDs:

```text
green_led_toggle
yellow_led_toggle
red_led_toggle
```

Or control all three LEDs simultaneously:

```text
all_led_on
all_led_off
all_led_toggle
all_led_blink
```

---

## 10. Built-in Commands

The example firmware included in the repository supports the following commands.

### Individual LED control

| Command | Description |
|---|---|
| `green_led_on` | Turns on the green LED |
| `green_led_off` | Turns off the green LED |
| `green_led_toggle` | Toggles the green LED |
| `green_led_blink` | Blinks the green LED |
| `yellow_led_on` | Turns on the yellow LED |
| `yellow_led_off` | Turns off the yellow LED |
| `yellow_led_toggle` | Toggles the yellow LED |
| `yellow_led_blink` | Blinks the yellow LED |
| `red_led_on` | Turns on the red LED |
| `red_led_off` | Turns off the red LED |
| `red_led_toggle` | Toggles the red LED |
| `red_led_blink` | Blinks the red LED |

### Multiple LED control

| Command | Description |
|---|---|
| `all_led_on` | Turns on all LEDs |
| `all_led_off` | Turns off all LEDs |
| `all_led_toggle` | Toggles all LEDs |
| `all_led_blink` | Blinks all LEDs simultaneously |

### Binary LED control

| Command | Green | Yellow | Red |
|---|:---:|:---:|:---:|
| `000` | OFF | OFF | OFF |
| `001` | OFF | OFF | ON |
| `010` | OFF | ON | OFF |
| `011` | OFF | ON | ON |
| `100` | ON | OFF | OFF |
| `101` | ON | OFF | ON |
| `110` | ON | ON | OFF |
| `111` | ON | ON | ON |

### Delay command

The example firmware also supports:

```text
delay 250
```

This represents a delay of 250 milliseconds when the command is processed directly by the example firmware.

When using SERIAL TRANSMITTER, delay instructions are handled by the computer instead. See [Understanding Delays](#19-understanding-delays).

**Note:** These commands belong to the example firmware. Your own ESP32 sketch can implement a completely different command set.

---

## 11. Binary Commands

One interesting feature of the example firmware is the possibility of controlling all three LEDs using a single binary instruction.

For example:

```text
111
```

Turns on all three LEDs.

The binary representation follows this order:

```text
GREEN YELLOW RED
```

Each digit represents the state of the corresponding LED:

- `0` = OFF
- `1` = ON

This approach can be useful when several outputs must be updated simultaneously.

For example, consider the following two approaches.

**Multiple text commands:**

```text
green_led_on
yellow_led_on
red_led_on
```

**Single binary command:**

```text
111
```

Both approaches produce the same final LED state, but the second requires only one serial transmission.

This can be particularly useful when executing repetitive operations.

---

## 12. Running Batch Programs

ESP32 TERMINAL is not limited to manually transmitting individual commands.

One of its most interesting features is the ability to execute custom Windows Batch programs.

These programs are stored inside:

```text
PROGRAMS/
```

You can modify the included examples or create your own applications.

### 12.1 ONCE

The `ONCE` command allows you to execute a selected program a single time.

Type:

```text
ONCE
```

The application will display the available programs.

Use `TAB` to navigate through the list.

Press `ENTER` to execute the selected program.

Once execution is complete, the application will return to the main interface.

### 12.2 LOOP

The `LOOP` command executes a selected program continuously.

Type:

```text
LOOP
```

Select a program and press `ENTER`.

The program will continue executing until ESP32 TERMINAL is closed.

**Important:** Programs executed through LOOP should not contain their own permanent loops unless that behaviour is explicitly intended. ESP32 TERMINAL is responsible for repeating the selected program.

### 12.3 ONCE vs LOOP

| Feature | ONCE | LOOP |
|---|---|---|
| Executes selected program | Yes | Yes |
| Repeats automatically | No | Yes |
| Returns to main interface | Yes | No |
| Continuous monitoring | No | Yes |

---

## 13. Included Programs

The repository includes several example Batch programs designed to demonstrate the possibilities offered by ESP32 TERMINAL.

### 13.1 ALARM.BAT

A simple alarm application.

The program compares the current date and time with a predefined alarm configuration.

When the configured date and time are reached, the green LED turns on.

Otherwise, the red LED remains on.

The example can easily be adapted to activate a relay, buzzer or other electronic device.

#### Configuration

Open `ALARM.BAT` and modify the following variables:

```bat
SET DAY_ALARM=06

SET MONTH_ALARM=12

SET YEAR_ALARM=2026

SET HOURS_ALARM=09

SET MINUTES_ALARM=10
```

Set the desired activation date and time.

#### Scan interval

You can also customize the delay between successive time checks:

```bat
SET DELAY=250
```

The value is expressed in milliseconds and must be between 0 and 60000.

Lower values provide more frequent checks, while higher values reduce the frequency of execution.

**Practical applications:**

- Scheduled relay activation.
- Electronic alarms.
- Automatic lighting.
- Time-based hardware operations.

### 13.2 BINARY NUMBERS.BAT

This program demonstrates the use of binary commands to control multiple outputs.

It compares the execution of several individual text commands with a single binary instruction.

For example:

```text
green_led_on
yellow_led_on
red_led_on
```

Can be replaced with:

```text
111
```

The result is the same, but only one command needs to be transmitted.

### 13.3 IF EXIST FILE.BAT

This program demonstrates how Windows can interact with physical hardware.

It continuously checks whether a specified file exists.

If the file is present, the green LED turns on.

If the file is missing, the red LED turns on.

#### Configuration

Open `IF EXIST FILE.BAT` and specify the file to monitor:

```bat
SET FILE=C:\TEMP\TEST.TXT
```

Create the directory and file if necessary.

Run the program using:

```text
LOOP
```

Now try renaming or deleting the file.

The LEDs will indicate whether the file exists.

**Important:** Specify the file path without enclosing it in quotation marks, even when the path contains spaces.

#### Scan interval

The delay between checks can be customized:

```bat
SET DELAY=0
```

### 13.4 TEST.BAT

A simple test application designed to help you understand how custom Batch programs interact with ESP32 TERMINAL.

It provides a starting point for developing your own scripts.

### 13.5 UTF-8 (OPERATING SYSTEM DETECT).BAT

This program demonstrates sequential LED
