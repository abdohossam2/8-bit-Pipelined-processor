library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity beg_compare is
    Port (
        A     : in  std_logic_vector(7 downto 0);
        B     : in  std_logic_vector(7 downto 0);
        out1  : out std_logic
    );
end beg_compare;

architecture Structural of beg_compare is

    signal res      : std_logic_vector(7 downto 0);


begin
res <= A and B;
out1 <= '1' when res = A else '0';
end Structural;

