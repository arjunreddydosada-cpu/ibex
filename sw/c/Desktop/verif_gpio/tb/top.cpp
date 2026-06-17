#include <verilated.h>
#include <verilated_vcd_c.h>
#include "verilated_cov.h"
#include "Vgpio.h"

#include <iostream>

//
// GLOBAL SIMULATION TIME
//
vluint64_t sim_time = 0;
uint32_t rdata;
//
// CLOCK GENERATION
//
void tick(
    Vgpio *dut,
    VerilatedVcdC *tfp)
{
    dut->clk_i = 0;

    dut->eval();

    if (tfp)
        tfp->dump(sim_time);

    sim_time++;

    dut->clk_i = 1;

    dut->eval();

    if (tfp)
        tfp->dump(sim_time);

    sim_time++;
}

//
// DRIVER FUNCTIONS
//
extern void reset(
    Vgpio *dut,
    VerilatedVcdC *tfp);

extern void write_gpio(
    Vgpio *dut,
    VerilatedVcdC *tfp,
    uint32_t addr,
    uint32_t data,
    uint8_t be);

extern uint32_t read_gpio(
    Vgpio *dut,
    VerilatedVcdC *tfp,
    uint32_t addr);

//
// REFERENCE MODEL FUNCTIONS
//
extern void ref_reset();

extern void ref_write(
    uint32_t addr,
    uint32_t data,
    uint8_t be);

extern void ref_update_inputs(
    uint32_t gp_i);

extern uint32_t ref_read(
    uint32_t addr);

extern uint32_t ref_get_gpio();

//
// CHECKER FUNCTIONS
//
extern void check_gpio(
    uint32_t dut_value,
    uint32_t ref_value);


extern void check_data(
    const char *msg,
    uint32_t dut_value,
    uint32_t ref_value);

