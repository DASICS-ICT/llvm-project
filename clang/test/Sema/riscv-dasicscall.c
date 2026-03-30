// RUN: %clang_cc1 %s -triple riscv64 -verify -fsyntax-only

extern int secure_add(int, int);

void test_valid(void) {
    // All valid uses — no diagnostics expected for these.
    __builtin_dasicscall(secure_add, 1, 2);
    __builtin_dasicscall((void *)secure_add);

    int (*fn)(int, int) = &secure_add;
    __builtin_dasicscall(fn, 3, 4);

    void *p = (void *)secure_add;
    __builtin_dasicscall(p);
}

void test_invalid(void) {
    __builtin_dasicscall(42);       // expected-error {{called object type 'int' is not a function or function pointer}}
    __builtin_dasicscall();         // expected-error {{too few arguments to function call, expected 1, have 0}}
}
