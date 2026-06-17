
interface axi_interface(input logic aclk,aresetn);

// Include AXI3's 5 channel signals 

//1. write address channel
     logic [31:0] awaddr;
	  logic [3:0]  awid;
	  logic [2:0]  awsize;
	  logic [1:0]  awburst;
	  logic [3:0]  awlen;//AXI3
	  logic        awvalid;
	  logic [1:0]  awlock;//AXI3
	  logic [3:0]  awcache;
	  logic [2:0]  awprot;//AXI3
	  logic        awready;//from Slave.
	  
//2. write data channel
     logic [31:0] wdata;//maximum support 1024 bits or 128Bytes from spec
	  logic [3:0]  wid;
	  logic        wvalid;
     logic [3:0]  wstrb;//maximum support 128 bits from spec
     logic        wlast;   
	  logic        wready;//from Slave.
	  
//3. write response channel
	  logic [3:0]   bid;//from Slave
	  logic [1:0]   bresp;//from Slave
	  logic         bvalid;//from Slave
 	  logic         bready;
     
//4. read address channel
     logic [31:0] araddr;
	  logic [3:0]  arid;
	  logic [2:0]  arsize;
	  logic [1:0]  arburst;
	  logic [3:0]  arlen;//AXI3
	  logic        arvalid;
	  logic [1:0]  arlock;//AXI3
	  logic [3:0]  arcache;
	  logic [2:0]  arprot;//AXI3
	  logic        arready;//from Slave

//5. read data+response channel
     logic [31:0] rdata;//from Slave
	  logic [3:0]  rid;//from Slave
	  logic        rvalid;//from Slave
	  logic        rlast;//from Slave
	  logic [1:0]  rresp;//from Slave
	  logic        rready;
	  
	  

endinterface
