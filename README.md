
# Digital Traffic Light Controller Using Verilog HDL

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue)
![Simulation](https://img.shields.io/badge/Simulation-Icarus_Verilog-green)
![Project](https://img.shields.io/badge/Project-Open_Hardware_Nexus-orange)

## 1. Project Overview

The Digital Traffic Light Controller is a digital hardware design developed using Verilog Hardware Description Language (HDL).

The project implements an automated traffic control system for a two-road intersection consisting of Road A and Road B.

Each road has three traffic signal indications: Red, Yellow and Green.

The controller uses a four-state Moore Finite State Machine (FSM) and a clock-driven counter-based timing mechanism to coordinate the traffic signals and regulate vehicle movement.

The design ensures that both roads never display Green simultaneously and that each road passes through Yellow before transitioning from Green to Red.

This project was developed as part of the Open Hardware Nexus (OHN) Digital Hardware Design Workshop paired GitHub assignment.

## 2. Project Objectives

The main objectives are to:

- Understand and implement a Finite State Machine using Verilog HDL.
- Apply sequential logic and counter-based timing mechanisms.
- Design a digital controller for a two-road intersection.
- Simulate and verify the functionality of the controller.
- Practise collaborative engineering and version control using GitHub.
- Document the design and implementation process.

## 3. System Operation

The traffic light controller operates through four predefined states.

| State | Road A | Road B | Duration |
|---|---|---|---|
| S1 | Green | Red | 10 seconds |
| S2 | Yellow | Red | 3 seconds |
| S3 | Red | Green | 10 seconds |
| S4 | Red | Yellow | 3 seconds |

After completing State 4, the controller returns to State 1 and repeats the sequence continuously.

## 4. Design Architecture

The system is implemented using a Moore Finite State Machine.

Its main components are:

1. State Register: Stores the current operating state.
2. Timing Counter: Counts clock cycles to measure the duration of each state.
3. Next-State Logic: Determines the next FSM state when the timing period expires.
4. Output Logic: Decodes the current state and controls the six traffic light outputs.

### Timing Mechanism

The controller uses a configurable clock frequency, with a default value of 50 MHz.

The required number of clock cycles is calculated using:

Required Clock Cycles = Clock Frequency × Time Duration

For the default clock frequency:

- Green: 500,000,000 clock cycles.
- Yellow: 150,000,000 clock cycles.

A smaller clock frequency is configured during simulation to accelerate verification.

## 5. Project Structure


```text
ohn-digital-traffic-light-controller/
│
├── README.md
│
├── rtl/
│   ├── traffic_light_controller.v
│   └── tb/
│       └── traffic_light_tb.v
│
├── docs/
│   ├── research.md
│   ├── design.md
│   ├── verification.md
│   └── challenges.md
│
└── simulation/
    └── waveform.png
```

```

## 6. Tools and Technologies

| Tool | Purpose |
|---|---|
| Verilog HDL | Hardware description and implementation |
| EDA Playground | Online design simulation |
| Icarus Verilog | Verilog simulation engine |
| EPWave | Waveform inspection |
| Git | Version control |
| GitHub | Project hosting and collaboration |

## 7. Simulation and Verification

The design was simulated using EDA Playground with Icarus Verilog.

An improved self-checking testbench was developed to:

- Generate the input clock signal.
- Initialise the controller using reset.
- Verify the four traffic light states.
- Monitor FSM state transitions.
- Verify the traffic signal sequence over two complete cycles.
- Check the Green-light safety condition.
- Verify the configured state durations.
- Confirm that the controller returns to its initial state.

The simulation completed successfully and produced:

**ALL TESTS PASSED!**

### Simulation Waveform

![Traffic Light Controller Waveform](simulation/waveform.png)

## 8. How to Run the Simulation

1. Open [EDA Playground](https://www.edaplayground.com/).
2. Select Verilog as the design language.
3. Select Icarus Verilog as the simulator.
4. Copy the contents of `rtl/traffic_light_controller.v` into the Design section.
5. Copy the contents of `rtl/tb/traffic_light_tb.v` into the Testbench section.
6. Enable waveform generation if required.
7. Run the simulation.
8. Inspect the simulation output and waveforms using EPWave.

## 9. Project Documentation

Additional technical documentation is available in the `docs/` directory:

- `research.md`: Research on FSMs, Moore and Mealy machines, clocks and counter-based timing.
- `design.md`: System architecture, FSM states, transition table and timing mechanism.
- `verification.md`: Simulation methodology, test cases and verification results.
- `challenges.md`: Challenges encountered during development and how they were addressed.

## 10. Project Scope and Limitations

This project focuses on the digital control of a two-road traffic intersection using a predefined traffic signal sequence.

It does not implement vehicle detection sensors, pedestrian crossing controls, adaptive traffic management or physical traffic lights.

Simulation was performed using Verilog tools. Physical FPGA hardware was not required.

## 11. Contributors

This project was developed as a paired engineering assignment under the Open Hardware Nexus Digital Hardware Design Workshop.

Contributors:

- Abdulsalam
- Temidayo

## 12. Acknowledgements

We acknowledge Open Hardware Nexus and the Department of Computer Engineering, LAUTECH, for organising the digital hardware design workshop and providing the opportunity to explore practical digital hardware design using Verilog HDL.

## 13. References

Technical references and learning resources consulted during the project are documented in [docs/research.md](docs/research.md).
