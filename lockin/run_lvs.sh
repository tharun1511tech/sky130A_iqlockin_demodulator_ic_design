mkdir -p /foss/designs/lockin/lvs
sed 's/VDD/vdd/g; s/VSS/vss/g' /headless/.xschem/simulations/tg_lvt.spice > /tmp/tg_lvt_sch.spice
netgen -batch lvs "/foss/designs/lockin/mag/tg_lvt_layout.spice tg_lvt_lvs2" "/tmp/tg_lvt_sch.spice tg_lvt" $PDK_ROOT/$PDK/libs.tech/netgen/${PDK}_setup.tcl /foss/designs/lockin/lvs/tg_lvt_lvs2.rpt