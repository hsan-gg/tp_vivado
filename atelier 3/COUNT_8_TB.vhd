----------------------------------------------------------------------------------
-- Atelier 3 - Partie 5 : Test bench du compteur modulo 8
-- Horloge 20 ns. Reset au debut, puis 20 fronts : on doit voir
-- 1,2,3,4,5,6,7,0,1,... Un Reset est applique en cours de comptage.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity COUNT_8_TB is
end COUNT_8_TB;

architecture Behavioral of COUNT_8_TB is

    component COUNT_8 is
        Port ( CLK   : in  STD_LOGIC;
               Reset : in  STD_LOGIC;
               Q     : out STD_LOGIC_VECTOR (2 downto 0));
    end component;

    constant T : time := 20 ns;

    signal CLK_TB   : STD_LOGIC := '0';
    signal Reset_TB : STD_LOGIC := '1';
    signal Q_TB     : STD_LOGIC_VECTOR (2 downto 0);
    signal fin      : boolean := false;

begin

    DUT : COUNT_8 port map (CLK => CLK_TB, Reset => Reset_TB, Q => Q_TB);

    -- horloge
    clk_process : process
    begin
        while not fin loop
            CLK_TB <= '0'; wait for T/2;
            CLK_TB <= '1'; wait for T/2;
        end loop;
        wait;
    end process;

    -- stimulus + verification
    stimulus : process
    begin
        Reset_TB <= '1';
        wait for 25 ns;
        Reset_TB <= '0';

        for i in 1 to 20 loop
            wait until rising_edge(CLK_TB);
            wait for 5 ns;   -- temps de propagation de la cascade
            assert to_integer(unsigned(Q_TB)) = i mod 8
                report "Erreur compteur au front " & integer'image(i) severity error;
        end loop;

        -- reset asynchrone en cours de comptage
        wait for 3 ns;
        Reset_TB <= '1';
        wait for 1 ns;
        assert Q_TB = "000" report "Erreur : reset" severity error;
        wait for 2*T;
        Reset_TB <= '0';
        wait for 4*T;

        report "Simulation COUNT_8 terminee" severity note;
        fin <= true;
        wait;
    end process;

end Behavioral;
