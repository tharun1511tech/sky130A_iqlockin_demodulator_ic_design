# Clean previous routing (keep vdd/vss rails at y=2.48..2.96 and y=-0.24..0.24)
box -5um -3um 40um 10um
erase locali; erase mcon; erase via1; erase via2; erase met2; erase met3; erase labels
box -5um 0.25um 40um 2.47um; erase met1
box -5um -3um 40um 0.25um; erase met1
box 0um 2.48um 35um 2.96um; label vdd; port make
box 0um -0.24um 35um 0.24um; label vss; port make

proc drop_m2 {x y} {
    box [expr {$x - 0.085}]um [expr {$y - 0.085}]um [expr {$x + 0.085}]um [expr {$y + 0.085}]um
    paint mcon
    box [expr {$x - 0.16}]um [expr {$y - 0.13}]um [expr {$x + 0.16}]um [expr {$y + 0.13}]um
    paint met1
    box [expr {$x - 0.13}]um [expr {$y - 0.13}]um [expr {$x + 0.13}]um [expr {$y + 0.13}]um
    paint via1
    box grow c 0.03um
    paint met2
}

proc drop_m3 {x y} {
    box [expr {$x - 0.14}]um [expr {$y - 0.14}]um [expr {$x + 0.14}]um [expr {$y + 0.14}]um
    paint via2
    box grow c 0.06um
    paint met2
    paint met3
}

proc vwire_up {x y1 y2} {
    box [expr {$x - 0.08}]um ${y1}um [expr {$x + 0.08}]um ${y2}um
    paint met2
    drop_m3 $x $y2
}

# 1. CLK_4X
drop_m2 0.69 0.85
box 0.61um -1.2um 0.77um 0.85um; paint met2
box 0.61um -1.2um 0.77um -0.8um; label CLK_4X; port make

# 2. RST_N
drop_m2 12.49 0.85; box 12.41um -1.0um 12.57um 0.85um; paint met2; drop_m3 12.49 -1.0
drop_m2 24.49 0.85; box 24.41um -1.0um 24.57um 0.85um; paint met2; drop_m3 24.49 -1.0
box 12.3um -1.18um 24.7um -0.82um; paint met3; label RST_N; port make

# 3. clk_int (y=3.6)
drop_m2 1.61 1.53; vwire_up 1.61 1.53 3.6
drop_m2 5.24 1.53; vwire_up 5.24 1.53 3.6
drop_m2 17.24 1.53; vwire_up 17.24 1.53 3.6
box 1.4um 3.42um 17.45um 3.78um; paint met3

# 4. q0 (y=4.4)
drop_m2 13.97 1.53; vwire_up 13.97 1.53 4.4
drop_m2 18.61 1.53; vwire_up 18.61 1.53 4.4
drop_m2 29.23 1.19; vwire_up 29.23 1.19 4.4
box 13.75um 4.22um 29.45um 4.58um; paint met3; label q0; port make

# 5. q90 (y=5.2)
drop_m2 25.97 1.53; vwire_up 25.97 1.53 5.2
drop_m2 33.23 1.19; vwire_up 33.23 1.19 5.2
box 25.75um 5.02um 33.45um 5.38um; paint met3; label q90; port make

# 6. q180 (y=6.0)
drop_m2 29.72 1.53; vwire_up 29.72 1.53 6.0
box 29.50um 5.82um 30.50um 6.18um; paint met3; label q180; port make

# 7. q270 (y=6.8)
drop_m2 6.61 1.53; vwire_up 6.61 1.53 6.8
drop_m2 33.72 1.53; vwire_up 33.72 1.53 6.8
box 6.40um 6.62um 33.95um 6.98um; paint met3; label q270; port make

box -5um -3um 38um 9um; view
drc catchup
drc count
save quad_clk
writeall
extract all
ext2spice lvs
ext2spice -o quad_clk_layout.spice