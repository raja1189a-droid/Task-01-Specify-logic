# Project Report: Digital Controller (Simulated)

## 1. Introduction
This project specifies, implements, and functionally verifies a simple combinational digital controller. The output is asserted only when reset is inactive and enable and both input conditions are HIGH.

## 2. Objectives
- Define the Boolean behavior.
- Document assumptions and design decisions.
- Implement the RTL in Verilog.
- Verify all input combinations with SystemVerilog.
- Retain simulation evidence.

## 3. Functional Specification
Inputs: `reset`, `enable`, `input_a`, `input_b`. Output: `output_y`. Reset is active HIGH and forces output LOW.

**Equation:** `output_y = (~reset) & enable & input_a & input_b`

## 4. Truth Table
There are 16 input combinations. Exactly one produces output HIGH: reset=0, enable=1, input_a=1, input_b=1. The complete table is in `truth_table.csv`.

## 5. RTL and Verification
RTL: `../rtl/digital_controller.v`. Testbench: `../testbench/digital_controller_tb.sv`. The testbench iterates through all 16 combinations and compares DUT output with the expected Boolean result.

## 6. Assumptions and Decisions
Reset is active HIGH; logic is combinational; inputs are one-bit binary signals; no clock or sequential storage is specified.

## 7. Simulation Evidence
See `../evidence/README.md` and the two attached EDA Playground screenshots. The console screenshot visibly shows PASS messages for cases 0–10, but is cropped before the remaining cases and final summary. The waveform screenshot shows the input/output sequence.

## 8. Demonstration
Run the simulation using the commands in `../verification/run_simulation.md`. Save a full console screenshot showing the final pass/fail summary.

## 9. Limitations
No clocked logic, registers, FSM, timing analysis, synthesis, place-and-route, FPGA/ASIC implementation, or hardware testing is included.

## 10. Conclusion
The project converts a functional requirement into a Boolean specification, implements it in Verilog, and verifies it using a SystemVerilog testbench. It includes RTL, testbench, documentation, truth table, validation plan, and supplied screenshots.
