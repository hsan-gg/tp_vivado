library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity LFSR is
    Port ( CLK   : in  STD_LOGIC;
           START : in  STD_LOGIC;
           S     : out STD_LOGIC_VECTOR (7 downto 0));
end LFSR;

architecture Structural of LFSR is
    component DFF_RS is
        Port ( D, Set, Reset, CLK : in  STD_LOGIC;
               Q, Qn              : out STD_LOGIC);
    end component;

    signal Q_int     : STD_LOGIC_VECTOR (7 downto 0);   -- etat courant du registre
    signal D_int     : STD_LOGIC_VECTOR (7 downto 0);   -- entrees D des bascules
    signal Set_int   : STD_LOGIC_VECTOR (7 downto 0);
    signal Reset_int : STD_LOGIC_VECTOR (7 downto 0);
begin
    -- START = '0' : bascule 0 forcee a 0, bascules 1..7 forcees a 1 -> etat "11111110"
    -- START = '1' : tous les Set/Reset a '1' (inactifs) -> decalage normal
    Set_int(0)            <= '1';
    Reset_int(0)          <= START;
    Set_int(7 downto 1)   <= (others => START);
    Reset_int(7 downto 1) <= (others => '1');

    -- retroaction P(x) = 1 + x^3 + x^8 : XOR des sorties S2 et S7
    D_int(0)          <= Q_int(2) xor Q_int(7);
    D_int(7 downto 1) <= Q_int(6 downto 0);            -- decalage S0 -> S1 -> ... -> S7

    GEN_FF : for i in 0 to 7 generate
        FF : DFF_RS port map (D => D_int(i), Set => Set_int(i), Reset => Reset_int(i),
                              CLK => CLK, Q => Q_int(i), Qn => open);
    end generate GEN_FF;

    S <= Q_int;
end Structural;
