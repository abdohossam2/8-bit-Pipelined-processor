library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adder_8_bits is
    Port (
        A        : in  std_logic_vector(7 downto 0);
        B        : in  std_logic_vector(7 downto 0);
        Cin      : in  std_logic;
        Sum      : out std_logic_vector(7 downto 0);
        Overflow : out std_logic;
	Cout     : out std_logic
    );
end adder_8_bits;

architecture rtl of adder_8_bits is

    component full_adder
        Port (
            A    : in  std_logic;
            B    : in  std_logic;
            Cin  : in  std_logic;
            Sum  : out std_logic;
            Cout : out std_logic
        );
    end component;

    signal carry : std_logic_vector(7 downto 0);
    signal sum_s : std_logic_vector(7 downto 0);

begin

    FA0: full_adder port map (A(0), B(0), Cin,     sum_s(0), carry(0));
    FA1: full_adder port map (A(1), B(1), carry(0), sum_s(1), carry(1));
    FA2: full_adder port map (A(2), B(2), carry(1), sum_s(2), carry(2));
    FA3: full_adder port map (A(3), B(3), carry(2), sum_s(3), carry(3));
    FA4: full_adder port map (A(4), B(4), carry(3), sum_s(4), carry(4));
    FA5: full_adder port map (A(5), B(5), carry(4), sum_s(5), carry(5));
    FA6: full_adder port map (A(6), B(6), carry(5), sum_s(6), carry(6));
    FA7: full_adder port map (A(7), B(7), carry(6), sum_s(7), carry(7));

    Sum <= sum_s;
    Overflow <= '1' when (A(7) = B(7)) and (A(7) /= sum_s(7)) else '0';
    Cout <= carry(7);
end rtl;

