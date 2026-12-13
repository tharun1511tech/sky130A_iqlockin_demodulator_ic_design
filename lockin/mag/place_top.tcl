addpath /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/mag
box 0um 0um 0um 0um; getcell opamp
box 75um 20um 75um 20um; getcell quad_clk
box 75um -15um 75um -15um; getcell tg_lvt
box 85um -15um 85um -15um; getcell tg_lvt
box 95um -15um 95um -15um; getcell tg_lvt
box 105um -15um 105um -15um; getcell tg_lvt
box -30um -35um 120um 40um; expand; view
drc catchup
drc count
save iq_lockin_core
writeall