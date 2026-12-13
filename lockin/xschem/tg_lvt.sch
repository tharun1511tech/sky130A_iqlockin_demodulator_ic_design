v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -80 -40 -10 -40 {lab=VSS}
N -80 90 -10 90 {lab=VDD}
C {sky130_fd_pr/nfet_01v8_lvt.sym} -100 -40 0 0 {name=XN1
W=4
L=0.35
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8_lvt
spiceprefix=X
}
C {lab_pin.sym} -120 -40 0 0 {name=p1 sig_type=std_logic lab=en}
C {lab_pin.sym} -80 -70 1 0 {name=p2 sig_type=std_logic lab=a}
C {lab_pin.sym} -10 -40 2 0 {name=p3 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -80 -10 3 0 {name=p4 sig_type=std_logic lab=b}
C {sky130_fd_pr/pfet_01v8_lvt.sym} -100 90 0 0 {name=XP1
W=12
L=0.35
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8_lvt
spiceprefix=X
}
C {lab_pin.sym} -80 60 1 0 {name=p5 sig_type=std_logic lab=b}
C {lab_pin.sym} -80 120 3 0 {name=p6 sig_type=std_logic lab=a}
C {lab_pin.sym} -120 90 0 0 {name=p7 sig_type=std_logic lab=en_b}
C {lab_pin.sym} -10 90 2 0 {name=p8 sig_type=std_logic lab=VDD}
C {iopin.sym} 130 -190 0 0 {name=p9 lab=a}
C {iopin.sym} 130 -170 0 0 {name=p10 lab=b}
C {ipin.sym} 130 -150 2 0 {name=p11 lab=en}
C {ipin.sym} 130 -130 2 0 {name=p12 lab=en_b}
C {ipin.sym} 130 -110 2 0 {name=p13 lab=VDD}
C {ipin.sym} 130 -90 2 0 {name=p14 lab=VSS}
C {lab_pin.sym} 130 -190 0 0 {name=p15 sig_type=std_logic lab=a}
C {lab_pin.sym} 130 -170 0 0 {name=p16 sig_type=std_logic lab=b}
C {lab_pin.sym} 130 -150 0 0 {name=p17 sig_type=std_logic lab=en}
C {lab_pin.sym} 130 -130 0 0 {name=p18 sig_type=std_logic lab=en_b}
C {lab_pin.sym} 130 -110 0 0 {name=p19 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 130 -90 0 0 {name=p20 sig_type=std_logic lab=VSS}
