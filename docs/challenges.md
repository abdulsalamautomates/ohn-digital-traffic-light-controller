
# Challenges Encountered and Solutions

## 1. Understanding Verilog HDL

**Challenge:**

At the beginning of the project, understanding Verilog HDL and how it describes digital hardware was a challenge. Concepts such as modules, registers, wires, procedural blocks and state definitions required additional learning.

**Solution:**

The challenge was addressed by studying Verilog learning resources and implementing the controller in stages. The functions of the different Verilog constructs were examined to understand how they contributed to the overall design.

## 2. Understanding Finite State Machines

**Challenge:**

Understanding how to represent the traffic light sequence using a Finite State Machine required careful consideration, particularly how the controller should move between states.

**Solution:**

The traffic light operation was divided into four predefined states. Each state was assigned a unique binary representation, and the transitions were organised into a continuous sequence using Verilog case statements.

A Moore FSM approach was adopted so that the traffic light outputs depend only on the current state.

## 3. Implementing Counter-Based Timing

**Challenge:**

Determining how to achieve traffic signal durations of 10 seconds and 3 seconds using clock cycles required understanding the relationship between clock frequency, clock cycles and elapsed time.

**Solution:**

The required number of clock cycles was calculated using:

Required Clock Cycles = Clock Frequency × Time Duration

A counter was implemented to increment on each rising clock edge and trigger state transitions when the required terminal count was reached.

The clock frequency and traffic signal durations were made configurable through Verilog parameters.

## 4. Simulation Time and Clock Configuration

**Challenge:**

Using the default 50 MHz clock frequency for simulation would require a very large number of clock cycles, making the simulation unnecessarily long.

**Solution:**

A reduced clock frequency of 10 Hz was configured in the testbench while retaining the default 50 MHz parameter in the controller.

This allowed the same traffic signal durations to be tested using fewer simulation cycles.

## 5. Simulation Waveform Inspection

**Challenge:**

Understanding and inspecting simulation waveforms was initially unfamiliar. The waveform contained several signals and extended over the complete simulation duration, making it difficult to view everything clearly at once.

**Solution:**

The waveform was inspected using EPWave. Relevant signals, including the clock, reset, FSM state, timing counter and traffic light outputs, were identified and examined.

Simulation screenshots were captured to provide visual evidence of the controller's operation.

## 6. GitHub Collaboration and Version Control

**Challenge:**

Using GitHub for collaborative engineering was initially unfamiliar, particularly the concepts of repositories, branches, commits, Issues and Pull Requests.

**Solution:**

The project was organised using a shared GitHub repository. Separate branches were used for individual contributions, while Issues helped track responsibilities and Pull Requests provided a process for reviewing and integrating changes.

## 7. Conclusion

The challenges encountered during the project provided opportunities to develop practical knowledge of Verilog HDL, digital system design, simulation, verification and collaborative version control.

Addressing these challenges improved the understanding of how sequential digital systems can be designed, implemented, tested and documented using engineering tools and established development practices.
