`include "uvm_macros.svh"

import uvm_pkg::*;
`include "am_interface.sv"

//including master files
`include "am_seq_item.sv"

`include "am_sequence.sv"
`include "read_sequence.sv"


`include "am_sequencer.sv"
`include "as_sequencer.sv"
`include "callbacks.sv"

`include "am_driver.sv"
`include "as_driver.sv"
`include "am_monitor.sv"
`include "am_agent.sv"
`include "as_agent.sv"
//including slave files
//`include "ahb_slave_new.sv"
//`include "memory.sv"

`include "am_scoreboard.sv"
`include "am_environment.sv" 
`include "am_test.sv"
module ahb_top;
    bit HCLK;
    bit  HRESET;
    bit HREADY;
  
  //clk generation
    	initial 
    		begin
      		HCLK=0;
   		forever #5 HCLK=~HCLK;
   		end
   //reset generation
   	initial
   		begin 
   		HRESET=1;
  		 #15 @(posedge HCLK) HRESET=0;
   		end
//HREADY generation
	initial 
	begin
            HREADY = 1'b1;
            repeat(500) @(posedge HCLK) HREADY = 1;
        end
    
 	//interface instantation
  am_interface  m_intf(.HCLK(HCLK),.HRESET(HRESET),.HREADY(HREADY));

  //SLAVE instantiation
 //ahb_slave inst(.HCLOCK(m_intf.HCLK),.HRESET(m_intf.HRESET),.HTRANS(m_intf.HTRANS),.HBURST(m_intf.HBURST),.HSIZE(m_intf.HSIZE),.HWRITE(m_intf.HWRITE),.HADDR(m_intf.HADDR),.HWDATA(m_intf.HWDATA),.HRESP(m_intf.HRESP),.HRDATA(m_intf.HRDATA));




  	
	initial
		begin
   		uvm_config_db#(virtual am_interface)::set(null, "*", "am_if", m_intf);
   		//uvm_config_db#(virtual as_interface)::set(null, "*", "as_if", s_intf);
   		end


  	initial
  		begin
	   	run_test("am_test");
   		end
		
     
  
endmodule


 
