library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Registre a decalage a gauche (4 bits) fait de 4 bascules D
-- DATA entre dans le bit 0 et monte vers le bit 3
entity SHIFT_L is
    Port ( DATA : in  STD_LOGIC;
           CLK  : in  STD_LOGIC;
           Q    : out STD_LOGIC_VECTOR (3 downto 0));
end SHIFT_L;

architecture Structural of SHIFT_L is
    component BASCULE_D is
        Port ( D, CLK : in  STD_LOGIC;
               Q      : out STD_LOGIC);
    end component;

    signal Q_int : STD_LOGIC_VECTOR (3 downto 0);   -- copie lisible des sorties
begin
    B0 : BASCULE_D port map (D => DATA,     CLK => CLK, Q => Q_int(0));
    B1 : BASCULE_D port map (D => Q_int(0), CLK => CLK, Q => Q_int(1));
    B2 : BASCULE_D port map (D => Q_int(1), CLK => CLK, Q => Q_int(2));
    B3 : BASCULE_D port map (D => Q_int(2), CLK => CLK, Q => Q_int(3));
    Q <= Q_int;
end Structural;
