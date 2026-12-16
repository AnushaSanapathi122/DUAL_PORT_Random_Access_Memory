# DUAL_PORT_Random_Access_Memory
# True Dual-Port RAM Design and Verification using Verilog

## 1. Project Overview

This project implements and verifies a 32-bit × 256-location True Dual-Port RAM using Verilog HDL.

The design uses a generic Verilog RAM implementation without relying on vendor-specific BRAM IP.

Port A is used for write operations, while Port B is used for read operations. The design supports separate read and write clock inputs and synchronous registered read functionality.

## 2. RAM Specifications

| Parameter | Value |
|---|---|
| Data Width | 32 bits |
| Memory Depth | 256 locations |
| Address Width | 8 bits |
| Address Range | 0–255 |
| Total Memory Capacity | 8192 bits (1 KB) |
| Port A | Write |
| Port B | Read |
| Write Operation | Synchronous |
| Read Operation | Synchronous (registered output) |
| Write Masking | Disabled |
| Implementation | Generic Verilog RAM |

## 3. Project Files

| File | Description |
|---|---|
| `RAM_generic.v` | Contains the generic RAM memory array and read/write logic. |
| `RAM.v` | Top-level module that configures and connects the RAM implementation. |
| `tb_task1.v` | Testbench for basic read and write functionality. |
| `tb_task2.v` | Testbench for automatic memory testing of all 256 locations. |

## 4. Task 1: Basic RAM Read and Write Test

The first test verifies basic RAM functionality using two memory locations.

### Test Case 1
1. Write `32'h12345678` to address 10.
2. Read data from address 10.
3. Compare the actual output with the expected data.

### Test Case 2
1. Write `32'hABCDEF12` to address 20.
2. Read data from address 20.
3. Compare the actual output with the expected data.

### Expected Simulation Output

```text
PASS: Address 10, Data = 12345678
PASS: Address 20, Data = ABCDEF12
Basic RAM Test Completed
```

## 5. Task 2: Automatic Memory Test

The second test verifies all 256 memory locations automatically.

### Write Operation
- Write incremental data into all 256 memory locations.
- Start from address 0 and continue up to address 255.
- Store the corresponding incremental data at each address.

### Read Operation
- Read all 256 memory locations sequentially.
- Compare the actual read data with the expected data.
- Identify any mismatches.

### Error Reporting

For every mismatch, the testbench reports:
- Memory address
- Expected data
- Received data

The testbench also maintains an error counter to track the total number of mismatches.

### Expected Result

```text
RAM TEST COMPLETED
Total Locations Tested = 256
Total Errors = 0
OVERALL RESULT: PASS
```

## 6. Simulation Environment

- HDL: Verilog
- Simulator: QuestaSim 10.7c

### Compilation Commands

```tcl
vlib work
vlog RAM_generic.v
vlog RAM.v
vlog tb_task1.v
```

For Task 2, compile its testbench as well:

```tcl
vlog tb_task2.v
```

### Task 1 Simulation

```tcl
vsim work.tb_task1
add wave -r *
run -all
```

### Task 2 Simulation

```tcl
vsim work.tb_task2
add wave -r *
run -all
```

## 7. Waveform Verification

The following signals are observed in the QuestaSim waveform:

- `clk`
- `write_en`
- `write_addr`
- `write_data`
- `read_en`
- `read_addr`
- `read_data`

The waveform helps verify memory write operations, synchronous read operations, address transitions, and read latency.

## 8. Conclusion

The project verifies the functionality of a 32-bit × 256-location True Dual-Port RAM using Verilog simulation.

Task 1 demonstrates basic read and write operations using two different memory addresses.

Task 2 performs automatic verification of all 256 memory locations by writing incremental data, reading it back, comparing the results, and reporting errors.

The project demonstrates RAM design, RTL simulation, waveform analysis, and functional verification using QuestaSim.
