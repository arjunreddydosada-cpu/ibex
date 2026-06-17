`define S_DRIVER_INTF vif.slave_cb

class ahb_slave_driver extends uvm_driver#(am_seq_item);
	`uvm_component_utils(ahb_slave_driver)

	virtual am_interface vif;
	am_seq_item sreq;
	logic [31:0] addr,data,r_addr;
	logic [31:0]slave1[3:0][255:0];

	//logic [31:0]slave2[0:1][255:0];
	
	int i;
	logic [7:0] m_index;
	logic [31:0] slave_address1 = 32'h0000_0000; // base address
	logic [31:0] slave_offset1  = 32'h0000_03ff; //depth of memory
//	logic [31:0] slave_address2 = 32'h0000_0100; // base address
//	logic [31:0] slave_offset2 = 32'h0000_01ff; //depth of memory


	function new(string name = "ahb_slave_driver",uvm_component parent);
		super.new(name,parent);
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		//get the virtual interface handle
		if(!uvm_config_db#(virtual am_interface)::get(this,"*","am_if",vif))
         	 `uvm_fatal("NO vif",{"virtual interface must be set for:", get_full_name(),"vif"});
	 
	   
	 	sreq = am_seq_item::type_id::create("sreq");
		foreach(slave1[i,j]) slave1[i][j] = 0;
		//foreach(slave2[i,j]) slave2[i][j] = 0;
	
	//	foreach(mem[i]) mem[i] = 32'h00;
	
	endfunction

	virtual task run_phase(uvm_phase phase);
		super.run_phase(phase);
		
	forever
		begin
			
			@(posedge vif.HCLK)
			if(vif.HRESET)
			begin
				$display("Slave Driver Reset ---Begins---");
				`S_DRIVER_INTF.HRESP <= 0;
				`S_DRIVER_INTF.HRDATA <= 0;
				//`S_DRIVER_INTF.HREADY <= 1;
				
				$display("Slave Driver Reset ---Ends---");
			end
			else 
			begin 
			if(vif.HWRITE)
				begin
					write_to_memory();
				end
				else
				begin
					read_from_memory();
				end
			
			end
			
		end
	endtask
	
	
	task write_to_memory;
	
	      i=0;
	       	while(i != vif.no_clk_cycles)
			begin
				if(i == 0)
				begin
					 addr <=vif.HADDR;
					 i++;
					 @(posedge vif.HCLK);
			
				end  //end-if
				else if (i ==(vif.no_clk_cycles)-1)
				begin
				
					data = vif.HWDATA;

					write(addr,data);
					i++;
	
				end //end-else_if
				else
				begin
					data = vif.HWDATA;
					write(addr,data);
					i++;
					addr <= vif.HADDR;
					@(posedge vif.HCLK);
				end //end-else
			end  //end-while

	endtask :write_to_memory

task write(input int addr,data);
			`uvm_info(get_type_name(),"wite to memory--write()",UVM_LOW)
			`uvm_info(get_type_name(),$sformatf("write:-addr=%h",addr),UVM_LOW)
			`uvm_info(get_type_name(),$sformatf("write:-data=%h",data),UVM_LOW)

			if ((addr  >= slave_address1) && (addr <= slave_address1 + slave_offset1))
			begin
				if(addr[10:8] == 3'h0)   //address belongs to slave1 - row0
				begin
				
						m_index = addr[7:0];

						slave1[0][m_index] = data;
						`S_DRIVER_INTF.HRESP <= 0;  //OKAY
				end
				else if(addr[10:8] == 3'h1)  //row1
				begin
						m_index = addr[7:0];
						`uvm_info(get_type_name(),$sformatf("4addr[7:0] =%h m_index = %h",addr[7:0],m_index),UVM_LOW)
	
						slave1[1][m_index] = data;
						`S_DRIVER_INTF.HRESP <= 0;  //OKAY
						`uvm_info(get_type_name(),$sformatf("5data = %h",data),UVM_LOW)
						`uvm_info(get_type_name(),$sformatf("6slave1[10:8][m_index] = %h",slave1[1][m_index]),UVM_LOW)

				end

				else if(addr[10:8] == 3'h2)  //row2
				begin
						m_index = addr[7:0];
						`uvm_info(get_type_name(),$sformatf("4addr[7:0] =%h m_index = %h",addr[7:0],m_index),UVM_LOW)
	
						slave1[2][m_index] = data;
						`S_DRIVER_INTF.HRESP <= 0;  //OKAY
						`uvm_info(get_type_name(),$sformatf("5data = %h",data),UVM_LOW)
						`uvm_info(get_type_name(),$sformatf("6slave1[10:8][m_index] = %h",slave1[2][m_index]),UVM_LOW)

				end
				else if(addr[10:8] == 3'h3)  //row3
				begin
						m_index = addr[7:0];
						`uvm_info(get_type_name(),$sformatf("4addr[7:0] =%h m_index = %h",addr[7:0],m_index),UVM_LOW)
	
						slave1[3][m_index] = data;
						`S_DRIVER_INTF.HRESP <= 0;  //OKAY
						`uvm_info(get_type_name(),$sformatf("5data = %h",data),UVM_LOW)
						`uvm_info(get_type_name(),$sformatf("6slave1[10:8][m_index] = %h",slave1[3][m_index]),UVM_LOW)

				end
			end  //slave1
			
			else
			begin

				`uvm_info(get_type_name(),"wite to memory--INVALID ADDRESS------",UVM_LOW)

				//2 clock cycles of ERROR resonse and
				`S_DRIVER_INTF.HRESP <= 1;  //ERROR
				vif.HREADY <= 0;
				//@(posedge vif.HCLK)
				`S_DRIVER_INTF.HRESP <= 1;  //ERROR
				vif.HREADY <= 1;

				//@(posedge vif.HCLK)
				`S_DRIVER_INTF.HRESP <= 0;  //OKAY
			
			end
			
		endtask

	task read_from_memory;
	i = 0;
	       	while(i != vif.no_clk_cycles)
			begin
				if(i == 0)
				begin
					 r_addr =vif.HADDR;
					 i++;
			
				end  //end-if
				else if (i ==(vif.no_clk_cycles)-1)
				begin
						read(r_addr);
						i++;
			

				end //end-else_if
				else
				begin
					read(r_addr);
					i++;
					r_addr <= vif.HADDR;
				end //end-else
			end  //end-while
			
	endtask :read_from_memory

	task read(input int r_addr);

		if ((r_addr  >= slave_address1) && (r_addr < slave_address1 + slave_offset1))
			begin
				if(r_addr[10:8] == 3'h0)   //address belongs to slave1 row0
				begin
			m_index = r_addr[7:0];
						
						vif.HRDATA <= slave1[0][m_index];
					
						if(slave1[0][m_index] == 32'h00)
						begin
							`uvm_info(get_type_name(),$sformatf("DATA not available :%h at addr = %h",slave1[0][m_index],r_addr),UVM_LOW)
							`S_DRIVER_INTF.HRESP <= 1;  //ERROR
						end
						else
							`S_DRIVER_INTF.HRESP <= 0;  //OKAY	
				end
				else if(r_addr[10:8] == 3'h1)  //row1
				begin

				
			
						m_index = r_addr[7:0];
						`uvm_info(get_type_name(),$sformatf("4r_addr[7:0] =%h m_index = %h",r_addr[7:0],m_index),UVM_LOW)
	
						vif.HRDATA <= slave1[1][m_index];
							if(slave1[1][m_index] == 32'h00)
						begin
							`uvm_info(get_type_name(),$sformatf("DATA not available :%h at addr = %h",slave1[1][m_index],r_addr),UVM_LOW)
							`S_DRIVER_INTF.HRESP <= 1;  //ERROR
						end
						else
							`S_DRIVER_INTF.HRESP <= 0;  //OKAY

						`uvm_info(get_type_name(),$sformatf("51r_addr = %h",r_addr),UVM_LOW)
						`uvm_info(get_type_name(),$sformatf("5data = %h",vif.HRDATA),UVM_LOW)
						`uvm_info(get_type_name(),$sformatf("6slave1[10:8][m_index] = %h",slave1[1][m_index]),UVM_LOW)

				end

				else if(r_addr[10:8] == 3'h2)  //row2
				begin

						m_index = r_addr[7:0];
						`uvm_info(get_type_name(),$sformatf("4r_addr[7:0] =%h m_index = %h",r_addr[7:0],m_index),UVM_LOW)
	
					         vif.HRDATA <= slave1[2][m_index];
							if(slave1[2][m_index] == 32'h00)
						begin
							`uvm_info(get_type_name(),$sformatf("DATA not available :%h at addr = %h",slave1[2][m_index],r_addr),UVM_LOW)
							`S_DRIVER_INTF.HRESP <= 1;  //ERROR
						end
						else
							`S_DRIVER_INTF.HRESP <= 0;  //OKAY

						`uvm_info(get_type_name(),$sformatf("51r_addr = %h",r_addr),UVM_LOW)
						`uvm_info(get_type_name(),$sformatf("5data = %h",vif.HRDATA),UVM_LOW)
						`uvm_info(get_type_name(),$sformatf("6slave1[10:8][m_index] = %h",slave1[2][m_index]),UVM_LOW)

				end

				else if(r_addr[10:8] == 3'h3)  //row3
				begin

				
						m_index = r_addr[7:0];
						`uvm_info(get_type_name(),$sformatf("4r_addr[7:0] =%h m_index = %h",r_addr[7:0],m_index),UVM_LOW)
	
						vif.HRDATA <= slave1[3][m_index];
							if(slave1[3][m_index] == 32'h00)
						begin
							`uvm_info(get_type_name(),$sformatf("DATA not available :%h at addr = %h",slave1[3][m_index],r_addr),UVM_LOW)
							`S_DRIVER_INTF.HRESP <= 1;  //ERROR
						end
						else
							`S_DRIVER_INTF.HRESP <= 0;  //OKAY

						`uvm_info(get_type_name(),$sformatf("51r_addr = %h",r_addr),UVM_LOW)
						`uvm_info(get_type_name(),$sformatf("5data = %h",vif.HRDATA),UVM_LOW)
						`uvm_info(get_type_name(),$sformatf("6slave1[10:8][m_index] = %h",slave1[3][m_index]),UVM_LOW)

				end
		
			end  //slave1
	
		else
			begin
				`uvm_info(get_type_name(),"read from memory--INVALID ADDRESS------",UVM_LOW)
					//2 clock cycles of ERROR resonse and
				`S_DRIVER_INTF.HRESP <= 1;  //ERROR
				vif.HREADY <= 0;
			//	@(posedge vif.HCLK)
				`S_DRIVER_INTF.HRESP <= 1;  //ERROR
				vif.HREADY <= 1;

				//@(posedge vif.HCLK)
				`S_DRIVER_INTF.HRESP <= 0;  //OKAY
			end
		endtask

endclass



