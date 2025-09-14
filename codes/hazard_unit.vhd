library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity hazard_unit is
    port (
        -- inputs
        beq       : in  std_logic;
        zero      : in  std_logic;
        id_rs     : in  std_logic_vector(1 downto 0); -- source register in ID stage
        id_rt     : in  std_logic_vector(1 downto 0);
        ex_rd     : in  std_logic_vector(1 downto 0); -- destination register in EX
        ex_regwrite : in std_logic;
        mem_rd    : in  std_logic_vector(1 downto 0); -- destination register in MEM
	id_regwrite: in std_logic;
	id_opcode: in std_logic_vector(2 downto 0);
	ex_opcode : in std_logic_vector(2 downto 0);
	ex_memread : in std_logic;
	mem_memread : in std_logic;
        -- outputs
        beq_final : out std_logic;
        hazard_if : out std_logic;
        hazard_id : out std_logic;
        pc_hazard : out std_logic;
	en_if_id : out std_logic
    );
end entity;

architecture rtl of hazard_unit is
begin
    process(beq, zero, id_rs, id_rt, ex_rd, mem_rd, ex_regwrite, id_opcode,id_regwrite,mem_memread,ex_memread,ex_opcode)
    begin
        -- defaults
        beq_final <= '0';
        hazard_if <= '0';
        hazard_id <= '0';
        pc_hazard <= '0';
	en_if_id <= '1';
            if((beq = '1') and (((ex_regwrite = '1' and (ex_rd = id_rs or ex_rd = id_rt) and ex_opcode /= "100")) or ((mem_memread = '1' and (mem_rd = id_rs or mem_rd = id_rt))) )     ) then
                hazard_id <= '1';
                pc_hazard <= '1';
		en_if_id <= '0';
        	elsif (beq = '1' and zero = '1') then
          	  beq_final <= '1';
            	   hazard_if <= '1';
		elsif (ex_memread='1' and id_regwrite='1' and id_opcode /= "100" and id_opcode /= "101" and (ex_rd = id_rs or ex_rd = id_rt) ) then
			pc_hazard <= '1';
			hazard_id <= '1';
			en_if_id <= '0';
		
        end if;
    end process;
end rtl;

