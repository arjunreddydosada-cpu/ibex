`define MON_INTF vif.monitor_cb

class am_monitor extends uvm_monitor;
	`uvm_component_utils(am_monitor)
	  am_seq_item req;
	  virtual am_interface vif;
	 uvm_analysis_port #(am_seq_item)mtx_port;
	   logic[31:0] addr;
	
	function new(string name="am_monitor",uvm_component parent);
		super.new(name,parent);
	endfunction
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		req= am_seq_item::type_id::create("req",this);
		mtx_port=new("mtx_port",this);
		//get virtual interface
		if(!uvm_config_db#(virtual am_interface)::get(this,"*","am_if",vif))
         `uvm_fatal("NO vif",{"virtual interface must be set for:", get_full_name(),"vif"});
     
	endfunction
	virtual task run_phase(uvm_phase phase);
		super.run_phase(phase);
 		// $display("ahb_m_monitor run_phase");
        	`uvm_info(get_full_name(),"ahb_m_monitor write",UVM_LOW)
         	forever
			begin
            		@(posedge vif.HCLK)
				if(`MON_INTF.HWRITE)
			 		begin 
			 		$display("monitor::write=%d",`MON_INTF.HWRITE);
                 	 		ahb_m_tx();
		 			end
		 			else
           				ahb_m_rx();
            			 
			 end
         endtask

	task ahb_m_tx();
     	   int count=0;
		
		`uvm_info(get_type_name(),"----Monitor Write Logic ---Begins---",UVM_LOW);

		`uvm_info(get_type_name(),$sformatf("cycles=%d",vif.no_clk_cycles),UVM_LOW)
			while(count!= vif.no_clk_cycles)
			begin
				if(count == 0)
				begin
					$display("///Non_sequential transafer/////////");
					addr = {`MON_INTF.HADDR};
				`uvm_info(get_type_name(),$sformatf("Address0 = %h",addr),UVM_LOW)
					
					$cast(req.HTRANS,`MON_INTF.HTRANS);
					$cast(req.HBURST,`MON_INTF.HBURST);
					$cast(req.HSIZE,`MON_INTF.HSIZE);
					$cast(req.HWRITE,`MON_INTF.HWRITE);
					req.no_clk_cycles=`MON_INTF.no_clk_cycles;
					`uvm_info(get_type_name(),$sformatf("push1: no_of_cycles= %d",`MON_INTF.no_clk_cycles),UVM_LOW)

					
					`uvm_info(get_type_name(),$sformatf("Address1 = %h mode=%d",`MON_INTF.HADDR,req.HWRITE),UVM_LOW)
					`uvm_info(get_type_name(),$sformatf("push1: addr1 = %h",addr),UVM_LOW)
				
					if(vif.HREADY==1)
					begin
						count = count+1;
						@(posedge vif.HCLK);
					end
					else
					begin
						$display("HREADY is LOW");
						count= `MON_INTF.no_clk_cycles;
						@(posedge vif.HCLK);
						$cast(req.HTRANS,`MON_INTF.HTRANS);
					end
					
				end  //end-if
				else if (count ==(`MON_INTF.no_clk_cycles - 1))
				begin
					$display("last transafer ");
					$cast(req.HTRANS,`MON_INTF.HTRANS);
					req.HWDATA <= {`MON_INTF.HWDATA};
					$cast(req.HRESP,`MON_INTF.HRESP);  //from slave(for previous transfer)
					count = count+1;
				
					while(!vif.HREADY==1)
					begin
						@(posedge vif.HCLK);
					end

					req.HADDR <= {addr};

					`uvm_info(get_type_name(),$sformatf("-------last:monitor write---"),UVM_LOW)
					`uvm_info(get_type_name(),$sformatf("push:addr1 = %h",addr),UVM_LOW)
					`uvm_info(get_type_name(),$sformatf("push:data = %h",`MON_INTF.HWDATA),UVM_LOW)

					mtx_port.write(req);

				end //end-else_if
				else
				begin
					$display("sequential transafer begins");
					$cast(req.HTRANS,`MON_INTF.HTRANS);
					req.HWDATA <= {`MON_INTF.HWDATA};
					
					$cast(req.HRESP,`MON_INTF.HRESP);  //from slave(for previous transfer)
					count = count+1;
				
					req.HADDR <= {addr};

					`uvm_info(get_type_name(),$sformatf("-------seq:monitor write---"),UVM_LOW)
					`uvm_info(get_type_name(),$sformatf("push:addr1 = %h",addr),UVM_LOW)
					`uvm_info(get_type_name(),$sformatf("push:data = %h",`MON_INTF.HWDATA),UVM_LOW)
					
					mtx_port.write(req);

					addr <= {`MON_INTF.HADDR};
					`uvm_info(get_type_name(),$sformatf("after seq:addr2 = %h",addr),UVM_LOW)
			//		$display("trans=%d addr = %p data = %p at %d",`DRIVER_INTF.HTRANS,`DRIVER_INTF.HADDR,`DRIVER_INTF.HWDATA,$time);
					while(!vif.HREADY==1)
					begin
						@(posedge vif.HCLK);
					end
					@(posedge vif.HCLK);
				end //end-else
			end  //end-while
	//	end //end-if
	//	else
	//	begin
		//	`DRIVER_INTF.HADDR <= 0;
		//	`DRIVER_INTF.HWDATA <= 0;
	//	end
	endtask


 task ahb_m_rx();
     	   int count=0;
	 
		`uvm_info(get_type_name(),"----Monitor read Logic ---Begins---",UVM_LOW);

		`uvm_info(get_type_name(),$sformatf("cycles=%d",`MON_INTF.no_clk_cycles),UVM_LOW)
			while(count!= `MON_INTF.no_clk_cycles)
			begin
				if(count == 0)
				begin
					$display("///Non_sequential transafer/////////");
					addr = {vif.HADDR};
					$cast(req.HTRANS,`MON_INTF.HTRANS);
					$cast(req.HBURST,`MON_INTF.HBURST);
					$cast(req.HSIZE,`MON_INTF.HSIZE);
					$cast(req.HWRITE,`MON_INTF.HWRITE);
					req.no_clk_cycles=`MON_INTF.no_clk_cycles;
					`uvm_info(get_type_name(),$sformatf("push1: no_of_cycles= %d",`MON_INTF.no_clk_cycles),UVM_LOW)

					`uvm_info(get_type_name(),$sformatf("Address1 = %h mode = %d",`MON_INTF.HADDR,req.HWRITE),UVM_LOW)
					`uvm_info(get_type_name(),$sformatf("push1: addr1 = %h",addr),UVM_LOW)
				
	
				//	wait(intf.monitor_cb.HREADY);
					if(vif.HREADY==1)
					begin
						count = count+1;
						@(posedge vif.HCLK);

					end
					else
					begin
						$display("HREADY is LOW");
						count = `MON_INTF.no_clk_cycles;
						@(posedge vif.HCLK);
						$cast(req.HTRANS,`MON_INTF.HTRANS);
					end
					
				end  //end-if
				else if (count ==(vif.no_clk_cycles))
				begin
					$display("last transafer ");
					$cast(req.HTRANS,`MON_INTF.HTRANS);
					req.HRDATA <= {`MON_INTF.HRDATA};
					$cast(req.HRESP,`MON_INTF.HRESP);  //from slave(for previous transfer)
					count = count+1;
				
					while(!vif.HREADY==1)
					begin
						@(posedge vif.HCLK);
					end

					req.HADDR <= {addr};

					`uvm_info(get_type_name(),$sformatf("-------last:monitor write---"),UVM_LOW)
					`uvm_info(get_type_name(),$sformatf("push:addr1 = %h",addr),UVM_LOW)
					`uvm_info(get_type_name(),$sformatf("push:data = %h",`MON_INTF.HRDATA),UVM_LOW)

					mtx_port.write(req);


				end //end-else_if
				else
				begin
					$display("sequential transafer begins");
					$cast(req.HTRANS,`MON_INTF.HTRANS);
					req.HRDATA <= {`MON_INTF.HRDATA};
					
					$cast(req.HRESP,`MON_INTF.HRESP);  //from slave(for previous transfer)
					count= count+1;
					req.HADDR <= {addr};

					`uvm_info(get_type_name(),$sformatf("-------seq:monitor write---"),UVM_LOW)
					`uvm_info(get_type_name(),$sformatf("push:addr1 = %h",addr),UVM_LOW)
					`uvm_info(get_type_name(),$sformatf("push:data = %h",`MON_INTF.HRDATA),UVM_LOW)
					
					mtx_port.write(req);


					addr <= {`MON_INTF.HADDR};
					`uvm_info(get_type_name(),$sformatf("after seq:addr2 = %h",addr),UVM_LOW)

					while(!vif.HREADY==1)
					begin
						@(posedge vif.HCLK);
					end
					@(posedge vif.HCLK);
				end //end-else
			end  //end-while

	endtask
endclass

