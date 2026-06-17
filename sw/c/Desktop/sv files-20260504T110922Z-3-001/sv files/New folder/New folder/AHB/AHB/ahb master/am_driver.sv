`define DRIVER_INTF vif.driver_cb

class am_driver extends uvm_driver#(am_seq_item);
	`uvm_component_utils(am_driver)
	`ifdef enable_callback
	`uvm_register_cb(am_driver,d_callback)
	`endif
	 virtual am_interface vif;
	
	 int count;

	function new(string name="am_driver",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db#(virtual am_interface)::get(this,"*","am_if",vif))
         	 `uvm_fatal("NO vif",{"virtual interface must be set for:", get_full_name(),"vif"});
     
		//get the virtual interface handle
	endfunction
	virtual task corrupt(am_seq_item req);
	`ifdef enable_callback
		`uvm_do_callbacks(am_driver,d_callback,corrupt(this,req))
		`endif
	endtask

	virtual task run_phase(uvm_phase phase);
		super.run_phase(phase);
		forever
		begin
		@(posedge vif.HCLK)
	  	
		if(vif.HRESET)
				begin
				$display("enters to reset");
				`DRIVER_INTF.HTRANS <= 0;
				`DRIVER_INTF.HSIZE <= 0;
				`DRIVER_INTF.HBURST <= 0;
				`DRIVER_INTF.HWRITE <= 0;
				`DRIVER_INTF.HADDR <= 0;
				`DRIVER_INTF.HWDATA <= 0;
				//vif.HRDATA<=0;
			

				end
				
		else
		begin
	
	                seq_item_port.get_next_item(req);
			$display("randomizing the sequence");
			req.print();
			corrupt(req);
			req.print();
			//$display("printing the sequence");
			`uvm_info(get_type_name(),$sformatf("write=%d",req.HWRITE),UVM_LOW)
			
		
			if(req.HWRITE)

			begin
	
			am_write(req);
		      //  $display("driver write done");
			end
			else
			begin
			am_read(req);
			 end
		
			seq_item_port.item_done();
			// $display("driver read done");
		  	
		end
	
	end
	endtask
