v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
C {opamp.sym} -170 -170 0 0 {name=Xopamp}
C {lab_pin.sym} -320 -210 0 0 {name=p1 sig_type=std_logic lab=VREF}
C {lab_pin.sym} -320 -190 0 0 {name=p2 sig_type=std_logic lab=inp_node}
C {lab_pin.sym} -320 -170 0 0 {name=p3 sig_type=std_logic lab=IBIAS}
C {lab_pin.sym} -320 -150 0 0 {name=p4 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -320 -130 0 0 {name=p5 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -20 -210 2 0 {name=p6 sig_type=std_logic lab=vinv}
C {sky130_fd_pr/res_high_po_0p69.sym} 80 -180 0 0 {name=XRin
L=6.9
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {lab_pin.sym} 60 -180 0 0 {name=p7 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 80 -210 1 0 {name=p8 sig_type=std_logic lab=VIN_AC}
C {lab_pin.sym} 80 -150 3 0 {name=p9 sig_type=std_logic lab=inp_node}
C {sky130_fd_pr/res_high_po_0p69.sym} 270 -180 0 0 {name=XRfb
L=6.9
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {lab_pin.sym} 250 -180 0 0 {name=p10 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 270 -210 1 0 {name=p11 sig_type=std_logic lab=inp_node}
C {lab_pin.sym} 270 -150 3 0 {name=p12 sig_type=std_logic lab=vinv}
C {quad_clk.sym} -180 -350 0 0 {name=Xclk}
C {lab_pin.sym} -330 -380 0 0 {name=p13 sig_type=std_logic lab=CLK_4X}
C {lab_pin.sym} -330 -360 0 0 {name=p14 sig_type=std_logic lab=RST_N}
C {lab_pin.sym} -330 -340 0 0 {name=p15 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -330 -320 0 0 {name=p16 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -30 -360 2 0 {name=p17 sig_type=std_logic lab=q90}
C {lab_pin.sym} -30 -380 2 0 {name=p18 sig_type=std_logic lab=q0}
C {lab_pin.sym} -30 -340 2 0 {name=p19 sig_type=std_logic lab=q180}
C {lab_pin.sym} -30 -320 2 0 {name=p20 sig_type=std_logic lab=q270}
C {tg_lvt.sym} -190 -20 0 0 {name=Xsw1}
C {lab_pin.sym} -340 -10 0 0 {name=p21 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -340 10 0 0 {name=p22 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -340 -30 0 0 {name=p23 sig_type=std_logic lab=q180}
C {lab_pin.sym} -340 -50 0 0 {name=p24 sig_type=std_logic lab=q0}
C {lab_pin.sym} -40 -50 2 0 {name=p25 sig_type=std_logic lab=VIN_AC}
C {lab_pin.sym} -40 -30 2 0 {name=p26 sig_type=std_logic lab=I_OUT}
C {tg_lvt.sym} -190 80 0 0 {name=Xsw2}
C {lab_pin.sym} -340 90 0 0 {name=p27 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -340 110 0 0 {name=p28 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -340 70 0 0 {name=p29 sig_type=std_logic lab=q0}
C {lab_pin.sym} -340 50 0 0 {name=p30 sig_type=std_logic lab=q180}
C {lab_pin.sym} -40 50 2 0 {name=p31 sig_type=std_logic lab=vinv}
C {lab_pin.sym} -40 70 2 0 {name=p32 sig_type=std_logic lab=I_OUT}
C {tg_lvt.sym} -190 180 0 0 {name=Xsw3}
C {lab_pin.sym} -340 190 0 0 {name=p33 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -340 210 0 0 {name=p34 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -340 170 0 0 {name=p35 sig_type=std_logic lab=q270}
C {lab_pin.sym} -340 150 0 0 {name=p36 sig_type=std_logic lab=q90}
C {lab_pin.sym} -40 150 2 0 {name=p37 sig_type=std_logic lab=VIN_AC}
C {lab_pin.sym} -40 170 2 0 {name=p38 sig_type=std_logic lab=Q_OUT}
C {tg_lvt.sym} -190 280 0 0 {name=Xsw4}
C {lab_pin.sym} -340 290 0 0 {name=p39 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -340 310 0 0 {name=p40 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -340 270 0 0 {name=p41 sig_type=std_logic lab=q90}
C {lab_pin.sym} -340 250 0 0 {name=p42 sig_type=std_logic lab=q270}
C {lab_pin.sym} -40 250 2 0 {name=p43 sig_type=std_logic lab=vinv}
C {lab_pin.sym} -40 270 2 0 {name=p44 sig_type=std_logic lab=Q_OUT}
C {ipin.sym} 200 60 2 0 {name=p45 lab=VIN_AC}
C {ipin.sym} 200 80 2 0 {name=p46 lab=CLK_4X}
C {ipin.sym} 200 100 2 0 {name=p47 lab=RST_N}
C {ipin.sym} 200 120 2 0 {name=p48 lab=VREF}
C {ipin.sym} 200 140 2 0 {name=p49 lab=IBIAS}
C {ipin.sym} 200 160 2 0 {name=p50 lab=VDD}
C {ipin.sym} 200 180 2 0 {name=p51 lab=VSS}
C {opin.sym} 200 200 0 0 {name=p52 lab=I_OUT}
C {opin.sym} 200 220 0 0 {name=p53 lab=Q_OUT}
C {lab_pin.sym} 200 60 0 0 {name=p54 sig_type=std_logic lab=VIN_AC}
C {lab_pin.sym} 200 80 0 0 {name=p55 sig_type=std_logic lab=CLK_4X}
C {lab_pin.sym} 200 100 0 0 {name=p56 sig_type=std_logic lab=RST_N}
C {lab_pin.sym} 200 120 0 0 {name=p57 sig_type=std_logic lab=VREF}
C {lab_pin.sym} 200 140 0 0 {name=p58 sig_type=std_logic lab=IBIAS}
C {lab_pin.sym} 200 160 0 0 {name=p59 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 200 180 0 0 {name=p60 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 200 200 0 0 {name=p61 sig_type=std_logic lab=I_OUT}
C {lab_pin.sym} 200 220 0 0 {name=p62 sig_type=std_logic lab=Q_OUT}
