# Digital Controller Design and Verification

A combinational digital controller implemented in Verilog and checked with a SystemVerilog testbench.

## Boolean specification
`output_y = (~reset) & enable & input_a & input_b`

## Repository structure
- `rtl/digital_controller.v` — Verilog RTL
- `testbench/digital_controller_tb.sv` — 16-case SystemVerilog testbench
- `documentation/PROJECT_REPORT.md` — complete report (Markdown)
- `documentation/PROJECT_REPORT_WITH_EVIDENCE.docx` — Word report with screenshots
- `documentation/PROJECT_REPORT_WITH_EVIDENCE.pdf` — PDF report with screenshots
- `documentation/logic_specification.md` — functional specification
- `documentation/assumptions_and_decisions.md` — design decisions
- `documentation/truth_table.csv` — 16-case truth table
- `verification/` — validation plan and run instructions
- `evidence/` — supplied EDA Playground screenshots and evidence notes

## Run with Icarus Verilog
```bash
iverilog -g2012 -o controller_sim rtl/digital_controller.v testbench/digital_controller_tb.sv
vvp controller_sim
```

The testbench is expected to report 16 passes and 0 failures; run it to confirm and capture the final console summary.

## Evidence note
The supplied console screenshot visibly shows PASS messages for cases 0–10 but is cropped before the remaining cases and final summary. The waveform screenshot is included separately. Add a full console screenshot to complete the evidence record.

## Scope and limitations
This is combinational logic only. It does not include a clock, registers, an FSM, timing analysis, synthesis, physical design, or hardware testing.
