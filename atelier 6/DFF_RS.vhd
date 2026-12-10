library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DFF_RS is
    Port ( D     : in  STD_LOGIC;
           Set   : in  STD_LOGIC;    -- mise a 1 asynchrone, active a '0'
           Reset : in  STD_LOGIC;    -- mise a 0 asynchrone, active a '0'
           CLK   : in  STD_LOGIC;
           Q     : out STD_LOGIC;
           Qn    : out STD_LOGIC);
end DFF_RS;

architecture Behavioral of DFF_RS is
    signal Q_int : STD_LOGIC := '0';
begin
    process (CLK, Set, Reset)          -- Set et Reset dans la liste : asynchrones
    begin
        if Reset = '0' then
            Q_int <= '0';
        elsif Set = '0' then
            Q_int <= '1';
        elsif (CLK'event and CLK = '1') then
            Q_int <= D;
        end if;
    end process;
    Q  <= Q_int;
    Qn <= not Q_int;
end Behavioral;
