// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vgpio.h for the primary calling header

#include "Vgpio__pch.h"
#include "Vgpio__Syms.h"
#include "Vgpio___024unit.h"

void Vgpio___024unit___ctor_var_reset(Vgpio___024unit* vlSelf);

Vgpio___024unit::Vgpio___024unit(Vgpio__Syms* symsp, const char* v__name)
    : VerilatedModule{v__name}
    , vlSymsp{symsp}
 {
    // Reset structure values
    Vgpio___024unit___ctor_var_reset(this);
}

void Vgpio___024unit::__Vconfigure(bool first) {
    (void)first;  // Prevent unused variable warning
}

Vgpio___024unit::~Vgpio___024unit() {
}
