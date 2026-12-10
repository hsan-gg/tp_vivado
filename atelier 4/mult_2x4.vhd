library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mult_2x4 is
    generic (N : INTEGER := 2);
    Port ( A : in  STD_LOGIC_VECTOR (N-1 downto 0);
           B : in  STD_LOGIC_VECTOR (N-1 downto 0);
           P : out STD_LOGIC_VECTOR (2*N-1 downto 0));
end mult_2x4;

architecture Behavioral of mult_2x4 is
begin
    process (A, B)
    begin
        P <= std_logic_vector(unsigned(A) * unsigned(B));   -- N bits x N bits = 2N bits
    end process;
end Behavioral;
