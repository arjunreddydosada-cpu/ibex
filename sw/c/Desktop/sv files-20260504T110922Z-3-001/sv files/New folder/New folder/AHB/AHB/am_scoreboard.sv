class am_scoreboard extends uvm_scoreboard;
          `uvm_component_utils(am_scoreboard)
	   am_seq_item req_que[$];
	   bit [31:0] score_mem[200];
	  virtual am_interface vif;
	  uvm_analysis_imp #(am_seq_item,am_scoreboard) mtx_export;

//constructor
	  function new(string name="am_scoreboard",uvm_component parent);
		  super.new(name,parent);
	  endfunction
 	  function void build_phase(uvm_phase phase);
           	super.build_phase(phase);
        	//req = am_seq_item::type_id::create("req",this);
        	mtx_export=new("mtx_export",this);
		 foreach(score_mem[i]) score_mem[i] = 32'hFFFF;
		//getting virtual interface
     	if(!uvm_config_db#(virtual am_interface)::get(this,"*","am_if",vif))
         `uvm_fatal("NO vif",{"virtual interface must be set for:", get_full_name(),"vif"});
     
     		endfunction
virtual	function void write(am_seq_item req);
           	 begin
                $display("SCB:: Pkt recived");
   		req.print();
		req_que.push_back(req);
  	
                     end
         
           endfunction
	
virtual task run_phase(uvm_phase phase);
    am_seq_item req;
    
    forever begin
      wait(req_que.size() > 0);
    	 req = req_que.pop_front();
      
      if(req.HWRITE) begin

        score_mem[req.HADDR] = {req.HWDATA.pop_front()};
        `uvm_info(get_type_name(),$sformatf("------ :: WRITE DATA       :: ------"),UVM_LOW)
        `uvm_info(get_type_name(),$sformatf("Addr: %0p",req.HADDR),UVM_LOW)
        `uvm_info(get_type_name(),$sformatf("Data: %0p",req.HWDATA),UVM_LOW)
        `uvm_info(get_type_name(),"------------------------------------",UVM_LOW)        
      end
      else if(!req.HWRITE) begin
        score_mem[req.HADDR] = {req.HRDATA.pop_front()};
	
          `uvm_info(get_type_name(),$sformatf("------ :: READ DATA Match :: ------"),UVM_LOW)
          `uvm_info(get_type_name(),$sformatf("Addr: %0p",req.HADDR),UVM_LOW)
          `uvm_info(get_type_name(),$sformatf("Expected Data: %0p Actual Data: %0p",score_mem[req.HADDR],req.HRDATA),UVM_LOW)
          `uvm_info(get_type_name(),"------------------------------------",UVM_LOW)
        end
        else begin
          `uvm_error(get_type_name(),"------ :: READ DATA MisMatch :: ------")
          `uvm_info(get_type_name(),$sformatf("Addr: %0p",req.HADDR),UVM_LOW)
          `uvm_info(get_type_name(),$sformatf("Expected Data: %0p Actual Data: %0p",score_mem[req.HADDR],req.HRDATA),UVM_LOW)
          `uvm_info(get_type_name(),"------------------------------------",UVM_LOW)
        end
     
    end
  endtask 

endclass
