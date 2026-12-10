----------------------------------------------------------------------------------
-- Atelier 4 - Partie 3 : Test bench du multiplieur 2 bits x 2 bits
-- Teste les 16 combinaisons de A et B (20 ns chacune).
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mult_2bit_TB is
end mult_2bit_TB;

architecture Behavioral of mult_2bit_TB is

    component mult_2bit is
        Port ( A : in  STD_LOGIC_VECTOR (1 downto 0);
               B : in  STD_LOGIC_VECTOR (1 downto 0);
               P : out STD_LOGIC_VECTOR (3 downto 0));
    end component;

    signal A_TB, B_TB : STD_LOGIC_VECTOR (1 downto 0) := "00";
    signal P_TB       : STD_LOGIC_VECTOR (3 downto 0);

begin

    DUT : mult_2bit port map (A => A_TB, B => B_TB, P => P_TB);

    stimulus : process
    begin
        for a in 0 to 3 loop
            for b in 0 to 3 loop
                A_TB <= std_logic_vector(to_unsigned(a, 2));
                B_TB <= std_logic_vector(to_unsigned(b, 2));
                wait for 20 ns;
                assert to_integer(unsigned(P_TB)) = a * b
                    report "Erreur : " & integer'image(a) & " x " & integer'image(b)
                    severity error;
            end loop;
        end loop;
        report "Simulation mult_2bit terminee" severity note;
        wait;
    end process;

end Behavioral;
