library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity compare_8_bits is
    Port (
        A     : in  std_logic_vector(7 downto 0);
        B     : in  std_logic_vector(7 downto 0);
        flag1 : in  std_logic;  -- '1' for GT, '0' for LT
        out1  : out std_logic
    );
end compare_8_bits;

architecture Structural of compare_8_bits is

    component subtractor_8_bits is
        port (
            A        : in  std_logic_vector(7 downto 0);
            B        : in  std_logic_vector(7 downto 0);
            Diff     : out std_logic_vector(7 downto 0);
            Overflow : out std_logic
        );
    end component;

    signal diff      : std_logic_vector(7 downto 0);
    signal ovf       : std_logic;

begin
    SUB1: subtractor_8_bits
        port map (
            A        => A,
            B        => B,
            Diff     => diff,
            Overflow => ovf
        );

    process(diff, ovf, flag1)
    begin
        if flag1 = '1' then
	    if (B="10000000") then
		out1 <= '1';
    -- Case 1: Positive result (diff(7) = '0') and no overflow ? A > B.
           --Case 2: Negative result (diff(7) = '1') but overflow happened 
           --This negative is actually a large positive (due to wrap), so A > B.
            elsif (diff(7) = '0' and ovf = '0') or (diff(7) = '1' and ovf = '1') then
                out1 <= '1';
            else
                out1 <= '0';
            end if;
        else
	    if (B="10000000") then
		out1 <= '0';
            elsif (diff(7) = '1' and ovf = '0') or (diff(7) = '0' and ovf = '1') then
                out1 <= '1';
            else
                out1 <= '0';
            end if;
        end if;
    end process;

end Structural;

