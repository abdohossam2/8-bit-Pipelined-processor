library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity subtractor_8_bits is
    port (
        A        : in  std_logic_vector(7 downto 0);
        B        : in  std_logic_vector(7 downto 0);
        Diff     : out std_logic_vector(7 downto 0);
        Overflow : out std_logic
    );
end subtractor_8_bits;

architecture structural of subtractor_8_bits is

    component adder_8_bits is
        port (
            A        : in  std_logic_vector(7 downto 0);
            B        : in  std_logic_vector(7 downto 0);
            Cin      : in  std_logic;
            Sum      : out std_logic_vector(7 downto 0);
            Overflow : out std_logic;
            Cout     : out std_logic
        );
    end component;

    signal B_invert      : std_logic_vector(7 downto 0);
    signal B_plus1       : std_logic_vector(7 downto 0);  
    signal diff_s        : std_logic_vector(7 downto 0);

begin
    B_invert <= not B;        
    B_plus1  <= std_logic_vector(unsigned(B_invert) + 1);        

    ADDER_INST :adder_8_bits
        port map (
            A        => A,
            B        => B_plus1 ,
            Cin      => '0',
            Sum      => diff_s,
            Overflow => open,
	    Cout => open
        );

    Diff <= diff_s;

Overflow <= '1' 
    when ((A(7) = B_plus1(7)) and (A(7) /= diff_s(7))) or (B = "10000000")
    else '0';



end structural;

