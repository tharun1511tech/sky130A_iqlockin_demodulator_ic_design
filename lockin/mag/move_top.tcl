select cell quad_clk_0; move w 27um
select cell tg_lvt_0; move w 27um
select cell tg_lvt_1; move w 27um
select cell tg_lvt_2; move w 27um
select cell tg_lvt_3; move w 27um
box -30um -35um 90um 40um; view
drc catchup
drc count
drc why
save iq_lockin_core
writeall