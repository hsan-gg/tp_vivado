library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Compteur modulo 8 asynchrone fait de 3 bascules JK (J = K = 1 : elles basculent)
-- L'horloge de chaque bascule est la sortie de la precedente
entity COUNT_8 is
    Port ( CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
           Q   : out STD_LOGIC_VECTOR (2 downto 0));
end COUNT_8;

architecture Structural of COUNT_8 is
    component JK_FF is
        Port ( J, K, CLK, RST : in  STD_LOGIC;
               Q, Qn          : out STD_LOGIC);
    end component;

    signal Q_int : STD_LOGIC_VECTOR (2 downto 0);
begin
    FF0 : JK_FF port map (J => '1', K => '1', CLK => CLK,      RST => RST, Q => Q_int(0), Qn => open);
    FF1 : JK_FF port map (J => '1', K => '1', CLK => Q_int(0), RST => RST, Q => Q_int(1), Qn => open);
    FF2 : JK_FF port map (J => '1', K => '1', CLK => Q_int(1), RST => RST, Q => Q_int(2), Qn => open);
    Q <= Q_int;
end Structural;
