
# Independent Research: Finite State Machines and Counter-Based Timing

## 1. Introduction

Digital systems are designed to perform operations using electronic circuits that process binary information. Many digital systems need to remember their current operating condition and change their behaviour based on specific conditions.

Two important concepts used in designing such systems are Finite State Machines (FSMs) and counter-based timing mechanisms.

This research explores these concepts, their implementation using Verilog Hardware Description Language (HDL), and their application in the design of a digital traffic light controller.

---

## 2. What is a Finite State Machine (FSM)?

A Finite State Machine (FSM) is a mathematical model used to describe a system that operates through a finite number of predefined states.

An FSM has a set of states, inputs, outputs and transition rules that determine how the system moves from one state to another.

At any particular time, the system occupies one state. Depending on its current state and the conditions presented to it, it may transition into another state.

FSMs are commonly used in digital electronics to implement control systems, communication protocols, vending machines, processor control units and traffic light controllers.

### Application to the Traffic Light Controller

Our traffic light controller uses four states:

- State 1: Road A Green, Road B Red.
- State 2: Road A Yellow, Road B Red.
- State 3: Road A Red, Road B Green.
- State 4: Road A Red, Road B Yellow.

The controller continuously moves between these states based on the expiration of a timing counter.

---

## 3. What are States and State Transitions?

### States

A state represents a particular operating condition or mode of a digital system.

Each state defines how the system behaves while it remains in that condition.

For example, in the traffic light controller, State 1 represents the condition where Road A displays Green while Road B displays Red.

### State Transitions

A state transition is the movement of an FSM from its current state to another state when a specified condition is satisfied.

Transitions are controlled by the system's transition logic.

In our traffic light controller, the timing counter determines when a state transition occurs.

For example:

- State 1 transitions to State 2 after 10 seconds.
- State 2 transitions to State 3 after 3 seconds.
- State 3 transitions to State 4 after 10 seconds.
- State 4 transitions back to State 1 after 3 seconds.

This creates a continuous operating sequence.

---

## 4. What are the Differences Between Moore and Mealy Machines?

Moore and Mealy machines are two common types of Finite State Machines. Their main difference is how their outputs are determined.

### Moore Machine

A Moore machine is an FSM in which the outputs depend only on the current state.

The output values are associated with individual states and change when the machine enters a different state.

For example, whenever the traffic light controller enters State 1, Road A displays Green and Road B displays Red.

The outputs do not depend directly on external input changes.

### Mealy Machine

A Mealy machine is an FSM in which the outputs depend on both the current state and the current inputs.

This means that a change in an input can affect the output even while the machine remains in the same state.

For example, a control system could change an output based on its current operating state and a sensor signal.

### Comparison

| Feature | Moore Machine | Mealy Machine |
|---|---|---|
| Output depends on | Current state only | Current state and current inputs |
| Output changes | When the state changes | When relevant state or input conditions change |
| Output behaviour | State-associated | Input-responsive |
| Design structure | Generally straightforward | May require more careful timing analysis |
| Output stability | Outputs are determined by the current state | Input changes can directly affect outputs |

### FSM Type Selected for This Project

The Moore machine was selected for the digital traffic light controller.

This is because each of the four states has a predefined traffic signal arrangement. There is no requirement for external vehicle sensors or other input signals to determine the traffic light outputs.

Using a Moore machine makes the design easier to understand and allows the traffic signal outputs to be determined directly from the current state.

---

## 5. How Can an FSM Be Implemented Using Verilog?

Verilog is a Hardware Description Language (HDL) used to describe and model digital electronic systems.

It allows designers to describe sequential circuits, combinational logic, registers, counters and control systems.

An FSM can be implemented in Verilog by defining its states, describing its state transition conditions and specifying the outputs associated with each state.

A common FSM implementation contains the following components:

### 5.1 State Register

The state register stores the current state of the FSM.

It is usually implemented using a register and updated using a clock signal.

### 5.2 Next-State Logic

The next-state logic determines which state the FSM should enter when a transition condition is satisfied.

A Verilog case statement is commonly used to describe the different state transition conditions.

### 5.3 Output Logic

The output logic determines the values of the system outputs based on the current FSM state.

In a Moore machine, the outputs are determined exclusively by the current state.

### Application to This Project

Our traffic light controller uses four states represented by two-bit binary values:

| State | Binary Representation |
|---|---|
| S_A_GREEN | 00 |
| S_A_YELLOW | 01 |
| S_B_GREEN | 10 |
| S_B_YELLOW | 11 |

The Verilog implementation uses:

- `localparam` to define the four states.
- A state register to store the current state.
- An `always @(posedge clk)` block for sequential state and counter updates.
- A `case` statement to determine the next state.
- An `always @(*)` block to decode the current state and generate the traffic light outputs.

