# Validation Plan

The testbench checks all 16 combinations of the four 1-bit inputs. For each case it calculates the expected Boolean result and compares the DUT output using case inequality (`!==`).

- Total combinations: 16
- Expected HIGH outputs: 1
- Expected LOW outputs: 15
- Expected mismatches: 0

| Scenario | Condition | Expected output |
|---|---|---:|
| Valid operation | reset=0, enable=1, A=1, B=1 | 1 |
| Reset asserted | reset=1 | 0 |
| Disabled | enable=0 | 0 |
| A missing | input_a=0 | 0 |
| B missing | input_b=0 | 0 |

The result above is the expected result from the testbench. Use the actual simulator output as execution evidence.
