library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity BASCULE_D is
    Port ( D   : in  STD_LOGIC;
           CLK : in  STD_LOGIC;
           Q   : out STD_LOGIC);
end BASCULE_D;

architecture Behavioral of BASCULE_D is
begin
    process (CLK)
    begin
        if (CLK'event and CLK = '1') then     -- front montant
            Q <= D;
        end if;
    end process;
end Behavioral;
