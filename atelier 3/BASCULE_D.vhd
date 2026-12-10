library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Bascule D sur front montant
entity BASCULE_D is
    Port ( D   : in  STD_LOGIC;
           CLK : in  STD_LOGIC;
           Q   : out STD_LOGIC);
end BASCULE_D;

architecture Behavioral of BASCULE_D is
begin
    process (CLK)
    begin
        if rising_edge(CLK) then
            Q <= D;
        end if;
    end process;
end Behavioral;
