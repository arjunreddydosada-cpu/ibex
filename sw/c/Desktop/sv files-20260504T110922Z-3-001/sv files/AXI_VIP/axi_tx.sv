
//Note: 
//1. All rand signals are from Master to Slave.
//2. All non-rand signals are from Slave to Master
//3. All rand signals can be randomized from Master side but only checking is possible in Slave side. 
//4. All non-rand signals can be forced some value from Slave side but only checking is possible in Master side. 

typedef enum{WRITE_ONLY, READ_ONLY, WRITE_THEN_READ, WRITE_PARALLEL_READ} wr_rd_tx;

class axi_tx extends uvm_sequence_item;
   `uvm_object_utils(axi_tx)
	
	function new(string name="");
	   super.new(name);
	endfunction
	
// Include AXI3's 5 channel signals 

//1. write address channel
     rand wr_rd_tx   wr_rd;
     rand bit [31:0] awaddr;
	  rand bit [3:0]  awid;
	  rand bit [2:0]  awsize;
	  rand bit [1:0]  awburst;
	  rand bit [3:0]  awlen;//AXI3
	  rand bit        awvalid;
	  rand bit [1:0]  awlock;//AXI3
	  rand bit [3:0]  awcache;
	  rand bit [2:0]  awprot;//AXI3
	  bit             awready;//from Slave.
	  
//2. write data channel
     rand bit [31:0] wdata[$];//maximum support 1024 bits or 128Bytes from spec
	  rand bit [3:0]  wid;
	  rand bit        wvalid;
     rand bit [3:0]  wstrb;//maximum support 128 bits from spec
     rand bit        wlast;   
	  bit             wready;//from Slave.
	  
//3. write response channel
	  rand bit [3:0] bid;//from Slave
	  bit [1:0]      bresp;//from Slave
	  bit            bvalid;//from Slave
 	  rand bit       bready;
     
//4. read address channel
     rand bit [31:0] araddr;
	  rand bit [3:0]  arid;
	  rand bit [2:0]  arsize;
	  rand bit [1:0]  arburst;
	  rand bit [3:0]  arlen;//AXI3
	  rand bit        arvalid;
	  rand bit [1:0]  arlock;//AXI3
	  rand bit [3:0]  arcache;
	  rand bit [2:0]  arprot;//AXI3
	  bit             arready;//from Slave

//5. read data+response channel
     bit [31:0] rdata;//from Slave
	  bit [3:0]  rid;//from Slave
	  bit        rvalid;//from Slave
	  bit [1:0]  rresp;//from Slave
	  bit        rlast;//from Slave
	  rand bit   rready;
	  
	  
	  //make sure in one transaction: number of beats/transfers based on awlen
	  constraint on_wdata{
	     wdata.size == awlen+1;
	     //wdata.size == 15;//comment above line & uncomment this line if you face issue like master is not generating data as per awlen.
	  }
	  
	  /* constraint on_id{
	     wid == awid;
	  } */

endclass