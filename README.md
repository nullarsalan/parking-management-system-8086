# Parking Management System (8086 Assembly)

A menu-driven parking management system written in 8086 assembly, with an ASCII text interface.

## Features
- Park and remove cars, bikes and buses (10 slots in total)
- Dashboard with occupied slots, free slots and earnings
- Status table with a subtotal for each vehicle type
- Financial report and full data reset

## Rates
| Vehicle | Rate |
|---------|------|
| Car     | 20 PKR |
| Bike    | 10 PKR |
| Bus     | 40 PKR |

The fee is charged on entry. Data is kept in memory only and is lost when the program closes.
The program starts with sample data (3 cars, 1 bike, 1 bus, 110 PKR).

## How to run

### emu8086
1. Open `src/parking.asm`.
2. Click **Emulate**, then **Run**.

### TASM (in DOSBox)
    cd src
    tasm /jJUMPS parking.asm
    tlink parking.obj
    parking.exe

`/jJUMPS` allows the long conditional jumps used by the menu.

## Project structure
    .
    ├── src/
    │   ├── parking.asm
    │   └── parking_slots.asm
    ├── demo.mp4
    ├── INSTRUCTIONS.txt
    ├── .gitignore
    └── README.md

## Live slot view (`src/parking_slots.asm`)
Shows all 10 slots on screen with shadowed boxes and a picture of each parked vehicle.

Keys: type a slot number (01-10) or use the arrows, `C` car, `B` bike, `U` bus, `R` remove, `X` reset, `Esc` exit.

Run it like `parking.asm`, using the file name `parking_slots`.

## Demo
See [demo.mp4](demo.mp4). It is rendered from an emulator run of `parking_slots.asm`.

## Modules, graphs and report
- `MODULE_1_DASHBOARD_MENU/`: Shows the dashboard and main menu and reads the user's choice.
- `MODULE_2_VEHICLE_ENTRY/`: Parks a car, bike or bus and adds the fee.
- `MODULE_3_VEHICLE_EXIT/`: Removes a vehicle and checks for an empty lot.
- `MODULE_4_PARKING_STATUS/`: Shows the count and subtotal for each vehicle type.
- `MODULE_5_EARNINGS_RESET/`: Shows total earnings and resets all data.
- `MODULE_6_LIVE_SLOT_VIEW/`: Draws the 10 slots and the parked vehicles on screen.
- `graphs/`: charts of the sample data
- `Project_Report.docx` / `Project_Report.pdf`
