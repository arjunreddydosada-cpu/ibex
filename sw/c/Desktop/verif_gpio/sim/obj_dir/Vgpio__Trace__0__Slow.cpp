// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Tracing implementation internals
#include "verilated_vcd_c.h"
#include "Vgpio__Syms.h"


VL_ATTR_COLD void Vgpio___024root__trace_init_sub__TOP__0(Vgpio___024root* vlSelf, VerilatedVcd* tracep) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root__trace_init_sub__TOP__0\n"); );
    // Init
    const int c = vlSymsp->__Vm_baseCode;
    // Body
    tracep->declBit(c+45,0,"clk_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+46,0,"rst_ni",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+47,0,"device_req_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBus(c+48,0,"device_addr_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1, 31,0);
    tracep->declBit(c+49,0,"device_we_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBus(c+50,0,"device_be_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1, 3,0);
    tracep->declBus(c+51,0,"device_wdata_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1, 31,0);
    tracep->declBit(c+52,0,"device_rvalid_o",-1, VerilatedTraceSigDirection::OUTPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBus(c+53,0,"device_rdata_o",-1, VerilatedTraceSigDirection::OUTPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1, 31,0);
    tracep->declBus(c+54,0,"gp_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1, 7,0);
    tracep->declBus(c+55,0,"gp_o",-1, VerilatedTraceSigDirection::OUTPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1, 15,0);
    tracep->pushPrefix("gpio", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->declBus(c+64,0,"GpiWidth",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->declBus(c+65,0,"GpoWidth",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->declBus(c+66,0,"AddrWidth",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->declBus(c+66,0,"DataWidth",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->declBus(c+67,0,"RegAddr",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->declBit(c+45,0,"clk_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+46,0,"rst_ni",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+47,0,"device_req_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBus(c+48,0,"device_addr_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1, 31,0);
    tracep->declBit(c+49,0,"device_we_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBus(c+50,0,"device_be_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1, 3,0);
    tracep->declBus(c+51,0,"device_wdata_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1, 31,0);
    tracep->declBit(c+52,0,"device_rvalid_o",-1, VerilatedTraceSigDirection::OUTPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBus(c+53,0,"device_rdata_o",-1, VerilatedTraceSigDirection::OUTPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1, 31,0);
    tracep->declBus(c+54,0,"gp_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1, 7,0);
    tracep->declBus(c+55,0,"gp_o",-1, VerilatedTraceSigDirection::OUTPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1, 15,0);
    tracep->declBus(c+68,0,"GPIO_OUT_REG",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->declBus(c+69,0,"GPIO_IN_REG",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->declBus(c+64,0,"GPIO_IN_DBNC_REG",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->declBus(c+56,0,"reg_addr",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 11,0);
    tracep->declBus(c+1,0,"gp_i_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 23,0);
    tracep->declBus(c+2,0,"gp_i_dbnc",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 7,0);
    tracep->declBus(c+57,0,"gp_o_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 15,0);
    tracep->declBit(c+58,0,"gp_o_wr_en",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+59,0,"gp_i_rd_en_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+3,0,"gp_i_rd_en_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+60,0,"gp_i_dbnc_rd_en_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+4,0,"gp_i_dbnc_rd_en_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBus(c+61,0,"unused_device_be",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 3,0);
    tracep->declBus(c+62,0,"unused_device_addr",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 19,0);
    tracep->declBus(c+63,0,"unused_device_wdata",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 15,0);
    tracep->pushPrefix("gen_debounce[0]", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->pushPrefix("dbnc", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->declBus(c+70,0,"ClkCount",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->declBit(c+45,0,"clk_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+46,0,"rst_ni",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+5,0,"btn_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+6,0,"btn_o",-1, VerilatedTraceSigDirection::OUTPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBus(c+7,0,"cnt_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 8,0);
    tracep->declBus(c+8,0,"cnt_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 8,0);
    tracep->declBit(c+9,0,"btn_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+6,0,"btn_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->popPrefix();
    tracep->popPrefix();
    tracep->pushPrefix("gen_debounce[1]", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->pushPrefix("dbnc", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->declBus(c+70,0,"ClkCount",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->declBit(c+45,0,"clk_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+46,0,"rst_ni",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+10,0,"btn_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+11,0,"btn_o",-1, VerilatedTraceSigDirection::OUTPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBus(c+12,0,"cnt_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 8,0);
    tracep->declBus(c+13,0,"cnt_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 8,0);
    tracep->declBit(c+14,0,"btn_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+11,0,"btn_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->popPrefix();
    tracep->popPrefix();
    tracep->pushPrefix("gen_debounce[2]", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->pushPrefix("dbnc", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->declBus(c+70,0,"ClkCount",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->declBit(c+45,0,"clk_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+46,0,"rst_ni",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+15,0,"btn_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+16,0,"btn_o",-1, VerilatedTraceSigDirection::OUTPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBus(c+17,0,"cnt_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 8,0);
    tracep->declBus(c+18,0,"cnt_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 8,0);
    tracep->declBit(c+19,0,"btn_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+16,0,"btn_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->popPrefix();
    tracep->popPrefix();
    tracep->pushPrefix("gen_debounce[3]", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->pushPrefix("dbnc", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->declBus(c+70,0,"ClkCount",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->declBit(c+45,0,"clk_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+46,0,"rst_ni",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+20,0,"btn_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+21,0,"btn_o",-1, VerilatedTraceSigDirection::OUTPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBus(c+22,0,"cnt_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 8,0);
    tracep->declBus(c+23,0,"cnt_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 8,0);
    tracep->declBit(c+24,0,"btn_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+21,0,"btn_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->popPrefix();
    tracep->popPrefix();
    tracep->pushPrefix("gen_debounce[4]", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->pushPrefix("dbnc", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->declBus(c+70,0,"ClkCount",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->declBit(c+45,0,"clk_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+46,0,"rst_ni",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+25,0,"btn_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+26,0,"btn_o",-1, VerilatedTraceSigDirection::OUTPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBus(c+27,0,"cnt_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 8,0);
    tracep->declBus(c+28,0,"cnt_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 8,0);
    tracep->declBit(c+29,0,"btn_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+26,0,"btn_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->popPrefix();
    tracep->popPrefix();
    tracep->pushPrefix("gen_debounce[5]", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->pushPrefix("dbnc", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->declBus(c+70,0,"ClkCount",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->declBit(c+45,0,"clk_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+46,0,"rst_ni",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+30,0,"btn_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+31,0,"btn_o",-1, VerilatedTraceSigDirection::OUTPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBus(c+32,0,"cnt_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 8,0);
    tracep->declBus(c+33,0,"cnt_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 8,0);
    tracep->declBit(c+34,0,"btn_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+31,0,"btn_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->popPrefix();
    tracep->popPrefix();
    tracep->pushPrefix("gen_debounce[6]", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->pushPrefix("dbnc", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->declBus(c+70,0,"ClkCount",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->declBit(c+45,0,"clk_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+46,0,"rst_ni",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+35,0,"btn_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+36,0,"btn_o",-1, VerilatedTraceSigDirection::OUTPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBus(c+37,0,"cnt_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 8,0);
    tracep->declBus(c+38,0,"cnt_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 8,0);
    tracep->declBit(c+39,0,"btn_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+36,0,"btn_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->popPrefix();
    tracep->popPrefix();
    tracep->pushPrefix("gen_debounce[7]", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->pushPrefix("dbnc", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->declBus(c+70,0,"ClkCount",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->declBit(c+45,0,"clk_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+46,0,"rst_ni",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+40,0,"btn_i",-1, VerilatedTraceSigDirection::INPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+41,0,"btn_o",-1, VerilatedTraceSigDirection::OUTPUT, VerilatedTraceSigKind::WIRE, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBus(c+42,0,"cnt_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 8,0);
    tracep->declBus(c+43,0,"cnt_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1, 8,0);
    tracep->declBit(c+44,0,"btn_d",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->declBit(c+41,0,"btn_q",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::VAR, VerilatedTraceSigType::LOGIC, false,-1);
    tracep->popPrefix();
    tracep->popPrefix();
    tracep->pushPrefix("gen_gp_o_d[0]", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->pushPrefix("gen_gp_o_d_inner", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->declBus(c+71,0,"gpo_byte_end",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->popPrefix();
    tracep->popPrefix();
    tracep->pushPrefix("gen_gp_o_d[1]", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->pushPrefix("gen_gp_o_d_inner", VerilatedTracePrefixType::SCOPE_MODULE);
    tracep->declBus(c+72,0,"gpo_byte_end",-1, VerilatedTraceSigDirection::NONE, VerilatedTraceSigKind::PARAMETER, VerilatedTraceSigType::INT, false,-1, 31,0);
    tracep->popPrefix();
    tracep->popPrefix();
    tracep->popPrefix();
}

VL_ATTR_COLD void Vgpio___024root__trace_init_top(Vgpio___024root* vlSelf, VerilatedVcd* tracep) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root__trace_init_top\n"); );
    // Body
    Vgpio___024root__trace_init_sub__TOP__0(vlSelf, tracep);
}

VL_ATTR_COLD void Vgpio___024root__trace_const_0(void* voidSelf, VerilatedVcd::Buffer* bufp);
VL_ATTR_COLD void Vgpio___024root__trace_full_0(void* voidSelf, VerilatedVcd::Buffer* bufp);
void Vgpio___024root__trace_chg_0(void* voidSelf, VerilatedVcd::Buffer* bufp);
void Vgpio___024root__trace_cleanup(void* voidSelf, VerilatedVcd* /*unused*/);

VL_ATTR_COLD void Vgpio___024root__trace_register(Vgpio___024root* vlSelf, VerilatedVcd* tracep) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root__trace_register\n"); );
    // Body
    tracep->addConstCb(&Vgpio___024root__trace_const_0, 0U, vlSelf);
    tracep->addFullCb(&Vgpio___024root__trace_full_0, 0U, vlSelf);
    tracep->addChgCb(&Vgpio___024root__trace_chg_0, 0U, vlSelf);
    tracep->addCleanupCb(&Vgpio___024root__trace_cleanup, vlSelf);
}

VL_ATTR_COLD void Vgpio___024root__trace_const_0_sub_0(Vgpio___024root* vlSelf, VerilatedVcd::Buffer* bufp);

VL_ATTR_COLD void Vgpio___024root__trace_const_0(void* voidSelf, VerilatedVcd::Buffer* bufp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root__trace_const_0\n"); );
    // Init
    Vgpio___024root* const __restrict vlSelf VL_ATTR_UNUSED = static_cast<Vgpio___024root*>(voidSelf);
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    // Body
    Vgpio___024root__trace_const_0_sub_0((&vlSymsp->TOP), bufp);
}

VL_ATTR_COLD void Vgpio___024root__trace_const_0_sub_0(Vgpio___024root* vlSelf, VerilatedVcd::Buffer* bufp) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root__trace_const_0_sub_0\n"); );
    // Init
    uint32_t* const oldp VL_ATTR_UNUSED = bufp->oldp(vlSymsp->__Vm_baseCode);
    // Body
    bufp->fullIData(oldp+64,(8U),32);
    bufp->fullIData(oldp+65,(0x10U),32);
    bufp->fullIData(oldp+66,(0x20U),32);
    bufp->fullIData(oldp+67,(0xcU),32);
    bufp->fullIData(oldp+68,(0U),32);
    bufp->fullIData(oldp+69,(4U),32);
    bufp->fullIData(oldp+70,(0x1f4U),32);
    bufp->fullIData(oldp+71,(8U),32);
    bufp->fullIData(oldp+72,(0x10U),32);
}

VL_ATTR_COLD void Vgpio___024root__trace_full_0_sub_0(Vgpio___024root* vlSelf, VerilatedVcd::Buffer* bufp);

VL_ATTR_COLD void Vgpio___024root__trace_full_0(void* voidSelf, VerilatedVcd::Buffer* bufp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root__trace_full_0\n"); );
    // Init
    Vgpio___024root* const __restrict vlSelf VL_ATTR_UNUSED = static_cast<Vgpio___024root*>(voidSelf);
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    // Body
    Vgpio___024root__trace_full_0_sub_0((&vlSymsp->TOP), bufp);
}

VL_ATTR_COLD void Vgpio___024root__trace_full_0_sub_0(Vgpio___024root* vlSelf, VerilatedVcd::Buffer* bufp) {
    (void)vlSelf;  // Prevent unused variable warning
    Vgpio__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vgpio___024root__trace_full_0_sub_0\n"); );
    // Init
    uint32_t* const oldp VL_ATTR_UNUSED = bufp->oldp(vlSymsp->__Vm_baseCode);
    // Body
    bufp->fullIData(oldp+1,(vlSelf->gpio__DOT__gp_i_q),24);
    bufp->fullCData(oldp+2,((((IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__btn_q) 
                              << 7U) | (((IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__btn_q) 
                                         << 6U) | (
                                                   ((IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__btn_q) 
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
    bufp->fullBit(oldp+3,(vlSelf->gpio__DOT__gp_i_rd_en_q));
    bufp->fullBit(oldp+4,(vlSelf->gpio__DOT__gp_i_dbnc_rd_en_q));
    bufp->fullBit(oldp+5,((1U & (vlSelf->gpio__DOT__gp_i_q 
                                 >> 0x10U))));
    bufp->fullBit(oldp+6,(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__btn_q));
    bufp->fullSData(oldp+7,(((((1U & (vlSelf->gpio__DOT__gp_i_q 
                                      >> 0x10U)) == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__btn_q)) 
                              | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__cnt_q)))
                              ? 0U : (0x1ffU & ((IData)(1U) 
                                                + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__cnt_q))))),9);
    bufp->fullSData(oldp+8,(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__cnt_q),9);
    bufp->fullBit(oldp+9,((1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__cnt_q))
                                  ? (vlSelf->gpio__DOT__gp_i_q 
                                     >> 0x10U) : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__0__KET____DOT__dbnc__DOT__btn_q)))));
    bufp->fullBit(oldp+10,((1U & (vlSelf->gpio__DOT__gp_i_q 
                                  >> 0x11U))));
    bufp->fullBit(oldp+11,(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__btn_q));
    bufp->fullSData(oldp+12,(((((1U & (vlSelf->gpio__DOT__gp_i_q 
                                       >> 0x11U)) == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__btn_q)) 
                               | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__cnt_q)))
                               ? 0U : (0x1ffU & ((IData)(1U) 
                                                 + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__cnt_q))))),9);
    bufp->fullSData(oldp+13,(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__cnt_q),9);
    bufp->fullBit(oldp+14,((1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__cnt_q))
                                   ? (vlSelf->gpio__DOT__gp_i_q 
                                      >> 0x11U) : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__1__KET____DOT__dbnc__DOT__btn_q)))));
    bufp->fullBit(oldp+15,((1U & (vlSelf->gpio__DOT__gp_i_q 
                                  >> 0x12U))));
    bufp->fullBit(oldp+16,(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__btn_q));
    bufp->fullSData(oldp+17,(((((1U & (vlSelf->gpio__DOT__gp_i_q 
                                       >> 0x12U)) == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__btn_q)) 
                               | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__cnt_q)))
                               ? 0U : (0x1ffU & ((IData)(1U) 
                                                 + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__cnt_q))))),9);
    bufp->fullSData(oldp+18,(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__cnt_q),9);
    bufp->fullBit(oldp+19,((1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__cnt_q))
                                   ? (vlSelf->gpio__DOT__gp_i_q 
                                      >> 0x12U) : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__2__KET____DOT__dbnc__DOT__btn_q)))));
    bufp->fullBit(oldp+20,((1U & (vlSelf->gpio__DOT__gp_i_q 
                                  >> 0x13U))));
    bufp->fullBit(oldp+21,(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__btn_q));
    bufp->fullSData(oldp+22,(((((1U & (vlSelf->gpio__DOT__gp_i_q 
                                       >> 0x13U)) == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__btn_q)) 
                               | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__cnt_q)))
                               ? 0U : (0x1ffU & ((IData)(1U) 
                                                 + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__cnt_q))))),9);
    bufp->fullSData(oldp+23,(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__cnt_q),9);
    bufp->fullBit(oldp+24,((1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__cnt_q))
                                   ? (vlSelf->gpio__DOT__gp_i_q 
                                      >> 0x13U) : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__3__KET____DOT__dbnc__DOT__btn_q)))));
    bufp->fullBit(oldp+25,((1U & (vlSelf->gpio__DOT__gp_i_q 
                                  >> 0x14U))));
    bufp->fullBit(oldp+26,(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__btn_q));
    bufp->fullSData(oldp+27,(((((1U & (vlSelf->gpio__DOT__gp_i_q 
                                       >> 0x14U)) == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__btn_q)) 
                               | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__cnt_q)))
                               ? 0U : (0x1ffU & ((IData)(1U) 
                                                 + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__cnt_q))))),9);
    bufp->fullSData(oldp+28,(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__cnt_q),9);
    bufp->fullBit(oldp+29,((1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__cnt_q))
                                   ? (vlSelf->gpio__DOT__gp_i_q 
                                      >> 0x14U) : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__4__KET____DOT__dbnc__DOT__btn_q)))));
    bufp->fullBit(oldp+30,((1U & (vlSelf->gpio__DOT__gp_i_q 
                                  >> 0x15U))));
    bufp->fullBit(oldp+31,(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__btn_q));
    bufp->fullSData(oldp+32,(((((1U & (vlSelf->gpio__DOT__gp_i_q 
                                       >> 0x15U)) == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__btn_q)) 
                               | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__cnt_q)))
                               ? 0U : (0x1ffU & ((IData)(1U) 
                                                 + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__cnt_q))))),9);
    bufp->fullSData(oldp+33,(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__cnt_q),9);
    bufp->fullBit(oldp+34,((1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__cnt_q))
                                   ? (vlSelf->gpio__DOT__gp_i_q 
                                      >> 0x15U) : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__5__KET____DOT__dbnc__DOT__btn_q)))));
    bufp->fullBit(oldp+35,((1U & (vlSelf->gpio__DOT__gp_i_q 
                                  >> 0x16U))));
    bufp->fullBit(oldp+36,(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__btn_q));
    bufp->fullSData(oldp+37,(((((1U & (vlSelf->gpio__DOT__gp_i_q 
                                       >> 0x16U)) == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__btn_q)) 
                               | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__cnt_q)))
                               ? 0U : (0x1ffU & ((IData)(1U) 
                                                 + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__cnt_q))))),9);
    bufp->fullSData(oldp+38,(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__cnt_q),9);
    bufp->fullBit(oldp+39,((1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__cnt_q))
                                   ? (vlSelf->gpio__DOT__gp_i_q 
                                      >> 0x16U) : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__6__KET____DOT__dbnc__DOT__btn_q)))));
    bufp->fullBit(oldp+40,((1U & (vlSelf->gpio__DOT__gp_i_q 
                                  >> 0x17U))));
    bufp->fullBit(oldp+41,(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__btn_q));
    bufp->fullSData(oldp+42,(((((1U & (vlSelf->gpio__DOT__gp_i_q 
                                       >> 0x17U)) == (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__btn_q)) 
                               | (0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__cnt_q)))
                               ? 0U : (0x1ffU & ((IData)(1U) 
                                                 + (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__cnt_q))))),9);
    bufp->fullSData(oldp+43,(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__cnt_q),9);
    bufp->fullBit(oldp+44,((1U & ((0x1f4U <= (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__cnt_q))
                                   ? (vlSelf->gpio__DOT__gp_i_q 
                                      >> 0x17U) : (IData)(vlSelf->gpio__DOT__gen_debounce__BRA__7__KET____DOT__dbnc__DOT__btn_q)))));
    bufp->fullBit(oldp+45,(vlSelf->clk_i));
    bufp->fullBit(oldp+46,(vlSelf->rst_ni));
    bufp->fullBit(oldp+47,(vlSelf->device_req_i));
    bufp->fullIData(oldp+48,(vlSelf->device_addr_i),32);
    bufp->fullBit(oldp+49,(vlSelf->device_we_i));
    bufp->fullCData(oldp+50,(vlSelf->device_be_i),4);
    bufp->fullIData(oldp+51,(vlSelf->device_wdata_i),32);
    bufp->fullBit(oldp+52,(vlSelf->device_rvalid_o));
    bufp->fullIData(oldp+53,(vlSelf->device_rdata_o),32);
    bufp->fullCData(oldp+54,(vlSelf->gp_i),8);
    bufp->fullSData(oldp+55,(vlSelf->gp_o),16);
    bufp->fullSData(oldp+56,((0xfffU & vlSelf->device_addr_i)),12);
    bufp->fullSData(oldp+57,(((0xff00U & (((2U & (IData)(vlSelf->device_be_i))
                                            ? (vlSelf->device_wdata_i 
                                               >> 8U)
                                            : ((IData)(vlSelf->gp_o) 
                                               >> 8U)) 
                                          << 8U)) | 
                              (0xffU & ((1U & (IData)(vlSelf->device_be_i))
                                         ? vlSelf->device_wdata_i
                                         : (IData)(vlSelf->gp_o))))),16);
    bufp->fullBit(oldp+58,(((IData)(vlSelf->device_req_i) 
                            & ((IData)(vlSelf->device_we_i) 
                               & (0U == (0xfffU & vlSelf->device_addr_i))))));
    bufp->fullBit(oldp+59,(((IData)(vlSelf->gpio__DOT____VdfgRegularize_h96760f73_0_0) 
                            & (4U == (0xfffU & vlSelf->device_addr_i)))));
    bufp->fullBit(oldp+60,(((IData)(vlSelf->gpio__DOT____VdfgRegularize_h96760f73_0_0) 
                            & (8U == (0xfffU & vlSelf->device_addr_i)))));
    bufp->fullCData(oldp+61,((0xcU & (IData)(vlSelf->device_be_i))),4);
    bufp->fullIData(oldp+62,((vlSelf->device_addr_i 
                              >> 0xcU)),20);
    bufp->fullSData(oldp+63,((vlSelf->device_wdata_i 
                              >> 0x10U)),16);
}
