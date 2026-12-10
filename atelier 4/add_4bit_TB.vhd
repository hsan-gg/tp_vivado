----------------------------------------------------------------------------------
-- Atelier 4 - Partie 3 : Test bench de l'additionneur 4 bits
-- Teste les 256 combinaisons de A et B (10 ns chacune).
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity add_4bit_TB is
end add_4bit_TB;

architecture Behavioral of add_4bit_TB is

    component add_4bit is
        Port ( A : in  STD_LOGIC_VECTOR (3 downto 0);
               B : in  STD_LOGIC_VECTOR (3 downto 0);
               S : out STD_LOGIC_VECTOR (4 downto 0));
    end component;

    signal A_TB, B_TB : STD_LOGIC_VECTOR (3 downto 0) := "0000";
    signal S_TB       : STD_LOGIC_VECTOR (4 downto 0);

begin

    DUT : add_4bit port map (A => A_TB, B => B_TB, S => S_TB);

    stimulus : process
    begin
        for a in 0 to 15 loop
            for b in 0 to 15 loop
                A_TB <= std_logic_vector(to_unsigned(a, 4));
                B_TB <= std_logic_vector(to_unsigned(b, 4));
                wait for 10 ns;
                assert to_integer(unsigned(S_TB)) = a + b
                    report "Erreur : " & integer'image(a) & " + " & integer'image(b)
                    severity error;
            end loop;
        end loop;
        report "Simulation add_4bit terminee" severity note;
        wait;
    end process;

end Behavioral;
