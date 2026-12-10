----------------------------------------------------------------------------------
-- Atelier 3 - Partie 1 : Bascule D (flip-flop) sensible au front montant
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity BASCULE_D is
    Port ( D   : in  STD_LOGIC;
           CLK : in  STD_LOGIC;
           Q   : out STD_LOGIC);
end BASCULE_D;

architecture Behavioral of BASCULE_D is
    -- valeur initiale '0' (evite 'U' en simulation, acceptee par le FPGA)
    signal Q_int : STD_LOGIC := '0';
begin

    process (CLK)
    begin
        if rising_edge(CLK) then
            Q_int <= D;
        end if;
    end process;

    Q <= Q_int;

end Behavioral;
