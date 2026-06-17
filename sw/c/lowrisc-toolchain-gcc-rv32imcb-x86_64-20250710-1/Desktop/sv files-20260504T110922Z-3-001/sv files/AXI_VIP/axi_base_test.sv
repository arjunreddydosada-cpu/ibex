

// AXI3 Base test
class axi_base_test extends uvm_test;
	
	//factory registation 
	`uvm_component_utils(axi_base_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 

	//we are including main env which consist of axi_master_env & axi_slave_env 
	axi_top_env    top_env;//handel creation 
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		top_env=axi_top_env::type_id::create("top_env",this);
	endfunction
	
	function void start_of_simulation_phase(uvm_phase phase);
	    super.start_of_simulation_phase(phase);
       uvm_root::get().print_topology();	
   endfunction
  
   task main_phase(uvm_phase phase);
     uvm_objection objection;
     super.main_phase(phase);
     objection=phase.get_objection();
     //The drain time is the amount of time to wait once all objections have been dropped
     objection.set_drain_time(this,100ns);
   endtask

endclass 



//AXI3 Specific tests
//Note:consecutive means write--->read--->write--->read........alternative



//[1] axi_wr1_aligned_incr_test
class axi_wr1_aligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_wr1_aligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_wr1_aligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_wr1_aligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		 #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[2] axi_wr1_unaligned_incr_test
class axi_wr1_unaligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_wr1_unaligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_wr1_unaligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_wr1_unaligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		 #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[3] axi_wr2_aligned_incr_test
class axi_wr2_aligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_wr2_aligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_wr2_aligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_wr2_aligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		 #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[4] axi_wr2_unaligned_incr_test
class axi_wr2_unaligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_wr2_unaligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_wr2_unaligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_wr2_unaligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		 #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[5] axi_wr5_aligned_incr_test
class axi_wr5_aligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_wr5_aligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_wr5_aligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_wr5_aligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		 #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[6] axi_wr5_unaligned_incr_test
class axi_wr5_unaligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_wr5_unaligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_wr5_unaligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_wr5_unaligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		 #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[7] axi_wr1_rd1_aligned_incr_test
class axi_wr1_rd1_aligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_wr1_rd1_aligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_wr1_rd1_aligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_wr1_rd1_aligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		  #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[8] axi_wr1_rd1_unaligned_incr_test
class axi_wr1_rd1_unaligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_wr1_rd1_unaligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_wr1_rd1_unaligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_wr1_rd1_unaligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		  #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[9] axi_consecutive_wr2_rd2_aligned_incr_test means write--->read--->write--->read so total 2 write & 2 read but in alternate  
class axi_consecutive_wr2_rd2_aligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_consecutive_wr2_rd2_aligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_consecutive_wr2_rd2_aligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_consecutive_wr2_rd2_aligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		  #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[10] axi_consecutive_wr2_rd2_unaligned_incr_test means write--->read--->write--->read so total 2 write & 2 read but in alternate  
class axi_consecutive_wr2_rd2_unaligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_consecutive_wr2_rd2_unaligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_consecutive_wr2_rd2_unaligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_consecutive_wr2_rd2_unaligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		  #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[11] axi_wr2_rd2_aligned_incr_test
class axi_wr2_rd2_aligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_wr2_rd2_aligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_wr2_rd2_aligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_wr2_rd2_aligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		  #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[12] axi_wr2_rd2_unaligned_incr_test
class axi_wr2_rd2_unaligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_wr2_rd2_unaligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_wr2_rd2_unaligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_wr2_rd2_unaligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		  #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[13] axi_consecutive_wr5_rd5_aligned_incr_test so total 5 write & 5 read but in alternate 
class axi_consecutive_wr5_rd5_aligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_consecutive_wr5_rd5_aligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_consecutive_wr5_rd5_aligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_consecutive_wr5_rd5_aligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		  #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[14] axi_consecutive_wr5_rd5_unaligned_incr_test  so total 5 write & 5 read but in alternate
class axi_consecutive_wr5_rd5_unaligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_consecutive_wr5_rd5_unaligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_consecutive_wr5_rd5_unaligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_consecutive_wr5_rd5_unaligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		  #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[15] axi_wr5_rd5_aligned_incr_test
class axi_wr5_rd5_aligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_wr5_rd5_aligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_wr5_rd5_aligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_wr5_rd5_aligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		  #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[16] axi_wr5_rd5_unaligned_incr_test
class axi_wr5_rd5_unaligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_wr5_rd5_unaligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_wr5_rd5_unaligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_wr5_rd5_unaligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		 #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[17] axi_consecutive_wr3_rd3_aligned_incr_test
class axi_consecutive_wr3_rd3_aligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_consecutive_wr3_rd3_aligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_consecutive_wr3_rd3_aligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_consecutive_wr3_rd3_aligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		 #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[18] axi_out_of_order_aligned_incr_test
class axi_out_of_order_aligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_out_of_order_aligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_out_of_order_aligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_out_of_order_aligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		 #50;
	    phase.drop_objection(this); 
   endtask

endclass 



//[19] axi_out_of_order_unaligned_incr_test
class axi_out_of_order_unaligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_out_of_order_unaligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_out_of_order_unaligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_out_of_order_unaligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		 #50;
	    phase.drop_objection(this); 
   endtask

endclass 




//[20] axi_overlaping_aligned_incr_test
class axi_overlaping_aligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_overlaping_aligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_overlaping_aligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_overlaping_aligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		 #50;
	    phase.drop_objection(this); 
   endtask

endclass 




//[21] axi_overlaping_unaligned_incr_test
class axi_overlaping_unaligned_incr_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_overlaping_unaligned_incr_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_overlaping_unaligned_incr_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_overlaping_unaligned_incr_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		 #50;
	    phase.drop_objection(this); 
   endtask

endclass 




//[22] axi_wr1_aligned_wrap_test
class axi_wr1_aligned_wrap_test extends axi_base_test;
	
	//factory registation 
	`uvm_component_utils(axi_wr1_aligned_wrap_test)
		  
	function new(string name="",uvm_component parent);
		super.new(name,parent);
	endfunction 
	
	axi_wr1_aligned_wrap_seq seq;

	task run_phase(uvm_phase phase);
	    super.run_phase(phase);
	    seq=axi_wr1_aligned_wrap_seq::type_id::create("seq");
	    phase.raise_objection(this);
	    seq.start(top_env.menv.magent.seqr);
		 #50;
	    phase.drop_objection(this); 
   endtask

endclass 



