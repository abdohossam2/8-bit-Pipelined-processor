library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity reg_file is
    Port (
        clk        : in  std_logic;
        RegWrite   : in  std_logic;
        read1_addr : in  std_logic_vector(1 downto 0);
        read2_addr : in  std_logic_vector(1 downto 0);
        write_reg  : in  std_logic_vector(1 downto 0);
        write_data : in  std_logic_vector(7 downto 0);
        read1_data : out std_logic_vector(7 downto 0);
        read2_data : out std_logic_vector(7 downto 0);
	print0 : out std_logic_vector(7 downto 0);
	print1 : out std_logic_vector(7 downto 0);
	print2 : out std_logic_vector(7 downto 0);
	print3 : out std_logic_vector(7 downto 0)
    );
end reg_file;

architecture Behavioral of reg_file is
    type reg_array is array (0 to 3) of std_logic_vector(7 downto 0);
    signal registers : reg_array := (others => (others => '0'));
begin
    read1_data <= registers(to_integer(unsigned(read1_addr))); --index must be integer
    read2_data <= registers(to_integer(unsigned(read2_addr)));

    process(clk)
    begin
        if rising_edge(clk) then
            if RegWrite = '1' then
                registers(to_integer(unsigned(write_reg))) <= write_data;
            end if;
        end if;
    end process;

print0 <= registers(0);
print1 <= registers(1);
print2 <= registers(2);
print3 <= registers(3);
end Behavioral;

