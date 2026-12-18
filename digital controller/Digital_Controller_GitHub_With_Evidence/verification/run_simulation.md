# Run Simulation

From the repository root using Icarus Verilog:

```bash
iverilog -g2012 -o controller_sim rtl/digital_controller.v testbench/digital_controller_tb.sv
vvp controller_sim
```

Expected outcome: 16 test cases pass and 0 fail. Confirm this by running the simulator.

Optional waveform generation: add `$dumpfile("digital_controller.vcd");` and `$dumpvars(0, digital_controller_tb);` inside the testbench `initial` block, rerun, then open the VCD in GTKWave.
