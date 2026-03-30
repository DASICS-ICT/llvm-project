# RUN: llvm-mc %s -triple=riscv32 -riscv-no-aliases -show-encoding \
# RUN:     | FileCheck -check-prefixes=CHECK-ASM,CHECK-ASM-AND-OBJ %s
# RUN: llvm-mc %s -triple=riscv64 -riscv-no-aliases -show-encoding \
# RUN:     | FileCheck -check-prefixes=CHECK-ASM,CHECK-ASM-AND-OBJ %s
# RUN: llvm-mc -filetype=obj -triple=riscv32 < %s \
# RUN:     | llvm-objdump -M no-aliases --no-print-imm-hex -d -r - \
# RUN:     | FileCheck -check-prefixes=CHECK-OBJ,CHECK-ASM-AND-OBJ %s
# RUN: llvm-mc -filetype=obj -triple=riscv64 < %s \
# RUN:     | llvm-objdump -M no-aliases --no-print-imm-hex -d -r - \
# RUN:     | FileCheck -check-prefixes=CHECK-OBJ,CHECK-ASM-AND-OBJ %s

######################################
# dasicscall.j (I-type, funct3=000, opcode=CUSTOM_0)
######################################

# CHECK-ASM-AND-OBJ: dasicscall.j a0, 0
# CHECK-ASM: encoding: [0x0b,0x05,0x00,0x00]
dasicscall.j a0, 0

# CHECK-ASM-AND-OBJ: dasicscall.j t1, 5
# CHECK-ASM: encoding: [0x0b,0x03,0x50,0x00]
dasicscall.j t1, 5

# CHECK-ASM-AND-OBJ: dasicscall.j zero, 0
# CHECK-ASM: encoding: [0x0b,0x00,0x00,0x00]
dasicscall.j zero, 0

######################################
# dasicscall.jr (I-type, funct3=001, opcode=CUSTOM_0)
######################################

# CHECK-ASM-AND-OBJ: dasicscall.jr ra, t0, 0
# CHECK-ASM: encoding: [0x8b,0x90,0x02,0x00]
dasicscall.jr ra, t0, 0

# CHECK-ASM-AND-OBJ: dasicscall.jr a0, a1, 10
# CHECK-ASM: encoding: [0x0b,0x95,0xa5,0x00]
dasicscall.jr a0, a1, 10

# CHECK-ASM-AND-OBJ: dasicscall.jr zero, zero, 0
# CHECK-ASM: encoding: [0x0b,0x10,0x00,0x00]
dasicscall.jr zero, zero, 0

######################################
# dasicscall pseudo-instruction (PseudoDASICSCALL)
######################################

# CHECK-ASM: dasicscall foo
# CHECK-OBJ: auipc ra, 0
# CHECK-OBJ:      R_RISCV_CALL_PLT foo
# CHECK-OBJ-NEXT: dasicscall.jr ra, ra, 0
dasicscall foo
