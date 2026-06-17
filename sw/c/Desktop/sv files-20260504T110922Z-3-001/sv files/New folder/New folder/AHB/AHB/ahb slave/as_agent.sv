class ahb_slave_agent extends uvm_agent;
	
	`uvm_component_utils(ahb_slave_agent)


	ahb_slave_sequencer ahb_s_seqr;
	ahb_slave_driver ahb_s_drv;

	function new(string name = "ahb_slave_agent",uvm_component parent);
		super.new(name,parent);
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

	
			ahb_s_seqr = ahb_slave_sequencer::type_id::create("ahb_s_seqr",this);
			ahb_s_drv = ahb_slave_driver::type_id::create("ahb_s_drv",this);
	endfunction

	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);

			ahb_s_drv.seq_item_port.connect(ahb_s_seqr.seq_item_export);
	endfunction
endclass

