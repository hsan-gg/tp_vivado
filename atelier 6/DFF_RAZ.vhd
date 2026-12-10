library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DFF_RAZ is
    Port ( D   : in  STD_LOGIC;
           CLK : in  STD_LOGIC;
           RAZ : in  STD_LOGIC;     -- remise a zero synchrone, active a '0'
           Q   : out STD_LOGIC;
           Qn  : out STD_LOGIC);
end DFF_RAZ;

architecture Behavioral of DFF_RAZ is
    signal Q_int : STD_LOGIC := '0';
begin
    process (CLK)                    -- seulement CLK : tout est synchrone
    begin
        if (CLK'event and CLK = '1') then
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
