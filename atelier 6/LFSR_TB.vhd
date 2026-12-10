----------------------------------------------------------------------------------
-- Atelier 6 - Partie 2 : Test bench du LFSR (P(x) = 1 + x^3 + x^8)
-- START_TB = '0' au debut (chargement de "11111110"), puis '1' (le LFSR tourne).
-- Horloge 100 ns. Simuler 30000 ns (> 256 x 100 ns), comme dans l'enonce.
--
-- Le process "periode" compte automatiquement le nombre de fronts
-- d'horloge avant que l'etat initial "11111110" revienne, c'est-a-dire le
-- nombre de valeurs pseudo-aleatoires differentes generees.
-- Resultat attendu : 217 (dans la Tcl Console).
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity LFSR_TB is
end LFSR_TB;

architecture Behavioral of LFSR_TB is

    component LFSR is
        Port ( CLK   : in  STD_LOGIC;
               START : in  STD_LOGIC;
               S     : out STD_LOGIC_VECTOR (7 downto 0));
    end component;

    constant clk_period : time := 100 ns;

    signal CLK_TB   : STD_LOGIC := '0';
    signal START_TB : STD_LOGIC := '0';   -- '0' au depart : initialisation !
    signal S_TB     : STD_LOGIC_VECTOR (7 downto 0);

begin

    DUT : LFSR port map (CLK => CLK_TB, START => START_TB, S => S_TB);

    -- horloge
    clk : process
    begin
        CLK_TB <= not CLK_TB;
        wait for clk_period / 2;
    end process;

    -- START : '0' pendant 2 periodes (etat "11111110"), puis '1'
    start_proc : process
    begin
        START_TB <= '0';
        wait for 2 * clk_period + 20 ns;
        START_TB <= '1';
        wait;
    end process;

    -- mesure de la periode du LFSR
    periode : process
        constant ETAT_INIT : STD_LOGIC_VECTOR (7 downto 0) := "11111110";
        variable n : integer := 0;
    begin
        wait until START_TB = '1';
        assert S_TB = ETAT_INIT report "Etat initial incorrect" severity error;
        loop
            wait until rising_edge(CLK_TB);
            wait for 1 ns;
            n := n + 1;
            assert S_TB /= "00000000" report "LFSR bloque a 0" severity error;
            exit when S_TB = ETAT_INIT or n > 300;
        end loop;
        report "LFSR : l'etat initial revient apres " & integer'image(n) &
               " fronts -> " & integer'image(n) & " valeurs pseudo-aleatoires"
               severity note;
        wait;
    end process;

end Behavioral;