virtual task am_write(input am_seq_item req);
          
	int count=1'b0;

	if(req.HADDR.size!=3'd0)
	begin
		while(count!=req.no_clk_cycles)
		begin
			if(count==0)
			begin//1
			   // $display("entering nonseqvential transfer");
                    `DRIVER_INTF.HTRANS <=2'b10;
					`DRIVER_INTF.HWRITE <= req.HWRITE;
				 	`DRIVER_INTF.HBURST<=req.HBURST;
				  	`DRIVER_INTF.HSIZE<=req.HSIZE;
					`DRIVER_INTF.HADDR<= req.HADDR.pop_front;
					`DRIVER_INTF.no_clk_cycles<=req.no_clk_cycles;
					`uvm_info(get_type_name(),$sformatf("driver::initial addr=%h",`DRIVER_INTF.HADDR),UVM_LOW);
				   	
				   	
				 wait(vif.HREADY);		
					if(vif.HREADY)
					begin//2
					  count=count+1;
					  @(posedge vif.HCLK);
                    end//2
					else
						$display("HREADY is LOW");

			end  //1
				else if (count ==(req.no_clk_cycles - 1))
				begin//3
					$display("last transafer ");
					`DRIVER_INTF.HTRANS <= 2'b00;
						`DRIVER_INTF.HADDR<= req.HADDR.pop_front;
					
					`DRIVER_INTF.HWDATA <= req.HWDATA.pop_front;
				`uvm_info(get_type_name(),$sformatf("driver::last addr=%h",`DRIVER_INTF.HADDR),UVM_LOW);
					
				`uvm_info(get_type_name(),$sformatf("driver::data=%h",`DRIVER_INTF.HWDATA),UVM_LOW);
					
					count = count+1;
				while(!vif.HREADY==1)
					begin//4
						@(posedge vif.HCLK);
					end//4

				end //3
				else
				begin//5
					$display("sequential transafer begins");
					`DRIVER_INTF.HTRANS <= 2'b11;
					`DRIVER_INTF.HADDR <= req.HADDR.pop_front;
					`DRIVER_INTF.HWDATA <= req.HWDATA.pop_front;
					`uvm_info(get_type_name(),$sformatf("driver::seq addr=%h",`DRIVER_INTF.HADDR),UVM_LOW);
					
					`uvm_info(get_type_name(),$sformatf("driver::data=%h",`DRIVER_INTF.HWDATA),UVM_LOW);
				
					count = count+1;


				while(!vif.HREADY==1)
					begin//6
						@(posedge vif.HCLK);
					end//6
					@(posedge vif.HCLK);
				end //6
			end  //end-while
		end //end-if
		else
		begin
			`DRIVER_INTF.HADDR <= 0;
			`DRIVER_INTF.HWDATA <= 0;
		end
	
	endtask


    virtual task am_read(input am_seq_item req);
          
	int count=1'b0;

	if(req.HADDR.size!=3'd0)
	begin
		while(count!=req.no_clk_cycles)
		begin
			if(count==0)
			begin//1
			   		`DRIVER_INTF.HWRITE <= req.HWRITE;
			   
                                   	`DRIVER_INTF.HTRANS <=2'b10;
				 	`DRIVER_INTF.HBURST<=req.HBURST;
				  	`DRIVER_INTF.HSIZE<=req.HSIZE;
					`DRIVER_INTF.HADDR<= req.HADDR.pop_front;
					`DRIVER_INTF.no_clk_cycles<=req.no_clk_cycles;
					`uvm_info(get_type_name(),$sformatf("driver::initial read addr=%h",`DRIVER_INTF.HADDR),UVM_LOW);
					
					
				wait(vif.HREADY);	
				  if(vif.HREADY)
				  begin//2
					  count=count+1;
					  @(posedge vif.HCLK);
                                   end//2
                                   	else
						$display("HREADY is LOW");

				end  //1
				else if (count ==(req.no_clk_cycles - 1))
				begin//3
					$display("last transafer ");
					`DRIVER_INTF.HTRANS <= 2'b00;
					`DRIVER_INTF.HADDR<= req.HADDR.pop_front;
					
					req.HRDATA <= {`DRIVER_INTF.HRDATA};
					`uvm_info(get_type_name(),$sformatf("driver::last read addr=%h",`DRIVER_INTF.HADDR),UVM_LOW);
					
					
					`uvm_info(get_type_name(),$sformatf("driver::last data=%h",`DRIVER_INTF.HRDATA),UVM_LOW);
					
					count = count+1;
				while(!vif.HREADY)
					begin//4
						@(posedge vif.HCLK);
					end//4

				end //3
				else
				begin//5
					$display("sequential transafer begins");
					`DRIVER_INTF.HTRANS <= 2'b11;
					`DRIVER_INTF.HADDR <= req.HADDR.pop_front;
					req.HRDATA = {`DRIVER_INTF.HRDATA};
					`uvm_info(get_type_name(),$sformatf("driver::seq read addr=%h",`DRIVER_INTF.HADDR),UVM_LOW);
					
					
					`uvm_info(get_type_name(),$sformatf("driver::seq data=%h",`DRIVER_INTF.HRDATA),UVM_LOW);
					
					

					count = count+1;
				//	$display("addr = %h ,data = %h ",vif.HADDR,vif.HWDATA,$time);

				while(!vif.HREADY)
					begin//6
						@(posedge vif.HCLK);
					end//6
					@(posedge vif.HCLK);
				end //6
			end  //end-while
		end //end-if
		else
		begin
			`DRIVER_INTF.HADDR <= 0;
			`DRIVER_INTF.HWDATA <= 0;
		end
	
	endtask




endclass
		
