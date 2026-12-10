library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Version carte : memes ports que LFSR, mais le registre tourne sur une horloge lente
entity LFSR_top is
    Port ( CLK   : in  STD_LOGIC;                       -- 100 MHz, broche W5
           START : in  STD_LOGIC;
           S     : out STD_LOGIC_VECTOR (7 downto 0));
end LFSR_top;

architecture Structural of LFSR_top is
    component CLK_DIV is
        Port ( CLK_100MHz : in STD_LOGIC; CLK_SLOW : out STD_LOGIC);
    end component;
    component LFSR is
        Port ( CLK : in STD_LOGIC; START : in STD_LOGIC;
               S : out STD_LOGIC_VECTOR (7 downto 0));
    end component;
    signal CLK_SLOW : STD_LOGIC;
begin
    DIV : CLK_DIV port map (CLK_100MHz => CLK, CLK_SLOW => CLK_SLOW);
    REG : LFSR    port map (CLK => CLK_SLOW, START => START, S => S);
end Structural;
