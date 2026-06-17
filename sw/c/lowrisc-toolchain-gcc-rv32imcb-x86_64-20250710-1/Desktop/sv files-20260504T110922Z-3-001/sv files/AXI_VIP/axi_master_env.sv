
class axi_master_env extends uvm_env;

	`uvm_component_utils(axi_master_env)
	
	function new(string name="", uvm_component parent=null);
		super.new(name,parent);
	endfunction 

	//we need to include master_agent coverage & scorebaod
	axi_master_agent magent;
	axi_coverage     cov;
	axi_scoreboard   scb;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		magent=axi_master_agent::type_id::create("magent",this);
		cov=axi_coverage::type_id::create("cov",this);
		scb=axi_scoreboard::type_id::create("scb",this);
	endfunction 
endclass 


