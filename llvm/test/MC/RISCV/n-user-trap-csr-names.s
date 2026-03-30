# RUN: llvm-mc %s -triple=riscv32 -riscv-no-aliases -show-encoding \
# RUN:     | FileCheck -check-prefixes=CHECK-INST,CHECK-ENC %s
# RUN: llvm-mc -filetype=obj -triple riscv32 < %s \
# RUN:     | llvm-objdump -d - \
# RUN:     | FileCheck -check-prefix=CHECK-INST-ALIAS %s
#
# RUN: llvm-mc %s -triple=riscv64 -riscv-no-aliases -show-encoding \
# RUN:     | FileCheck -check-prefixes=CHECK-INST,CHECK-ENC %s
# RUN: llvm-mc -filetype=obj -triple riscv64 < %s \
# RUN:     | llvm-objdump -d - \
# RUN:     | FileCheck -check-prefix=CHECK-INST-ALIAS %s

##################################
# N Extension User Trap CSRs
##################################

# ustatus
# name
# CHECK-INST: csrrs t1, ustatus, zero
# CHECK-ENC:  encoding: [0x73,0x23,0x00,0x00]
# CHECK-INST-ALIAS: csrr t1, ustatus
# uimm12
# CHECK-INST: csrrs t2, ustatus, zero
# CHECK-ENC:  encoding: [0xf3,0x23,0x00,0x00]
# CHECK-INST-ALIAS: csrr t2, ustatus
csrrs t1, ustatus, zero
csrrs t2, 0x000, zero

# uie
# name
# CHECK-INST: csrrs t1, uie, zero
# CHECK-ENC:  encoding: [0x73,0x23,0x40,0x00]
# CHECK-INST-ALIAS: csrr t1, uie
# uimm12
# CHECK-INST: csrrs t2, uie, zero
# CHECK-ENC:  encoding: [0xf3,0x23,0x40,0x00]
# CHECK-INST-ALIAS: csrr t2, uie
csrrs t1, uie, zero
csrrs t2, 0x004, zero

# utvec
# name
# CHECK-INST: csrrs t1, utvec, zero
# CHECK-ENC:  encoding: [0x73,0x23,0x50,0x00]
# CHECK-INST-ALIAS: csrr t1, utvec
# uimm12
# CHECK-INST: csrrs t2, utvec, zero
# CHECK-ENC:  encoding: [0xf3,0x23,0x50,0x00]
# CHECK-INST-ALIAS: csrr t2, utvec
csrrs t1, utvec, zero
csrrs t2, 0x005, zero

# uscratch
# name
# CHECK-INST: csrrs t1, uscratch, zero
# CHECK-ENC:  encoding: [0x73,0x23,0x00,0x04]
# CHECK-INST-ALIAS: csrr t1, uscratch
# uimm12
# CHECK-INST: csrrs t2, uscratch, zero
# CHECK-ENC:  encoding: [0xf3,0x23,0x00,0x04]
# CHECK-INST-ALIAS: csrr t2, uscratch
csrrs t1, uscratch, zero
csrrs t2, 0x040, zero

# uepc
# name
# CHECK-INST: csrrs t1, uepc, zero
# CHECK-ENC:  encoding: [0x73,0x23,0x10,0x04]
# CHECK-INST-ALIAS: csrr t1, uepc
# uimm12
# CHECK-INST: csrrs t2, uepc, zero
# CHECK-ENC:  encoding: [0xf3,0x23,0x10,0x04]
# CHECK-INST-ALIAS: csrr t2, uepc
csrrs t1, uepc, zero
csrrs t2, 0x041, zero

# ucause
# name
# CHECK-INST: csrrs t1, ucause, zero
# CHECK-ENC:  encoding: [0x73,0x23,0x20,0x04]
# CHECK-INST-ALIAS: csrr t1, ucause
# uimm12
# CHECK-INST: csrrs t2, ucause, zero
# CHECK-ENC:  encoding: [0xf3,0x23,0x20,0x04]
# CHECK-INST-ALIAS: csrr t2, ucause
csrrs t1, ucause, zero
csrrs t2, 0x042, zero

# utval
# name
# CHECK-INST: csrrs t1, utval, zero
# CHECK-ENC:  encoding: [0x73,0x23,0x30,0x04]
# CHECK-INST-ALIAS: csrr t1, utval
# uimm12
# CHECK-INST: csrrs t2, utval, zero
# CHECK-ENC:  encoding: [0xf3,0x23,0x30,0x04]
# CHECK-INST-ALIAS: csrr t2, utval
csrrs t1, utval, zero
csrrs t2, 0x043, zero

# uip
# name
# CHECK-INST: csrrs t1, uip, zero
# CHECK-ENC:  encoding: [0x73,0x23,0x40,0x04]
# CHECK-INST-ALIAS: csrr t1, uip
# uimm12
# CHECK-INST: csrrs t2, uip, zero
# CHECK-ENC:  encoding: [0xf3,0x23,0x40,0x04]
# CHECK-INST-ALIAS: csrr t2, uip
csrrs t1, uip, zero
csrrs t2, 0x044, zero

# utimecmp
# name
# CHECK-INST: csrrs t1, utimecmp, zero
# CHECK-ENC:  encoding: [0x73,0x23,0x50,0x04]
# CHECK-INST-ALIAS: csrr t1, utimecmp
# uimm12
# CHECK-INST: csrrs t2, utimecmp, zero
# CHECK-ENC:  encoding: [0xf3,0x23,0x50,0x04]
# CHECK-INST-ALIAS: csrr t2, utimecmp
csrrs t1, utimecmp, zero
csrrs t2, 0x045, zero
