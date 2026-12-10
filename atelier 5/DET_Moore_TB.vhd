library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Testbench du detecteur de "101" (Moore)
entity DET_Moore_TB is
end DET_Moore_TB;

architecture Behavioral of DET_Moore_TB is
    component DET_Moore is
        Port ( din, CLK, reset : in  STD_LOGIC;
               dout            : out STD_LOGIC);
    end component;

    constant clk_period : time := 100 ns;
    signal CLK_TB   : STD_LOGIC := '0';
    signal din_TB   : STD_LOGIC := '0';
    signal reset_TB : STD_LOGIC := '0';
    signal dout_TB  : STD_LOGIC;
begin
    DUT : DET_Moore port map (din => din_TB, CLK => CLK_TB,
                              reset => reset_TB, dout => dout_TB);

    -- horloge 100 ns
    clk : process
    begin
        wait for clk_period/2;
        CLK_TB <= not CLK_TB;
    end process;

    -- reset pendant la premiere periode
    stim_proc : process
    begin
        reset_TB <= '1';
        wait for clk_period;
        reset_TB <= '0';
        wait;
    end process;

    -- envoie 0010101101, un bit par periode (puis recommence)
    input : process
        constant SEQ : STD_LOGIC_VECTOR (0 to 9) := "0010101101";
    begin
        for i in SEQ'range loop
            din_TB <= SEQ(i);
            wait for clk_period;
        end loop;
    end process;
end Behavioral;