The controller also uses a reset mechanism to initialise the FSM to its first state.

---

## 6. What is a Digital Clock and Why is it Required in Sequential Circuits?

A digital clock is a periodic electrical signal that alternates between two logic levels, LOW (0) and HIGH (1), at a defined frequency.

The clock provides a timing reference that coordinates the operation of sequential digital circuits.

In synchronous digital systems, components such as flip-flops and registers update their stored values at specified clock edges, commonly the rising edge.

### Clock Frequency

Clock frequency represents the number of complete clock cycles that occur in one second.

It is measured in Hertz (Hz).

For example:

- 1 Hz represents one clock cycle per second.
- 10 Hz represents ten clock cycles per second.
- 1 MHz represents one million clock cycles per second.
- 50 MHz represents fifty million clock cycles per second.

The relationship between frequency and period is:

Frequency = 1 / Period

### Importance of the Clock

A clock is important in sequential circuits because it:

1. Synchronises the operation of different circuit components.
2. Controls when registers and state machines update.
3. Provides a consistent timing reference.
4. Allows digital systems to perform operations in a predictable sequence.

### Application to This Project

The traffic light controller uses a clock input named `clk`.

The clock synchronises the operation of the FSM and the timing counter.

The controller updates its internal state and counter values on the rising edge of the clock.

---

## 7. How Can a Counter Be Used to Measure Time in a Digital System?

A digital counter is a sequential logic circuit that stores and updates a numerical value in response to clock pulses.

An up-counter increases its value by one each time an active clock edge occurs.

By counting clock cycles from a clock signal with a known frequency, a digital system can measure elapsed time.

### Relationship Between Clock Frequency and Time

The number of clock cycles required to measure a particular duration is calculated using:

Required Clock Cycles = Clock Frequency × Time Duration

Where:

- Clock Frequency is measured in Hertz.
- Time Duration is measured in seconds.
- Required Clock Cycles is the number of clock pulses to count.

The elapsed time can also be calculated using:

Elapsed Time = Number of Clock Cycles / Clock Frequency

### Example

Assume a digital system uses a 50 MHz clock.

This means that:

50 MHz = 50,000,000 clock cycles per second.

For a duration of 10 seconds:

Required Clock Cycles = 50,000,000 × 10

Required Clock Cycles = 500,000,000.

For a duration of 3 seconds:

Required Clock Cycles = 50,000,000 × 3

Required Clock Cycles = 150,000,000.

Therefore, a counter can be used to measure the required duration by incrementing on each rising clock edge and resetting when the required count is reached.

### Application to the Traffic Light Controller

Our controller uses a 32-bit timing counter named `timer_count`.

The counter increments on each rising edge of the clock.

The number of cycles required for the current state is determined by the state duration and the configured clock frequency.

When the counter reaches the required terminal count, the controller moves to the next FSM state and resets the counter to zero.

The timing parameters are configurable, allowing a smaller clock frequency to be used during simulation while retaining the intended traffic light durations.

---

## 8. Conclusion

Finite State Machines and counter-based timing mechanisms are important concepts in the design of sequential digital systems.

An FSM provides a structured approach to describing the operating states and transitions of a system, while counters provide a practical method of measuring time using clock cycles.

In this project, these concepts are combined to develop a Moore FSM-based digital traffic light controller using Verilog HDL.

The FSM controls the four traffic signal states, while the clock-driven counter determines how long each state remains active.

Together, these components allow the controller to follow the required traffic signal sequence continuously while satisfying the specified traffic control conditions.

---

## 9. References and Learning Resources

The following technical resources were consulted in preparing this research:

1. Stanford University, EE 121 Digital Design Laboratory, Lecture 8: Sequential Logic and Mealy/Moore State Machines.
   https://web.stanford.edu/class/ee121/handouts/lect08.pdf

2. Robert G. Plantz, Introduction to Computer Organization: ARM Assembly Language Using the Raspberry Pi, Section on Sequential Logic Circuits.
   https://bob.cs.sonoma.edu/testing/sec-slogic.html

3. University of Jena, Computer Engineering Documentation, Chapter 7: Stopwatch — Counters and Clock Signals.
   https://scalable.uni-jena.de/opt/ce/chapters/assignment_stopwatch.html

4. Synopsys, Synplify Pro for Microchip Edition Language Support Reference Manual, January 2024, Section: Verilog State Machines.
   https://ww1.microchip.com/downloads/aemDocuments/documents/FPGA/swdocs/synopsys/fpga_hdl_reference_2023_09.pdf

5. Icarus Verilog Documentation, Simulation Using Icarus Verilog.
   https://steveicarus.github.io/iverilog/usage/simulation.html
