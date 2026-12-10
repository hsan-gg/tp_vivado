----------------------------------------------------------------------------------
-- Atelier 4 - Partie 1 : Decodeur 2 vers 4
--   G = '1'           -> toutes les sorties a 0 (decodeur desactive)
--   G = '0'           -> s_out(e_in) = '1', les autres a '0'
-- Ecrit avec un process et l'instruction case.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Dec_2x4 is
    Port ( G     : in  STD_LOGIC;
           e_in  : in  STD_LOGIC_VECTOR (1 downto 0);
           s_out : out STD_LOGIC_VECTOR (3 downto 0));
end Dec_2x4;

architecture Behavioral of Dec_2x4 is
begin

    process (G, e_in)
    begin
        if G = '1' then
            s_out <= "0000";
        else
            case e_in is
                when "00"   => s_out <= "0001";
                when "01"   => s_out <= "0010";
                when "10"   => s_out <= "0100";
                when "11"   => s_out <= "1000";
                when others => s_out <= "0000";
            end case;
        end if;
    end process;

end Behavioral;
