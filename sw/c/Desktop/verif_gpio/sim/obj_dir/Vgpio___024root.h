// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Vgpio.h for the primary calling header

#ifndef VERILATED_VGPIO___024ROOT_H_
#define VERILATED_VGPIO___024ROOT_H_  // guard

#include "verilated.h"


class Vgpio__Syms;

class alignas(VL_CACHE_LINE_BYTES) Vgpio___024root final : public VerilatedModule {
  public:

    // DESIGN SPECIFIC STATE
    VL_IN8(clk_i,0,0);
    VL_IN8(rst_ni,0,0);
    VL_IN8(device_req_i,0,0);
    VL_IN8(device_we_i,0,0);
    VL_IN8(device_be_i,3,0);
    VL_OUT8(device_rvalid_o,0,0);
    VL_IN8(gp_i,7,0);
    IData/*23:0*/ gpio__DOT__gp_i_q;
    CData/*0:0*/ gpio__DOT__gp_i_rd_en_q;
    CData/*0:0*/ gpio__DOT__gp_i_dbnc_rd_en_q;
    CData/*0:0*/ gpio__DOT____VdfgRegularize_h96760f73_0_0;
    CData/*0:0*/ gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__btn_d;
    CData/*0:0*/ gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__btn_q;
    CData/*0:0*/ gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__btn_d;
    CData/*0:0*/ gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__btn_q;
    CData/*0:0*/ gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__btn_d;
    CData/*0:0*/ gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__btn_q;
    CData/*0:0*/ gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__btn_d;
    CData/*0:0*/ gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__btn_q;
    CData/*0:0*/ gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__btn_d;
    CData/*0:0*/ gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__btn_q;
    CData/*0:0*/ gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__btn_d;
    CData/*0:0*/ gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__btn_q;
    CData/*0:0*/ gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__btn_d;
    CData/*0:0*/ gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__btn_q;
    CData/*0:0*/ gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__btn_d;
    CData/*0:0*/ gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__btn_q;
    CData/*0:0*/ __VstlFirstIteration;
    CData/*0:0*/ __VicoFirstIteration;
    CData/*0:0*/ __Vtrigprevexpr___TOP__clk_i__0;
    CData/*0:0*/ __Vtrigprevexpr___TOP__rst_ni__0;
    CData/*0:0*/ __VactContinue;
    VL_OUT16(gp_o,15,0);
    SData/*15:0*/ gpio__DOT__gp_o_d;
    SData/*8:0*/ gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__cnt_d;
    SData/*8:0*/ gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__cnt_q;
    SData/*8:0*/ gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__cnt_d;
    SData/*8:0*/ gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__cnt_q;
    SData/*8:0*/ gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__cnt_d;
    SData/*8:0*/ gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__cnt_q;
    SData/*8:0*/ gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__cnt_d;
    SData/*8:0*/ gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__cnt_q;
    SData/*8:0*/ gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__cnt_d;
    SData/*8:0*/ gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__cnt_q;
    SData/*8:0*/ gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__cnt_d;
    SData/*8:0*/ gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__cnt_q;
    SData/*8:0*/ gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__cnt_d;
    SData/*8:0*/ gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__cnt_q;
    SData/*8:0*/ gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__cnt_d;
    SData/*8:0*/ gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__cnt_q;
    VL_IN(device_addr_i,31,0);
    VL_IN(device_wdata_i,31,0);
    VL_OUT(device_rdata_o,31,0);
    IData/*31:0*/ __VactIterCount;
    VlUnpacked<CData/*0:0*/, 2> __Vm_traceActivity;
    VlTriggerVec<1> __VstlTriggered;
    VlTriggerVec<1> __VicoTriggered;
    VlTriggerVec<1> __VactTriggered;
    VlTriggerVec<1> __VnbaTriggered;

    // INTERNAL VARIABLES
    Vgpio__Syms* const vlSymsp;

    // CONSTRUCTORS
    Vgpio___024root(Vgpio__Syms* symsp, const char* v__name);
    ~Vgpio___024root();
    VL_UNCOPYABLE(Vgpio___024root);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
};


#endif  // guard
