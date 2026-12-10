## IO_Constraints.xdc - DET_Mealy (Basys 3)
## Horloge manuelle : bouton central BTNC (un appui = un front montant)
set_property PACKAGE_PIN U18 [get_ports {CLK}]
set_property IOSTANDARD LVCMOS33 [get_ports {CLK}]
## Un bouton n'est pas une broche d'horloge dediee : autoriser ce routage
set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets CLK_IBUF]
## reset : bouton du haut BTNU (actif a '1')
set_property PACKAGE_PIN T18 [get_ports {reset}]
set_property IOSTANDARD LVCMOS33 [get_ports {reset}]
## din : switch SW0
set_property PACKAGE_PIN V17 [get_ports {din}]
set_property IOSTANDARD LVCMOS33 [get_ports {din}]
## dout : LED LD0
set_property PACKAGE_PIN U16 [get_ports {dout}]
set_property IOSTANDARD LVCMOS33 [get_ports {dout}]
