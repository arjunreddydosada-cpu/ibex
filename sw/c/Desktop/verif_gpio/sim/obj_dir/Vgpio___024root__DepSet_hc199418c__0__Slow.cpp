// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vgpio.h for the primary calling header

#include "Vgpio__pch.h"
#include "Vgpio___024root.h"

VL_ATTR_COLD void Vgpio___024root___eval_static(Vgpio___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root___eval_static\n"); );
}

VL_ATTR_COLD void Vgpio___024root___eval_initial(Vgpio___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root___eval_initial\n"); );
    // Body
    vlSelf->__Vtrigprevexpr___TOP__clk_i__0 = vlSelf->clk_i;
    vlSelf->__Vtrigprevexpr___TOP__rst_ni__0 = vlSelf->rst_ni;
}

VL_ATTR_COLD void Vgpio___024root___eval_final(Vgpio___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root___eval_final\n"); );
}

#ifdef VL_DEBUG
VL_ATTR_COLD void Vgpio___024root___dump_triggers__stl(Vgpio___024root* vlSelf);
#endif  // VL_DEBUG
VL_ATTR_COLD bool Vgpio___024root___eval_phase__stl(Vgpio___024root* vlSelf);

VL_ATTR_COLD void Vgpio___024root___eval_settle(Vgpio___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root___eval_settle\n"); );
    // Init
    IData/*31:0*/ __VstlIterCount;
    CData/*0:0*/ __VstlContinue;
    // Body
    __VstlIterCount = 0U;
    vlSelf->__VstlFirstIteration = 1U;
    __VstlContinue = 1U;
    while (__VstlContinue) {
        if (VL_UNLIKELY((0x64U < __VstlIterCount))) {
#ifdef VL_DEBUG
            Vgpio___024root___dump_triggers__stl(vlSelf);
#endif
            VL_FATAL_MT("../rtl/gpio.sv", 38, "", "Settle region did not converge.");
        }
        __VstlIterCount = ((IData)(1U) + __VstlIterCount);
        __VstlContinue = 0U;
        if (Vgpio___024root___eval_phase__stl(vlSelf)) {
            __VstlContinue = 1U;
        }
        vlSelf->__VstlFirstIteration = 0U;
    }
}

#ifdef VL_DEBUG
VL_ATTR_COLD void Vgpio___024root___dump_triggers__stl(Vgpio___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root___dump_triggers__stl\n"); );
    // Body
    if ((1U & (~ vlSelf->__VstlTriggered.any()))) {
        VL_DBG_MSGF("         No triggers active\n");
    }
    if ((1ULL & vlSelf->__VstlTriggered.word(0U))) {
        VL_DBG_MSGF("         'stl' region trigger index 0 is active: Internal 'stl' trigger - first iteration\n");
    }
}
#endif  // VL_DEBUG

VL_ATTR_COLD void Vgpio___024root___stl_sequent__TOP__0(Vgpio___024root* vlSelf);

VL_ATTR_COLD void Vgpio___024root___eval_stl(Vgpio___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root___eval_stl\n"); );
    // Body
    if ((1ULL & vlSelf->__VstlTriggered.word(0U))) {
        Vgpio___024root___stl_sequent__TOP__0(vlSelf);
    }
}

