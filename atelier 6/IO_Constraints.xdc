## Atelier 6 - Partie 3 : contraintes Basys 3 pour le LFSR
## (valable pour LFSR_Basys3 - recommande - ou pour LFSR directement)
##   CLK   -> horloge 100 MHz de la carte (W5)
##   START -> switch SW0 (V17) : 0 = chargement "11111110", 1 = marche
##   S     -> LEDs LD0..LD7

## Horloge 100 MHz (d'apres Basys-3-Master.xdc de Digilent)
set_property PACKAGE_PIN W5 [get_ports {CLK}]
set_property IOSTANDARD LVCMOS33 [get_ports {CLK}]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports {CLK}]

## START (switch SW0)
set_property PACKAGE_PIN V17 [get_ports {START}]
set_property IOSTANDARD LVCMOS33 [get_ports {START}]

## S (LEDs LD0..LD7)
set_property PACKAGE_PIN U16 [get_ports {S[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {S[0]}]
set_property PACKAGE_PIN E19 [get_ports {S[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {S[1]}]
set_property PACKAGE_PIN U19 [get_ports {S[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {S[2]}]
set_property PACKAGE_PIN V19 [get_ports {S[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {S[3]}]
set_property PACKAGE_PIN W18 [get_ports {S[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {S[4]}]
set_property PACKAGE_PIN U15 [get_ports {S[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {S[5]}]
set_property PACKAGE_PIN U14 [get_ports {S[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {S[6]}]
set_property PACKAGE_PIN V14 [get_ports {S[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {S[7]}]

## Configuration de la carte
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
