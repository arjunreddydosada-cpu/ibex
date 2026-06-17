
class axi_master_driver extends uvm_driver#(axi_tx);

	`uvm_component_utils(axi_master_driver)
	
	int k;
	axi_tx wr_pkt[int];//to achieve OOOT
	
	function new(string name="", uvm_component parent=null);
		super.new(name,parent);
	endfunction 

	//getting pointed virtual interface from top module 
	virtual axi_interface mvif;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	   if(!uvm_config_db#(virtual axi_interface)::get(this,"","vif",mvif))
		`uvm_fatal("[VIF Error]","From axi_master_driver")
	endfunction

   task run_phase(uvm_phase phase);
      super.run_phase(phase);
	   forever begin 
			 @(posedge mvif.aclk);//1st clock 
			 //we need to get all request from sequencer 
			 seq_item_port.get_next_item(req);//gettingreq.awaddr=2 req.awlen=3  req.awsize=1 
			 
			 //put all inormation into interface  //w.r.t channels  
			 driver_to_interface(req);
			 
			 //send response to sequencer 
			 seq_item_port.item_done();
		 	end//end_of_forever_begin
      endtask//endtask_of_run_phase

   task driver_to_interface(axi_tx req);
	  if(req.wr_rd==WRITE_ONLY)begin
		 //write address channel
		 //if(req.awvalid==1)//OOOT
		 if(req.awvalid==1 && req.wvalid==0)//Needed for over-laping Txn. else u comment this line.
		 write_address_channel(req);
		 //write data channel 
		 if(req.wvalid==1) begin//OOOT or //Needed for over-laping Txn. else u comment this line.
		 write_data_channel(req);
		 //write response channel
		 write_response_channel(req);  
		 end
	  end
	 
	  if(req.wr_rd==READ_ONLY)begin 
		  //read address channel
		  read_address_channel(req);
		  //read data channel
		  read_data_channel(req);
	  end
	  
	  if(req.wr_rd==WRITE_THEN_READ)begin
		  //write address
		  write_address_channel(req);
		  //write data chann
		  write_data_channel(req);
		  //write response channel
		  write_response_channel(req);
		  //read address channel
		  read_address_channel(req);
		  //read data channel
		  read_data_channel(req);
	  end
	  
	  if(req.wr_rd==WRITE_PARALLEL_READ)begin 
		  fork
			  begin
			     //write address channel
				  write_address_channel(req);
				  //write data channel 
				  write_data_channel(req);
				  //write response channel
				  write_response_channel(req);  
			  end
		     begin 
		        //read address channel
		        read_address_channel(req);
		        //read data channel
		        read_data_channel(req);
		     end
	     join 
	  end
	  endtask //driver_to_interface

	  task write_address_channel(axi_tx req);
	  
	      case(req.awsize)
				 0:begin end
				 1:begin end
				 2:begin//awsize=2
						  //if address is aligned then all bytes are active hence wstrb=4'b1111
						  req.wstrb=4'hf;//for any type of request, assuming all bytes are active 
						
						  //if address is unligned then from 1stbyte or 2nd or 3rdbyte may active never 0th byte
						  //Note: simulator executes this if block code only when awaddr is unaligned
						  if(req.awaddr % (2** req.awsize) !=0)
						     begin //unaligned address case conditon true      
				             k = req.awaddr % (2**req.awsize);//2%4=2
							    for(int i=0; i<k; i++)
								    begin 
						            req.wstrb[i]=1'b0;
								    end 		    		   
					        end 
					end //4 bytes are active 
				 3:begin end
				 4:begin end
				 5:begin end
				 6:begin end
				 7:begin end
		   endcase  
		  //we are sending all write address channel signals to interface 
		  //awaddr=2 awlen=3 awsize=2 awburst=1 awid=5   send all
		  //infromation interface, if awreday=0 maitaine same address & control infromation untill ready come from slave 
	     mvif.awaddr  <= req.awaddr;
	     mvif.awvalid <= 1;//valid address & control information 
	     mvif.awid    <= req.awid;//5
	     mvif.awlen   <= req.awlen;//3
	     mvif.awsize  <= req.awsize;//2
	     mvif.awburst <= req.awburst;
	     mvif.awcache <= req.awcache;
	     mvif.awprot  <= req.awprot;
	     mvif.awlock  <= req.awlock;
		  
		  
		 //This block of code is only needed for OOOT(Out of Order Transaction) or over-laping Txn : store pkt into associative array handle wr_pkt. so if you are not running 
       //OOOT or over-laping tests then comment out this block of code.		 
	    wr_pkt[req.awid]=new();
	    wr_pkt[req.awid].awlen=req.awlen;
	    wr_pkt[req.awid].awaddr=req.awaddr;
	    wr_pkt[req.awid].awid=req.awid;
	    wr_pkt[req.awid].awsize=req.awsize ;
	    wr_pkt[req.awid].awprot=req.awprot;
	    wr_pkt[req.awid].awcache=req.awcache;
	    wr_pkt[req.awid].awburst=req.awburst;
	    wr_pkt[req.awid].awlock=req.awlock;
	    wr_pkt[req.awid].wstrb= req.wstrb;
		  
		  
		  
	     //we need to maitaine same address & control untill ready come from slave 
	     wait(mvif.awready==1);//waiting untill ready come from slave 
	     @(posedge mvif.aclk);//2nd clock cycle 
	     mvif.awaddr <=0;
	     mvif.awvalid<=0;
	     mvif.awid   <=0;
	     mvif.awlen  <=0;
	     mvif.awsize <=0;
	     mvif.awprot <=0;
	     mvif.awcache<=0;
	     mvif.awburst<=0;
	     mvif.awlock <=0;
	  endtask//write_address_channel

