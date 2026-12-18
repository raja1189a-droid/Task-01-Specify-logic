# Assumptions and Design Decisions

| Topic | Decision |
|---|---|
| Reset polarity | Active HIGH |
| Reset behavior | `reset=1` forces output LOW |
| Logic type | Combinational |
| Clock | Not used or specified |
| Inputs | One-bit binary values |
| RTL language | Verilog |
| Verification language | SystemVerilog |
| Coverage | All 16 input combinations |

A continuous assignment is used because output depends only on current inputs. No clock or storage element is required.

**Limitations:** No clocked behavior, state transitions, synchronization, timing constraints, synthesis, physical implementation, or hardware testing are specified.
