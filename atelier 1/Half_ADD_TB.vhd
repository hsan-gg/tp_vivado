----------------------------------------------------------------------------------
-- Testbench du demi-additionneur (alternative a "Force constant")
-- A ajouter avec "Add or create simulation sources".
-- Parcourt les 4 combinaisons de A et B (100 ns chacune).
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Half_ADD_TB is
end Half_ADD_TB;

architecture Behavioral of Half_ADD_TB is

    component Half_ADD
        Port ( A : in  STD_LOGIC;
               B : in  STD_LOGIC;
               S : out STD_LOGIC;
               R : out STD_LOGIC);
    end component;

    signal A, B : STD_LOGIC := '0';
    signal S, R : STD_LOGIC;

begin

    UUT : Half_ADD port map (A => A, B => B, S => S, R => R);

    stim : process
    begin
        A <= '0'; B <= '0'; wait for 100 ns;
        assert (S = '0' and R = '0') report "Erreur 0+0" severity error;

        A <= '0'; B <= '1'; wait for 100 ns;
        assert (S = '1' and R = '0') report "Erreur 0+1" severity error;

        A <= '1'; B <= '0'; wait for 100 ns;
        assert (S = '1' and R = '0') report "Erreur 1+0" severity error;

        A <= '1'; B <= '1'; wait for 100 ns;
        assert (S = '0' and R = '1') report "Erreur 1+1" severity error;

        report "Simulation Half_ADD terminee" severity note;
        wait;
    end process;

end Behavioral;
