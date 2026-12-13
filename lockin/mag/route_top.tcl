# Fix quad_clk.mag vss rail (put met1 + vss port on metal1)
load quad_clk
edit
box 0um -0.24um 35um 0.24um; paint met1
findlabel vss; erase labels
box 1um -0.1um 2um 0.1um; label vss; port make
save quad_clk
load iq_lockin_core
edit

# Clear any previous top-level routing (does NOT touch subcells)
box -10um -10um 90um 50um
erase li1; erase mcon; erase via1; erase via2; erase via3
erase met1; erase met2; erase met3; erase met4; erase labels

# Helpers
proc v1 {x y} {
    box [expr {$x - 0.13}]um [expr {$y - 0.13}]um [expr {$x + 0.13}]um [expr {$y + 0.13}]um
    paint via1; box grow c 0.04um; paint met1; paint met2
}
proc v1_tg {x y} {
    box [expr {$x - 0.16}]um [expr {$y - 0.13}]um [expr {$x + 0.16}]um [expr {$y + 0.13}]um
    paint met1
    box [expr {$x - 0.13}]um [expr {$y - 0.13}]um [expr {$x + 0.13}]um [expr {$y + 0.13}]um
    paint via1; box grow c 0.03um; paint met2
}
proc v2 {x y} {
    box [expr {$x - 0.14}]um [expr {$y - 0.14}]um [expr {$x + 0.14}]um [expr {$y + 0.14}]um
    paint via2; box grow c 0.06um; paint met2; paint met3
}
proc v3 {x y} {
    box [expr {$x - 0.17}]um [expr {$y - 0.17}]um [expr {$x + 0.17}]um [expr {$y + 0.17}]um
    paint via3; box grow c 0.06um; paint met3; paint met4
}
proc mc {x y} {
    box [expr {$x - 0.13}]um [expr {$y - 0.13}]um [expr {$x + 0.13}]um [expr {$y + 0.13}]um
    paint mcon; box grow c 0.04um; paint li1; paint met1
}
proc m2_to_m3 {x y1 y2} {
    set lo [expr {min($y1,$y2) - 0.15}]
    set hi [expr {max($y1,$y2) + 0.15}]
    box [expr {$x - 0.15}]um ${lo}um [expr {$x + 0.15}]um ${hi}um
    paint met2
    v2 $x $y2
}

# --- 1. POWER: vdd (top bus y=41.5, met3) ---
v1 19.41 38.97; v2 19.41 38.97
box 19.20um 38.97um 19.62um 41.50um; paint met3
v1 39.50 35.92; v2 39.50 35.92
box 39.29um 35.92um 39.71um 41.50um; paint met3
# 4x tg_lvt.vdd on met1 at y=22.6 -> x=76.0 -> up to y=41.5
foreach x {48.64 54.64 60.64 66.64} {
    box [expr {$x - 0.15}]um 21.93um [expr {$x + 0.15}]um 22.75um; paint met1
}
box 48.49um 22.45um 76.20um 22.75um; paint met1
v1 76.00 22.60; v2 76.00 22.60
box 75.79um 22.60um 76.21um 41.50um; paint met3
box 19.20um 41.25um 76.21um 41.75um; paint met3
box 45.0um 41.25um 46.0um 41.75um; label vdd; port make

# --- 2. GROUND: vss (bottom bus y=1.5, met3) ---
v1 6.30 18.02
box 1.30um 17.87um 6.30um 18.17um; paint met2
v2 1.50 18.02
box 1.29um 1.50um 1.71um 18.02um; paint met3
mc 10.87 9.60; v1 10.87 9.60; v2 10.87 9.60
box 10.66um 1.50um 11.08um 9.60um; paint met3
mc 15.43 9.55; v1 15.43 9.55; v2 15.43 9.55
box 15.22um 1.50um 15.64um 9.55um; paint met3
# 4x tg_lvt.vss on met4 at y=23.4 -> x=77.5 -> down to y=1.5
foreach x {46.15 52.15 58.15 64.15} {
    v1_tg $x 21.88; v2 $x 21.88; v3 $x 21.88
    box [expr {$x - 0.21}]um 21.88um [expr {$x + 0.21}]um 23.60um; paint met4
}
box 45.94um 23.19um 77.71um 23.61um; paint met4
v3 77.50 23.40
v1 73.50 33.20; v2 73.50 33.20
box 73.50um 32.99um 77.71um 33.41um; paint met3
box 77.29um 1.50um 77.71um 33.41um; paint met3
box 1.29um 1.25um 77.71um 1.75um; paint met3
box 45.0um 1.25um 46.0um 1.75um; label vss; port make

