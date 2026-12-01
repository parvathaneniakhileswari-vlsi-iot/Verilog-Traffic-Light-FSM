# Traffic Light Controller Using Verilog HDL

## 1. Project Overview

This project implements a simple traffic light controller using Verilog HDL and a Finite State Machine (FSM).

The controller operates in three states:

- RED
- GREEN
- YELLOW

It changes from one state to another based on the rising edge of the clock signal. An asynchronous reset initializes the controller to the RED state.

## 2. Project Objectives

- Understand Finite State Machines (FSM).
- Design sequential logic using Verilog HDL.
- Understand clock and reset signals.
- Implement state transitions.
- Simulate and verify the design using a testbench.
- Inspect simulation waveforms using GTKWave.

## 3. Tools Used

- **Verilog HDL** – Hardware description language.
- **Icarus Verilog** – RTL simulation.
- **GTKWave** – Waveform visualization.
- **Ubuntu 24.04 on WSL2** – Development environment.

## 4. FSM State Diagram

The controller follows this sequence:

```text
       +-------+
       |  RED  |
       +-------+
           |
           v
       +-------+
       | GREEN |
       +-------+
           |
           v
       +--------+
       | YELLOW |
       +--------+
           |
           |
           +----------> RED
```

The sequence repeats continuously.

## 5. State and Output Table

| State | Red | Yellow | Green |
|---|---:|---:|---:|
| RED | 1 | 0 | 0 |
| GREEN | 0 | 0 | 1 |
| YELLOW | 0 | 1 | 0 |

### State Encoding

| State | Binary Encoding |
|---|---|
| RED | `00` |
| GREEN | `01` |
| YELLOW | `10` |

The FSM uses a 2-bit register to represent its three states.

## 6. Project Structure

```text
traffic_light/
│
├── rtl/
│   └── traffic_light.v
│
├── testbench/
│   └── traffic_light_tb.v
│
├── simulation/
│
├── waveforms/
│   └── traffic_light.vcd
│
├── screenshots/
│   └── traffic_light_waveform.png
│
└── README.md
```

## 7. Design Description

The design contains two main logic blocks.

### A. Sequential Logic

- Triggered by the rising edge of the clock.
- Uses asynchronous active-high reset.
- Reset initializes the FSM to RED.
- Controls transitions between RED, GREEN, and YELLOW.

### B. Combinational Logic

- Decodes the current state.
- Activates the corresponding traffic light output.
- Ensures only one light is active during a valid state.

## 8. Simulation

The design is simulated using Icarus Verilog.

### Compile the design

```bash
iverilog -g2012 -Wall -o traffic_light_sim \
rtl/traffic_light.v testbench/traffic_light_tb.v
```

### Run the simulation

```bash
vvp traffic_light_sim
```

### View the waveform

```bash
gtkwave waveforms/traffic_light.vcd
```

## 9. Testbench Verification

The testbench verifies:

- Clock generation.
- Reset operation.
- Initial RED state.
- RED to GREEN transition.
- GREEN to YELLOW transition.
- YELLOW to RED transition.
- Repeated state transitions.

**Simulation result:** Update this section with your actual simulation result after running the testbench.

## 10. Waveform

Add your GTKWave screenshot here after uploading it:

![Traffic Light Controller Waveform](screenshots/traffic_light_waveform.png)

The waveform should show the clock, reset, and three traffic light outputs.

## 11. Key Learnings

Through this project, I learned:

- Finite State Machine design.
- Sequential and combinational logic.
- Verilog `always` blocks.
- Blocking and non-blocking assignments.
- Clock and reset implementation.
- RTL simulation and waveform analysis.

## 12. Future Improvements

- Add programmable timing for each traffic light.
- Implement a pedestrian crossing signal.
- Add a vehicle detection input.
- Extend the controller to a four-way intersection.
- Synthesize the design using Yosys.

## 13. Conclusion

This project demonstrates a basic FSM-based traffic light controller designed using Verilog HDL. It provides practical experience in sequential circuit design, RTL simulation, and functional verification using Icarus Verilog and GTKWave.
