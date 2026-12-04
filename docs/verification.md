
# Simulation and Verification Report

## 1. Introduction

This document describes the simulation and verification of the Digital Traffic Light Controller implemented using Verilog HDL.

The purpose of the simulation is to confirm that the controller follows the specified traffic signal sequence, maintains the required timing durations and satisfies the traffic light safety conditions.

The design was simulated using EDA Playground with Icarus Verilog.

## 2. Simulation Environment

| Item | Configuration |
|---|---|
| Hardware Description Language | Verilog |
| Simulation Environment | EDA Playground |
| Simulator | Icarus Verilog |
| Design File | traffic_light_controller.v |
| Testbench File | traffic_light_tb.v |
| Simulation Clock Frequency | 10 Hz |
| Green Duration | 10 seconds |
| Yellow Duration | 3 seconds |

A reduced clock frequency was used during simulation to make verification faster.

The controller's default clock-frequency parameter remains 50 MHz.

## 3. Testbench Description

A self-checking Verilog testbench was developed to verify the traffic light controller.

The testbench performs the following operations:

1. Generates a periodic clock signal.
2. Applies reset to initialise the controller.
3. Monitors the FSM state transitions and displays corresponding messages.
4. Checks the expected traffic light outputs for each state.
5. Verifies that both roads never display Green simultaneously.
6. Verifies that each road displays only one active traffic signal at a time.
7. Checks the complete traffic signal sequence over two cycles.
8. Confirms that the controller returns to its initial state after completing each cycle.

## 4. Expected Traffic Signal Sequence

| State | Road A | Road B | Duration |
|---|---|---|---|
| S1 | Green | Red | 10 seconds |
| S2 | Yellow | Red | 3 seconds |
| S3 | Red | Green | 10 seconds |
| S4 | Red | Yellow | 3 seconds |

After State 4, the controller returns to State 1 and repeats continuously.

## 5. Verification Test Cases

| Test | Expected Behaviour | Result |
|---|---|---|
| Initial reset | Controller starts in State 1 | Passed |
| State 1 | Road A Green, Road B Red | Passed |
| State 2 | Road A Yellow, Road B Red | Passed |
| State 3 | Road A Red, Road B Green | Passed |
| State 4 | Road A Red, Road B Yellow | Passed |
| Green-light safety | Both roads never display Green simultaneously | Passed |
| Output verification | Each road has exactly one active signal | Passed |
| Timing verification | Each state lasts for its configured clock-cycle duration | Passed |
| Repeated-cycle verification | The sequence completes two full cycles | Passed |
| State transition logging | FSM transitions are displayed during simulation | Passed |

## 6. Simulation Results

The updated testbench was simulated using EDA Playground and Icarus Verilog.

The simulation completed successfully and produced the following result:

**ALL TESTS PASSED!**

The simulation demonstrated that:

- The controller followed the required four-state sequence.
- Each state maintained its configured duration.
- Both roads never displayed Green simultaneously.
- Each road displayed only one active traffic signal at a time.
- The controller completed two continuous operating cycles.
- State transitions were displayed through simulation logging.

## 7. Waveform Analysis

Waveform recording was enabled using the Verilog system tasks `$dumpfile` and `$dumpvars`.

The generated waveform can be inspected using EPWave.

The following signals were examined:

- Clock and reset.
- FSM state register.
- Timing counter.
- Road A traffic light outputs.
- Road B traffic light outputs.

### Simulation Waveform

![Traffic Light Controller Simulation Waveform](../simulation/waveform.png)

## 8. Conclusion

The simulation and verification process demonstrated that the implemented traffic light controller follows the specified traffic signal sequence.

The improved testbench provided additional verification through FSM transition logging and repeated-cycle testing.

The successful simulation results provide evidence that the controller operates according to the specified requirements under the tested simulation conditions.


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
