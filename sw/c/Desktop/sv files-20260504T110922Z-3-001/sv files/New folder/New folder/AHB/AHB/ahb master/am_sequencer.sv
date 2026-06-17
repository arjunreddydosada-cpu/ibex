class am_sequencer extends uvm_sequencer#(am_seq_item);
	`uvm_component_utils(am_sequencer)
	function new(string name="am_sequencer",uvm_component parent);
		super.new(name,parent);
	endfunction
endclass 
