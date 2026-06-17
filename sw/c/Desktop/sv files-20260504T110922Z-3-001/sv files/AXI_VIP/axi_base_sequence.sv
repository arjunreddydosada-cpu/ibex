
//AXI3 Base sequence
class axi_base_sequence extends uvm_sequence#(axi_tx);
	
	`uvm_object_utils(axi_base_sequence)
	
	function new(string name="");
		super.new(name);
	endfunction 

endclass


//AXI3 Specific sequences
//Note:consecutive means write--->read--->write--->read........alternative



//[1] axi_wr1_aligned_incr_seq
class axi_wr1_aligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_wr1_aligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==4; req.awlen==3; req.awsize==2; req.awburst==1; req.awid==5;});
	endtask
endclass



//[2] axi_wr1_unaligned_incr_seq
class axi_wr1_unaligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_wr1_unaligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==7; req.awlen==5; req.awsize==2; req.awburst==1; req.awid==7;});
	endtask
endclass



//[3] axi_wr2_aligned_incr_seq
class axi_wr2_aligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_wr2_aligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==4; req.awlen==2; req.awsize==2; req.awburst==1; req.awid==5;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==32; req.awlen==7; req.awsize==2; req.awburst==1; req.awid==11;});
	endtask
endclass



//[4] axi_wr2_unaligned_incr_seq
class axi_wr2_unaligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_wr2_unaligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==11; req.awlen==1; req.awsize==2; req.awburst==1; req.awid==5;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==43; req.awlen==9; req.awsize==2; req.awburst==1; req.awid==15;});
	endtask
endclass



//[5] axi_wr5_aligned_incr_seq
class axi_wr5_aligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_wr5_aligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==4;   req.awlen==1;  req.awsize==2; req.awburst==1; req.awid==1;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==32;  req.awlen==3;  req.awsize==2; req.awburst==1; req.awid==3;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==64;  req.awlen==5;  req.awsize==2; req.awburst==1; req.awid==5;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==128; req.awlen==7;  req.awsize==2; req.awburst==1; req.awid==9;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==256;  req.awlen==11; req.awsize==2; req.awburst==1; req.awid==14;});
	endtask
endclass



//[6] axi_wr5_unaligned_incr_seq
class axi_wr5_unaligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_wr5_unaligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==1;   req.awlen==1;  req.awsize==2; req.awburst==1; req.awid==1;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==31;  req.awlen==2;  req.awsize==2; req.awburst==1; req.awid==4;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==63;  req.awlen==3;  req.awsize==2; req.awburst==1; req.awid==6;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==127; req.awlen==4;  req.awsize==2; req.awburst==1; req.awid==9;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==255; req.awlen==13; req.awsize==2; req.awburst==1; req.awid==13;});
	endtask
endclass



//[7] axi_wr1_rd1_aligned_incr_seq
class axi_wr1_rd1_aligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_wr1_rd1_aligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==4; req.awlen==7; req.awsize==2; req.awburst==1; req.awid==5;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==4; req.arlen==7; req.arsize==2; req.arburst==1; req.arid==5;});
	endtask
endclass



//[8] axi_wr1_rd1_unaligned_incr_seq
class axi_wr1_rd1_unaligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_wr1_rd1_unaligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==7; req.awlen==4; req.awsize==2; req.awburst==1; req.awid==5;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==7; req.arlen==4; req.arsize==2; req.arburst==1; req.arid==5;});
	endtask
endclass



//[9] axi_consecutive_wr2_rd2_aligned_incr_seq means write--->read--->write--->read so total 2 write & 2 read but in alternate  
class axi_consecutive_wr2_rd2_aligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_consecutive_wr2_rd2_aligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY;  req.awaddr==8;   req.awlen==5; req.awsize==2; req.awburst==1; req.awid==5;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;   req.araddr==8;   req.arlen==5; req.arsize==2; req.arburst==1; req.arid==5;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY;  req.awaddr==128; req.awlen==7; req.awsize==2; req.awburst==1; req.awid==11;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;   req.araddr==128; req.arlen==7; req.arsize==2; req.arburst==1; req.arid==11;});
	endtask
endclass



//[10] axi_consecutive_wr2_rd2_unaligned_incr_seq means write--->read--->write--->read so total 2 write & 2 read but in alternate  
class axi_consecutive_wr2_rd2_unaligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_consecutive_wr2_rd2_unaligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY;  req.awaddr==7;   req.awlen==4; req.awsize==2; req.awburst==1; req.awid==5;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;   req.araddr==7;   req.arlen==4; req.arsize==2; req.arburst==1; req.arid==5;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY;  req.awaddr==151; req.awlen==7; req.awsize==2; req.awburst==1; req.awid==11;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;   req.araddr==251; req.arlen==7; req.arsize==2; req.arburst==1; req.arid==11;});
	endtask
endclass



//[11] axi_wr2_rd2_aligned_incr_seq
class axi_wr2_rd2_aligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_wr2_rd2_aligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==8;   req.awlen==3; req.awsize==2; req.awburst==1; req.awid==5;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==128; req.awlen==9; req.awsize==2; req.awburst==1; req.awid==15;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==8;   req.arlen==3; req.arsize==2; req.arburst==1; req.arid==5;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==128; req.arlen==9; req.arsize==2; req.arburst==1; req.arid==15;});
	endtask
endclass



//[12] axi_wr2_rd2_unaligned_incr_seq
class axi_wr2_rd2_unaligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_wr2_rd2_unaligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==1;  req.awlen==3; req.awsize==2; req.awburst==1; req.awid==5;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==63; req.awlen==3; req.awsize==2; req.awburst==1; req.awid==13;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==1;  req.arlen==9; req.arsize==2; req.arburst==1; req.arid==5;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==63; req.arlen==9; req.arsize==2; req.arburst==1; req.arid==13;});
	endtask
endclass



//[13] axi_consecutive_wr5_rd5_aligned_incr_seq so total 5 write & 5 read but in alternate 
class axi_consecutive_wr5_rd5_aligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_consecutive_wr5_rd5_aligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==4;   req.awlen==1; req.awsize==2; req.awburst==1; req.awid==1;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==4;   req.arlen==1; req.arsize==2; req.arburst==1; req.arid==1;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==32;  req.awlen==2; req.awsize==2; req.awburst==1; req.awid==3;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==32;  req.arlen==2; req.arsize==2; req.arburst==1; req.arid==3;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==128; req.awlen==3; req.awsize==2; req.awburst==1; req.awid==5;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==128; req.arlen==3; req.arsize==2; req.arburst==1; req.arid==5;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==256; req.awlen==4; req.awsize==2; req.awburst==1; req.awid==7;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==256; req.arlen==4; req.arsize==2; req.arburst==1; req.arid==7;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==512; req.awlen==7; req.awsize==2; req.awburst==1; req.awid==9;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==512; req.arlen==7; req.arsize==2; req.arburst==1; req.arid==9;});
	endtask
endclass



//[14] axi_consecutive_wr5_rd5_unaligned_incr_seq  so total 5 write & 5 read but in alternate 
class axi_consecutive_wr5_rd5_unaligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_consecutive_wr5_rd5_unaligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==2;   req.awlen==1; req.awsize==2; req.awburst==1; req.awid==1;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==2;   req.arlen==1; req.arsize==2; req.arburst==1; req.arid==1;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==33;  req.awlen==2; req.awsize==2; req.awburst==1; req.awid==3;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==33;  req.arlen==2; req.arsize==2; req.arburst==1; req.arid==3;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==127; req.awlen==3; req.awsize==2; req.awburst==1; req.awid==5;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==127; req.arlen==3; req.arsize==2; req.arburst==1; req.arid==5;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==256; req.awlen==4; req.awsize==2; req.awburst==1; req.awid==7;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==256; req.arlen==4; req.arsize==2; req.arburst==1; req.arid==7;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==511; req.awlen==7; req.awsize==2; req.awburst==1; req.awid==9;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==511; req.arlen==7; req.arsize==2; req.arburst==1; req.arid==9;});
	endtask
endclass



//[15] axi_wr5_rd5_aligned_incr_seq
class axi_wr5_rd5_aligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_wr5_rd5_aligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==4;   req.awlen==1; req.awsize==2; req.awburst==1; req.awid==1;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==32;  req.awlen==2; req.awsize==2; req.awburst==1; req.awid==3;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==64;  req.awlen==3; req.awsize==2; req.awburst==1; req.awid==5;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==128; req.awlen==4; req.awsize==2; req.awburst==1; req.awid==7;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==256; req.awlen==5; req.awsize==2; req.awburst==1; req.awid==9;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==4;   req.arlen==1; req.arsize==2; req.arburst==1; req.arid==1;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==32;  req.arlen==2; req.arsize==2; req.arburst==1; req.arid==3;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==64;  req.arlen==3; req.arsize==2; req.arburst==1; req.arid==5;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==132; req.arlen==4; req.arsize==2; req.arburst==1; req.arid==7;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==256; req.arlen==5; req.arsize==2; req.arburst==1; req.arid==9;});
	endtask
endclass



//[16] axi_wr5_rd5_unaligned_incr_seq
class axi_wr5_rd5_unaligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_wr5_rd5_unaligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==3;   req.awlen==1; req.awsize==2; req.awburst==1; req.awid==1;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==33;  req.awlen==2; req.awsize==2; req.awburst==1; req.awid==3;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==65;  req.awlen==3; req.awsize==2; req.awburst==1; req.awid==5;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==129; req.awlen==4; req.awsize==2; req.awburst==1; req.awid==7;});
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==257; req.awlen==5; req.awsize==2; req.awburst==1; req.awid==9;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==3;   req.arlen==1; req.arsize==2; req.arburst==1; req.arid==1;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==33;  req.arlen==2; req.arsize==2; req.arburst==1; req.arid==3;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==65;  req.arlen==3; req.arsize==2; req.arburst==1; req.arid==5;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==129; req.arlen==4; req.arsize==2; req.arburst==1; req.arid==7;});
		`uvm_do_with(req,{req.wr_rd==READ_ONLY;  req.araddr==257; req.arlen==5; req.arsize==2; req.arburst==1; req.arid==9;});
	endtask
