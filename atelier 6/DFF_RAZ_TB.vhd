library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Testbench de DFF_RAZ : montre que RAZ attend le front d'horloge
entity DFF_RAZ_TB is
end DFF_RAZ_TB;

architecture Behavioral of DFF_RAZ_TB is
    component DFF_RAZ is
        Port ( D, CLK, RAZ : in  STD_LOGIC;
               Q, Qn       : out STD_LOGIC);
    end component;

    signal CLK_TB : STD_LOGIC := '0';
    signal D_TB   : STD_LOGIC := '0';
    signal RAZ_TB : STD_LOGIC := '1';
    signal Q_TB, Qn_TB : STD_LOGIC;
begin
    DUT : DFF_RAZ port map (D => D_TB, CLK => CLK_TB, RAZ => RAZ_TB,
                            Q => Q_TB, Qn => Qn_TB);

    -- horloge 100 ns
    clk : process
    begin
        CLK_TB <= not CLK_TB;
        wait for 50 ns;
    end process;

    stim : process
    begin
        D_TB <= '1'; RAZ_TB <= '1'; wait for 160 ns;   -- Q passe a 1
        RAZ_TB <= '0';              wait for 130 ns;   -- Q passe a 0 au front de 200 ns
        RAZ_TB <= '1';              wait for 200 ns;   -- Q repasse a 1 au front suivant
        wait;
    end process;
end Behavioral;
