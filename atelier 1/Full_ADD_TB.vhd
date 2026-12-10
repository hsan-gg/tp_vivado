library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Testbench de Full_ADD : les 8 lignes de la table de verite
entity Full_ADD_TB is
end Full_ADD_TB;

architecture Behavioral of Full_ADD_TB is
    component Full_ADD is
        Port ( A, B, Cin : in  STD_LOGIC;
               S, Cout   : out STD_LOGIC);
    end component;

    signal A_TB, B_TB, Cin_TB : STD_LOGIC := '0';
    signal S_TB, Cout_TB      : STD_LOGIC;
begin
    DUT : Full_ADD port map (A => A_TB, B => B_TB, Cin => Cin_TB,
                             S => S_TB, Cout => Cout_TB);

    process
    begin
        A_TB <= '0'; B_TB <= '0'; Cin_TB <= '0'; wait for 10 ns;
        A_TB <= '0'; B_TB <= '1'; Cin_TB <= '0'; wait for 10 ns;
        A_TB <= '1'; B_TB <= '0'; Cin_TB <= '0'; wait for 10 ns;
        A_TB <= '1'; B_TB <= '1'; Cin_TB <= '0'; wait for 10 ns;
        A_TB <= '0'; B_TB <= '0'; Cin_TB <= '1'; wait for 10 ns;
        A_TB <= '0'; B_TB <= '1'; Cin_TB <= '1'; wait for 10 ns;
        A_TB <= '1'; B_TB <= '0'; Cin_TB <= '1'; wait for 10 ns;
        A_TB <= '1'; B_TB <= '1'; Cin_TB <= '1'; wait for 10 ns;
        wait;                                     -- fin
    end process;
end Behavioral;
