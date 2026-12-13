v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
C {sky130_stdcells/clkbuf_2.sym} -60 -40 0 0 {name=Xclkbuf VGND=VSS VNB=VSS VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} -100 -40 0 0 {name=p1 sig_type=std_logic lab=CLK_4X}
C {lab_pin.sym} -20 -40 2 0 {name=p2 sig_type=std_logic lab=clk_int}
C {sky130_stdcells/dfrtp_1.sym} -40 50 0 0 {name=Xdff1 VGND=VSS VNB=VSS VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} -130 30 0 0 {name=p3 sig_type=std_logic lab=clk_int}
C {lab_pin.sym} -130 50 0 0 {name=p4 sig_type=std_logic lab=q270}
C {lab_pin.sym} -130 70 0 0 {name=p5 sig_type=std_logic lab=RST_N}
C {lab_pin.sym} 50 30 2 0 {name=p6 sig_type=std_logic lab=q0}
C {sky130_stdcells/dfrtp_1.sym} -40 140 0 0 {name=Xdff2 VGND=VSS VNB=VSS VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} -130 120 0 0 {name=p7 sig_type=std_logic lab=clk_int}
C {lab_pin.sym} -130 140 0 0 {name=p8 sig_type=std_logic lab=q0}
C {lab_pin.sym} -130 160 0 0 {name=p9 sig_type=std_logic lab=RST_N}
C {lab_pin.sym} 50 120 2 0 {name=p10 sig_type=std_logic lab=q90}
C {sky130_stdcells/inv_2.sym} -60 240 0 0 {name=Xinv1 VGND=VSS VNB=VSS VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} -100 240 0 0 {name=p11 sig_type=std_logic lab=q0}
C {lab_pin.sym} -20 240 2 0 {name=p12 sig_type=std_logic lab=q180}
C {sky130_stdcells/inv_2.sym} -60 310 0 0 {name=Xinv2 VGND=VSS VNB=VSS VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} -100 310 0 0 {name=p13 sig_type=std_logic lab=q90}
C {lab_pin.sym} -20 310 2 0 {name=p14 sig_type=std_logic lab=q270}
C {ipin.sym} 300 40 2 0 {name=p15 lab=CLK_4X}
C {ipin.sym} 300 60 2 0 {name=p16 lab=RST_N}
C {ipin.sym} 300 80 2 0 {name=p17 lab=VDD}
C {ipin.sym} 300 100 2 0 {name=p18 lab=VSS}
C {opin.sym} 300 120 0 0 {name=p19 lab=q0}
C {opin.sym} 300 140 0 0 {name=p20 lab=q90}
C {opin.sym} 300 160 0 0 {name=p21 lab=q180}
C {opin.sym} 300 180 0 0 {name=p22 lab=q270}
C {lab_pin.sym} 300 40 0 0 {name=p23 sig_type=std_logic lab=CLK_4X}
C {lab_pin.sym} 300 60 0 0 {name=p24 sig_type=std_logic lab=RST_N}
C {lab_pin.sym} 300 80 0 0 {name=p25 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 300 100 0 0 {name=p26 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 300 120 0 0 {name=p27 sig_type=std_logic lab=q0}
C {lab_pin.sym} 300 140 0 0 {name=p28 sig_type=std_logic lab=q90}
C {lab_pin.sym} 300 160 0 0 {name=p29 sig_type=std_logic lab=q180}
C {lab_pin.sym} 300 180 0 0 {name=p30 sig_type=std_logic lab=q270}
