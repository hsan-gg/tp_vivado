library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;

library STD;
use STD.TEXTIO.ALL;

entity rca_4bit_TB is
end rca_4bit_TB;

architecture Behavioral of rca_4bit_TB is
    component rca_4bit is
        generic (N : INTEGER := 4);
        Port ( A : in  STD_LOGIC_VECTOR (N-1 downto 0);
               B : in  STD_LOGIC_VECTOR (N-1 downto 0);
               S : out STD_LOGIC_VECTOR (N downto 0));
    end component;

    signal A_TB : STD_LOGIC_VECTOR (3 downto 0);
    signal B_TB : STD_LOGIC_VECTOR (3 downto 0);
    signal S_TB : STD_LOGIC_VECTOR (4 downto 0);
begin
    DUT : rca_4bit generic map (N => 4)
                   port map (A => A_TB, B => B_TB, S => S_TB);

    stimulus : process
        file Finput  : TEXT open READ_MODE  is "C:/TP/Project_ADD/Project_ADD.sim/input_file.txt";
        file Foutput : TEXT open WRITE_MODE is "C:/TP/Project_ADD/Project_ADD.sim/ouput_file.txt";
        variable current_read_line   : line;
        variable current_read_field1 : STD_LOGIC_VECTOR (3 downto 0);
        variable current_read_field2 : STD_LOGIC_VECTOR (3 downto 0);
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
            write(current_write_line, string'(" S = "));
            write(current_write_line, S_TB);
            writeline(Foutput, current_write_line);
        end loop;
        wait;
    end process;
end Behavioral;
