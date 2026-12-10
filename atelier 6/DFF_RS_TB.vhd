----------------------------------------------------------------------------------
-- Atelier 6 - Partie 1 : Test bench de la bascule DFF_RS
-- Reprend les 4 process de l'enonce (clk, sett, resett, input).
-- Chaque process se repete (pas de "wait;" final) :
--   CLK   : periode 100 ns
--   Set   : '1' 250 ns, '0' 270 ns, '1' 480 ns          (cycle de 1000 ns)
--   Reset : '1' 40 ns,  '0' 180 ns, '1' 780 ns          (cycle de 1000 ns)
--   D     : '0' 60 ns,  '1' 370 ns, '0' 230 ns, '1' 340 ns (cycle de 1000 ns)
-- CLK_TB est initialise a '0' (sinon "not 'U'" reste 'U').
-- Fronts montants de CLK a 0, 100, 200 ns...
-- Lancer la simulation sur 2000 ns ou plus.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DFF_RS_TB is
end DFF_RS_TB;

architecture Behavioral of DFF_RS_TB is

    component DFF_RS is
        Port ( D     : in  STD_LOGIC;
               Set   : in  STD_LOGIC;
               Reset : in  STD_LOGIC;
               CLK   : in  STD_LOGIC;
               Q     : out STD_LOGIC;
               Qn    : out STD_LOGIC);
    end component;

    signal D_TB     : STD_LOGIC := '0';
    signal Set_TB   : STD_LOGIC := '1';
    signal Reset_TB : STD_LOGIC := '1';
    signal CLK_TB   : STD_LOGIC := '0';
    signal Q_TB, Qn_TB : STD_LOGIC;

begin

    DUT : DFF_RS port map (D => D_TB, Set => Set_TB, Reset => Reset_TB,
                           CLK => CLK_TB, Q => Q_TB, Qn => Qn_TB);

    -- Process pour la creation du signal CLK
    clk : process
    begin
        CLK_TB <= not CLK_TB;
        wait for 50 ns;
    end process;

    -- Process pour la creation du signal Set
    sett : process
    begin
        Set_TB <= '1'; wait for 250 ns;
        Set_TB <= '0'; wait for 270 ns;
        Set_TB <= '1'; wait for 480 ns;
    end process;

    -- Process pour la creation du signal Reset
    resett : process
    begin
        Reset_TB <= '1'; wait for 40 ns;
        Reset_TB <= '0'; wait for 180 ns;
        Reset_TB <= '1'; wait for 780 ns;
    end process;

    -- Process pour la creation du signal d'entree D
    input : process
    begin
        D_TB <= '0'; wait for 60 ns;
        D_TB <= '1'; wait for 370 ns;
        D_TB <= '0'; wait for 230 ns;
        D_TB <= '1'; wait for 340 ns;
    end process;

    -- Verifications ponctuelles (premier cycle de 1000 ns)
    verif : process
    begin
        wait for 45 ns;   assert Q_TB = '0' report "Reset asynchrone (40 ns)" severity error;
        wait for 210 ns;  assert Q_TB = '1' report "Set asynchrone (250 ns)"  severity error;  -- 255 ns
        wait for 410 ns;  assert Q_TB = '0' report "D = 0 au front de 600 ns" severity error;  -- 665 ns
        wait for 100 ns;  assert Q_TB = '1' report "D = 1 au front de 700 ns" severity error;  -- 765 ns
        report "Verifications DFF_RS terminees" severity note;
        wait;
    end process;

end Behavioral;
