library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Shift_reg_8x8 is
    Port ( CLK   : in  STD_LOGIC;
           Reset : in  STD_LOGIC;
           Din   : in  STD_LOGIC_VECTOR (7 downto 0);
           Dout0 : out STD_LOGIC_VECTOR (7 downto 0);
           Dout1 : out STD_LOGIC_VECTOR (7 downto 0);
           Dout2 : out STD_LOGIC_VECTOR (7 downto 0);
           Dout3 : out STD_LOGIC_VECTOR (7 downto 0));
end Shift_reg_8x8;

architecture Behavioral of Shift_reg_8x8 is
    signal R0, R1, R2, R3 : STD_LOGIC_VECTOR (7 downto 0);   -- les quatre registres 8 bits
begin
    process (CLK, Reset)
    begin
        if Reset = '0' then                         -- reset asynchrone, actif a l'etat bas
            R0 <= (others => '0');
            R1 <= (others => '0');
            R2 <= (others => '0');
            R3 <= (others => '0');
        elsif (CLK'event and CLK = '1') then
            R0 <= Din;
            R1 <= R0;
            R2 <= R1;
            R3 <= R2;
        end if;
    end process;

    Dout0 <= R0;
    Dout1 <= R1;
    Dout2 <= R2;
    Dout3 <= R3;
end Behavioral;
