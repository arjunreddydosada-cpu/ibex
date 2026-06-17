class ahb_slave_sequencer extends uvm_sequencer#(am_seq_item);
	`uvm_component_utils(ahb_slave_sequencer)


	function new(string name = "ahb_slave_sequencer",uvm_component parent);
		super.new(name,parent);
	endfunction
endclass

