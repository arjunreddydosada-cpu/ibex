class am_test extends uvm_test;
	`uvm_component_utils(am_test)
	 am_environment  env;
	 am_sequence seq;
	 read_sequence r_seq;
	u_callback ucb;
	 	
	function new(string name = "am_test", uvm_component parent);
    		super.new(name, parent);
  	endfunction

	//build phase
	function void build_phase(uvm_phase phase);
 		env = am_environment::type_id::create("env", this);
		seq = am_sequence::type_id::create("seq", this);
		r_seq=read_sequence::type_id::create("r_seq",this);
		`ifdef enable_callback
		ucb = u_callback::type_id::create("ucb");
		`endif
		
	      endfunction

	//run phase
    	task run_phase(uvm_phase phase);
        
		phase.raise_objection(this);
		fork
		seq.randomize()with{write==1;};
		`ifdef enable_callback
		uvm_callbacks #(am_driver,d_callback)::add(env.agt.drv,ucb);
		`endif
		seq.start(env.agt.sqr);
		#10;

		r_seq.randomize()with{write==0;};
		r_seq.start(env.agt.sqr);
		join
		
		phase.drop_objection(this);
	//set a drain time for the environment if desired
         	phase.phase_done.set_drain_time(this,50);
	endtask
endclass
  
