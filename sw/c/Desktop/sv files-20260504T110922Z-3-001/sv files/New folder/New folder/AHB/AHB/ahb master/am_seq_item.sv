typedef enum{IDLE,BUSY, NONSEQ,SEQ}trans;
typedef enum{SINGLE,INCR,WRAP4,INCR4,WRAP8,INCR8,WRAP16,INCR16}burst;
typedef enum{BYTE,HALFWORD,WORD}size;
//typedef enum{READ,WRITE}switch;
typedef enum{OKAY,ERROR,RETRY,SPLIT}response;

class am_seq_item extends uvm_sequence_item;
	rand trans HTRANS;
	rand burst HBURST;
	rand size HSIZE;
	rand bit HWRITE;
		//bit write;
	rand logic[31:0] HADDR[$];
	rand logic[31:0] HWDATA[$];
	//slave signals
//	rand logic HREADY;
	 response HRESP;	
	  logic[31:0]HRDATA[$];
	//rand int unsigned length;
	 rand int no_clk_cycles;
     		int i;
     
     
     
	//REGISTERING TO FACTORY
	`uvm_object_utils_begin(am_seq_item)
	`uvm_field_enum( trans,HTRANS,UVM_ALL_ON)
	`uvm_field_enum( burst,HBURST,UVM_ALL_ON)
	`uvm_field_enum( size,HSIZE,UVM_ALL_ON)
	`uvm_field_int( HWRITE,UVM_ALL_ON)
	`uvm_field_queue_int(HADDR,UVM_ALL_ON)
	`uvm_field_queue_int(HWDATA,UVM_ALL_ON)
	`uvm_field_enum( response,HRESP,UVM_ALL_ON)
	//`uvm_field_int( HREADY,UVM_ALL_ON)
	`uvm_field_queue_int( HRDATA,UVM_ALL_ON)
	//`uvm_fileld_int(length,UVM_ALL_ON)
	`uvm_object_utils_end
	//constraints
	//constraint add_range{HADDR inside{[0:100]};}
    
	constraint addr { HSIZE inside{0,1,2};
			HBURST inside{0,3,5,7};
		if(HBURST==3'd0)
                    {
                      HADDR.size== 1;
                      HWDATA.size== 1;
                      //HRDATA.size== 1;
		       no_clk_cycles == 2;
                     
                    }
                
                   else if(HBURST==3'd3)
                     {
                     HADDR.size==4;
                     HWDATA.size==4;
                    // HRDATA.size==4;
		     no_clk_cycles == 5;
                     
                    
                     }
		      else if(HBURST==3'd5)
                     {
                     HADDR.size==8;
                     HWDATA.size==8;
                    // HRDATA.size==8;
		     no_clk_cycles ==9;
                     
                    
                     }
		      else if(HBURST==3'd7)
                     {
                     HADDR.size==16;
                     HWDATA.size==16;
                    // HRDATA.size==8;
		     no_clk_cycles ==17;
                     
                    
                     }
		   
		   solve HBURST before HWDATA.size ;
                  solve HBURST before HADDR.size ;
                  solve HBURST before no_clk_cycles;}
		 
    
	
	constraint min_addr_size_limit {
                               // HADDR.size() inside{[5:80]};
			 foreach (HADDR[i]) 
			HADDR[i] >32'h0&&HADDR[i]<=32'h3ff;
                        }


	function new(string name="am_seq_item");
		super.new(name);
	endfunction
	//next address generation logic
	 function void post_randomize();
         begin
                foreach(HADDR[i])
                     begin
                    if(i>0)
                         begin
                             case(HSIZE)
                                 3'b000 : HADDR[i] = HADDR[i-1]+1;
                                 3'b001 : HADDR[i] = HADDR[i-1]+2;
                                 3'b010 : HADDR[i] = HADDR[i-1]+4;
                                 3'b011 : HADDR[i] = h_add[i-1]+8;
                                 3'b100 : HADDR[i] = h_add[i-1]+16;
                                 3'b101 : HADDRi] = h_add[i-1]+32;
                                 3'b110 : HADDR[i] = h_add[i-1]+64;
                                 3'b111 :HADDR[i] = h_add[i-1]+128;
                             endcase
                         end
                     end
         end         
     endfunction        
    


endclass

