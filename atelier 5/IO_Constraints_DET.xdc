## Atelier 5 : contraintes Basys 3 pour DET_Mealy ou DET_Moore
## (memes ports pour les deux machines : le meme fichier sert aux deux projets)
##
##   CLK   -> bouton BTNC (U18) : un appui = un front d'horloge
##   reset -> bouton BTNU (T18)
##   din   -> switch SW0  (V17)
##   dout  -> LED  LD0    (U16)
##
## On n'utilise pas l'horloge 100 MHz de la carte (W5) : la machine lirait
## le switch 100 millions de fois par seconde et on ne pourrait pas entrer
## une sequence bit par bit. Avec un bouton comme horloge, on regle din
## sur SW0 puis on appuie sur BTNC pour valider chaque bit.

## Horloge manuelle (bouton central)
set_property PACKAGE_PIN U18 [get_ports {CLK}]
set_property IOSTANDARD LVCMOS33 [get_ports {CLK}]
## le bouton n'est pas une broche d'horloge dediee : on autorise ce routage
set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets {CLK_IBUF}]

## Reset (bouton haut)
set_property PACKAGE_PIN T18 [get_ports {reset}]
set_property IOSTANDARD LVCMOS33 [get_ports {reset}]

## Entree serie (switch SW0)
set_property PACKAGE_PIN V17 [get_ports {din}]
set_property IOSTANDARD LVCMOS33 [get_ports {din}]

## Sortie (LED LD0)
set_property PACKAGE_PIN U16 [get_ports {dout}]
set_property IOSTANDARD LVCMOS33 [get_ports {dout}]

## Configuration de la carte
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
