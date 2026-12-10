----------------------------------------------------------------------------------
-- Atelier 4 - Partie 1 : Test bench du decodeur 2 vers 4
-- Teste les 8 combinaisons de G et e_in (20 ns chacune) et verifie
-- chaque sortie avec la table de verite.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity dec_2x4_TB is
end dec_2x4_TB;

architecture Behavioral of dec_2x4_TB is

    component Dec_2x4 is
        Port ( G     : in  STD_LOGIC;
               e_in  : in  STD_LOGIC_VECTOR (1 downto 0);
               s_out : out STD_LOGIC_VECTOR (3 downto 0));
    end component;

    signal G_TB     : STD_LOGIC := '1';
    signal e_in_TB  : STD_LOGIC_VECTOR (1 downto 0) := "00";
    signal s_out_TB : STD_LOGIC_VECTOR (3 downto 0);

begin

    DUT : Dec_2x4 port map (G => G_TB, e_in => e_in_TB, s_out => s_out_TB);

    stimulus : process
        variable attendu : STD_LOGIC_VECTOR (3 downto 0);
    begin
        for g in 1 downto 0 loop
            for i in 0 to 3 loop
                if g = 1 then G_TB <= '1'; else G_TB <= '0'; end if;
                e_in_TB <= std_logic_vector(to_unsigned(i, 2));
                wait for 20 ns;

                attendu := (others => '0');
                if g = 0 then
                    attendu(i) := '1';
                end if;
                assert s_out_TB = attendu
                    report "Erreur dec_2x4 pour G=" & integer'image(g) &
                           " e_in=" & integer'image(i) severity error;
            end loop;
        end loop;
        report "Simulation dec_2x4 terminee" severity note;
        wait;
    end process;

end Behavioral;
