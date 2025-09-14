library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity instruction_memory is
    Port (
        Addr1   : in  std_logic_vector(7 downto 0);
        Addr2   : in  std_logic_vector(7 downto 0);
	inst_read2   : in  std_logic;
        Data1   : out std_logic_vector(7 downto 0);
        Data2   : out std_logic_vector(7 downto 0)
    );
end instruction_memory;

architecture Behavioral of instruction_memory is
    type memory_type is array (0 to 255) of std_logic_vector(7 downto 0);
    
signal ROM : memory_type := (
    0  => x"80",
    1  => x"07",
    2  => x"88",
    3  => x"03",
    4  => x"90",
    5  => x"03",
    6  => x"98",
    7  => x"9C",
    8  => x"02",
    9  => x"26",
    10 => x"C0",
    11 => x"00",
    12 => x"8D",
    13 => x"10",
    14 => x"B8",
    15 => x"00",
    16 => x"A8",
    17 => x"00",
    18 => x"E0",
    19 => x"17",
    20 => x"00",
    21 => x"00",
    22 => x"00",
    23 => x"54",
    24 => x"4E",
    25 => x"71",
    26 => x"99",
    27 => x"05",
    28 => x"70",
    29 => x"56", 
    30 => x"E0",
    31 => x"00",
    others => x"00"
);


begin
    process(Addr1, Addr2, inst_read2)
    begin

        Data1 <= ROM(to_integer(unsigned(Addr1)));
        if inst_read2 = '1' then
            Data2 <= ROM(to_integer(unsigned(Addr2)));
        else
            Data2 <= (others => '0'); 
        end if;
    end process;
end Behavioral;

