## Atelier 4 - Partie 3 : contraintes Basys 3 pour mult_2bit
## Entrees : A = SW1..SW0, B = SW3..SW2
## Sortie  : P = LD3..LD0

## A (SW0..SW1)
set_property PACKAGE_PIN V17 [get_ports {A[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {A[0]}]
set_property PACKAGE_PIN V16 [get_ports {A[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {A[1]}]

## B (SW2..SW3)
set_property PACKAGE_PIN W16 [get_ports {B[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {B[0]}]
set_property PACKAGE_PIN W17 [get_ports {B[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {B[1]}]

## P (LD0..LD3)
set_property PACKAGE_PIN U16 [get_ports {P[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {P[0]}]
set_property PACKAGE_PIN E19 [get_ports {P[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {P[1]}]
set_property PACKAGE_PIN U19 [get_ports {P[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {P[2]}]
set_property PACKAGE_PIN V19 [get_ports {P[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {P[3]}]

## Configuration de la carte
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
