----------------------------------------------------------------------------------
-- Atelier 6 - Partie 1 : Test bench de la bascule DFF_RAZ
-- Horloge 100 ns (fronts montants a 0, 100, 200, 300 ns...).
-- RAZ passe a '0' entre deux fronts : Q ne tombe a 0 qu'au front suivant,
-- ce qui montre que la remise a zero est synchrone.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DFF_RAZ_TB is
end DFF_RAZ_TB;

architecture Behavioral of DFF_RAZ_TB is

    component DFF_RAZ is
        Port ( D   : in  STD_LOGIC;
               CLK : in  STD_LOGIC;
               RAZ : in  STD_LOGIC;
               Q   : out STD_LOGIC;
               Qn  : out STD_LOGIC);
    end component;

    signal D_TB   : STD_LOGIC := '0';
    signal CLK_TB : STD_LOGIC := '0';
    signal RAZ_TB : STD_LOGIC := '1';
    signal Q_TB, Qn_TB : STD_LOGIC;

begin

    DUT : DFF_RAZ port map (D => D_TB, CLK => CLK_TB, RAZ => RAZ_TB,
                            Q => Q_TB, Qn => Qn_TB);

    -- horloge
    clk : process
    begin
        CLK_TB <= not CLK_TB;
        wait for 50 ns;
    end process;

    -- stimulus
    stim : process
    begin
        D_TB <= '1';   RAZ_TB <= '1';  wait for 120 ns;   -- front 100 ns : Q = 1
        RAZ_TB <= '0';                 wait for 60 ns;    -- RAZ = 0 a 120 ns : Q reste a 1 ...
        assert Q_TB = '1' report "RAZ ne doit pas etre asynchrone" severity error;
                                       wait for 40 ns;    -- ... jusqu'au front de 200 ns
        assert Q_TB = '0' report "RAZ synchrone non appliquee" severity error;
        RAZ_TB <= '1';                 wait for 100 ns;   -- front 300 ns : Q = 1
        assert Q_TB = '1' report "Erreur D -> Q" severity error;
        D_TB <= '0';                   wait for 100 ns;   -- front 400 ns : Q = 0
        assert Q_TB = '0' report "Erreur D -> Q" severity error;
        D_TB <= '1';                   wait for 200 ns;
        report "Simulation DFF_RAZ terminee" severity note;
        wait;
    end process;

end Behavioral;
