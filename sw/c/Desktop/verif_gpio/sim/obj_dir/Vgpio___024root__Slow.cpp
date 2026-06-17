// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vgpio.h for the primary calling header

#include "Vgpio__pch.h"
#include "Vgpio__Syms.h"
#include "Vgpio___024root.h"

void Vgpio___024root___ctor_var_reset(Vgpio___024root* vlSelf);

Vgpio___024root::Vgpio___024root(Vgpio__Syms* symsp, const char* v__name)
    : VerilatedModule{v__name}
    , vlSymsp{symsp}
 {
    // Reset structure values
    Vgpio___024root___ctor_var_reset(this);
}

void Vgpio___024root::__Vconfigure(bool first) {
    (void)first;  // Prevent unused variable warning
}

Vgpio___024root::~Vgpio___024root() {
}
