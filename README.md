# Traffic Light Controller using Verilog HDL

## Overview

This project implements a **Traffic Light Controller** using **Verilog HDL** and a **Finite State Machine (FSM)**. The controller manages traffic flow for **North-South (NS)** and **East-West (EW)** directions by controlling Red, Yellow, and Green signals with predefined timing intervals.

The design is simulated and verified using **Xilinx Vivado**, demonstrating FSM-based sequential logic design and traffic signal synchronization.


## Features
* FSM-based traffic signal control
* North-South and East-West traffic management
* Automatic state transitions
* Configurable timing intervals
* Active-high reset
* Synthesizable Verilog HDL code
* Simulation waveform verification


## State Diagram

```text
S0 (NS Green, EW Red)
          |
          V
S1 (NS Yellow, EW Red)
          |
          V
S2 (NS Red, EW Green)
          |
          V
S3 (NS Red, EW Yellow)
          |
          V
         S0
```


## State Encoding

| State | Description       |
| ----- | ----------------- |
| S0    | NS Green, EW Red  |
| S1    | NS Yellow, EW Red |
| S2    | NS Red, EW Green  |
| S3    | NS Red, EW Yellow |


## Inputs

| Signal | Description       |
| ------ | ----------------- |
| clk    | System Clock      |
| rst    | Active-High Reset |


## Outputs

### North-South Signals

| Signal    | Description  |
| --------- | ------------ |
| ns_red    | Red Light    |
| ns_yellow | Yellow Light |
| ns_green  | Green Light  |

### East-West Signals

| Signal    | Description  |
| --------- | ------------ |
| ew_red    | Red Light    |
| ew_yellow | Yellow Light |
| ew_green  | Green Light  |


## Simulation Results

The simulation verifies:

* North-South Green → Yellow → Red
* East-West Red → Green → Yellow
* Proper synchronization between both directions
* No conflicting green signals
* Continuous cyclic operation


## Tools Used
* Verilog HDL
* Xilinx Vivado
* Behavioral Simulation
* RTL Analysis
* Finite State Machine (FSM)


## Applications
* Smart Traffic Management Systems
* Road Intersection Controllers
* FPGA-Based Traffic Control
* Digital Logic Design Projects
* VLSI and Embedded Systems Learning


## Learning Outcomes
* Finite State Machine (FSM) Design
* Sequential Circuit Design
* State Transition Logic
* Traffic Signal Synchronization
* Verilog HDL Coding
* Simulation and Debugging in Vivado


