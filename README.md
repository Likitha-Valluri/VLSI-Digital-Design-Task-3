1. Project Overview
Task 03 focuses on simulating a Verilog testbench for the digital controller developed in the previous tasks.
The objective is to verify the implemented digital logic using the supplied practice dataset, compare expected and observed outputs, and document the validation results.
The supplied data represents a fictional practice case and is not associated with a real client.

2. Objective
- Simulate the digital controller using a Verilog testbench.
- Use the supplied `practice-data.csv` as the reference input.
- Verify all 16 supplied practice records.
- Test normal, missing-input and constraint-violation conditions.
- Compare expected and observed outputs.
- Record validation results and simulation evidence.

3. Input Dataset
The supplied `practice-data.csv` contains 16 records and 6 fields.
| Field           | Description                          |
| case_id         | Unique identifier for each test case |
| reset           | Reset control input                  |
| enable          | Enable control input                 |
| input_a         | First digital input                  |
| input_b         | Second digital input                 |
| expected_output | Reference output for comparison      |
The original `data-dictionary.csv` was used to understand the meaning of each field.
The original dataset was preserved without modification.

4. Logic Used
The Boolean expression developed in Task 01 and implemented in Task 02 was reused.
Y = (~reset) & enable & input_a & input_b
The output becomes HIGH only when:
- Reset = 0
- Enable = 1
- Input A = 1
- Input B = 1
For all other valid binary input combinations, the output is LOW.


5. Tools Used
- EDA Playground – Online Verilog simulation environment.
- Icarus Verilog – HDL simulator.
- GTKWave / EPWave – Waveform visualization.
- Verilog – Hardware description language.


6. Implementation Workflow:
1. Opened the supplied `practice-data.csv`.
2. Examined the `data-dictionary.csv` to understand the input fields.
3. Reused the Verilog design developed in Task 02.
4. Created a testbench to apply the supplied input combinations.
5. Transferred all 16 original dataset records into the testbench.
6. Added two clearly labelled synthetic test cases for missing-input and constraint-violation conditions.
7. Simulated the testbench using EDA Playground.
8. Compared expected and observed outputs.
9. Recorded the validation results and saved simulation evidence.
Note: The CSV records were manually represented in the Verilog testbench. The testbench does not directly read the CSV file.


7. Testbench Validation
A total of 18 test cases are included.
**A. Original dataset validation**
All 16 supplied records are tested.
Expected results:
- T01–T07: Output = 0
- T08: Output = 1
- T09–T16: Output = 0
**B. Additional synthetic validation**
Two additional cases are included:
1. Missing input: Input A is assigned an unknown value (`x`). The expected output is unknown (`x`).
2. Constraint violation: Input A is assigned a high-impedance value (`z`). The expected output is unknown (`x`).

These additional cases are used to examine four-state Verilog simulation behavior. They are not additional records from the original CSV.


8. Validation Method
The testbench compares the observed output with the expected output using case inequality (`!==`).
- If both values match, the test is marked PASS.
- If the values differ, the test is marked FAIL.
The testbench also maintains counters for the total number of passing and failing cases.


9. Simulation Results
The expected simulation summary is:
| Parameter        | Expected result |
| Total test cases | 18              |
| Passed           | 18              |
| Failed           | 0               |
The final simulation output should display `ALL TESTS PASSED` if all 18 comparisons succeed.
Actual results and screenshots must be recorded after executing the testbench.


10. Assumptions
1. All digital inputs are 1-bit signals.
2. Reset is active-HIGH.
3. The design is combinational.
4. No clock input is required.
5. Normal operating inputs are restricted to binary values (0 and 1).
6. Unknown and high-impedance values are used only for additional simulation tests.
7. The original CSV data is treated as the reference for the 16 standard test cases.


11. Limitations
1. The testbench uses manually transcribed CSV records rather than directly parsing the CSV file.
2. The additional synthetic tests do not represent actual hardware operating conditions.
3. No physical hardware implementation is performed.
4. Timing and clock-based behavior are not evaluated.
5. The simulation verifies the selected combinational logic behavior only.


12. Conclusion
The supplied 16 practice records and two additional synthetic test cases were included in the testbench.
The expected and observed outputs were compared to evaluate the correctness of the implementation.
The simulation results and validation evidence are documented