VL_ATTR_COLD void Vgpio___024root___stl_sequent__TOP__0(Vgpio___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root___stl_sequent__TOP__0\n"); );
    // Body
    vlSelf->gpio__DOT____VdfgRegularize_h96760f73_0_0 
        = ((~ (IData)(vlSelf->device_we_i)) & (IData)(vlSelf->device_req_i));
    vlSelf->gpio__DOT__gp_o_d = ((0xff00U & (((2U & (IData)(vlSelf->device_be_i))
                                               ? (vlSelf->device_wdata_i 
                                                  >> 8U)
                                               : ((IData)(vlSelf->gp_o) 
                                                  >> 8U)) 
                                             << 8U)) 
                                 | (0xffU & ((1U & (IData)(vlSelf->device_be_i))
                                              ? vlSelf->device_wdata_i
                                              : (IData)(vlSelf->gp_o))));
    vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__cnt_d 
        = ((((1U & (vlSelf->gpio__DOT__gp_i_q >> 0x10U)) 
             == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__btn_q)) 
            | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__cnt_q)))
            ? 0U : (0x1ffU & ((IData)(1U) + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__cnt_q))));
    vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__btn_d 
        = (1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__cnt_q))
                  ? (vlSelf->gpio__DOT__gp_i_q >> 0x10U)
                  : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__btn_q)));
    vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__cnt_d 
        = ((((1U & (vlSelf->gpio__DOT__gp_i_q >> 0x11U)) 
             == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__btn_q)) 
            | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__cnt_q)))
            ? 0U : (0x1ffU & ((IData)(1U) + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__cnt_q))));
    vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__btn_d 
        = (1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__cnt_q))
                  ? (vlSelf->gpio__DOT__gp_i_q >> 0x11U)
                  : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__btn_q)));
    vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__cnt_d 
        = ((((1U & (vlSelf->gpio__DOT__gp_i_q >> 0x12U)) 
             == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__btn_q)) 
            | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__cnt_q)))
            ? 0U : (0x1ffU & ((IData)(1U) + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__cnt_q))));
    vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__btn_d 
        = (1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__cnt_q))
                  ? (vlSelf->gpio__DOT__gp_i_q >> 0x12U)
                  : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__btn_q)));
    vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__cnt_d 
        = ((((1U & (vlSelf->gpio__DOT__gp_i_q >> 0x13U)) 
             == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__btn_q)) 
            | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__cnt_q)))
            ? 0U : (0x1ffU & ((IData)(1U) + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__cnt_q))));
    vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__btn_d 
        = (1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__cnt_q))
                  ? (vlSelf->gpio__DOT__gp_i_q >> 0x13U)
                  : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__btn_q)));
    vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__cnt_d 
        = ((((1U & (vlSelf->gpio__DOT__gp_i_q >> 0x14U)) 
             == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__btn_q)) 
            | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__cnt_q)))
            ? 0U : (0x1ffU & ((IData)(1U) + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__cnt_q))));
    vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__btn_d 
        = (1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__cnt_q))
                  ? (vlSelf->gpio__DOT__gp_i_q >> 0x14U)
                  : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__btn_q)));
    vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__cnt_d 
        = ((((1U & (vlSelf->gpio__DOT__gp_i_q >> 0x15U)) 
             == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__btn_q)) 
            | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__cnt_q)))
            ? 0U : (0x1ffU & ((IData)(1U) + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__cnt_q))));
    vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__btn_d 
        = (1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__cnt_q))
                  ? (vlSelf->gpio__DOT__gp_i_q >> 0x15U)
                  : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__btn_q)));
    vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__cnt_d 
        = ((((1U & (vlSelf->gpio__DOT__gp_i_q >> 0x16U)) 
             == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__btn_q)) 
            | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__cnt_q)))
            ? 0U : (0x1ffU & ((IData)(1U) + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__cnt_q))));
    vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__btn_d 
        = (1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__cnt_q))
                  ? (vlSelf->gpio__DOT__gp_i_q >> 0x16U)
                  : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__btn_q)));
    vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__cnt_d 
        = ((((1U & (vlSelf->gpio__DOT__gp_i_q >> 0x17U)) 
             == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__btn_q)) 
            | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__cnt_q)))
            ? 0U : (0x1ffU & ((IData)(1U) + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__cnt_q))));
    vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__btn_d 
        = (1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__cnt_q))
                  ? (vlSelf->gpio__DOT__gp_i_q >> 0x17U)
                  : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__btn_q)));
    if (vlSelf->gpio__DOT__gp_i_dbnc_rd_en_q) {
        vlSelf->device_rdata_o = (((IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__btn_q) 
                                   << 7U) | (((IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__btn_q) 
                                              << 6U) 
                                             | (((IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__btn_q) 
                                                 << 5U) 
                                                | (((IData)(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__btn_q) 
                                                    << 4U) 
                                                   | (((IData)(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__btn_q) 
                                                       << 3U) 
                                                      | (((IData)(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__btn_q) 
                                                          << 2U) 
                                                         | (((IData)(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__btn_q) 
                                                             << 1U) 
                                                            | (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__btn_q))))))));
    } else if (VL_UNLIKELY(vlSelf->gpio__DOT__gp_i_rd_en_q)) {
        vlSelf->device_rdata_o = (0xffU & (vlSelf->gpio__DOT__gp_i_q 
                                           >> 0x10U));
        VL_WRITEF_NX("%10#\n",0,32,vlSelf->device_rdata_o);
    } else {
        vlSelf->device_rdata_o = vlSelf->gp_o;
    }
}

VL_ATTR_COLD void Vgpio___024root___eval_triggers__stl(Vgpio___024root* vlSelf);

VL_ATTR_COLD bool Vgpio___024root___eval_phase__stl(Vgpio___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root___eval_phase__stl\n"); );
    // Init
    CData/*0:0*/ __VstlExecute;
    // Body
    Vgpio___024root___eval_triggers__stl(vlSelf);
    __VstlExecute = vlSelf->__VstlTriggered.any();
    if (__VstlExecute) {
        Vgpio___024root___eval_stl(vlSelf);
    }
    return (__VstlExecute);
}

