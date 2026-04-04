// RUN: %clang_cc1 -triple riscv64 -fsyntax-only -verify %s

// Correct usage: no diagnostic.
#pragma untrusted_compartment
void good_func(void) { }

// Error: pragma followed by a global variable, not a function.
#pragma untrusted_compartment // expected-error{{'#pragma untrusted_compartment' can only be applied to a function declaration}}
int global_var = 42;

// Error: extra tokens after pragma.
#pragma untrusted_compartment foobar // expected-error{{extra tokens at end of '#pragma untrusted_compartment'}}
void another_func(void) { }

// Correct usage: declaration (non-definition) should also be accepted.
#pragma untrusted_compartment
void declared_func(void);

// Correct usage: pragma on both declaration and definition.
#pragma untrusted_compartment
void redecl_func(void);
#pragma untrusted_compartment
void redecl_func(void) { }