endclass


// WRITE_THEN_READ_INCR_TC



//[17] axi_consecutive_wr3_rd3_aligned_incr_seq 
class axi_consecutive_wr3_rd3_aligned_incr_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_consecutive_wr3_rd3_aligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_THEN_READ; req.awaddr==8;   req.awlen==4;  req.awsize==2; req.awburst==1; req.awid==1;  req.araddr==8;   req.arlen==4;  req.arsize==2; req.arburst==1; req.arid==1;});
		`uvm_do_with(req,{req.wr_rd==WRITE_THEN_READ; req.awaddr==200; req.awlen==10; req.awsize==2; req.awburst==1; req.awid==9;  req.araddr==200; req.arlen==10; req.arsize==2; req.arburst==1; req.arid==9;});
		`uvm_do_with(req,{req.wr_rd==WRITE_THEN_READ; req.awaddr==400; req.awlen==15; req.awsize==2; req.awburst==1; req.awid==15; req.araddr==400; req.arlen==15; req.arsize==2; req.arburst==1; req.arid==15;});
	endtask
endclass



//[18] axi_out_of_order_aligned_incr_seq  
class axi_out_of_order_aligned_incr_seq extends axi_base_sequence;

	`uvm_object_utils(axi_out_of_order_aligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 
	task body();
	    
		//3 write address we are sending first controlling by awvalid & wvalid 
		//sendng 1st write address channel information.
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==4;   req.awid==5;  req.awlen==3; req.awsize==2; req.awburst==1; req.awvalid==1; req.wvalid==0;})
		//sendng 2nd write address channel information.
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==100; req.awid==10; req.awlen==3; req.awsize==2; req.awburst==1; req.awvalid==1; req.wvalid==0;})
		//sendng 3rd write address channel information.
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==200; req.awid==12; req.awlen==3; req.awsize==2; req.awburst==1; req.awvalid==1; req.wvalid==0;})
      
		//Allowing write data and response channel to work.
		//3 data we will genrate diffrent order w.r.t wid.
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.wid==12; req.wvalid==1; req.awvalid==0;})//data is random
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.wid==5;  req.wvalid==1; req.awvalid==0;})//data is random
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.wid==10; req.wvalid==1; req.awvalid==0;})//data is random

		//read transaction 
		//sendng first read address channel information.
		`uvm_do_with(req,{req.wr_rd==READ_ONLY; req.araddr==100; req.arid==10; req.arlen==3; req.arsize==2; req.arburst==1; })//100 th address write data  
		//sendng 2nd read address channel information.
		`uvm_do_with(req,{req.wr_rd==READ_ONLY; req.araddr==200; req.arid==12; req.arlen==3; req.arsize==2; req.arburst==1; })//200th address write data 
		//sendng 3rd read address channel information.
		`uvm_do_with(req,{req.wr_rd==READ_ONLY; req.araddr==4;   req.arid==5;  req.arlen==3; req.arsize==2; req.arburst==1; })//5th address write data expecting
               
	endtask
