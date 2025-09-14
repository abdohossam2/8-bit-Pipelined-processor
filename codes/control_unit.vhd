library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity control_unit is
    Port (
	hazard_id : in  std_logic;
	bubble: in  std_logic;
        opcode      : in  std_logic_vector(2 downto 0);
        flag2       : in  std_logic;
        beq         : out std_logic;
        regdst1    : out std_logic;
        regdst2    : out std_logic;
        regwrite    : out std_logic;
        memread     : out std_logic;
        memwrite    : out std_logic
    );
end control_unit;

architecture Behavioral of control_unit is
begin
    process(opcode, flag2,bubble,hazard_id)
    begin
	if (bubble='1' or hazard_id='1') then
	    beq         <= '0';
            regdst1    <= '0';
            regdst2    <= '0';
            regwrite    <= '0';
            memread     <= '0';
            memwrite    <= '0';
        -- Opcode decoding
        elsif opcode = "000" then  -- ADD
            beq         <= '0';
            regdst1    <= '0';
            regdst2    <= '0';
            regwrite    <= '1';
            memread     <= '0';
            memwrite    <= '0';

        elsif opcode = "001" then  -- SUB
            beq         <= '0';
            regdst1    <= '0';
            regdst2    <= '0';
            regwrite    <= '1';
            memread     <= '0';
            memwrite    <= '0';

        elsif opcode = "010" then  -- MUL
            beq         <= '0';
            regdst1    <= '0';
            regdst2    <= '0';
            regwrite    <= '1';
            memread     <= '0';
            memwrite    <= '0';

        elsif opcode = "011" then  -- GT/LT
            beq         <= '0';
            regdst1    <= '0';
            regdst2    <= '0';
            regwrite    <= '1';
            memread     <= '0';
            memwrite    <= '0';

        elsif opcode = "100" then  -- BEQ / LI   
            memread     <= '0';
            memwrite    <= '0';
            if flag2 = '1' then
                beq         <= '1';
                regwrite    <= '0';
		--regdst1    <= '0'; donnot care
		--regdst2    <= '0';
            else
                beq         <= '0';
                regwrite    <= '1';
		regdst1    <= '1';
		regdst2    <= '0';
            end if;

        elsif opcode = "101" then  -- LW
            beq         <= '0';
            --regdst1    <= '0';
            regdst2    <= '1';
            regwrite    <= '1';
            memread     <= '1';
            memwrite    <= '0';

        elsif opcode = "110" then  -- SW
            beq         <= '0';
           -- regdst1    <= '0';
            --regdst2    <= '0';
            regwrite    <= '0';
            memread     <= '0';
            memwrite    <= '1';

        elsif opcode = "111" then  -- J
           -- beq         <= '0';
            --regdst1    <= '0';
            --regdst2    <= '0';
            regwrite    <= '0';
            memread     <= '0';
            memwrite    <= '0';
	else 
	    beq         <= '0';
            regdst1    <= '0';
            regdst2    <= '0';
            regwrite    <= '0';
            memread     <= '0';
            memwrite    <= '0';
        end if;
    end process;
end Behavioral;