# --- 3. ANALOG: inp_node (XRin.R2 + XRfb.R2 -> opamp.inp at x=11.20) ---
v1 11.77 4.25; v1 16.33 4.19
box 4.00um 4.05um 16.50um 4.40um; paint met2
v2 4.15 4.22
box 3.94um 4.22um 4.36um 40.30um; paint met3
box 3.94um 40.09um 11.41um 40.51um; paint met3
box 11.05um 38.39um 14.82um 38.57um; paint met1
v1_tg 11.20 38.48; v2 11.20 40.30
box 11.05um 38.48um 11.35um 40.30um; paint met2

# --- 4. ANALOG PINS: VREF (opamp.inn at x=27.70) & IBIAS (opamp.ibias) ---
box 24.11um 38.36um 27.85um 38.54um; paint met1
v1_tg 27.70 38.45; v2 27.70 38.45
box 27.49um 38.45um 27.91um 40.50um; paint met3
box 27.49um 40.10um 27.91um 40.50um; label VREF; port make
box 0.00um 27.84um 2.56um 28.24um; paint met2
box 0.00um 27.84um 0.50um 28.24um; label IBIAS; port make

# --- 5. DIGITAL PINS: CLK_4X & RST_N ---
box 39.73um 31.00um 40.03um 32.20um; paint met2
box 39.73um 31.00um 40.03um 31.40um; label CLK_4X; port make
box 51.49um 32.02um 52.50um 32.38um; label RST_N; port make

# --- 6. PARALLEL HIGHWAY BUSES (y = 24.2 .. 31.2, met3) ---
m2_to_m3 47.70 20.02 24.20
m2_to_m3 53.70 20.02 24.20
box 47.49um 23.99um 55.00um 24.41um; paint met3; label I_OUT; port make

m2_to_m3 59.70 20.02 25.20
m2_to_m3 65.70 20.02 25.20
box 59.49um 24.99um 67.00um 25.41um; paint met3; label Q_OUT; port make

v1 11.77 14.96; v2 11.77 14.96
box 11.56um 14.96um 11.98um 26.20um; paint met3
m2_to_m3 47.07 20.61 26.20
m2_to_m3 59.07 20.61 26.20
box 11.56um 25.99um 59.28um 26.41um; paint met3; label VIN_AC; port make

v1 16.33 14.90; v2 16.33 14.90; v3 16.33 14.90
box 16.12um 14.90um 16.54um 27.40um; paint met4
v3 16.33 27.20
box 22.31um 23.22um 22.73um 27.40um; paint met4
v3 22.52 27.20
m2_to_m3 53.07 20.61 27.20
m2_to_m3 65.07 20.61 27.20
box 16.12um 26.99um 65.28um 27.41um; paint met3

v1_tg 46.16 21.42; m2_to_m3 46.16 21.42 28.20
v1_tg 54.63 21.47; m2_to_m3 54.63 21.47 28.20
box 45.95um 27.99um 68.50um 28.41um; paint met3
v3 68.20 28.20; v3 68.20 37.60
box 67.99um 28.20um 68.41um 37.60um; paint met4

v1_tg 58.16 21.42; m2_to_m3 58.16 21.42 29.20
v1_tg 66.63 21.47; m2_to_m3 66.63 21.47 29.20
box 57.95um 28.99um 70.50um 29.41um; paint met3
v3 70.20 29.20; v3 70.20 38.40
box 69.99um 29.20um 70.41um 38.40um; paint met4

v1_tg 48.63 21.47; m2_to_m3 48.63 21.47 30.20
v1_tg 52.16 21.42; m2_to_m3 52.16 21.42 30.20
box 48.42um 29.99um 69.50um 30.41um; paint met3
v3 69.20 30.20; v3 69.20 39.20
box 68.99um 30.20um 69.41um 39.20um; paint met4

v1_tg 60.63 21.47; m2_to_m3 60.63 21.47 31.20
v1_tg 64.16 21.42; m2_to_m3 64.16 21.42 31.20
box 60.42um 30.99um 72.50um 31.41um; paint met3
v3 72.20 31.20; v3 72.20 40.00
box 71.99um 31.20um 72.41um 40.00um; paint met4

box -5um -2um 80um 44um; view
drc catchup
drc count
save iq_lockin_core
writeall
extract all
ext2spice lvs
ext2spice -o iq_lockin_core_layout.spice