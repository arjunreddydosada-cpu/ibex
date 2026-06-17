class am_agent extends uvm_agent;
 	`uvm_component_utils(am_agent)
   	 am_sequencer sqr;
   	 am_driver drv;
  	 am_monitor mon;
   	
   function new(string name="am_agent", uvm_component parent);
           	super.new(name, parent);
   	endfunction
	//////////////===========build phase================////////////////
   	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		mon=am_monitor::type_id::create("mon",this);
		if(get_is_active()==UVM_ACTIVE)//active agent
		begin
			drv=am_driver::type_id::create("drv",this);
			sqr=am_sequencer::type_id::create("sqr",this);
	        end
	endfunction
	/////////////////==========connect_phase===============//////////////
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
	    	if(get_is_active()==UVM_ACTIVE)
			begin
			//driver sequencer connection
			drv.seq_item_port.connect(sqr.seq_item_export);
			end
       endfunction
endclass

