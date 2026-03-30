//===-- RISCVInstrInfoDASICS.td - DASICS instructions ------*- tablegen -*-===//
//
// Part of the LLVM Project, under the Apache License v2.0 with LLVM Exceptions.
// See https://llvm.org/LICENSE.txt for license information.
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
//
//===----------------------------------------------------------------------===//
//
// This file describes the DASICS instructions (dasicscall.j, dasicscall.jr)
// and associated pseudo-instructions (PseudoDASICSCALL, etc.).
//
//===----------------------------------------------------------------------===//

// dasicscall.j: I-type, funct3=000, opcode=CUSTOM_0 (0b0001011)
// rs1 is implicitly 0 (not used in the call).
// Syntax: dasicscall.j rd, imm12
let hasSideEffects = 1, mayLoad = 0, mayStore = 0 in
def DASICSCALL_J : RVInstI<0b000, OPC_CUSTOM_0,
    (outs GPR:$rd), (ins simm12:$imm12),
    "dasicscall.j", "$rd, $imm12"> {
  let rs1 = 0;
}

// dasicscall.jr: I-type, funct3=001, opcode=CUSTOM_0 (0b0001011)
// Syntax: dasicscall.jr rd, rs1, imm12
let hasSideEffects = 1, mayLoad = 0, mayStore = 0 in
def DASICSCALL_JR : RVInstI<0b001, OPC_CUSTOM_0,
    (outs GPR:$rd), (ins GPR:$rs1, simm12:$imm12),
    "dasicscall.jr", "$rd, $rs1, $imm12">;

// PseudoDASICSCALL: expands to AUIPC + DASICSCALL_JR (parallel to PseudoCALL)
// The linker must NOT relax this pair since it does not recognize dasicscall.jr.
let isCall = 1, Defs = [X1], isCodeGenOnly = 0, Size = 8,
    hasSideEffects = 0, mayLoad = 0, mayStore = 0 in
def PseudoDASICSCALL : Pseudo<(outs), (ins call_symbol:$func), [],
                              "dasicscall", "$func">,
                       Sched<[WriteIALU, WriteJalr, ReadJalr]>;

// PseudoDASICSCALLIndirect: indirect call via register, parallel to
// PseudoCALLIndirect. Expands to DASICSCALL_JR ra, rs1, 0.
let isCall = 1, Defs = [X1],
    hasSideEffects = 0, mayLoad = 0, mayStore = 0 in
def PseudoDASICSCALLIndirect : Pseudo<(outs), (ins GPRJALR:$rs1), []>,
                               PseudoInstExpansion<(DASICSCALL_JR X1, GPR:$rs1, 0)>;

//===----------------------------------------------------------------------===//
// DASICSCALL SelectionDAG node and patterns
//===----------------------------------------------------------------------===//

def riscv_dasicscall : SDNode<"RISCVISD::DASICSCALL", SDT_RISCVCall,
                              [SDNPHasChain, SDNPOptInGlue, SDNPOutGlue,
                               SDNPVariadic]>;

def : Pat<(riscv_dasicscall tglobaladdr:$func),
          (PseudoDASICSCALL tglobaladdr:$func)>;
def : Pat<(riscv_dasicscall texternalsym:$func),
          (PseudoDASICSCALL texternalsym:$func)>;

def : Pat<(riscv_dasicscall GPRJALR:$rs1),
          (PseudoDASICSCALLIndirect GPRJALR:$rs1)>;
