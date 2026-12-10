----------------------------------------------------------------------------------
-- Atelier 5 - Partie 1 : Test bench de la machine de Mealy
-- Reprend les 3 process de l'enonce (clk, stim_proc, input).
--
-- Correction par rapport a l'enonce : l'horloge a une periode de 100 ns
-- (CLK_TB change tous les 50 ns), alors que din changeait tous les 10 ns :
-- la plupart des bits n'etaient jamais vus par la machine. Ici din change
-- une fois par periode d'horloge (wait for clk_period), au milieu de
-- l'intervalle entre deux fronts montants.
-- CLK_TB est initialise (sinon "not 'U'" reste 'U') a '1' : les fronts
-- montants tombent a 50, 150, 250 ns..., loin des changements de din
-- (0, 100, 200 ns...).
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DET_Mealy_TB is
end DET_Mealy_TB;

architecture Behavioral of DET_Mealy_TB is

    component DET_Mealy is
        Port ( din   : in  STD_LOGIC;
               CLK   : in  STD_LOGIC;
               reset : in  STD_LOGIC;
               dout  : out STD_LOGIC);
    end component;

    constant clk_period : time := 100 ns;

    signal din_TB   : STD_LOGIC := '0';
    signal CLK_TB   : STD_LOGIC := '1';   -- fronts montants a 50, 150, 250 ns...
    signal reset_TB : STD_LOGIC := '0';
    signal dout_TB  : STD_LOGIC;

begin

    -- device under test
    DUT : DET_Mealy port map (din => din_TB, CLK => CLK_TB,
                              reset => reset_TB, dout => dout_TB);

    -- Process pour la creation du signal CLK
    clk : process
    begin
        CLK_TB <= not CLK_TB;
        wait for clk_period / 2;     -- 50 ns
    end process;

    -- Process pour la creation du signal reset
    stim_proc : process
    begin
        reset_TB <= '1';
        wait for clk_period;
        reset_TB <= '0';
        wait;
    end process;

    -- Process pour la creation du signal din
    -- Entree de sequence : 0010101101 (repetee)
    input : process
    begin
        din_TB <= '0'; wait for clk_period;
        din_TB <= '0'; wait for clk_period;
        din_TB <= '1'; wait for clk_period;
        din_TB <= '0'; wait for clk_period;
        din_TB <= '1'; wait for clk_period;   -- 101 -> dout = 1
        din_TB <= '0'; wait for clk_period;
        din_TB <= '1'; wait for clk_period;   -- 101 -> dout = 1 (recouvrement)
        din_TB <= '1'; wait for clk_period;
        din_TB <= '0'; wait for clk_period;
        din_TB <= '1'; wait for clk_period;   -- 101 -> dout = 1
    end process;

    -- Verification automatique (modele de reference) :
    -- juste avant chaque front montant, dout doit valoir 1 si les deux
    -- derniers bits echantillonnes valent "10" et que din = '1'.
    verif : process
        variable hist : STD_LOGIC_VECTOR (1 downto 0) := "00";
    begin
        wait until falling_edge(CLK_TB);
        wait for clk_period / 4;          -- din est stable ici
        if reset_TB = '0' then
            if hist = "10" and din_TB = '1' then
                assert dout_TB = '1' report "Erreur : 101 non detecte" severity error;
            else
                assert dout_TB = '0' report "Erreur : fausse detection" severity error;
            end if;
        end if;
        wait until rising_edge(CLK_TB);
        if reset_TB = '1' then
            hist := "00";
        else
            hist := hist(0) & din_TB;
        end if;
    end process;

end Behavioral;