#ifdef VL_DEBUG
VL_ATTR_COLD void Vgpio___024root___dump_triggers__ico(Vgpio___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root___dump_triggers__ico\n"); );
    // Body
    if ((1U & (~ vlSelf->__VicoTriggered.any()))) {
        VL_DBG_MSGF("         No triggers active\n");
    }
    if ((1ULL & vlSelf->__VicoTriggered.word(0U))) {
        VL_DBG_MSGF("         'ico' region trigger index 0 is active: Internal 'ico' trigger - first iteration\n");
    }
}
#endif  // VL_DEBUG

#ifdef VL_DEBUG
VL_ATTR_COLD void Vgpio___024root___dump_triggers__act(Vgpio___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root___dump_triggers__act\n"); );
    // Body
    if ((1U & (~ vlSelf->__VactTriggered.any()))) {
        VL_DBG_MSGF("         No triggers active\n");
    }
    if ((1ULL & vlSelf->__VactTriggered.word(0U))) {
        VL_DBG_MSGF("         'act' region trigger index 0 is active: @(posedge clk_i or negedge rst_ni)\n");
    }
}
#endif  // VL_DEBUG

#ifdef VL_DEBUG
VL_ATTR_COLD void Vgpio___024root___dump_triggers__nba(Vgpio___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root___dump_triggers__nba\n"); );
    // Body
    if ((1U & (~ vlSelf->__VnbaTriggered.any()))) {
        VL_DBG_MSGF("         No triggers active\n");
    }
    if ((1ULL & vlSelf->__VnbaTriggered.word(0U))) {
        VL_DBG_MSGF("         'nba' region trigger index 0 is active: @(posedge clk_i or negedge rst_ni)\n");
    }
}
#endif  // VL_DEBUG

VL_ATTR_COLD void Vgpio___024root___ctor_var_reset(Vgpio___024root* vlSelf) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root___ctor_var_reset\n"); );
    // Body
    vlSelf->clk_i = VL_RAND_RESET_I(1);
    vlSelf->rst_ni = VL_RAND_RESET_I(1);
    vlSelf->device_req_i = VL_RAND_RESET_I(1);
    vlSelf->device_addr_i = VL_RAND_RESET_I(32);
    vlSelf->device_we_i = VL_RAND_RESET_I(1);
    vlSelf->device_be_i = VL_RAND_RESET_I(4);
    vlSelf->device_wdata_i = VL_RAND_RESET_I(32);
    vlSelf->device_rvalid_o = VL_RAND_RESET_I(1);
    vlSelf->device_rdata_o = VL_RAND_RESET_I(32);
    vlSelf->gp_i = VL_RAND_RESET_I(8);
    vlSelf->gp_o = VL_RAND_RESET_I(16);
    vlSelf->gpio__DOT__gp_i_q = VL_RAND_RESET_I(24);
    vlSelf->gpio__DOT__gp_o_d = VL_RAND_RESET_I(16);
    vlSelf->gpio__DOT__gp_i_rd_en_q = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gp_i_dbnc_rd_en_q = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT____VdfgRegularize_h96760f73_0_0 = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__cnt_d = VL_RAND_RESET_I(9);
    vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__cnt_q = VL_RAND_RESET_I(9);
    vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__btn_d = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__btn_q = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__cnt_d = VL_RAND_RESET_I(9);
    vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__cnt_q = VL_RAND_RESET_I(9);
    vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__btn_d = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__btn_q = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__cnt_d = VL_RAND_RESET_I(9);
    vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__cnt_q = VL_RAND_RESET_I(9);
    vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__btn_d = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__btn_q = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__cnt_d = VL_RAND_RESET_I(9);
    vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__cnt_q = VL_RAND_RESET_I(9);
    vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__btn_d = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__btn_q = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__cnt_d = VL_RAND_RESET_I(9);
    vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__cnt_q = VL_RAND_RESET_I(9);
    vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__btn_d = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__btn_q = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__cnt_d = VL_RAND_RESET_I(9);
    vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__cnt_q = VL_RAND_RESET_I(9);
    vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__btn_d = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__btn_q = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__cnt_d = VL_RAND_RESET_I(9);
    vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__cnt_q = VL_RAND_RESET_I(9);
    vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__btn_d = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__btn_q = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__cnt_d = VL_RAND_RESET_I(9);
    vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__cnt_q = VL_RAND_RESET_I(9);
    vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__btn_d = VL_RAND_RESET_I(1);
    vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__btn_q = VL_RAND_RESET_I(1);
    vlSelf->__Vtrigprevexpr___TOP__clk_i__0 = VL_RAND_RESET_I(1);
    vlSelf->__Vtrigprevexpr___TOP__rst_ni__0 = VL_RAND_RESET_I(1);
    for (int __Vi0 = 0; __Vi0 < 2; ++__Vi0) {
        vlSelf->__Vm_traceActivity[__Vi0] = 0;
    }
}
