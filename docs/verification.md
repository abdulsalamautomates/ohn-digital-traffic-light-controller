
# Simulation and Verification Report

## 1. Introduction

This document describes the simulation and verification of the Digital Traffic Light Controller implemented using Verilog HDL.

The purpose of the simulation is to confirm that the controller operates according to the specified traffic signal sequence, maintains the required timing durations and satisfies the traffic light safety conditions.

The design was simulated using EDA Playground with Icarus Verilog.

## 2. Simulation Environment

The following tools and configurations were used:

| Item | Configuration |
|---|---|
| HDL | Verilog |
| Simulation environment | EDA Playground |
| Simulator | Icarus Verilog |
| Testbench | traffic_light_tb.v |
| Design file | traffic_light_controller.v |
| Configured simulation clock frequency | 10 Hz |
| Green duration | 10 seconds |
| Yellow duration | 3 seconds |

A reduced clock frequency was used during simulation to make the counter-based timing mechanism practical to test.

The controller's default clock-frequency parameter remains 50 MHz.

## 3. Testbench Description

A Verilog testbench was developed to verify the traffic light controller.

The testbench performs the following operations:

1. Generates a periodic clock signal.
2. Activates the reset signal to initialise the controller.
3. Releases reset and observes the traffic light outputs.
4. Checks the expected output pattern for each of the four FSM states.
5. Monitors the Green outputs to ensure both roads are never Green simultaneously.
6. Verifies that the controller returns to its initial state after completing the sequence.

The testbench checks the six traffic light outputs against the expected values throughout the simulated state durations.

## 4. Expected Simulation Sequence

The controller is expected to follow this sequence:

| State | Road A | Road B | Expected Duration |
|---|---|---|---|
| S1 | Green | Red | 10 seconds |
| S2 | Yellow | Red | 3 seconds |
| S3 | Red | Green | 10 seconds |
| S4 | Red | Yellow | 3 seconds |
| S1 | Green | Red | Repeats |

The sequence is expected to repeat continuously.

## 5. Verification Test Cases

The following test cases were implemented in the Verilog testbench.

| Test | Expected Behaviour | Result |
|---|---|---|
| Reset initialisation | Controller starts in State 1 | Passed |
| State 1 verification | Road A Green, Road B Red | Passed |
| State 2 verification | Road A Yellow, Road B Red | Passed |
| State 3 verification | Road A Red, Road B Green | Passed |
| State 4 verification | Road A Red, Road B Yellow | Passed |
| Green-light safety | Both roads never display Green simultaneously | Passed |
| Timing verification | States remain active for their configured clock-cycle durations | Passed |
| Sequence repetition | Controller returns to State 1 after State 4 | Passed |

## 6. Simulation Results

The simulation completed successfully.

The testbench produced the message:

ALL TESTS PASSED!

No errors were reported during the implemented verification checks.

The simulation confirmed that the controller followed the required four-state sequence and returned to its initial state after completing the cycle.

## 7. Waveform Analysis

Waveform recording was enabled in the Verilog testbench using the `$dumpfile` and `$dumpvars` system tasks.

The generated waveform data can be inspected using EPWave.

The following signals are relevant to the waveform analysis:

- Clock and reset signals.
- FSM state register.
- Timing counter.
- Road A Red, Yellow and Green outputs.
- Road B Red, Yellow and Green outputs.

The waveform is used to observe the relationship between the clock, counter, FSM state transitions and traffic light outputs.

### Simulation Waveform

![Traffic Light Controller Simulation Waveform](../simulation/waveform.png)

## 8. Conclusion

The simulation and verification process demonstrated that the implemented traffic light controller follows the specified four-state operating sequence.

The implemented testbench reported that all tests passed, including the expected traffic signal outputs, configured state durations, Green-light safety condition and return to the initial state.

The results provide evidence that the proposed FSM-based design operates according to the project requirements under the tested simulation conditions.
