library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Bascule JK sur front descendant, remise a zero asynchrone RST (active a '1')
entity JK_FF is
    Port ( J   : in  STD_LOGIC;
           K   : in  STD_LOGIC;
           CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
           Q   : out STD_LOGIC;
           Qn  : out STD_LOGIC);
end JK_FF;

architecture Behavioral of JK_FF is
    signal Q_int : STD_LOGIC;
begin
    process (CLK, RST)
    begin
        if RST = '1' then
            Q_int <= '0';
        elsif falling_edge(CLK) then
            if    J = '0' and K = '1' then Q_int <= '0';          -- mise a 0
            elsif J = '1' and K = '0' then Q_int <= '1';          -- mise a 1
            elsif J = '1' and K = '1' then Q_int <= not Q_int;    -- basculement
            end if;                                               -- J = K = 0 : memorisation
        end if;
    end process;

    Q  <= Q_int;
    Qn <= not Q_int;
end Behavioral;
