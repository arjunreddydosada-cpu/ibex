
class axi_slave_driver extends uvm_driver#(axi_tx);
   `uvm_component_utils(axi_slave_driver)
	
axi_tx  wr_tx[int];//why associative array with int data type ?
	                //user can choose which location needs to be access
						 //with int data type because any transaction can be identify using id(awid/wid/bid..)
						 //where id is a integer number so we can choose int data type
axi_tx  rd_tx[int];
int count;
bit [7:0] byte_count;
bit [3:0] response_id;
bit [3:0] temp_read_id;
reg [7:0] mem[1000];
int k; //k must be int type.
bit [31:0] wrap_boundary_address;
bit [31:0] upper_boundary_address;
	
bit solve_warning_for_first_method;
	
	
function new(string name="",uvm_component parent=null);
   super.new(name,parent);
endfunction
	
virtual axi_interface svif;
	
function void build_phase(uvm_phase phase);
   super.build_phase(phase);
	if(!uvm_config_db#(virtual axi_interface)::get(this,"","vif",svif))
	`uvm_fatal("[VIF Error]","From axi_slave_driver")
endfunction
	
// Actual AXI Operations.
task run_phase(uvm_phase phase);
	super.run_phase(phase);
	forever 
		 begin//forever:begin
			@(posedge svif.aclk);
			if(svif.aresetn==0) 
			begin//svif.aresetn==0:begin
            //Make sure all the output signals or signals from slave to master forced to some default value	
            svif.awready <= 1'bx;
            svif.wready  <= 1'bx;
            svif.bid     <= 4'bxxxx;
            svif.bresp   <= 2'bxx;
            svif.bvalid  <= 1'bx;
            svif.arready <= 1'bx;
            svif.rdata   <= 32'hxxxx_xxxx;
            svif.rid     <= 4'bxxxx;
            svif.rvalid  <= 1'bx;
            svif.rlast   <= 1'bx;
            svif.rresp   <= 2'bxx;		
            foreach (svif.wdata[j])   if (j % 8 == 0) byte_count++;//or
				//temp_variable=$size(svif.wdata);
            for(int i=0; i<1000; i++) mem[i]=0;
			end//svif.aresetn==0:end
			else//svif.aresetn==1; as it comes out of reset
			begin//svif.aresetn==1:begin
			   //slave driver actual working state
				//1.WRITE ADDRESS CHANNEL
				if(svif.awvalid==0)  svif.awready <= 1'b0; 
				//2.WRITE DATA CHANNEL
				if(svif.wvalid==0)   svif.wready  <= 1'b0; 
				//3.WRITE RESPONSE CHANNEL
				if(svif.bready==0)   svif.bvalid  <= 1'b0; 
				//4.READ ADDRESS CHANNEL
				if(svif.arvalid==0)  svif.arready <= 1'b0; 
				//5.READ DATA+RESPONSE CHANNEL
				if(svif.rready==0)   svif.rvalid  <= 1'b0; 
							
         fork							
				//1.WRITE ADDRESS CHANNEL
				if(svif.awvalid==1)  			
				begin//svif.awvalid==1:begin
					svif.awready <= 1'b1; 
					wr_tx[svif.awid] = new();
					wr_tx[svif.awid].awid    = svif.awid; 
					wr_tx[svif.awid].awaddr  = svif.awaddr; 
					wr_tx[svif.awid].awlen   = svif.awlen; 
					wr_tx[svif.awid].awsize  = svif.awsize; 
					wr_tx[svif.awid].awburst = svif.awburst;  
					wr_tx[svif.awid].awprot  = svif.awprot; 
					wr_tx[svif.awid].awcache = svif.awcache; 
					wr_tx[svif.awid].awlock  = svif.awlock; 
				end//svif.awvalid==1:end
								
				//2.WRITE DATA CHANNEL
				if(svif.wvalid==1)   
				begin//svif.wvalid==1:begin
				   svif.wready <= 1'b1; 
									
