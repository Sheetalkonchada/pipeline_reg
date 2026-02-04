# Single-Stage Pipeline Register (Valid/Ready)

SystemVerilog implementation of a 1-deep pipeline register using
a standard valid/ready handshake. Fully synthesizable and
backpressure-safe.

Synthesizability Summary – pipeline_reg
This module implements a single-stage pipeline register using a standard valid/ready handshake. The design is fully synthesizable and follows RTL coding guidelines compatible with ASIC and FPGA synthesis flows.

1. Clocking and Sequential Logic
   
Single clock domain (clk)
State elements (valid_q, data_q) implemented in an always_ff block
Explicit flip-flop inference:
valid_q → 1-bit D flip-flop
data_q → DATA_WIDTH-bit register bank
No latches or unintended storage inferred

2. Reset Strategy

Active-low asynchronous reset (rst_n)
Reset behavior:
Clears valid_q to indicate empty pipeline
Resets data_q to a known value

3. Combinational Logic

All combinational logic implemented using continuous assignments
Handshake signals infer simple AND/OR/NOT gates
No combinational loops or timing hazards
in_ready depends only on registered state and handshake outcomes

4. Control Logic

State update controlled by {accept, consume} case statement
Fully covered cases ensure safe state transitions
Infers a small multiplexer driving valid_q
Prevents unintended latch inference

5. Data Path Safety

data_q updates only on valid input acceptance
Output data remains stable during backpressure
Guarantees:
No data loss
No duplication
No corruption during stalls

6. Backpressure Handling

Correct backpressure enforced via combinational in_ready logic
Input stalls automatically when the register is full
Safe pass-through when accept and consume occur simultaneously

7. Synthesizable Coding Style

Uses only synthesizable SystemVerilog constructs:
logic, always_ff, assign, case

Avoids non-synthesizable features:

Delays, initial blocks, dynamic data types, system tasks
