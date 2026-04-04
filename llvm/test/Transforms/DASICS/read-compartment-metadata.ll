; RUN: opt -passes=verify,instcombine -S < %s | FileCheck %s
;
; Verify that !dasics.compartment metadata:
;   1. Is syntactically valid (passes the verifier).
;   2. Survives standard optimization passes (instcombine).
;   3. Does not leak onto unmarked functions.
;
; Phase 1 (LTO pass) will consume this metadata via:
;   if (F.getMetadata("dasics.compartment")) { /* entry point */ }

define void @compartment_entry() !dasics.compartment !0 {
entry:
  %x = add i32 1, 2
  ret void
}

define void @trusted_func() {
entry:
  ret void
}

; CHECK: define void @compartment_entry() !dasics.compartment ![[MD:[0-9]+]]
; CHECK: define void @trusted_func()
; CHECK-NOT: !dasics.compartment
; CHECK: ![[MD]] = !{}

!0 = !{}
