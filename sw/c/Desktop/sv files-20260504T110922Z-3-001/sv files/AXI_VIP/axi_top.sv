


module axi_top;

bit aclk,aresetn;

initial begin
   forever #5 aclk = ~aclk;
end

initial begin
   aresetn=0;
	repeat(1) @(posedge aclk);
	aresetn=1;
end

axi_interface intf(aclk,aresetn);

initial begin
   uvm_config_db#(virtual axi_interface)::set(null,"*","vif",intf);
end

initial begin
   run_test("axi_overlaping_unaligned_incr_test");
	
	//    WRITE READ INCR TEST-CASES
	
	//1.  axi_wr1_aligned_incr_test
	//2.  axi_wr1_unaligned_incr_test
	//3.  axi_wr2_aligned_incr_test
	//4.  axi_wr2_unaligned_incr_test
	//5.  axi_wr5_aligned_incr_test
	//6.  axi_wr5_unaligned_incr_test
	//7.  axi_wr1_rd1_aligned_incr_test
	//8.  axi_wr1_rd1_unaligned_incr_test
	//9.  axi_consecutive_wr2_rd2_aligned_incr_test
	//10. axi_consecutive_wr2_rd2_unaligned_incr_test
	//11. axi_wr2_rd2_aligned_incr_test
	//12. axi_wr2_rd2_unaligned_incr_test
	//13. axi_consecutive_wr5_rd5_aligned_incr_test
	//14. axi_consecutive_wr5_rd5_unaligned_incr_test
	//15. axi_wr5_rd5_aligned_incr_test
	//16. axi_wr5_rd5_unaligned_incr_test
	//17. axi_consecutive_wr3_rd3_aligned_incr_test
	//18. axi_out_of_order_aligned_incr_test
	//19. axi_out_of_order_unaligned_incr_test
	//20. axi_overlaping_aligned_incr_test
	//21. axi_overlaping_unaligned_incr_test
	//22. axi_wr1_aligned_wrap_test
	
	
	
end


endmodule
