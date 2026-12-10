library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;

library STD;
use STD.TEXTIO.ALL;

entity mult_2x4_TB is
end mult_2x4_TB;

architecture Behavioral of mult_2x4_TB is
    component mult_2x4 is
        generic (N : INTEGER := 2);
        Port ( A : in  STD_LOGIC_VECTOR (N-1 downto 0);
               B : in  STD_LOGIC_VECTOR (N-1 downto 0);
               P : out STD_LOGIC_VECTOR (2*N-1 downto 0));
    end component;

    signal A_TB, B_TB : STD_LOGIC_VECTOR (1 downto 0);
    signal P_TB       : STD_LOGIC_VECTOR (3 downto 0);
begin
    DUT : mult_2x4 generic map (N => 2)
                   port map (A => A_TB, B => B_TB, P => P_TB);

    stimulus : process
        file Finput  : TEXT open READ_MODE  is "C:/TP/Project_MULT/Project_MULT.sim/input_file.txt";
        file Foutput : TEXT open WRITE_MODE is "C:/TP/Project_MULT/Project_MULT.sim/ouput_file.txt";
        variable current_read_line   : line;
        variable current_read_field1 : STD_LOGIC_VECTOR (1 downto 0);
        variable current_read_field2 : STD_LOGIC_VECTOR (1 downto 0);
        variable current_write_line  : line;
    begin
        while (not endfile(Finput)) loop
            readline(Finput, current_read_line);
            read(current_read_line, current_read_field1);
            read(current_read_line, current_read_field2);
            A_TB <= current_read_field1;
            B_TB <= current_read_field2;
            wait for 10 ns;
            write(current_write_line, string'("A = "));
            write(current_write_line, A_TB);
            write(current_write_line, string'(" B = "));
            write(current_write_line, B_TB);
            write(current_write_line, string'(" P = "));
            write(current_write_line, P_TB);
            writeline(Foutput, current_write_line);
        end loop;
        wait;
    end process;
end Behavioral;
