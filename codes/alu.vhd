library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    Port (
	regwrite  : in  std_logic;   
        opcode    : in  std_logic_vector(2 downto 0);  
        flag1     : in  std_logic;                      -- for GT/LT
        operand1  : in  std_logic_vector(7 downto 0);
        operand2  : in  std_logic_vector(7 downto 0);                     
        result    : out std_logic_vector(7 downto 0);
        overflow  : out std_logic
    );
end alu;

architecture Behavioral of alu is


    signal add_sum     : std_logic_vector(7 downto 0);
    signal add_ovf     : std_logic;

    signal sub_diff    : std_logic_vector(7 downto 0);
    signal sub_ovf     : std_logic;

    signal mul_result  : std_logic_vector(7 downto 0);
    signal mul_ovf     : std_logic;

    signal cmp_out     : std_logic;
begin


    ADDER_INST : entity work.adder_8_bits
        port map (
            A        => operand1,
            B        => operand2,
            Cin      => '0',
            Sum      => add_sum,
            Overflow => add_ovf,
            Cout => open
        );
    SUBTRACTOR_INST : entity work.subtractor_8_bits
        port map (
            A        => operand1,
            B        => operand2,
            Diff     => sub_diff,
            Overflow => sub_ovf
        );
    MULT_INST : entity work.mult_8_bits
        port map (
            A        => operand1,
            B        => operand2,
            Result   => mul_result,
            Overflow => mul_ovf
        );
    COMPARE_INST : entity work.compare_8_bits
        port map (
            A     => operand1,
            B     => operand2,
            flag1 => flag1,
            out1  => cmp_out
        );
    mux: entity work.multiplexer_alu 
    Port map(
	regwrite  => regwrite,
        opcode   => opcode,
        add_sum  => add_sum,
        add_ovf  => add_ovf,
        sub_diff => sub_diff,
        sub_ovf  => sub_ovf,
        mul_result=>mul_result,
        mul_ovf   =>mul_ovf,
        cmp_out  =>cmp_out,
        result    =>result,
        overflow  =>overflow
    );


end Behavioral;

