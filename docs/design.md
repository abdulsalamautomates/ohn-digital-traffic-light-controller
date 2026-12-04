
# System Design: Digital Traffic Light Controller

## 1. System Overview

The Digital Traffic Light Controller is a finite state machine (FSM)-based digital system designed to regulate vehicle movement between two intersecting roads, Road A and Road B.

Each road has three traffic signal outputs: Red, Yellow and Green.

The controller operates through four predefined states, using a clock-driven counter to determine the duration of each state.

The system uses a Moore Finite State Machine, meaning that the traffic light outputs depend only on the current state.

## Problem Statement

The project involves designing a digital traffic light controller
for a two-road intersection consisting of Road A and Road B.

The controller must regulate traffic movement using predefined
Red, Yellow and Green signal sequences while ensuring that both
roads never display Green simultaneously.

The system must operate continuously using a four-state
Finite State Machine and a clock-driven counter-based
timing mechanism.

## System Requirements

1. Control traffic signals for two intersecting roads.
2. Provide independent Red, Yellow and Green outputs for each road.
3. Prevent both roads from displaying Green simultaneously.
4. Ensure Yellow is displayed before a road changes from Green to Red.
5. Display Red on the opposing road whenever another road is Green.
6. Repeat the predefined four-state sequence continuously.
7. Implement the controller using a Finite State Machine.
8. Use a clock and counter-based timing mechanism.

## 2. System Inputs and Outputs

### Inputs

| Input | Description |
|---|---|
| clk | Clock input used to synchronise sequential operations |
| reset | Active-high synchronous reset that initializes the controller |

### Outputs

| Output | Description |
|---|---|
| a_red | Red signal for Road A |
| a_yellow | Yellow signal for Road A |
| a_green | Green signal for Road A |
| b_red | Red signal for Road B |
| b_yellow | Yellow signal for Road B |
| b_green | Green signal for Road B |

All outputs are active-high. A value of 1 indicates that the corresponding traffic light is ON, while 0 indicates that it is OFF.

## 3. FSM State Definitions

The controller consists of four states:

| State | Binary Encoding | Road A | Road B | Duration |
|---|---|---|---|---|
| S_A_GREEN | 00 | Green | Red | 10 seconds |
| S_A_YELLOW | 01 | Yellow | Red | 3 seconds |
| S_B_GREEN | 10 | Red | Green | 10 seconds |
| S_B_YELLOW | 11 | Red | Yellow | 3 seconds |

## 4. State Diagram

The controller follows a continuous sequence:

```mermaid
stateDiagram-v2
    direction LR

    [*] --> S1
    state "S1: A Green, B Red" as S1
    state "S2: A Yellow, B Red" as S2
    state "S3: A Red, B Green" as S3
    state "S4: A Red, B Yellow" as S4

    S1 --> S2: 10 seconds
    S2 --> S3: 3 seconds
    S3 --> S4: 10 seconds
    S4 --> S1: 3 seconds
```

After completing State 4, the controller returns to State 1 and repeats continuously.

## 5. State Transition Table

| Current State | Road A | Road B | Duration | Next State |
|---|---|---|---|---|
| S_A_GREEN | Green | Red | 10 seconds | S_A_YELLOW |
| S_A_YELLOW | Yellow | Red | 3 seconds | S_B_GREEN |
| S_B_GREEN | Red | Green | 10 seconds | S_B_YELLOW |
| S_B_YELLOW | Red | Yellow | 3 seconds | S_A_GREEN |

## 6. Clock and Timing Mechanism

The controller uses a clock-driven counter to measure the duration of each traffic signal state.

The default clock frequency is 50 MHz.

The number of clock cycles required for each state is calculated using:

Required Clock Cycles = Clock Frequency × Duration

For a 50 MHz clock:

- Green duration: 50,000,000 × 10 = 500,000,000 clock cycles.
- Yellow duration: 50,000,000 × 3 = 150,000,000 clock cycles.

The counter increments on each rising clock edge.

When the counter reaches the required terminal count for the current state, the FSM transitions to the next state and the counter resets to zero.

The clock frequency and state durations are configurable through Verilog parameters.

## 7. Reset Mechanism

The controller uses an active-high synchronous reset.

When reset is activated and sampled on a rising clock edge:

- The FSM returns to S_A_GREEN.
- The timing counter resets to zero.
- Road A displays Green.
- Road B displays Red.

## 8. FSM Operation

The system uses three main components:

1. State Register: Stores the current FSM state.
2. Timing Counter and Next-State Logic: Counts clock cycles and determines when a state transition should occur.
3. Output Logic: Decodes the current state and activates the appropriate traffic signals.

The output logic follows the Moore FSM model because outputs are determined solely by the current state.

## 9. Safety Considerations

The following conditions are maintained:

- Both roads must never display Green simultaneously.
- Road A must pass through Yellow before changing from Green to Red.
- Road B must pass through Yellow before changing from Green to Red.
- Each road must display only one active traffic signal at a time.
- The controller must continuously repeat the four-state sequence.
