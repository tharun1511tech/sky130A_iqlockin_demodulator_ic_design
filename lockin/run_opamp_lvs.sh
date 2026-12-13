sed 's/^\*\*\.subckt/.subckt/; s/^\*\*\.ends/.ends/; s/VDD/vdd/g; s/VSS/vss/g' /headless/.xschem/simulations/opamp.spice > /tmp/opamp_sch.spice
netgen -batch lvs "/foss/designs/lockin/mag/opamp_layout.spice opamp_lvs" "/tmp/opamp_sch.spice opamp" /foss/pdks/sky130A/libs.tech/netgen/sky130A_setup.tcl /foss/designs/lockin/lvs/opamp_lvs.rpt
tail -n 35 /foss/designs/lockin/lvs/opamp_lvs.rpt