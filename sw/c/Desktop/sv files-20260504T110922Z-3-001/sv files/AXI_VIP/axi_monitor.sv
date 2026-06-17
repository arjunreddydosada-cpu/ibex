
class axi_monitor extends uvm_monitor;
	`uvm_component_utils(axi_monitor)
	
	function new(string name="", uvm_component parent=null);
		super.new(name,parent);
	endfunction 

	//tlm handel creation 
	uvm_analysis_port#(axi_tx)   mon_tlm;
	//tlm object creation 
	//put and get method 

endclass
