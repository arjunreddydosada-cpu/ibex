typedef class am_driver;

class d_callback extends uvm_callback;
	`uvm_object_utils(d_callback)

	function new(string name = "d_callback");
		super.new(name);
	endfunction

	virtual task corrupt(am_driver drv,am_seq_item req);
	endtask
endclass

class u_callback extends d_callback;
	`uvm_object_utils(u_callback)

	function new(string name = "u_callback");
		super.new(name);
	endfunction

	task corrupt(am_driver drv,am_seq_item req);
	
	foreach(req.HADDR[i])
		req.HADDR[i]=32'h56;
	endtask
endclass

