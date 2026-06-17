property p_clk_hi; 
	  realtime v; 
	  @(posedge clk) (1, v=$realtime) |-> @(negedge clk) ($realtime-v)==300ns;
	endproperty 
	ap_clk_hi: assert property(p_clk_hi);  
 
	property p_clk_lo; 
	  realtime v; 
	  @(negedge clk) (1, v=$time) |-> @(posedge clk) ($realtime-v)==700ns;
	endproperty 
    ap_clk_lo: assert property(p_clk_lo);  
	
	
	
	property p_clk_freq;
    realtime current_time;
    @ (posedge clk)
    disable iff ( !(!(reset) && (flag)))
        ('1, current_time = $realtime) |=> 
        (clock_input <= ($realtime - (current_time-0.001ns))|| ($time - (current_time+0.001ns)));
endproperty
 
ap_clk_freq: assert property (clk_freq);



module timem;
   timeunit 1ns; timeprecision 100ps;
   bit clk, a, b; 
   initial forever #5 clk=!clk; 
 
   property period_chk;
      time current_time;
       ('1,current_time = $time ) ##1 
       	  ($time -current_time == 10ns);  
   endproperty
   ap_time: assert property(@(posedge clk) period_chk); 
endmodule 




 property p_clk_freq2;
            realtime current_time;
            @ (posedge clk)
            disable iff ( !(!(reset) && (flag)))
            ('1, current_time = $realtime) |=> (1, $display ("p=%t", $realtime - current_time))
            ##0  ($realtime - current_time) <= clk_period + 1ns and // sequence and
            ($realtime - current_time) >= clk_period - 1ns; 
        endproperty
        ap_clk_freq2: assert property (p_clk_freq2); 
 
// ALSO OK 
property p_clk_freq3;
            realtime current_time;
            @ (posedge clk)
            disable iff ( !(!(reset) && (flag)))
            ('1, current_time = $realtime) |=> (1, $display ("p=%t", $realtime - current_time))
            ##0 (($realtime - current_time) <= clk_period + 1ns && // logical and
                 ($realtime - current_time) >= clk_period - 1ns); 
        endproperty
        ap_clk_freq3: assert property (p_clk_freq3);