library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mult_8_bits is
    Port (
        A, B      : in  std_logic_vector(7 downto 0);
        Result    : out std_logic_vector(7 downto 0);
        Overflow  : out std_logic
    );
end mult_8_bits;

architecture Behavioral of mult_8_bits is

component adder_8_bits is
    Port (
        A        : in  std_logic_vector(7 downto 0);
        B        : in  std_logic_vector(7 downto 0);
        Cin      : in  std_logic;
        Sum      : out std_logic_vector(7 downto 0);
        Overflow : out std_logic;
	Cout     : out std_logic
    );
end component;
    signal A_invert,A_final,A_pos,B_invert,B_final,B_pos,Result_neg,Result_invert : std_logic_vector(7 downto 0);
    signal sign_out : std_logic;
    signal temp1,temp2,temp3,temp4,temp5,temp6,temp7,temp9,temp10,temp11,temp12,temp13,temp14 : std_logic_vector(7 downto 0);
    signal add1,add2,add3,add4,add5,add6 : std_logic_vector(7 downto 0);
    signal res : std_logic_vector(15 downto 0);
begin


sign_out <= '0' when (A(7) = '0' and B(7) = '0') else
            '1' when (A(7) = '1' and B(7) = '0') else
            '1' when (A(7) = '0' and B(7) = '1') else
            '0' when (A(7) = '1' and B(7) = '1');
A_invert <= not A;
B_invert <= not B;
u_add_negA:  adder_8_bits port map (A_invert, "00000000", '1', A_pos, open, open);
u_add_negB:  adder_8_bits port map (B_invert, "00000000", '1', B_pos, open, open);

A_final <= A_pos when (A(7) = '1')
        else A     when (A(7) = '0') ;

B_final <= B     when ( B(7) = '0')
        else B_pos when ( B(7) = '1');


temp1 <= '0'&(A_final(6 downto 0) AND (6 downto 0 => B_final(0)));
temp2 <= '0'&(A_final(6 downto 0) AND (6 downto 0 => B_final(1)));
temp3 <='0'&(A_final(6 downto 0) AND (6 downto 0 => B_final(2)));
temp4 <= '0'&(A_final(6 downto 0) AND (6 downto 0 => B_final(3)));
temp5 <='0'&(A_final(6 downto 0) AND (6 downto 0 => B_final(4)));
temp6 <='0'&(A_final(6 downto 0) AND (6 downto 0 => B_final(5)));
temp7 <= '0'&(A_final(6 downto 0) AND (6 downto 0 => B_final(6)));


temp9<= '0'&temp1(7 downto 1);
u1:adder_8_bits port map (temp2,temp9,'0',add1,open,open);
temp10 <= '0' & add1(7 downto 1);
u2:adder_8_bits port map (temp3,temp10,'0',add2,open,open);
temp11 <= '0' & add2(7 downto 1);
u3:adder_8_bits port map (temp4,temp11,'0',add3,open,open);
temp12 <= '0' & add3(7 downto 1);
u4:adder_8_bits port map (temp5,temp12,'0',add4,open,open);
temp13 <= '0' & add4(7 downto 1);
u5:adder_8_bits port map (temp6,temp13,'0',add5,open,open);
temp14 <= '0' & add5(7 downto 1);
u6:adder_8_bits port map (temp7,temp14,'0',add6,open,open);

res<='0'&'0'&add6(7)&add6(6)&add6(5)&add6(5)&add6(3)&add6(2)&add6(1)&add6(0)&add5(0)&add4(0)&add3(0)&add2(0)&add1(0)&temp1(0);

Result_invert <= not ('0' & res(6 downto 0));
u_result:  adder_8_bits port map (Result_invert, "00000000", '1', Result_neg, open, open);
Result <=  '0' & res(6 downto 0) when (sign_out='0') else
            Result_neg when (sign_out='1') ;

Overflow <= '1' when res(15 downto 7) /= "000000000" else '0';

end Behavioral;

