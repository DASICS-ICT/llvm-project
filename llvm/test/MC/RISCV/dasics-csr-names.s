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

######################################
# DASICS S-mode memory-bound CSRs
######################################

# dsmcfg
# name
# CHECK-INST: csrrs t1, dsmcfg, zero
# CHECK-ENC: encoding: [0x73,0x23,0x00,0xbc]
# CHECK-INST-ALIAS: csrr t1, dsmcfg
# uimm12
# CHECK-INST: csrrs t2, dsmcfg, zero
# CHECK-ENC: encoding: [0xf3,0x23,0x00,0xbc]
# CHECK-INST-ALIAS: csrr t2, dsmcfg
csrrs t1, dsmcfg, zero
csrrs t2, 0xBC0, zero

# dsmbound0
# CHECK-INST: csrrs t1, dsmbound0, zero
# CHECK-ENC: encoding: [0x73,0x23,0x20,0xbc]
# CHECK-INST-ALIAS: csrr t1, dsmbound0
# CHECK-INST: csrrs t2, dsmbound0, zero
# CHECK-ENC: encoding: [0xf3,0x23,0x20,0xbc]
# CHECK-INST-ALIAS: csrr t2, dsmbound0
csrrs t1, dsmbound0, zero
csrrs t2, 0xBC2, zero

# dsmbound1
# CHECK-INST: csrrs t1, dsmbound1, zero
# CHECK-ENC: encoding: [0x73,0x23,0x30,0xbc]
# CHECK-INST-ALIAS: csrr t1, dsmbound1
# CHECK-INST: csrrs t2, dsmbound1, zero
# CHECK-ENC: encoding: [0xf3,0x23,0x30,0xbc]
# CHECK-INST-ALIAS: csrr t2, dsmbound1
csrrs t1, dsmbound1, zero
csrrs t2, 0xBC3, zero

######################################
# DASICS U-mode memory-bound CSRs
######################################

# dumcfg
# CHECK-INST: csrrs t1, dumcfg, zero
# CHECK-ENC: encoding: [0x73,0x23,0x00,0x9e]
# CHECK-INST-ALIAS: csrr t1, dumcfg
# CHECK-INST: csrrs t2, dumcfg, zero
# CHECK-ENC: encoding: [0xf3,0x23,0x00,0x9e]
# CHECK-INST-ALIAS: csrr t2, dumcfg
csrrs t1, dumcfg, zero
csrrs t2, 0x9E0, zero

# dumbound0
# CHECK-INST: csrrs t1, dumbound0, zero
# CHECK-ENC: encoding: [0x73,0x23,0x20,0x9e]
# CHECK-INST-ALIAS: csrr t1, dumbound0
# CHECK-INST: csrrs t2, dumbound0, zero
# CHECK-ENC: encoding: [0xf3,0x23,0x20,0x9e]
# CHECK-INST-ALIAS: csrr t2, dumbound0
csrrs t1, dumbound0, zero
csrrs t2, 0x9E2, zero

# dumbound1
# CHECK-INST: csrrs t1, dumbound1, zero
# CHECK-ENC: encoding: [0x73,0x23,0x30,0x9e]
# CHECK-INST-ALIAS: csrr t1, dumbound1
# CHECK-INST: csrrs t2, dumbound1, zero
# CHECK-ENC: encoding: [0xf3,0x23,0x30,0x9e]
# CHECK-INST-ALIAS: csrr t2, dumbound1
csrrs t1, dumbound1, zero
csrrs t2, 0x9E3, zero

######################################
# DASICS Library-bound CSRs
######################################

# dlcfg
# CHECK-INST: csrrs t1, dlcfg, zero
# CHECK-ENC: encoding: [0x73,0x23,0x00,0x88]
# CHECK-INST-ALIAS: csrr t1, dlcfg
# CHECK-INST: csrrs t2, dlcfg, zero
# CHECK-ENC: encoding: [0xf3,0x23,0x00,0x88]
# CHECK-INST-ALIAS: csrr t2, dlcfg
csrrs t1, dlcfg, zero
csrrs t2, 0x880, zero

# dlbound0 (first)
# CHECK-INST: csrrs t1, dlbound0, zero
# CHECK-ENC: encoding: [0x73,0x23,0x00,0x89]
# CHECK-INST-ALIAS: csrr t1, dlbound0
# CHECK-INST: csrrs t2, dlbound0, zero
# CHECK-ENC: encoding: [0xf3,0x23,0x00,0x89]
# CHECK-INST-ALIAS: csrr t2, dlbound0
csrrs t1, dlbound0, zero
csrrs t2, 0x890, zero