//
// MAIN TEST
//
int main(int argc, char **argv)
{
    Verilated::commandArgs(argc, argv);

    Vgpio *dut = new Vgpio;

    //
    // ENABLE WAVES
    //
    Verilated::traceEverOn(true);

    VerilatedVcdC *tfp =
        new VerilatedVcdC;

    dut->trace(tfp, 99);

    tfp->open("tb_gpio.vcd");

    //
    // RESET
    //
    reset(dut, tfp);

    ref_reset();

    std::cout
        << "\n=== GPIO TEST START ===\n";

 std::cout << "\nD06 : DEBOUNCE TIME CHECK\n";
 

//===========================================================================================================================
//








    //
// ------------------------------------------------------------
// D01 : STABLE HIGH INPUT
// ------------------------------------------------------------
//

std::cout << "\nD01 : STABLE HIGH INPUT\n";

dut->gp_i = 0x1;

for (int i = 0; i < 600; i++)
{
    tick(dut, tfp);
    ref_update_inputs(0x1);
}

rdata = read_gpio(dut, tfp, 0x8);

check_data(
    "D01",
    rdata & 0x1,
    0x1);

//
// ------------------------------------------------------------
// D02 : STABLE LOW INPUT
// ------------------------------------------------------------
//

std::cout << "\nD02 : STABLE LOW INPUT\n";

dut->gp_i = 0x0;

for (int i = 0; i < 600; i++)
{
    tick(dut, tfp);
    ref_update_inputs(0x0);
}

rdata = read_gpio(dut, tfp, 0x8);

check_data(
    "D02",
    rdata & 0x1,
    0x0);

//
// ------------------------------------------------------------
// D03 : SHORT PULSE
// ------------------------------------------------------------
//

std::cout << "\nD03 : SHORT PULSE\n";

dut->gp_i = 0x1;

for (int i = 0; i < 200; i++)
{
    tick(dut, tfp);
    ref_update_inputs(0x1);
}

dut->gp_i = 0x0;

for (int i = 0; i < 20; i++)
{
    tick(dut, tfp);
    ref_update_inputs(0x0);
}

rdata = read_gpio(dut, tfp, 0x8);

check_data(
    "D03",
    rdata & 0x1,
    0x0);

//
// ------------------------------------------------------------
// D04 : LONG PULSE
// ------------------------------------------------------------
//

std::cout << "\nD04 : LONG PULSE\n";

dut->gp_i = 0x1;

for (int i = 0; i < 600; i++)
{
    tick(dut, tfp);
    ref_update_inputs(0x1);
}

rdata = read_gpio(dut, tfp, 0x8);

check_data(
    "D04",
    rdata & 0x1,
    0x1);

//
// ------------------------------------------------------------
// D05 : BOUNCING INPUT
// ------------------------------------------------------------
//

std::cout << "\nD05 : BOUNCING INPUT\n";

for (int i = 0; i < 50; i++)
{
    dut->gp_i = 0x1;
    tick(dut, tfp);
    ref_update_inputs(0x1);

    dut->gp_i = 0x0;
    tick(dut, tfp);
    ref_update_inputs(0x0);
}

dut->gp_i = 0x1;

for (int i = 0; i < 600; i++)
{
    tick(dut, tfp);
    ref_update_inputs(0x1);
}

rdata = read_gpio(dut, tfp, 0x8);

check_data(
    "D05",
    rdata & 0x1,
    0x1);

//
// ------------------------------------------------------------
// D06 : DEBOUNCE TIME CHECK
// ------------------------------------------------------------
//

std::cout << "\nD06 : DEBOUNCE TIME CHECK\n";

dut->gp_i = 0x56;

for (int i = 0; i < 499; i++)
{
    tick(dut, tfp);
    ref_update_inputs(0x56);
}

rdata = read_gpio(dut, tfp, 0x8);

check_data(
    "D06_BEFORE_500",
    rdata,
    ref_read(0x8));

//tick(dut, tfp);
for (int i = 0; i < 10; i++)
  {
      tick(dut, tfp);
      ref_update_inputs(0x56);
  }
//ref_update_inputs(0x1);

rdata = read_gpio(dut, tfp, 0x8);

check_data(
    "D06_AFTER_500",
    rdata,
    ref_read(0x8));

//
// ------------------------------------------------------------
// D07 : MULTIPLE BITS
// ------------------------------------------------------------
//

std::cout << "\nD07 : MULTIPLE BITS\n";

dut->gp_i = 0x55;

for (int i = 0; i < 600; i++)
{
    tick(dut, tfp);
    ref_update_inputs(0x55);
}

rdata = read_gpio(dut, tfp, 0x8);

check_data(
    "D07_55",
    rdata & 0xFF,
    0x55);

dut->gp_i = 0xAA;

for (int i = 0; i < 600; i++)
{
    tick(dut, tfp);
    ref_update_inputs(0xAA);
}

rdata = read_gpio(dut, tfp, 0x8);

check_data(
    "D07_AA",
    rdata & 0xFF,
    0xAA);















//=================================================================================================================================
//
// WRITE TEST
//
std::cout << "\nW09 : WRITE AND READ GPIO_OUT REGISTER\n";

write_gpio(
    dut,
    tfp,
    0x0,       // GPIO_OUT_REG
    0x55AA,
    0xF);

//
// Update REF model
//
ref_write(
    0x0,
    0x55AA,
    0xF);

//
// Check GPIO output register
//
check_data(
    "W09_WRITE",
    dut->gp_o,
    ref_get_gpio());

//
// READBACK TEST
//
std::cout << "\nR01 : READ GPIO_OUT REGISTER\n";

rdata =  read_gpio(
     dut,
     tfp,
     0x0);

//
// Compare read data
//
check_data(
    "R01_READ",
    rdata,
    ref_read(0x0));




//
// ============================================================
// READ TEST CASES
// ============================================================
//

//
// R01 : READ FROM OUT_REG
//
std::cout << "\nR01 : READ FROM OUT_REG\n";

//
// Write known value first
//
write_gpio(
    dut,
    tfp,
    0x0,
    0x55AA,
    0xF);

ref_write(
    0x0,
    0x55AA,
    0xF);

//
// Read back GPIO_OUT_REG
//

read_gpio(
	dut,
	tfp,
	0x0);

ref_read(0x0);
dut->device_req_i  = 1;
dut->device_we_i   = 0;
dut->device_addr_i = 0x0;

tick(dut, tfp);

dut->device_req_i = 0;

tick(dut, tfp);


check_data(
    "R01",
    dut->device_rdata_o,
    ref_read(0x0));

//
// R02 : READ FROM IN_REG
//
std::cout << "\nR02 : READ FROM IN_REG\n";

//
// Drive GPIO inputs
//
dut->gp_i = 0x23;

//
// Allow synchronizer latency
//
for (int i = 0; i < 3; i++)
{
    tick(dut, tfp);
    ref_update_inputs(0x23);
}

//
// Read GPIO_IN_REG
//
//
rdata = read_gpio(
        dut,
        tfp,
        0x4);
ref_read(0x4);
check_data(
    "R02",
    rdata,
    ref_read(0x4));


// R03 : READ FROM DBNC_REG
//
std::cout << "\nR03 : READ FROM DBNC_REG\n";

//
// Stable input for debounce
//
dut->gp_i = 0x3C;

//
// Wait longer than debounce count
//
for (int i = 0; i < 600; i++)
{
    tick(dut, tfp);
    ref_update_inputs(0x3C);
}
//===========================================================================================
//
// Read debounced register
//
rdata = read_gpio(
        dut,
        tfp,
        0x8);
ref_read(0x8);
check_data(
    "R03",
    rdata,
    ref_read(0x8));

//
// R04 : READ INVALID ADDRESS
//
std::cout << "\nR04 : READ INVALID ADDRESS\n";
rdata = read_gpio(
        dut,
        tfp,
        0xc);
ref_read(0xc);
//
// DUT default returns gp_o
//
check_data(
    "R04",
    rdata,
    ref_read(0x0c));

//
// R05 : DATAWIDTH > GPIWIDTH
//
std::cout << "\nR05 : DATAWIDTH > GPIWIDTH\n";

dut->gp_i = 0x5A;

for (int i = 0; i < 3; i++)
{
    tick(dut, tfp);
    ref_update_inputs(0x5A);
}

rdata = 
read_gpio(
        dut,
        tfp,
        0x4);
	//
// Upper bits should be zero
//
check_data(
    "R05",
    rdata,
    0x0000005A);

//
// R06 : DATAWIDTH > GPOWIDTH
//
std::cout << "\nR06 : DATAWIDTH > GPOWIDTH\n";

write_gpio(
    dut,
    tfp,
    0x0,
    0xABCD,
    0xF);

ref_write(
    0x0,
    0xABCD,
    0xF);

rdata = read_gpio(
        dut,
        tfp,
        0x0);
//
// Upper 16 bits should be zero
//
check_data(
    "R06",
    rdata,
    0x0000ABCD);

//
// R07 : READ TIMING CHECK
//
std::cout << "\nR07 : READ TIMING CHECK\n";

rdata = read_gpio(
        dut,
        tfp,
        0x0);

//
// R08 : CONSECUTIVE READS
//
std::cout << "\nR08 : CONSECUTIVE READS\n";

//
// First read : GPIO_OUT_REG

rdata = rdata = read_gpio(
        dut,
        tfp,
        0x0);
check_data(
    "R08_OUT",
    rdata,
    ref_read(0x0));

//
// Second read : GPIO_IN_REG
//
rdata = rdata = read_gpio(
         dut,
         tfp,
         0x4);

tick(dut, tfp);

check_data(
    "R08_IN",
    rdata,
    ref_read(0x4));


tick(dut, tfp);

// ======================================================================================




    //
    // TEST 1
    // GPIO WRITE
    //
    std::cout
        << "\n--- TEST 1 : GPIO WRITE ---\n";

    write_gpio(
        dut,
        tfp,
        0x0,
        0xA5A5,
        0xF);

    ref_write(
        0x0,
        0xA5A5,
        0xF);

    check_gpio(
        dut->gp_o,
        ref_get_gpio());

    //
    // TEST 2
    // BYTE ENABLE
    //
    std::cout
        << "\n--- TEST 2 : BYTE ENABLE ---\n";

    write_gpio(
        dut,
        tfp,
        0x0,
        0x00FF,
        0x1);

    ref_write(
        0x0,
        0x00FF,
        0x1);

    check_gpio(
        dut->gp_o,
        ref_get_gpio());

    //
    // TEST 3
    // RAW INPUT
    //
    std::cout
        << "\n--- TEST 3 : RAW INPUT ---\n";

    dut->gp_i = 0xAA;

    ref_update_inputs(0xAA);

    for (int i = 0; i < 5; i++) {
        tick(dut, tfp);
	ref_update_inputs(0xAA);
    }

    uint32_t dut_raw =
        read_gpio(dut, tfp, 0x4);

    uint32_t ref_raw =
        ref_read(0x4);

    check_data(
         "RAW INPUT",
	 dut_raw,
         0xAA);

    //
    // TEST 4
    // DEBOUNCE
    //
    std::cout
        << "\n--- TEST 4 : DEBOUNCE ---\n";

    dut->gp_i = 0x01;

    ref_update_inputs(0x01);

     for (int i = 0; i < 550; i++)
  {
      tick(dut, tfp);
      ref_update_inputs(0x1);
  }
    uint32_t dut_dbnc =
        read_gpio(dut, tfp, 0x8);

    
    check_data(
	"DEBOUNCE",
        dut_dbnc,
        0x1);
      



    //======================================







std::cout << "\nW06 : NON MULTIPLE WIDTH\n";

write_gpio(
    dut,
    tfp,
    0x0,
    0xFFFF,
    0xF);

ref_write(
    0x0,
    0xFFFF,
    0xF);

check_data(
    "W06",
    dut->gp_o & 0xFFFF,
    ref_get_gpio());














std::cout << "\nW06_A : NON MULTIPLE WIDTH MID VALUE\n";

write_gpio(dut, tfp, 0x0, 0x1234, 0xF);

ref_write(0x0, 0x1234, 0xF);

check_data("W06_A",
    dut->gp_o & 0xFFFF,
    ref_get_gpio());


std::cout << "\nW06_B : NON MULTIPLE WIDTH ALL ONES\n";

write_gpio(dut, tfp, 0x0, 0xFFFF, 0xF);

ref_write(0x0, 0xFFFF, 0xF);

check_data("W06_B",
    dut->gp_o & 0xFFFF,
    ref_get_gpio());


std::cout << "\nW06_C : NON MULTIPLE WIDTH UPPER NIBBLE\n";

write_gpio(dut, tfp, 0x0, 0xF000, 0xF);

ref_write(0x0, 0xF000, 0xF);

check_data("W06_C",
    dut->gp_o & 0xFFFF,
    ref_get_gpio());






std::cout << "\nW06_D : NON MULTIPLE WIDTH ALTERNATING BITS\n";

write_gpio(dut, tfp, 0x0, 0xAAAA, 0xF);

ref_write(0x0, 0xAAAA, 0xF);

check_data("W06_D",
    dut->gp_o & 0xFFFF,
    ref_get_gpio());



std::cout << "\nW06_E : NON MULTIPLE WIDTH LOWER BYTE\n";

write_gpio(dut, tfp, 0x0, 0x00FF, 0xF);

ref_write(0x0, 0x00FF, 0xF);

check_data("W06_E",
    dut->gp_o & 0xFFFF,
    ref_get_gpio());


std::cout << "\nW06_F : NON MULTIPLE WIDTH OVERFLOW\n";

write_gpio(dut, tfp, 0x0, 0x1FFFF, 0xF);

ref_write(0x0, 0x1FFFF, 0xF);

check_data("W06_F",
    dut->gp_o & 0xFFFF,
    ref_get_gpio());






    std::cout << "\nW01 : BASIC WRITE\n";

write_gpio(
    dut,
    tfp,
    0x0,
    0xAA55,
    0xF);

ref_write(
    0x0,
    0xAA55,
    0xF);

check_data(
    "W01",
    dut->gp_o,
    ref_get_gpio());


std::cout << "\nW02 : BYTE ENABLE WRITE\n";

write_gpio(
    dut,
    tfp,
    0x0,
    0xFFFF,
    0x3);

ref_write(
    0x0,
    0xFFFF,
    0x3);

check_data(
    "W02",
    dut->gp_o,
    ref_get_gpio());


std::cout << "\nW03 : INVALID ADDRESS\n";

uint32_t before =
    ref_get_gpio();

write_gpio(
    dut,
    tfp,
    0x0C,
    0x1234,
    0xF);

ref_write(
    0x0C,
    0x1234,
    0xF);

check_data(
    "W03",
    dut->gp_o,
    before);


std::cout << "\nW04 : PARTIAL WORD WRITE\n";

write_gpio(
    dut,
    tfp,
    0x0,
    0x55,
    0x1);

ref_write(
    0x0,
    0x55,
    0x1);

check_data(
    "W04",
    dut->gp_o,
    ref_get_gpio());


std::cout << "\nW05 : WIDTH LIMIT\n";

write_gpio(
    dut,
    tfp,
    0x0,
    0xFFFFFFFF,
    0xF);

ref_write(
    0x0,
    0xFFFFFFFF,
    0xF);

check_data(
    "W05",
    dut->gp_o,
    ref_get_gpio());



std::cout << "\nW06 : NON MULTIPLE WIDTH\n";

write_gpio(
    dut,
    tfp,
    0x0,
    0xFFFF,
    0xF);

ref_write(
    0x0,
    0xFFFF,
    0xF);

check_data(
    "W06",
    dut->gp_o & 0xFFF,
    ref_get_gpio());



std::cout << "\nW07 : BACK TO BACK WRITE\n";

write_gpio(
    dut,
    tfp,
    0x0,
    0x1111,
    0xF);

ref_write(
    0x0,
    0x1111,
    0xF);

write_gpio(
    dut,
    tfp,
    0x0,
    0x2222,
    0xF);

ref_write(
    0x0,
    0x2222,
    0xF);

check_data(
    "W07",
    dut->gp_o,
    ref_get_gpio());



std::cout << "\nW08 : WRITE AFTER RESET\n";

reset(dut, tfp);

ref_reset();

write_gpio(
    dut,
    tfp,
    0x0,
    0xABCD,
    0xF);

ref_write(
    0x0,
    0xABCD,
    0xF);

check_data(
    "W08",
    dut->gp_o,
    ref_get_gpio());



    //
    // TEST 5
    
    // RESET
    //
    std::cout
        << "\n--- TEST 5 : RESET ---\n";

    reset(dut, tfp);

    ref_reset();

    check_gpio(
        dut->gp_o,
        ref_get_gpio());

    //
    // FINISH
    // 
    std::cout
        << "\n=== ALL TESTS COMPLETED ===\n";

    tfp->close();


    VerilatedCov::write("coverage.dat");

    delete tfp;
    delete dut;

    return 0;
}
