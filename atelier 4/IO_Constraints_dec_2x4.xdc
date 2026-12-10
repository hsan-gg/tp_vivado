## Atelier 4 - Partie 1 : contraintes Basys 3 pour Dec_2x4
## (equivalent du fichier IO_Constraints.xdc sauvegarde depuis l'onglet I/O Ports)
## Entrees : switchs  SW0 = G, SW1 = e_in(0), SW2 = e_in(1)
## Sorties : LEDs     LD0..LD3 = s_out(0)..s_out(3)

## Switchs
set_property PACKAGE_PIN V17 [get_ports {G}]
set_property IOSTANDARD LVCMOS33 [get_ports {G}]
set_property PACKAGE_PIN V16 [get_ports {e_in[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {e_in[0]}]
set_property PACKAGE_PIN W16 [get_ports {e_in[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {e_in[1]}]

## LEDs
set_property PACKAGE_PIN U16 [get_ports {s_out[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {s_out[0]}]
set_property PACKAGE_PIN E19 [get_ports {s_out[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {s_out[1]}]
set_property PACKAGE_PIN U19 [get_ports {s_out[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {s_out[2]}]
set_property PACKAGE_PIN V19 [get_ports {s_out[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {s_out[3]}]

## Configuration de la carte
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
