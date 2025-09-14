library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity MUX is
    Port (
        input0 : in  std_logic_vector(7 downto 0);  
        input1 : in  std_logic_vector(7 downto 0);  
        sel    : in  std_logic;  
        out1   : out std_logic_vector(7 downto 0)   
    );
end MUX;

architecture Behavioral of MUX is
begin
    process(input0, input1, sel)
    begin
        if sel = '1' then
            out1 <= input0;
        else
            out1 <= input1;
        end if;
    end process;
end Behavioral;