//--------------**************AXI INCR TXN.**************--------------

					if(wr_tx[svif.wid].awburst==1) 
					begin//wr_tx[svif.wid].awburst==1:begin
						//Slave need to know how many beats of data master is sending 
						for(int i=0;i<=wr_tx[svif.wid].awlen;i++)
						begin//for(int i=0;i<=wr_tx[svif.wid].awlen;i++):begin
							@(posedge svif.aclk);//Main Fix.
							`uvm_info("WDC:Increment write Txn.",$sformatf("beat_number=%0d, start_addr=%0d, current_beat_data=%0h, wstrb=%0b, byte_count=%0d",i, wr_tx[svif.wid].awaddr,svif.wdata,svif.wstrb,byte_count),UVM_MEDIUM)
							//foreach (svif.wdata[j])   if (j % 8 == 0) byte_count++;//or
							//temp_variable=$size(svif.wdata);
					   case(wr_tx[svif.wid].awsize)
						0  :  begin //1 byte is active in each beat 
									count=0;
									for(int i=0; i<128; i++)
									begin 
										if(svif.wstrb[i]==1)
										begin //i=0   i=1 i=2
											mem[wr_tx[svif.wid].awaddr + count] = svif.wdata[i*8 +: 8];
											count=count+1;	
										end 
									end 
						         wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr - (wr_tx[svif.wid].awaddr % byte_count);
								   //wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr - (wr_tx[svif.wid].awaddr % (temp_variable/8);
								   wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr + byte_count;   
                        end																		                           
						1  :  begin //2 bytes are active i each beat --128 diffrent lines 
				               count=0;
				               for(int i=0; i<128; i++)
									begin 
					               if(svif.wstrb[i]==1)
										begin //i=0   i=1 i=2
					                  mem[wr_tx[svif.wid].awaddr + count] = svif.wdata[i*8 +: 8];
					                  count=count+1;	
					               end 
				               end 				                             
                           wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr - (wr_tx[svif.wid].awaddr % byte_count);
			                  wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr + byte_count;
                        end															
						2  :  begin //2 bytes are active i each beat --128 diffrent lines 
				               count=0;
				               for(int i=0; i<128; i++)
									begin 
					               if(svif.wstrb[i]==1)
										begin //i=0   i=1 i=2
					                  mem[wr_tx[svif.wid].awaddr + count] = svif.wdata[i*8 +: 8];
										   `uvm_info("axi_slv_drv",$sformatf("Slave Memory recieved[%0d]=%0h | count=%0d",wr_tx[svif.wid].awaddr+count,mem[wr_tx[svif.wid].awaddr+count],count),UVM_HIGH)
					                  count=count+1;		    
					               end 
				               end 
				               `uvm_info("axi_slv_drv",$sformatf("byte_count=%0d",byte_count),UVM_HIGH)
                           wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr - (wr_tx[svif.wid].awaddr % byte_count);
			                  wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr + byte_count;
								end
						3  :  begin //2 bytes are active i each beat --128 diffrent lines 
				               count=0;
				               for(int i=0; i<128; i++)
					            begin 
					               if(svif.wstrb[i]==1)
										begin //i=0   i=1 i=2
					                  mem[wr_tx[svif.wid].awaddr + count] = svif.wdata[i*8 +: 8];
					                  count=count+1;	
					               end 
				               end 				                                 
                           wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr - (wr_tx[svif.wid].awaddr % byte_count);
			                  wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr + byte_count;
						      end
						4  :  begin //2 bytes are active i each beat --128 diffrent lines 
				               count=0;
				               for(int i=0; i<128; i++)
									begin 
					               if(svif.wstrb[i]==1)
										begin //i=0   i=1 i=2
					                  mem[wr_tx[svif.wid].awaddr + count] = svif.wdata[i*8 +: 8];
					                  count=count+1;	
					               end 
				               end 				                                
                           wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr - (wr_tx[svif.wid].awaddr % byte_count);
			                  wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr + byte_count;
			               end
						5  :  begin //2 bytes are active i each beat --128 diffrent lines 
				               count=0;
				               for(int i=0; i<128; i++)
									begin 
					               if(svif.wstrb[i]==1)
										begin //i=0   i=1 i=2
					                  mem[wr_tx[svif.wid].awaddr + count] = svif.wdata[i*8 +: 8];
					                  count=count+1;	
					               end 
		                     end 				                                 
                           wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr - (wr_tx[svif.wid].awaddr % byte_count);
			                  wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr + byte_count;
								end
						6  :  begin //2 bytes are active i each beat --128 diffrent lines 
				               count=0;
				               for(int i=0; i<128; i++)
									begin 
					               if(svif.wstrb[i]==1)
									   begin //i=0   i=1 i=2
					                  mem[wr_tx[svif.wid].awaddr + count] = svif.wdata[i*8 +: 8];
					                  count=count+1;	
					               end 
				               end 				                                 
                           wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr - (wr_tx[svif.wid].awaddr % byte_count);
			                  wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr + byte_count;
								end
						7  :  begin //2 bytes are active i each beat --128 diffrent lines 
				               count=0;
				               for(int i=0; i<128; i++)
									begin 
					               if(svif.wstrb[i]==1)
										begin //i=0   i=1 i=2
					                  mem[wr_tx[svif.wid].awaddr + count] = svif.wdata[i*8 +: 8];
					                  count=count+1;	
					               end 
				               end 		                                 
                           wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr - (wr_tx[svif.wid].awaddr % byte_count);
			                  wr_tx[svif.wid].awaddr = wr_tx[svif.wid].awaddr + byte_count;
								end
					   endcase
													
	               //every beat will check wlast high or not, at any clock cycle wlast is high thn eill store wid to response_id		
						if(svif.wlast==1)
						begin //last beat of data 
						   response_id=svif.wid;
						end
											
                  if(svif.awvalid==1)  
						 begin
						   svif.awready <= 1'b1; 
							wr_tx[svif.awid] = new();
							wr_tx[svif.awid].awid    = svif.awid; 
							wr_tx[svif.awid].awaddr  = svif.awaddr; 
							wr_tx[svif.awid].awlen   = svif.awlen; 
							wr_tx[svif.awid].awsize  = svif.awsize; 
							wr_tx[svif.awid].awburst = svif.awburst;  
							wr_tx[svif.awid].awprot  = svif.awprot; 
							wr_tx[svif.awid].awcache = svif.awcache; 
							wr_tx[svif.awid].awlock  = svif.awlock; 
						 end											
                  end//for(int i=0;i<=wr_tx[svif.wid].awlen;i++):end
								
						//3.WRITE RESPONSE CHANNEL
						if(svif.bready==1)//master is ready to recive response
						begin
							svif.bvalid  <= 1'b1; //slave also ready to send response 
							//bid and bresp from slave						
							svif.bresp<=2'b00;//ok response 
							svif.bid<=response_id;
							@(posedge svif.aclk);	
                     svif.bresp<=2'bzz;//ok response 
							svif.bid<=4'bzzzz;										
						end
					end//wr_tx[svif.wid].awburst==1:end
								
								
//--------------**************AXI WRAP TXN.**************--------------

									
								
				end//svif.wvalid==1:end--->THIS IS END OF WRITE DATA AND WRITE RESPONSE CHANNEL
								
								
				//4.READ ADDRESS CHANNEL
				if(svif.arvalid==1)  
				begin
					svif.arready <= 1'b1;
					rd_tx[svif.arid]=new();
					rd_tx[svif.arid].araddr=svif.araddr; 
					rd_tx[svif.arid].arlen=svif.arlen;
					rd_tx[svif.arid].arsize=svif.arsize;
					rd_tx[svif.arid].arcache=svif.arcache;
					rd_tx[svif.arid].arprot=svif.arprot;
					rd_tx[svif.arid].arlock=svif.arlock;
					rd_tx[svif.arid].arburst=svif.arburst;
					rd_tx[svif.arid].arid=svif.arid;									
				end
								
								
				//5.READ DATA+RESPONSE CHANNEL
				if(svif.rready==1)   
				begin//svif.rready==1:begin
			      svif.rvalid <= 1'b1; 
					if(rd_tx.size()>0)//if some read address is avilable then only need to send read data 
					begin//rd_tx.size()>0:begin 
		            solve_warning_for_first_method=rd_tx.first(temp_read_id);
	               //read incriment
						if(rd_tx[temp_read_id].arburst==1)
						begin//rd_tx[temp_read_id].arburst==1:begin  
						   //how many beats of data need to send from memeory 
							for(int i=0; i<=rd_tx[temp_read_id].arlen; i++)
							begin//for(int i=0; i<=rd_tx[temp_read_id].arlen; i++):begin 
							//what is the size of beat 
							case(rd_tx[temp_read_id].arsize)
								0:begin 
								  end 
								1:begin 
								  end
								2:begin //rdata 128 bytes awize=2 only 4 bytes are active 
		                      //convert unaligned address to aligned address 
	                         rd_tx[temp_read_id].araddr= rd_tx[temp_read_id].araddr - (rd_tx[temp_read_id].araddr % (2** rd_tx[temp_read_id].arsize)); 		   
								    count=0;
									 for(int i=0; i<(2** rd_tx[temp_read_id].arsize) ; i++)
									 begin //4times 															
										svif.rdata[i*8 +: 8] <= mem[rd_tx[temp_read_id].araddr + count]; 
										count=count+1;	
									 end 
									 svif.rid<=temp_read_id;//
									 svif.rresp<=2'b00;//ok response 
									 if(i == rd_tx[temp_read_id].arlen) 
									 begin
										svif.rlast<=1;
										@(posedge svif.aclk);
										svif.rresp<=2'bzz;
									 end
								 end 
								3:begin 
								  end 
								4:begin 
								  end 
								5:begin 
								  end 
								6:begin 
								  end 
								7:begin 
								  end
	                  endcase 
				         //next beat start address 
			            rd_tx[temp_read_id].araddr = rd_tx[temp_read_id].araddr + (2** rd_tx[temp_read_id].arsize);	 // addr =0 +4=4   8
						   @(posedge svif.aclk);//between one beat to anothe beat making one clock cycle delay need to check every posedge of clock arvalid is high or not 	
                     svif.rlast<=0;								
							if(svif.arvalid==1)
							begin //master sending valid read address & co ntrol information 
								svif.arready<=1;//slave also ready to recive read request
								rd_tx[svif.arid]=new();//rd_tx[20] size is 3 
								rd_tx[svif.arid].araddr=svif.araddr; 
								rd_tx[svif.arid].arlen=svif.arlen;
								rd_tx[svif.arid].arsize=svif.arsize;
								rd_tx[svif.arid].arcache=svif.arcache;
								rd_tx[svif.arid].arprot=svif.arprot;
								rd_tx[svif.arid].arlock=svif.arlock;
								rd_tx[svif.arid].arburst=svif.arburst;
								rd_tx[svif.arid].arid=svif.arid;
							end
	               end//for(int i=0; i<=rd_tx[temp_read_id].arlen; i++):end
               end//rd_tx[temp_read_id].arburst==1:end
	            rd_tx.delete(temp_read_id);//delete id 5 information from array 
              end//rd_tx.size()>end 
            end//svif.rready==1:end
															
	      join				
							
      end//end_of_aresetn==1_begin					
   end//end_of_forever_begin
endtask

endclass