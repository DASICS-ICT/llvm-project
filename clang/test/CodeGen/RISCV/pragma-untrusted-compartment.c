// RUN: %clang_cc1 -triple riscv64 -emit-llvm %s -o - | FileCheck %s

// Basic: pragma-marked function should carry metadata.
#pragma untrusted_compartment
void test_func(void) { }
// CHECK: define {{.*}} @test_func{{.*}} !dasics.compartment ![[COMP:[0-9]+]]

// Unmarked function should NOT carry metadata.
void normal_func(void) { }
// CHECK: define {{.*}} @normal_func
// CHECK-NOT: !dasics.compartment

// Multiple pragmas each apply independently.
#pragma untrusted_compartment
void func_a(int x) { }
// CHECK: define {{.*}} @func_a{{.*}} !dasics.compartment ![[COMP2:[0-9]+]]

#pragma untrusted_compartment
void func_b(void) { }
// CHECK: define {{.*}} @func_b{{.*}} !dasics.compartment ![[COMP3:[0-9]+]]

// Redeclaration: pragma on both declaration and definition.
#pragma untrusted_compartment
void redecl_func(void);

#pragma untrusted_compartment
void redecl_func(void) { }
// CHECK: define {{.*}} @redecl_func{{.*}} !dasics.compartment ![[COMP4:[0-9]+]]

// InheritableAttr propagation: pragma only on declaration, not on definition.
#pragma untrusted_compartment
void inherit_func(void);

void inherit_func(void) { }
// CHECK: define {{.*}} @inherit_func{{.*}} !dasics.compartment ![[COMP5:[0-9]+]]

// The metadata node is an empty MDTuple.
// CHECK: ![[COMP]] = !{}
