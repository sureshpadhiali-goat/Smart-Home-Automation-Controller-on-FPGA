# Smart Home Automation Controller on FPGA

## Overview

The Smart Home Automation Controller is an FPGA-based digital design implemented in Verilog HDL. The system uses a Finite State Machine (FSM) to automate household devices based on sensor inputs such as motion detection, temperature monitoring, and door status.

## Features

* Motion-Based Light Control
* Temperature-Based Fan Control
* Security Alarm Activation
* FSM-Based Control Architecture
* Functional Simulation and Verification
* RTL Schematic Generation

## Inputs

| Signal           | Description              |
| ---------------- | ------------------------ |
| clk              | System Clock             |
| rst              | System Reset             |
| motion_detected  | Motion Sensor Input      |
| temperature_high | Temperature Sensor Input |
| door_open        | Door Sensor Input        |

## Outputs

| Signal   | Description           |
| -------- | --------------------- |
| light_on | Light Control Signal  |
| fan_on   | Fan Control Signal    |
| alarm_on | Security Alarm Signal |

## FSM States

| State    | Binary |
| -------- | ------ |
| IDLE     | 00     |
| LIGHT    | 01     |
| FAN      | 10     |
| SECURITY | 11     |

## Project Structure

```text
Smart-Home-Automation-Controller-on-FPGA
│
├── rtl
├── tb
├── sim
├── docs
├── waveforms
└── README.md
```

## Block Diagram

![Block Diagram](docs/block_diagram.png)

## FSM Diagram

![FSM Diagram](docs/fsm_diagram.png)

## RTL Schematic

![RTL Schematic](docs/rtl_schematic.png)


## FSM Debug Verification

![FSM Debug](waveforms/fsm_debug.png)

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* Yosys
* Graphviz

## Future Enhancements

* PWM Fan Speed Control
* UART Interface
* IoT Connectivity
* Multi-Room Automation

## Author

Suresh Chandra Padhiali
B.Tech Computer Science and Engineering
2026 Graduate
