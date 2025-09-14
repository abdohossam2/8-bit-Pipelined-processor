library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Data_Memory is
    Port (
        clk         : in  std_logic;
        addr        : in  std_logic_vector(7 downto 0);
        data_in     : in  std_logic_vector(7 downto 0);
        data_out    : out std_logic_vector(7 downto 0);
        read_enable : in  std_logic;
        write_enable: in  std_logic
    );
end Data_Memory;

architecture Behavioral of Data_Memory is
    type ram_type is array (0 to 255) of std_logic_vector(7 downto 0);
    signal RAM : ram_type := (others => (others => '0'));
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if write_enable = '1' then
                RAM(to_integer(unsigned(addr))) <= data_in;
            end if;
        end if;
    end process;

    process(addr, read_enable)
    begin
        if read_enable = '1' then
            data_out <= RAM(to_integer(unsigned(addr)));
        else
            data_out <= (others => 'Z');  -- High impedance when not reading
        end if;
    end process;

end Behavioral;

