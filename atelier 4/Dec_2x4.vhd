library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Decodeur 2 vers 4, validation G active a '0'
entity Dec_2x4 is
    Port ( G     : in  STD_LOGIC;
           e_in  : in  STD_LOGIC_VECTOR (1 downto 0);
           s_out : out STD_LOGIC_VECTOR (3 downto 0));
end Dec_2x4;

architecture Behavioral of Dec_2x4 is
begin
    s_out <= "0000" when G = '1'       else    -- decodeur desactive
             "0001" when e_in = "00"   else
             "0010" when e_in = "01"   else
             "0100" when e_in = "10"   else
             "1000";                           -- e_in = "11"
end Behavioral;
