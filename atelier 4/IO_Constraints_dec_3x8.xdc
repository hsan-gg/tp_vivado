## Atelier 4 - Partie 2 : contraintes Basys 3 pour Dec_3x8
## Entrees : SW0 = G, SW1 = e_in(0), SW2 = e_in(1), SW3 = e_in(2)
## Sorties : LD0..LD7 = s_out(0)..s_out(7)

## Switchs
set_property PACKAGE_PIN V17 [get_ports {G}]
set_property IOSTANDARD LVCMOS33 [get_ports {G}]
set_property PACKAGE_PIN V16 [get_ports {e_in[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {e_in[0]}]
set_property PACKAGE_PIN W16 [get_ports {e_in[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {e_in[1]}]
set_property PACKAGE_PIN W17 [get_ports {e_in[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {e_in[2]}]

## LEDs
set_property PACKAGE_PIN U16 [get_ports {s_out[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {s_out[0]}]
set_property PACKAGE_PIN E19 [get_ports {s_out[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {s_out[1]}]
set_property PACKAGE_PIN U19 [get_ports {s_out[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {s_out[2]}]
set_property PACKAGE_PIN V19 [get_ports {s_out[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {s_out[3]}]
set_property PACKAGE_PIN W18 [get_ports {s_out[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {s_out[4]}]
set_property PACKAGE_PIN U15 [get_ports {s_out[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {s_out[5]}]
set_property PACKAGE_PIN U14 [get_ports {s_out[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {s_out[6]}]
set_property PACKAGE_PIN V14 [get_ports {s_out[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {s_out[7]}]

## Configuration de la carte
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
