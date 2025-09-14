library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity PC is
    Port (
        clk   : in  std_logic;
        reset : in  std_logic;
	pc_hazard: in  std_logic;
        pc_in : in  std_logic_vector(7 downto 0);
        pc_out: out std_logic_vector(7 downto 0)
    );
end PC;

architecture Behavioral of PC is
begin
    process(clk, reset)
    begin
        if reset = '1' then
            pc_out <= (others => '0');  
        elsif falling_edge(clk) and pc_hazard='0' then
            pc_out <= pc_in;
        end if;
    end process;
end Behavioral;