task write_data_channel(axi_tx req);
	mvif.bready <= 1;
		  //we are sending all write data channel
		  
   foreach(req.wdata[m]) `uvm_info("write_data_channel",$sformatf("Randomized wdata[%0d]=%0h, wdata_size=%0d, req.awlen=%0d",m,req.wdata[m],req.wdata.size(),req.awlen),UVM_HIGH)
		  
		  /*
		  for(int i=0; i<=req.awlen; i++)begin 
			  //2nd clock cycle wdata[3]=32'haabbccdd wdata[2]=32'11223344 wdata[1]=32'h1a1b1c1d  wdata[0]=32'h55667788
			  //`uvm_info("write_data_channel",$sformatf("Randomized wdata[%0d]=%0h,req.awaddr=%0d,req.awsize=%0d,req.awlen=%0d,req.awburst=%0d",i,req.wdata[i],req.awaddr,req.awsize,req.awlen,req.awburst),UVM_MEDIUM)
			  mvif.wdata  <= req.wdata.pop_back(); //get the data from wdata array + delete the data from delete 
			  mvif.wvalid <=1;
			  //mvif.wid= 5;//Try this for single Txn.
			  mvif.wid <= req.wid;
			  //w.r.t aligned unaligned ad narrow transfer 
			  //mvif.wstrb=4'b1111;//during bring-up
			  mvif.wstrb <= req.wstrb;
			  if(i==req.awlen) mvif.wlast<=1;
			  wait(mvif.wready==1);
			  @(posedge mvif.aclk);	              
			  mvif.wlast <=0;
			  mvif.wvalid<=0;
			  for(int i=0; i<(2**req.awsize-1); i++)begin //2nd beat, 3rd beat 4th beat, remining beats all bytes are active 
					  req.wstrb[i]=1'b1;
					  //$display("How many times this loop runs = %0d @time=%0t",i,$time);
					  `uvm_info("write_data_channel",$sformatf("wstrb : How many times for loop runs=%0d",i),UVM_HIGH)
			  end
		  end
		  */
		  
   fork//Needed for over-laping Txn. 
	
	   begin//Needed for over-laping Txn.
		   if(req.awvalid==1 && req.wvalid==1) write_address_channel(req);//Needed for over-laping Txn.
		end//Needed for over-laping Txn.
		
		begin//Needed for over-laping Txn.
		  
		  //Below for-loop is only needed for OOOT(Out of Order Transaction) or over-laping Txn. Else you comment below for-loop & un-comment above for-loop 
		  for(int i=0; i<=wr_pkt[req.wid].awlen; i++)begin 
			  //2nd clock cycle wdata[3]=32'haabbccdd wdata[2]=32'11223344 wdata[1]=32'h1a1b1c1d  wdata[0]=32'h55667788
			  //`uvm_info("write_data_channel",$sformatf("Randomized wdata[%0d]=%0h,req.awaddr=%0d,req.awsize=%0d,req.awlen=%0d,req.awburst=%0d",i,req.wdata[i],req.awaddr,req.awsize,req.awlen,req.awburst),UVM_MEDIUM)
			  mvif.wdata  <= req.wdata.pop_back(); //get the data from wdata array + delete the data from delete 
			  mvif.wvalid <=1;
			  //mvif.wid= 5;//Try this for single Txn.
			  mvif.wid <= req.wid;
			  //w.r.t aligned unaligned ad narrow transfer 
			  //mvif.wstrb=4'b1111;//during bring-up
			  mvif.wstrb <= wr_pkt[req.wid].wstrb;
			  if(i==wr_pkt[req.wid].awlen) mvif.wlast<=1;
			  wait(mvif.wready==1);
			  @(posedge mvif.aclk);	              
			  mvif.wlast <=0;
			  mvif.wvalid<=0;
			  for(int i=0; i<(2**wr_pkt[req.wid].awsize-1); i++)begin //2nd beat, 3rd beat 4th beat, remining beats all bytes are active 
					  wr_pkt[req.wid].wstrb[i]=1'b1;
					  //$display("How many times this loop runs = %0d @time=%0t",i,$time);
					  `uvm_info("write_data_channel",$sformatf("wstrb : How many times for loop runs=%0d",i),UVM_HIGH)
			  end
		  end
		end//Needed for over-laping Txn.
	join//Needed for over-laping Txn.
endtask//write_data_channel
	  
	  task write_response_channel(axi_tx req);
	     //we are sensing all write response channel signals to interface 
		  wait(mvif.bvalid==1);
		  @(posedge mvif.aclk);
		  mvif.bready<=0; 
	  endtask
	  
	  
	  
	  
	  // READ PART:
	  task read_address_channel(axi_tx req);
	  //we are sending all read address channel signas to interface
	   mvif.araddr  <= req.araddr;//2
	   mvif.arvalid <= 1;//valid address & control information 
	   mvif.arid    <= req.arid;//5
	   mvif.arlen   <= req.arlen;//3
	   mvif.arsize  <= req.arsize;//2
	   mvif.arburst <= req.arburst;
	   mvif.arcache <= req.arcache;
	   mvif.arprot  <= req.arprot;
	   mvif.arlock  <= req.arlock;
	   //we need to maitaine same address & control untill ready come from
	   //slave 
	   wait(mvif.arready==1);//waiting untill ready come from slave 
	   @(posedge mvif.aclk);//2nd clock cycle 
	    mvif.araddr <=0;
	    mvif.arvalid<=0;
	    mvif.arid   <=0;
	    mvif.arlen  <=0;
	    mvif.arsize <=0;
	    mvif.arprot <=0;
	    mvif.arcache<=0;
	    mvif.arburst<=0;
	    mvif.arlock <=0;
	  endtask//read_address_channel
	  
	  task read_data_channel(axi_tx req);
		  //we are sending all read data signals to interface 
		  for(int i=0; i<=req.arlen; i++)begin 
			 mvif.rready<=1;
			 wait(mvif.rvalid==1);
			 @(posedge mvif.aclk);
			 mvif.rready<=0;
		 end 
	  endtask//read_data_channel

endclass 



