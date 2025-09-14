library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity multiplexer_alu is
    Port (
	regwrite  : in  std_logic;
        opcode    : in  std_logic_vector(2 downto 0);
        add_sum   : in  std_logic_vector(7 downto 0);
        add_ovf   : in  std_logic;
        sub_diff  : in  std_logic_vector(7 downto 0);
        sub_ovf   : in  std_logic;
        mul_result: in  std_logic_vector(7 downto 0);
        mul_ovf   : in  std_logic;
        cmp_out   : in  std_logic;
        result    : out std_logic_vector(7 downto 0);  -- changed here
        overflow  : out std_logic
    );
end multiplexer_alu;

architecture Behavioral of multiplexer_alu is
begin
    process(opcode, add_sum, add_ovf, sub_diff, sub_ovf, mul_result, mul_ovf, cmp_out,regwrite)
    begin
	if (regwrite='1')then
        case opcode is
            when "000" =>  
                result    <= add_sum; 
                overflow  <= add_ovf;  
            when "001" => 
                result    <= sub_diff;
                overflow  <= sub_ovf;
            when "010" =>  
                result    <= mul_result; 
                overflow  <= mul_ovf;
            when "011" =>  
                if cmp_out = '1' then
                    result <= std_logic_vector(to_signed(1, 8));
                else
                    result <= std_logic_vector(to_signed(0, 8));
                end if;
                overflow  <= '0';
            when others =>
                result    <= (others => '0');
                overflow  <= '0';
        end case;
	end if;
    end process;
end Behavioral;


