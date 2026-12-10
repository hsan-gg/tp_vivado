library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Bascule D, front montant, remise a zero SYNCHRONE RAZ (active a '0')
entity DFF_RAZ is
    Port ( D   : in  STD_LOGIC;
           CLK : in  STD_LOGIC;
           RAZ : in  STD_LOGIC;
           Q   : out STD_LOGIC;
           Qn  : out STD_LOGIC);
end DFF_RAZ;

architecture Behavioral of DFF_RAZ is
    signal Q_int : STD_LOGIC := '0';
begin
    process (CLK)                  -- seulement CLK : RAZ n'agit qu'au front
    begin
        if rising_edge(CLK) then
            if RAZ = '0' then
                Q_int <= '0';
            else
                Q_int <= D;
            end if;
        end if;
    end process;

    Q  <= Q_int;
    Qn <= not Q_int;
end Behavioral;
