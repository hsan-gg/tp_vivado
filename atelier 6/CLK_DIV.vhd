library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Diviseur d'horloge : 100 MHz / 2^26 = environ 1,5 Hz
entity CLK_DIV is
    Port ( CLK_100MHz : in  STD_LOGIC;
           CLK_SLOW   : out STD_LOGIC);
end CLK_DIV;

architecture Behavioral of CLK_DIV is
    signal cpt : unsigned (25 downto 0) := (others => '0');
begin
    process (CLK_100MHz)
    begin
        if rising_edge(CLK_100MHz) then
            cpt <= cpt + 1;
        end if;
    end process;

    CLK_SLOW <= cpt(25);     -- le bit de poids fort change le plus lentement
end Behavioral;
