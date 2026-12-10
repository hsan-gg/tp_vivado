library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Testbench des deux registres a decalage (meme entree pour les deux)
entity SHIFT_TB is
end SHIFT_TB;

architecture Behavioral of SHIFT_TB is
    component SHIFT_R is
        Port ( DATA, CLK : in  STD_LOGIC;
               Q         : out STD_LOGIC_VECTOR (3 downto 0));
    end component;
    component SHIFT_L is
        Port ( DATA, CLK : in  STD_LOGIC;
               Q         : out STD_LOGIC_VECTOR (3 downto 0));
    end component;

    constant clk_period : time := 20 ns;
    signal CLK_TB  : STD_LOGIC := '0';
    signal DATA_TB : STD_LOGIC := '0';
    signal QR_TB, QL_TB : STD_LOGIC_VECTOR (3 downto 0);
begin
    DUT_R : SHIFT_R port map (DATA => DATA_TB, CLK => CLK_TB, Q => QR_TB);
    DUT_L : SHIFT_L port map (DATA => DATA_TB, CLK => CLK_TB, Q => QL_TB);

    -- horloge 20 ns
    clk : process
    begin
        wait for clk_period/2;
        CLK_TB <= not CLK_TB;
    end process;

    -- envoie 1, 0, 1, 1 puis des 0 pour vider le registre
    stimulus : process
    begin
        DATA_TB <= '1'; wait for clk_period;
        DATA_TB <= '0'; wait for clk_period;
        DATA_TB <= '1'; wait for clk_period;
        DATA_TB <= '1'; wait for clk_period;
        DATA_TB <= '0'; wait for 4*clk_period;
        wait;
    end process;
end Behavioral;
