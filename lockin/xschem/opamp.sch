v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -90 -20 -40 -20 {lab=VDD}
N -80 160 -30 160 {lab=VDD}
N 120 -20 170 -20 {lab=VDD}
N 130 150 180 150 {lab=VDD}
N 330 -30 380 -30 {lab=VDD}
N 340 140 390 140 {lab=VSS}
N 520 -30 570 -30 {lab=VSS}
N 540 140 590 140 {lab=VSS}
C {sky130_fd_pr/pfet_01v8.sym} -110 -20 0 0 {name=Xpb
W=20
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {lab_pin.sym} -130 -20 0 0 {name=p1 sig_type=std_logic lab=ibias}
C {lab_pin.sym} -90 -50 1 0 {name=p2 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -40 -20 2 0 {name=p3 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -90 10 3 0 {name=p4 sig_type=std_logic lab=ibias}
C {sky130_fd_pr/pfet_01v8.sym} -100 160 0 0 {name=Xpt
W=40
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {lab_pin.sym} -120 160 0 0 {name=p5 sig_type=std_logic lab=ibias}
C {lab_pin.sym} -80 130 1 0 {name=p6 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -30 160 2 0 {name=p7 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -80 190 3 0 {name=p8 sig_type=std_logic lab=tail}
C {sky130_fd_pr/pfet_01v8.sym} 100 -20 0 0 {name=XP1
W=40
L=0.5
nf=1
mult=2
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 80 -20 0 0 {name=p9 sig_type=std_logic lab=inp}
C {lab_pin.sym} 120 -50 1 0 {name=p10 sig_type=std_logic lab=tail}
C {lab_pin.sym} 170 -20 2 0 {name=p11 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 120 10 3 0 {name=p12 sig_type=std_logic lab=d1}
C {sky130_fd_pr/pfet_01v8.sym} 110 150 0 0 {name=XP2
W=40
L=0.5
nf=1
mult=2
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 90 150 0 0 {name=p13 sig_type=std_logic lab=inn}
C {lab_pin.sym} 130 120 1 0 {name=p14 sig_type=std_logic lab=tail}
C {lab_pin.sym} 180 150 2 0 {name=p15 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 130 180 3 0 {name=p16 sig_type=std_logic lab=d2}
C {sky130_fd_pr/pfet_01v8.sym} 310 -30 0 0 {name=XP3
W=80
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 290 -30 0 0 {name=p17 sig_type=std_logic lab=ibias}
C {lab_pin.sym} 330 -60 1 0 {name=p18 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 380 -30 2 0 {name=p19 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 330 0 3 0 {name=p20 sig_type=std_logic lab=out}
C {sky130_fd_pr/nfet_01v8.sym} 320 140 0 0 {name=XN1
W=2
L=1
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 340 110 1 0 {name=p21 sig_type=std_logic lab=d1}
C {lab_pin.sym} 300 140 0 0 {name=p22 sig_type=std_logic lab=d1}
C {lab_pin.sym} 390 140 2 0 {name=p23 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 340 170 3 0 {name=p24 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/nfet_01v8.sym} 500 -30 0 0 {name=XN2
W=2
L=1
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 520 -60 1 0 {name=p25 sig_type=std_logic lab=d2}
C {lab_pin.sym} 480 -30 0 0 {name=p26 sig_type=std_logic lab=d1}
C {lab_pin.sym} 570 -30 2 0 {name=p27 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 520 0 3 0 {name=p28 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/nfet_01v8.sym} 520 140 0 0 {name=XN3
W=8
L=1
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 540 110 1 0 {name=p29 sig_type=std_logic lab=out}
C {lab_pin.sym} 500 140 0 0 {name=p30 sig_type=std_logic lab=d2}
C {lab_pin.sym} 590 140 2 0 {name=p31 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 540 170 3 0 {name=p32 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/res_high_po_0p69.sym} -90 -210 0 0 {name=R1
L=0.69
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {lab_pin.sym} -90 -240 1 0 {name=p33 sig_type=std_logic lab=d2}
C {lab_pin.sym} -90 -180 3 0 {name=p34 sig_type=std_logic lab=cm}
C {lab_pin.sym} -110 -210 0 0 {name=p35 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/cap_mim_m3_1.sym} 160 -220 0 1 {name=C1 model=cap_mim_m3_1 W=22.4 L=22.4 MF=1 spiceprefix=X}
C {lab_pin.sym} 160 -250 1 0 {name=p36 sig_type=std_logic lab=cm}
C {lab_pin.sym} 160 -190 3 0 {name=p37 sig_type=std_logic lab=out}
C {ipin.sym} 360 -380 0 0 {name=p38 lab=inn}
C {ipin.sym} 360 -350 0 0 {name=p39 lab=inp}
C {ipin.sym} 360 -320 0 0 {name=p40 lab=ibias}
C {ipin.sym} 360 -290 0 0 {name=p41 lab=VDD}
C {ipin.sym} 360 -260 0 0 {name=p42 lab=VSS}
C {opin.sym} 360 -230 2 0 {name=p43 lab=out}
C {lab_pin.sym} 360 -290 2 0 {name=p44 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 360 -380 2 0 {name=p45 sig_type=std_logic lab=inn}
C {lab_pin.sym} 360 -350 2 0 {name=p46 sig_type=std_logic lab=inp}
C {lab_pin.sym} 360 -320 2 0 {name=p47 sig_type=std_logic lab=ibias}
C {lab_pin.sym} 360 -260 2 0 {name=p48 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 360 -230 2 0 {name=p49 sig_type=std_logic lab=out}
