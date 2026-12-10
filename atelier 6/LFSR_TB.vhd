library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Testbench du LFSR (simuler 30000 ns)
entity LFSR_TB is
end LFSR_TB;

architecture Behavioral of LFSR_TB is
    component LFSR is
        Port ( CLK, START : in  STD_LOGIC;
               S          : out STD_LOGIC_VECTOR (7 downto 0));
    end component;

    constant clk_period : time := 100 ns;
    signal CLK_TB   : STD_LOGIC := '0';
    signal START_TB : STD_LOGIC := '0';
    signal S_TB     : STD_LOGIC_VECTOR (7 downto 0);
begin
    DUT : LFSR port map (CLK => CLK_TB, START => START_TB, S => S_TB);

    -- horloge 100 ns
    clk : process
    begin
        wait for clk_period/2;
        CLK_TB <= not CLK_TB;
    end process;

    -- START = 0 pendant 2 periodes (charge "11111110"), puis 1
    start_proc : process
    begin
        START_TB <= '0';
        wait for 2*clk_period;
        START_TB <= '1';
        wait;
    end process;
end Behavioral;
