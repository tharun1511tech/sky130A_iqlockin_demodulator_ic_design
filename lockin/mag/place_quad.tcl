addpath /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/mag
box 0um 0um 0um 0um; getcell sky130_fd_sc_hd__clkbuf_2
box 5um 0um 5um 0um; getcell sky130_fd_sc_hd__dfrtp_1
box 17um 0um 17um 0um; getcell sky130_fd_sc_hd__dfrtp_1
box 29um 0um 29um 0um; getcell sky130_fd_sc_hd__inv_2
box 33um 0um 33um 0um; getcell sky130_fd_sc_hd__inv_2
box -10um -10um 50um 20um; expand; view
drc catchup
drc count
save quad_clk