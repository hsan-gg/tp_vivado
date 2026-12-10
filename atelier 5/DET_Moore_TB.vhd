----------------------------------------------------------------------------------
-- Atelier 5 - Partie 2 : Test bench de la machine de Moore
-- Memes process que pour la machine de Mealy (clk, stim_proc, input).
-- din change une fois par periode d'horloge (voir DET_Mealy_TB.vhd).
--
-- Difference visible sur le chronogramme : avec Moore, dout passe a 1
-- APRES le front montant qui recoit le dernier '1' de 101, et reste a 1
-- pendant toute une periode.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DET_Moore_TB is
end DET_Moore_TB;

architecture Behavioral of DET_Moore_TB is

    component DET_Moore is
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
    DUT : DET_Moore port map (din => din_TB, CLK => CLK_TB,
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
        din_TB <= '1'; wait for clk_period;   -- 101 -> dout = 1 a la periode suivante
        din_TB <= '0'; wait for clk_period;
        din_TB <= '1'; wait for clk_period;   -- 101 (recouvrement)
        din_TB <= '1'; wait for clk_period;
        din_TB <= '0'; wait for clk_period;
        din_TB <= '1'; wait for clk_period;   -- 101
    end process;

    -- Verification automatique (modele de reference) :
    -- apres chaque front montant, dout doit valoir 1 si les trois derniers
    -- bits echantillonnes valent "101".
    verif : process
        variable hist : STD_LOGIC_VECTOR (2 downto 0) := "000";
    begin
        wait until rising_edge(CLK_TB);
        if reset_TB = '1' then
            hist := "000";
        else
            hist := hist(1 downto 0) & din_TB;
        end if;
        wait for clk_period / 4;
        if reset_TB = '0' then
            if hist = "101" then
                assert dout_TB = '1' report "Erreur : 101 non detecte" severity error;
            else
                assert dout_TB = '0' report "Erreur : fausse detection" severity error;
            end if;
        end if;
    end process;

end Behavioral;
