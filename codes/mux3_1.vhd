library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux3_1 is
    port(
        a   : in  std_logic_vector(7 downto 0); -- input 0
        b   : in  std_logic_vector(7 downto 0); -- input 1
        c   : in  std_logic_vector(7 downto 0); -- input 2
        sel : in  std_logic_vector(1 downto 0); -- 2-bit select
        y   : out std_logic_vector(7 downto 0)  -- output
    );
end entity;

architecture rtl of mux3_1 is
begin
    process(a, b, c, sel)
    begin
        case sel is
            when "00" => y <= a; -- Default (ID stage data)
            when "01" => y <= b; -- Forward from EX stage
            when "10" => y <= c; -- Forward from MEM stage
            when others => y <= (others => '0'); -- Safety
        end case;
    end process;
end architecture;

