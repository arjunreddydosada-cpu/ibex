// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Tracing implementation internals
#include "verilated_vcd_c.h"
#include "Vgpio__Syms.h"


void Vgpio___024root__trace_chg_0_sub_0(Vgpio___024root* vlSelf, VerilatedVcd::Buffer* bufp);

void Vgpio___024root__trace_chg_0(void* voidSelf, VerilatedVcd::Buffer* bufp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root__trace_chg_0\n"); );
    // Init
    Vgpio___024root* const __restrict vlSelf VL_ATTR_UNUSED = static_cast<Vgpio___024root*>(voidSelf);
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    if (VL_UNLIKELY(!vlSymsp->__Vm_activity)) return;
    // Body
    Vgpio___024root__trace_chg_0_sub_0((&vlSymsp->TOP), bufp);
}

void Vgpio___024root__trace_chg_0_sub_0(Vgpio___024root* vlSelf, VerilatedVcd::Buffer* bufp) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root__trace_chg_0_sub_0\n"); );
    // Init
    uint32_t* const oldp VL_ATTR_UNUSED = bufp->oldp(vlSymsp->__Vm_baseCode + 1);
    // Body
    if (VL_UNLIKELY(vlSelf->__Vm_traceActivity[1U])) {
        bufp->chgIData(oldp+0,(vlSelf->gpio__DOT__gp_i_q),24);
        bufp->chgCData(oldp+1,((((IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__btn_q) 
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
                                                          | (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__btn_q))))))))),8);
        bufp->chgBit(oldp+2,(vlSelf->gpio__DOT__gp_i_rd_en_q));
        bufp->chgBit(oldp+3,(vlSelf->gpio__DOT__gp_i_dbnc_rd_en_q));
        bufp->chgBit(oldp+4,((1U & (vlSelf->gpio__DOT__gp_i_q 
                                    >> 0x10U))));
        bufp->chgBit(oldp+5,(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__btn_q));
        bufp->chgSData(oldp+6,(((((1U & (vlSelf->gpio__DOT__gp_i_q 
                                         >> 0x10U)) 
                                  == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__btn_q)) 
                                 | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__cnt_q)))
                                 ? 0U : (0x1ffU & ((IData)(1U) 
                                                   + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__cnt_q))))),9);
        bufp->chgSData(oldp+7,(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__cnt_q),9);
        bufp->chgBit(oldp+8,((1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__cnt_q))
                                     ? (vlSelf->gpio__DOT__gp_i_q 
                                        >> 0x10U) : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__btn_q)))));
        bufp->chgBit(oldp+9,((1U & (vlSelf->gpio__DOT__gp_i_q 
                                    >> 0x11U))));
        bufp->chgBit(oldp+10,(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__btn_q));
        bufp->chgSData(oldp+11,(((((1U & (vlSelf->gpio__DOT__gp_i_q 
                                          >> 0x11U)) 
                                   == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__btn_q)) 
                                  | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__cnt_q)))
                                  ? 0U : (0x1ffU & 
                                          ((IData)(1U) 
                                           + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__cnt_q))))),9);
        bufp->chgSData(oldp+12,(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__cnt_q),9);
        bufp->chgBit(oldp+13,((1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__cnt_q))
                                      ? (vlSelf->gpio__DOT__gp_i_q 
                                         >> 0x11U) : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__btn_q)))));
        bufp->chgBit(oldp+14,((1U & (vlSelf->gpio__DOT__gp_i_q 
                                     >> 0x12U))));
        bufp->chgBit(oldp+15,(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__btn_q));
        bufp->chgSData(oldp+16,(((((1U & (vlSelf->gpio__DOT__gp_i_q 
                                          >> 0x12U)) 
                                   == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__btn_q)) 
                                  | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__cnt_q)))
                                  ? 0U : (0x1ffU & 
                                          ((IData)(1U) 
                                           + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__cnt_q))))),9);
        bufp->chgSData(oldp+17,(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__cnt_q),9);
        bufp->chgBit(oldp+18,((1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__cnt_q))
                                      ? (vlSelf->gpio__DOT__gp_i_q 
                                         >> 0x12U) : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__btn_q)))));
        bufp->chgBit(oldp+19,((1U & (vlSelf->gpio__DOT__gp_i_q 
                                     >> 0x13U))));
        bufp->chgBit(oldp+20,(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__btn_q));
        bufp->chgSData(oldp+21,(((((1U & (vlSelf->gpio__DOT__gp_i_q 
                                          >> 0x13U)) 
                                   == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__btn_q)) 
                                  | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__cnt_q)))
                                  ? 0U : (0x1ffU & 
                                          ((IData)(1U) 
                                           + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__cnt_q))))),9);
        bufp->chgSData(oldp+22,(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__cnt_q),9);
        bufp->chgBit(oldp+23,((1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__cnt_q))
                                      ? (vlSelf->gpio__DOT__gp_i_q 
                                         >> 0x13U) : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__btn_q)))));
        bufp->chgBit(oldp+24,((1U & (vlSelf->gpio__DOT__gp_i_q 
                                     >> 0x14U))));
        bufp->chgBit(oldp+25,(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__btn_q));
        bufp->chgSData(oldp+26,(((((1U & (vlSelf->gpio__DOT__gp_i_q 
                                          >> 0x14U)) 
                                   == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__btn_q)) 
                                  | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__cnt_q)))
                                  ? 0U : (0x1ffU & 
                                          ((IData)(1U) 
                                           + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__cnt_q))))),9);
        bufp->chgSData(oldp+27,(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__cnt_q),9);
        bufp->chgBit(oldp+28,((1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__cnt_q))
                                      ? (vlSelf->gpio__DOT__gp_i_q 
                                         >> 0x14U) : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__btn_q)))));
        bufp->chgBit(oldp+29,((1U & (vlSelf->gpio__DOT__gp_i_q 
                                     >> 0x15U))));
        bufp->chgBit(oldp+30,(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__btn_q));
        bufp->chgSData(oldp+31,(((((1U & (vlSelf->gpio__DOT__gp_i_q 
                                          >> 0x15U)) 
                                   == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__btn_q)) 
                                  | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__cnt_q)))
                                  ? 0U : (0x1ffU & 
                                          ((IData)(1U) 
                                           + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__cnt_q))))),9);
        bufp->chgSData(oldp+32,(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__cnt_q),9);
        bufp->chgBit(oldp+33,((1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__cnt_q))
                                      ? (vlSelf->gpio__DOT__gp_i_q 
                                         >> 0x15U) : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__btn_q)))));
        bufp->chgBit(oldp+34,((1U & (vlSelf->gpio__DOT__gp_i_q 
                                     >> 0x16U))));
        bufp->chgBit(oldp+35,(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__btn_q));
        bufp->chgSData(oldp+36,(((((1U & (vlSelf->gpio__DOT__gp_i_q 
                                          >> 0x16U)) 
                                   == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__btn_q)) 
                                  | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__cnt_q)))
                                  ? 0U : (0x1ffU & 
                                          ((IData)(1U) 
                                           + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__cnt_q))))),9);
        bufp->chgSData(oldp+37,(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__cnt_q),9);
        bufp->chgBit(oldp+38,((1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__cnt_q))
                                      ? (vlSelf->gpio__DOT__gp_i_q 
                                         >> 0x16U) : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__btn_q)))));
        bufp->chgBit(oldp+39,((1U & (vlSelf->gpio__DOT__gp_i_q 
                                     >> 0x17U))));
        bufp->chgBit(oldp+40,(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__btn_q));
        bufp->chgSData(oldp+41,(((((1U & (vlSelf->gpio__DOT__gp_i_q 
                                          >> 0x17U)) 
                                   == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__btn_q)) 
                                  | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__cnt_q)))
                                  ? 0U : (0x1ffU & 
                                          ((IData)(1U) 
                                           + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__cnt_q))))),9);
        bufp->chgSData(oldp+42,(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__cnt_q),9);
        bufp->chgBit(oldp+43,((1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__cnt_q))
                                      ? (vlSelf->gpio__DOT__gp_i_q 
                                         >> 0x17U) : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__btn_q)))));
    }
    bufp->chgBit(oldp+44,(vlSelf->clk_i));
    bufp->chgBit(oldp+45,(vlSelf->rst_ni));
    bufp->chgBit(oldp+46,(vlSelf->device_req_i));
    bufp->chgIData(oldp+47,(vlSelf->device_addr_i),32);
    bufp->chgBit(oldp+48,(vlSelf->device_we_i));
    bufp->chgCData(oldp+49,(vlSelf->device_be_i),4);
    bufp->chgIData(oldp+50,(vlSelf->device_wdata_i),32);
    bufp->chgBit(oldp+51,(vlSelf->device_rvalid_o));
    bufp->chgIData(oldp+52,(vlSelf->device_rdata_o),32);
    bufp->chgCData(oldp+53,(vlSelf->gp_i),8);
    bufp->chgSData(oldp+54,(vlSelf->gp_o),16);
    bufp->chgSData(oldp+55,((0xfffU & vlSelf->device_addr_i)),12);
    bufp->chgSData(oldp+56,(((0xff00U & (((2U & (IData)(vlSelf->device_be_i))
                                           ? (vlSelf->device_wdata_i 
                                              >> 8U)
                                           : ((IData)(vlSelf->gp_o) 
                                              >> 8U)) 
                                         << 8U)) | 
                             (0xffU & ((1U & (IData)(vlSelf->device_be_i))
                                        ? vlSelf->device_wdata_i
                                        : (IData)(vlSelf->gp_o))))),16);
    bufp->chgBit(oldp+57,(((IData)(vlSelf->device_req_i) 
                           & ((IData)(vlSelf->device_we_i) 
                              & (0U == (0xfffU & vlSelf->device_addr_i))))));
    bufp->chgBit(oldp+58,(((IData)(vlSelf->gpio__DOT____VdfgRegularize_h96760f73_0_0) 
                           & (4U == (0xfffU & vlSelf->device_addr_i)))));
    bufp->chgBit(oldp+59,(((IData)(vlSelf->gpio__DOT____VdfgRegularize_h96760f73_0_0) 
                           & (8U == (0xfffU & vlSelf->device_addr_i)))));
    bufp->chgCData(oldp+60,((0xcU & (IData)(vlSelf->device_be_i))),4);
    bufp->chgIData(oldp+61,((vlSelf->device_addr_i 
                             >> 0xcU)),20);
    bufp->chgSData(oldp+62,((vlSelf->device_wdata_i 
                             >> 0x10U)),16);
}

void Vgpio___024root__trace_cleanup(void* voidSelf, VerilatedVcd* /*unused*/) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root__trace_cleanup\n"); );
    // Init
    Vgpio___024root* const __restrict vlSelf VL_ATTR_UNUSED = static_cast<Vgpio___024root*>(voidSelf);
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    // Body
    vlSymsp->__Vm_activity = false;
    vlSymsp->TOP.__Vm_traceActivity[0U] = 0U;
    vlSymsp->TOP.__Vm_traceActivity[1U] = 0U;
}