endclass



//[19] axi_out_of_order_unaligned_incr_seq  
class axi_out_of_order_unaligned_incr_seq extends axi_base_sequence;

	`uvm_object_utils(axi_out_of_order_unaligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 
	task body();
	    
		//3 write address we are sending first controlling by awvalid & wvalid 
		//sending first write address channel information.
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==7;   req.awid==5;  req.awlen==3; req.awsize==2; req.awburst==1; req.awvalid==1; req.wvalid==0;})
		//sending second write address channel information.
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==102; req.awid==10; req.awlen==3; req.awsize==2; req.awburst==1; req.awvalid==1; req.wvalid==0;})
		//sending 3rd write address channel information.
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==201; req.awid==12; req.awlen==3; req.awsize==2; req.awburst==1; req.awvalid==1; req.wvalid==0;})
      
		//Allowing write data and response channel to work.
		//3 data we will genrate diffrent order w.r.t wid.
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.wid==12; req.wvalid==1; req.awvalid==0;})//data is random
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.wid==5;  req.wvalid==1; req.awvalid==0;})//data is random
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.wid==10; req.wvalid==1; req.awvalid==0;})//data is random

		//read transaction 
		//sending first read address channel information.
		`uvm_do_with(req,{req.wr_rd==READ_ONLY; req.araddr==102; req.arid==10; req.arlen==3; req.arsize==2; req.arburst==1; })//100 th address write data  
		//sending second read address channel information.
		`uvm_do_with(req,{req.wr_rd==READ_ONLY; req.araddr==201; req.arid==12; req.arlen==3; req.arsize==2; req.arburst==1; })//200th address write data 
		//sending 3rd read address channel information.
		`uvm_do_with(req,{req.wr_rd==READ_ONLY; req.araddr==7;   req.arid==5;  req.arlen==3; req.arsize==2; req.arburst==1; })//5th address write data expecting
               
	endtask
