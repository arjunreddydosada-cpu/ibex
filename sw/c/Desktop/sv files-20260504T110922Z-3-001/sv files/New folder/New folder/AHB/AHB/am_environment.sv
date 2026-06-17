class am_environment  extends uvm_env;
 
  	 `uvm_component_utils(am_environment);
 	  am_agent  agt;
	  am_scoreboard scb;
          ahb_slave_agent ahb_s_ag;
	  
function new(string name="am_environment", uvm_component parent);
      		super.new(name, parent);
   	endfunction
   	function void build_phase(uvm_phase phase);
        	 super.build_phase(phase);
		       agt=am_agent::type_id::create("agt",this);
			ahb_s_ag=ahb_slave_agent::type_id::create("ahb_s_ag",this);
			       
		      
		       scb=am_scoreboard::type_id::create("scb",this);
	endfunction
	function void connect_phase(uvm_phase phase);
		 super.connect_phase(phase);
		   agt.mon.mtx_port.connect(scb.mtx_export);
             
		endfunction
endclass
