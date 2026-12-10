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
    signal CLK_TB   : STD_LOGIC := '0';
    signal din_TB   : STD_LOGIC := '0';
    signal reset_TB : STD_LOGIC := '0';
    signal dout_TB  : STD_LOGIC;
begin
    DUT : DET_Mealy port map (din => din_TB, CLK => CLK_TB,
                              reset => reset_TB, dout => dout_TB);

    clk : process
    begin
        wait for clk_period/2;
        CLK_TB <= not CLK_TB;
    end process;

    stim_proc : process
    begin
        reset_TB <= '1';
        wait for clk_period;
        reset_TB <= '0';
        wait;
    end process;

    -- Sequence d'entree : 0010101101 (un bit par periode d'horloge)
    input : process
    begin
        din_TB <= '0'; wait for clk_period;
        din_TB <= '0'; wait for clk_period;
        din_TB <= '1'; wait for clk_period;
        din_TB <= '0'; wait for clk_period;
        din_TB <= '1'; wait for clk_period;
        din_TB <= '0'; wait for clk_period;
        din_TB <= '1'; wait for clk_period;
        din_TB <= '1'; wait for clk_period;
        din_TB <= '0'; wait for clk_period;
        din_TB <= '1'; wait for clk_period;
    end process;
end Behavioral;