endclass



//[20] axi_overlaping_aligned_incr_seq  
class axi_overlaping_aligned_incr_seq extends axi_base_sequence;

	`uvm_object_utils(axi_overlaping_aligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 
	task body();
	    
		//first write address channel information.
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==4;   req.awid==5;  req.awlen==3; req.awsize==2; req.awburst==1; req.awvalid==1; req.wvalid==0;})
		//second write address channel information.
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==100; req.awid==10; req.awlen==3; req.awsize==2; req.awburst==1; req.awvalid==1; req.wvalid==0;})
		//3rd write address channel information.
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==200; req.awid==12; req.awlen==3; req.awsize==2; req.awburst==1; req.awvalid==1; req.wvalid==0;})
      
		//here Allowing write data and response channel to work.
		//Sending first write data & response + Also sending 4th write address channel information.
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.wid==12; req.wvalid==1; req.awvalid==1;req.awaddr==300; req.awid==15; req.awlen==3; req.awsize==2; req.awburst==1;})//data is random
		
		//Sending 2nd write data & response
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.wid==5;  req.wvalid==1; req.awvalid==0;})//data is random
		//Sending 3rd write data & response
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.wid==10; req.wvalid==1; req.awvalid==0;})//data is random
		//Sending 4th write data & response
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.wid==15; req.wvalid==1; req.awvalid==0;})//data is random

		//read transaction
      //1st read address 		
		`uvm_do_with(req,{req.wr_rd==READ_ONLY; req.araddr==100; req.arid==10; req.arlen==3; req.arsize==2; req.arburst==1; })//100 th address write data  
		//1st read address 
		`uvm_do_with(req,{req.wr_rd==READ_ONLY; req.araddr==4;   req.arid==5; req.arlen==3; req.arsize==2; req.arburst==1; })//200th address write data 
		//1st read address 
		`uvm_do_with(req,{req.wr_rd==READ_ONLY; req.araddr==300; req.arid==15;  req.arlen==3; req.arsize==2; req.arburst==1; })//5th address write data expecting
		//1st read address 
		`uvm_do_with(req,{req.wr_rd==READ_ONLY; req.araddr==200; req.arid==12;  req.arlen==3; req.arsize==2; req.arburst==1; })//5th address write data expecting
               
	endtask
endclass



//[21] axi_overlaping_unaligned_incr_seq  
class axi_overlaping_unaligned_incr_seq extends axi_base_sequence;

	`uvm_object_utils(axi_overlaping_unaligned_incr_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 
	task body();
	    
		//first write address channel information.
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==7;   req.awid==5;  req.awlen==3; req.awsize==2; req.awburst==1; req.awvalid==1; req.wvalid==0;})
		//second write address channel information.
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==101; req.awid==10; req.awlen==3; req.awsize==2; req.awburst==1; req.awvalid==1; req.wvalid==0;})
		//3rd write address channel information.
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==202; req.awid==12; req.awlen==3; req.awsize==2; req.awburst==1; req.awvalid==1; req.wvalid==0;})
      
		//here Allowing write data and response channel to work.
		//Sending first write data & response + Also sending 4th write address channel information.
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.wid==12; req.wvalid==1; req.awvalid==1;req.awaddr==303; req.awid==15; req.awlen==3; req.awsize==2; req.awburst==1;})//data is random
		
		//Sending 2nd write data & response
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.wid==5;  req.wvalid==1; req.awvalid==0;})//data is random
		//Sending 3rd write data & response
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.wid==10; req.wvalid==1; req.awvalid==0;})//data is random
		//Sending 4th write data & response
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.wid==15; req.wvalid==1; req.awvalid==0;})//data is random

		//read transaction
      //1st read address 		
		`uvm_do_with(req,{req.wr_rd==READ_ONLY; req.araddr==101; req.arid==10; req.arlen==3; req.arsize==2; req.arburst==1; })//100 th address write data  
		//1st read address 
		`uvm_do_with(req,{req.wr_rd==READ_ONLY; req.araddr==7;   req.arid==5; req.arlen==3; req.arsize==2; req.arburst==1; })//200th address write data 
		//1st read address 
		`uvm_do_with(req,{req.wr_rd==READ_ONLY; req.araddr==303; req.arid==15;  req.arlen==3; req.arsize==2; req.arburst==1; })//5th address write data expecting
		//1st read address 
		`uvm_do_with(req,{req.wr_rd==READ_ONLY; req.araddr==202; req.arid==12;  req.arlen==3; req.arsize==2; req.arburst==1; })//5th address write data expecting
               
	endtask
endclass




//[22] axi_wr1_aligned_wrap_seq  
class axi_wr1_aligned_wrap_seq extends axi_base_sequence;
	
	`uvm_object_utils(axi_wr1_aligned_wrap_seq)
	
	function new(string name="");
		super.new(name);
	endfunction 

	task body();
		`uvm_do_with(req,{req.wr_rd==WRITE_ONLY; req.awaddr==4; req.awlen==3; req.awsize==2; req.awburst==2; req.awid==5;})
	endtask
endclass




