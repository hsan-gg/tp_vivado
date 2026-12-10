----------------------------------------------------------------------------------
-- Atelier 6 - Partie 3 : Top pour la carte Basys 3
-- L'horloge de la carte est a 100 MHz : branche directement sur le LFSR,
-- les LEDs changeraient 100 millions de fois par seconde et paraitraient
-- toutes a moitie allumees. Ce top divise l'horloge pour que le LFSR
-- avance environ 2 fois par seconde (reglable avec DIV).
--
-- Memes ports que LFSR (CLK, START, S) : le fichier .xdc est le meme.
-- Mettre CE fichier en "Set as Top" pour l'implementation.
-- Necessite LFSR.vhd (ou LFSR_max.vhd) et DFF_RS.vhd.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity LFSR_Basys3 is
    generic ( DIV : natural := 25_000_000 );   -- 100 MHz / (2 x 25e6) = 2 Hz
    Port ( CLK   : in  STD_LOGIC;               -- horloge 100 MHz (W5)
           START : in  STD_LOGIC;               -- SW0 : 0 = init, 1 = marche
           S     : out STD_LOGIC_VECTOR (7 downto 0));  -- LD7..LD0
end LFSR_Basys3;

architecture Structural of LFSR_Basys3 is

    component LFSR is          -- remplacer par LFSR_max pour 255 valeurs
        Port ( CLK   : in  STD_LOGIC;
               START : in  STD_LOGIC;
               S     : out STD_LOGIC_VECTOR (7 downto 0));
    end component;

    signal compteur : natural range 0 to DIV - 1 := 0;
    signal clk_lent : STD_LOGIC := '0';

begin

    -- diviseur d'horloge : clk_lent change d'etat tous les DIV cycles
    diviseur : process (CLK)
    begin
        if rising_edge(CLK) then
            if compteur = DIV - 1 then
                compteur <= 0;
                clk_lent <= not clk_lent;
            else
                compteur <= compteur + 1;
            end if;
        end if;
    end process;

    U_LFSR : LFSR port map (CLK => clk_lent, START => START, S => S);

end Structural;
