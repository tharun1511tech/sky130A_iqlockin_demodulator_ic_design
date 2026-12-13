select cell quad_clk_0; move e 3um; move n 5um
select cell sky130_fd_pr__res_high_po_0p69_2XFEDK_0; move w 28um; move s 5um
select cell sky130_fd_pr__res_high_po_0p69_2XFEDK_1; move w 29um; move s 5um
select cell tg_lvt_0; move e 3um
select cell tg_lvt_1; move e 3um
select cell tg_lvt_2; move e 3um
select cell tg_lvt_3; move e 3um
box -25um -25um 75um 35um; view
drc catchup
drc count
save iq_lockin_core
writeall