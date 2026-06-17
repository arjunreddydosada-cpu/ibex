class am_sequence extends uvm_sequence#(am_seq_item);
	`uvm_object_utils(am_sequence)
	am_seq_item req;
	rand bit write;
	rand logic [2:0]burst;
/*	rand logic [31:0]addr;
	
	rand logic[2:0]size;
	*/ 
       //constructor
	function new(string name ="am_sequence");
		super.new(name);
		req=am_seq_item::type_id::create("req");
	endfunction
	//task_bod5
	virtual task body();
	start_item(req);
			
	req.randomize with{HBURST==3'd0;HWRITE==write;HSIZE==WORD;req.HADDR[i]==32'h4;};
		
	finish_item(req);
	start_item(req);
			
	req.randomize with{HBURST==3'd3;HWRITE==write;HSIZE==WORD;req.HADDR[i]==32'hff;};
		
	finish_item(req);

	start_item(req);
			
	req.randomize with{HBURST==3'd5;HWRITE==write;HSIZE==HALFWORD;req.HADDR[i]==32'h1ff;};
		
	finish_item(req);
	start_item(req);
			
	req.randomize with{HBURST==3'd7;HWRITE==write;HSIZE==WORD;req.HADDR[i]==32'h8c;};
		
	finish_item(req);
	start_item(req);
		
	req.randomize with{HBURST==3'd0;HWRITE==write;HSIZE==WORD;req.HADDR[i]==32'h4ff;};
		
	finish_item(req);
	endtask
endclass

