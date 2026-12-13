select cell sky130_fd_pr__res_high_po_0p69_2XFEDK_0; move w 1um
select cell sky130_fd_pr__res_high_po_0p69_2XFEDK_1; move w 2.5um
select cell tg_lvt_0; move n 6um
select cell tg_lvt_1; move n 6um
select cell tg_lvt_2; move n 6um
select cell tg_lvt_3; move n 6um
box -25um -25um 75um 35um; view
drc catchup
drc count
save iq_lockin_core
writeall