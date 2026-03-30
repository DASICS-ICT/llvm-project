# RUN: not llvm-mc -triple riscv32 < %s 2>&1 | FileCheck %s
# RUN: not llvm-mc -triple riscv64 < %s 2>&1 | FileCheck %s

# dasicscall.j requires exactly 2 operands: rd, imm12
dasicscall.j a0 # CHECK: :[[@LINE]]:1: error: too few operands for instruction
dasicscall.j a0, a1 # CHECK: :[[@LINE]]:18: error: operand must be a symbol with %lo/%pcrel_lo/%tprel_lo modifier or an integer in the range [-2048, 2047]

# dasicscall.jr requires exactly 3 operands: rd, rs1, imm12
dasicscall.jr a0 # CHECK: :[[@LINE]]:1: error: too few operands for instruction
dasicscall.jr a0, a1 # CHECK: :[[@LINE]]:1: error: too few operands for instruction

# Immediate out of range for dasicscall.j
dasicscall.j a0, 2048 # CHECK: :[[@LINE]]:18: error: operand must be a symbol with %lo/%pcrel_lo/%tprel_lo modifier or an integer in the range [-2048, 2047]
dasicscall.j a0, -2049 # CHECK: :[[@LINE]]:18: error: operand must be a symbol with %lo/%pcrel_lo/%tprel_lo modifier or an integer in the range [-2048, 2047]

# Immediate out of range for dasicscall.jr
dasicscall.jr a0, a1, 2048 # CHECK: :[[@LINE]]:23: error: operand must be a symbol with %lo/%pcrel_lo/%tprel_lo modifier or an integer in the range [-2048, 2047]
dasicscall.jr a0, a1, -2049 # CHECK: :[[@LINE]]:23: error: operand must be a symbol with %lo/%pcrel_lo/%tprel_lo modifier or an integer in the range [-2048, 2047]

# dasicscall pseudo requires a bare symbol
dasicscall 1234 # CHECK: :[[@LINE]]:12: error: operand must be a bare symbol name
dasicscall %pcrel_hi(foo) # CHECK: :[[@LINE]]:12: error: operand must be a bare symbol name
