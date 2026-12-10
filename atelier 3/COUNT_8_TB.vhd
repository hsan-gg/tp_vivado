library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Testbench du compteur modulo 8
entity COUNT_8_TB is
end COUNT_8_TB;

architecture Behavioral of COUNT_8_TB is
    component COUNT_8 is
        Port ( CLK, RST : in  STD_LOGIC;
               Q        : out STD_LOGIC_VECTOR (2 downto 0));
    end component;

    constant clk_period : time := 20 ns;
    signal CLK_TB : STD_LOGIC := '0';
    signal RST_TB : STD_LOGIC := '1';
    signal Q_TB   : STD_LOGIC_VECTOR (2 downto 0);
begin
    DUT : COUNT_8 port map (CLK => CLK_TB, RST => RST_TB, Q => Q_TB);

    -- horloge 20 ns
    clk : process
    begin
        wait for clk_period/2;
        CLK_TB <= not CLK_TB;
    end process;

    -- reset au debut, puis le compteur tourne
    stim : process
    begin
        RST_TB <= '1'; wait for 25 ns;
        RST_TB <= '0';
        wait;
    end process;
end Behavioral;
