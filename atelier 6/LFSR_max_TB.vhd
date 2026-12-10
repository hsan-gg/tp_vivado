library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity LFSR_max_TB is
end LFSR_max_TB;

architecture Behavioral of LFSR_max_TB is
    component LFSR_max is
        Port ( CLK   : in  STD_LOGIC;
               START : in  STD_LOGIC;
               S     : out STD_LOGIC_VECTOR (7 downto 0));
    end component;

    constant clk_period : time := 100 ns;
    signal CLK_TB   : STD_LOGIC := '0';
    signal START_TB : STD_LOGIC := '0';
    signal S_TB     : STD_LOGIC_VECTOR (7 downto 0);
begin
    DUT : LFSR_max port map (CLK => CLK_TB, START => START_TB, S => S_TB);

    clk : process
    begin
        wait for clk_period/2;
        CLK_TB <= not CLK_TB;
    end process;

    start_proc : process
    begin
        START_TB <= '0';                 -- initialisation : S = "11111110"
        wait for 2*clk_period;
        START_TB <= '1';                 -- le LFSR tourne librement
        wait;
    end process;
end Behavioral;
