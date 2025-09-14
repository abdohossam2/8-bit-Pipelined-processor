library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity if_id_reg is
    port (
        clk         : in  std_logic;
        rst         : in  std_logic;
        en         : in  std_logic;
        hazard_if         : in  std_logic;  -- pipeline enable (stall = '1')
        instr_byte1_in : in  std_logic_vector(7 downto 0);
        instr_byte2_in : in  std_logic_vector(7 downto 0);
        instr_byte1_out: out std_logic_vector(7 downto 0);
        instr_byte2_out: out std_logic_vector(7 downto 0);
	bubble         : out  std_logic;
	pc_current_in: in std_logic_vector(7 downto 0);
	pc_next_in: in std_logic_vector(7 downto 0);
	pc_current_out: out std_logic_vector(7 downto 0);
	pc_next_out: out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of if_id_reg is
    signal instr1_q, instr2_q ,pc_current_q,pc_next_q: std_logic_vector(7 downto 0);
begin
    process(clk, rst)
    begin
        if rst = '1' then
            instr1_q <= (others => '0');
            instr2_q <= (others => '0');
	     pc_current_q <= (others => '0');
		pc_next_q <= (others => '0');

	    bubble<='0';
        elsif falling_edge(clk) and en='1' then
            if (hazard_if = '0' )then
                instr1_q <= instr_byte1_in;
                instr2_q <= instr_byte2_in;
	        bubble<='0';
		pc_current_q <= pc_current_in;
		pc_next_q <= pc_next_in;
	    elsif (hazard_if = '1') then
            instr1_q <= (others => '0');
            instr2_q <= (others => '0');
	    	    pc_current_q <= (others => '0');
		pc_next_q <= (others => '0');
		bubble<='1';
            end if;
        end if;
    end process;

    instr_byte1_out <= instr1_q;
    instr_byte2_out <= instr2_q;
pc_current_out <= pc_current_q;
pc_next_out <= pc_next_q;
end architecture;

