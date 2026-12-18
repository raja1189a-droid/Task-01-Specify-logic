# Logic Specification

**Objective:** Generate output HIGH only when reset is inactive and enable, input A, and input B are HIGH.

| Signal | Direction | Meaning |
|---|---|---|
| reset | Input | Active-HIGH reset |
| enable | Input | Enables controller output |
| input_a | Input | First required condition |
| input_b | Input | Second required condition |
| output_y | Output | Controller result |

**Boolean equation:** `output_y = (~reset) & enable & input_a & input_b`

Reset asserted (`reset=1`) forces output LOW. Output is HIGH only for `reset=0, enable=1, input_a=1, input_b=1`.
