library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity SHIFT_R is
    Port ( DATA : in  STD_LOGIC;
           CLK  : in  STD_LOGIC;
           Q    : out STD_LOGIC_VECTOR (3 downto 0));
end SHIFT_R;

architecture Structural of SHIFT_R is
    component BASCULE_D is
        Port ( D   : in  STD_LOGIC;
               CLK : in  STD_LOGIC;
               Q   : out STD_LOGIC);
    end component;

    signal Q_int : STD_LOGIC_VECTOR (3 downto 0);   -- copie interne lisible des sorties
begin
    -- l'entree serie arrive a gauche (bit 3) et se decale vers la droite (bit 0)
    B3 : BASCULE_D port map (D => DATA,     CLK => CLK, Q => Q_int(3));
    B2 : BASCULE_D port map (D => Q_int(3), CLK => CLK, Q => Q_int(2));
    B1 : BASCULE_D port map (D => Q_int(2), CLK => CLK, Q => Q_int(1));
    B0 : BASCULE_D port map (D => Q_int(1), CLK => CLK, Q => Q_int(0));
    Q <= Q_int;
end Structural;