# dlbound31 (last)
# CHECK-INST: csrrs t1, dlbound31, zero
# CHECK-ENC: encoding: [0x73,0x23,0xf0,0x8a]
# CHECK-INST-ALIAS: csrr t1, dlbound31
# CHECK-INST: csrrs t2, dlbound31, zero
# CHECK-ENC: encoding: [0xf3,0x23,0xf0,0x8a]
# CHECK-INST-ALIAS: csrr t2, dlbound31
csrrs t1, dlbound31, zero
csrrs t2, 0x8AF, zero

######################################
# DASICS Jump-bound CSRs
######################################

# djbound0 (first)
# CHECK-INST: csrrs t1, djbound0, zero
# CHECK-ENC: encoding: [0x73,0x23,0x00,0x8c]
# CHECK-INST-ALIAS: csrr t1, djbound0
# CHECK-INST: csrrs t2, djbound0, zero
# CHECK-ENC: encoding: [0xf3,0x23,0x00,0x8c]
# CHECK-INST-ALIAS: csrr t2, djbound0
csrrs t1, djbound0, zero
csrrs t2, 0x8C0, zero

# djbound7 (last)
# CHECK-INST: csrrs t1, djbound7, zero
# CHECK-ENC: encoding: [0x73,0x23,0x70,0x8c]
# CHECK-INST-ALIAS: csrr t1, djbound7
# CHECK-INST: csrrs t2, djbound7, zero
# CHECK-ENC: encoding: [0xf3,0x23,0x70,0x8c]
# CHECK-INST-ALIAS: csrr t2, djbound7
csrrs t1, djbound7, zero
csrrs t2, 0x8C7, zero

# djcfg
# CHECK-INST: csrrs t1, djcfg, zero
# CHECK-ENC: encoding: [0x73,0x23,0x80,0x8c]
# CHECK-INST-ALIAS: csrr t1, djcfg
# CHECK-INST: csrrs t2, djcfg, zero
# CHECK-ENC: encoding: [0xf3,0x23,0x80,0x8c]
# CHECK-INST-ALIAS: csrr t2, djcfg
csrrs t1, djcfg, zero
csrrs t2, 0x8C8, zero

######################################
# DASICS Call/Return CSRs
######################################

# dmaincall
# CHECK-INST: csrrs t1, dmaincall, zero
# CHECK-ENC: encoding: [0x73,0x23,0x00,0x8b]
# CHECK-INST-ALIAS: csrr t1, dmaincall
# CHECK-INST: csrrs t2, dmaincall, zero
# CHECK-ENC: encoding: [0xf3,0x23,0x00,0x8b]
# CHECK-INST-ALIAS: csrr t2, dmaincall
csrrs t1, dmaincall, zero
csrrs t2, 0x8B0, zero

# dretpc
# CHECK-INST: csrrs t1, dretpc, zero
# CHECK-ENC: encoding: [0x73,0x23,0x10,0x8b]
# CHECK-INST-ALIAS: csrr t1, dretpc
# CHECK-INST: csrrs t2, dretpc, zero
# CHECK-ENC: encoding: [0xf3,0x23,0x10,0x8b]
# CHECK-INST-ALIAS: csrr t2, dretpc
csrrs t1, dretpc, zero
csrrs t2, 0x8B1, zero

# dretpcactz
# CHECK-INST: csrrs t1, dretpcactz, zero
# CHECK-ENC: encoding: [0x73,0x23,0x20,0x8b]
# CHECK-INST-ALIAS: csrr t1, dretpcactz
# CHECK-INST: csrrs t2, dretpcactz, zero
# CHECK-ENC: encoding: [0xf3,0x23,0x20,0x8b]
# CHECK-INST-ALIAS: csrr t2, dretpcactz
csrrs t1, dretpcactz, zero
csrrs t2, 0x8B2, zero

# dfreason
# CHECK-INST: csrrs t1, dfreason, zero
# CHECK-ENC: encoding: [0x73,0x23,0x30,0x8b]
# CHECK-INST-ALIAS: csrr t1, dfreason
# CHECK-INST: csrrs t2, dfreason, zero
# CHECK-ENC: encoding: [0xf3,0x23,0x30,0x8b]
# CHECK-INST-ALIAS: csrr t2, dfreason
csrrs t1, dfreason, zero
csrrs t2, 0x8B3, zero
