library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- LFSR 8 bits, P(x) = 1 + x^3 + x^8, fait de 8 bascules DFF_RS
-- START = '0' : charge "11111110"     START = '1' : le registre tourne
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

    signal Q_int, D_int, Set_int, Reset_int : STD_LOGIC_VECTOR (7 downto 0);
begin
    
    -- chargement (Set/Reset actifs a '0') : bascule 0 mise a 0, bascules 1 a 7 mises a 1
    Set_int   <= (7 downto 1 => START, 0 => '1');
    Reset_int <= (7 downto 1 => '1',   0 => START);

    -- decalage S0 -> S1 -> ... -> S7, retroaction S2 xor S7 dans S0
    D_int <= Q_int(6 downto 0) & (Q_int(2) xor Q_int(7));

    GEN_FF : for i in 0 to 7 generate
        FF : DFF_RS port map (D => D_int(i), Set => Set_int(i), Reset => Reset_int(i),
                              CLK => CLK, Q => Q_int(i), Qn => open);
    end generate GEN_FF;

    S <= Q_int;
end Structural;
