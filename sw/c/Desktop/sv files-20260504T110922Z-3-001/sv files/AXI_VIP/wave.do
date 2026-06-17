onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /axi_top/intf/aclk
add wave -noupdate /axi_top/intf/aresetn
add wave -noupdate -group wr_addr_ch /axi_top/intf/awaddr
add wave -noupdate -group wr_addr_ch /axi_top/intf/awid
add wave -noupdate -group wr_addr_ch /axi_top/intf/awsize
add wave -noupdate -group wr_addr_ch /axi_top/intf/awburst
add wave -noupdate -group wr_addr_ch /axi_top/intf/awlen
add wave -noupdate -group wr_addr_ch /axi_top/intf/awvalid
add wave -noupdate -group wr_addr_ch /axi_top/intf/awready
add wave -noupdate -group wr_data_ch /axi_top/intf/wdata
add wave -noupdate -group wr_data_ch /axi_top/intf/wid
add wave -noupdate -group wr_data_ch /axi_top/intf/wvalid
add wave -noupdate -group wr_data_ch /axi_top/intf/wready
add wave -noupdate -group wr_data_ch /axi_top/intf/wstrb
add wave -noupdate -group wr_data_ch /axi_top/intf/wlast
add wave -noupdate -group wr_resp_ch /axi_top/intf/bid
add wave -noupdate -group wr_resp_ch /axi_top/intf/bresp
add wave -noupdate -group wr_resp_ch /axi_top/intf/bvalid
add wave -noupdate -group wr_resp_ch /axi_top/intf/bready
add wave -noupdate -group rd_addr_ch /axi_top/intf/araddr
add wave -noupdate -group rd_addr_ch /axi_top/intf/arid
add wave -noupdate -group rd_addr_ch /axi_top/intf/arsize
add wave -noupdate -group rd_addr_ch /axi_top/intf/arburst
add wave -noupdate -group rd_addr_ch /axi_top/intf/arlen
add wave -noupdate -group rd_addr_ch /axi_top/intf/arvalid
add wave -noupdate -group rd_addr_ch /axi_top/intf/arready
add wave -noupdate -group rd_data_resp_ch /axi_top/intf/rdata
add wave -noupdate -group rd_data_resp_ch /axi_top/intf/rid
add wave -noupdate -group rd_data_resp_ch /axi_top/intf/rvalid
add wave -noupdate -group rd_data_resp_ch /axi_top/intf/rready
add wave -noupdate -group rd_data_resp_ch /axi_top/intf/rlast
add wave -noupdate -group rd_data_resp_ch /axi_top/intf/rresp
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ns} 0}
quietly wave cursor active 0
configure wave -namecolwidth 192
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {86 ns}
