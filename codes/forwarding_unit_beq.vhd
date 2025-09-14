library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity forwarding_unit_beq is
    port(
        -- inputs
        beq            : in std_logic;                     -- BEQ signal in ID
        rs_addr_id     : in std_logic_vector(1 downto 0);  -- rs in ID
        rd_addr_id     : in std_logic_vector(1 downto 0);  -- rt in ID
        reg1_data_id   : in std_logic_vector(7 downto 0);  -- data from rs
        reg2_data_id   : in std_logic_vector(7 downto 0);  -- data from rt

        rd_addr_mem    : in std_logic_vector(1 downto 0);  -- destination reg in MEM
        opcode_mem     : in std_logic_vector(2 downto 0);  -- opcode in MEM
        regwrite_mem   : in std_logic;
        alu_result_mem : in std_logic_vector(7 downto 0);  -- ALU result in MEM
        instr_byte2_mem: in std_logic_vector(7 downto 0);  -- Immediate in MEM

        rd_addr_wb     : in std_logic_vector(1 downto 0);  -- destination reg in WB
        opcode_wb      : in std_logic_vector(2 downto 0);  -- opcode in WB
        regwrite_wb    : in std_logic;
        alu_result_wb  : in std_logic_vector(7 downto 0);  -- ALU result in WB
        instr_byte2_wb : in std_logic_vector(7 downto 0);  -- Immediate in WB
        mem_out_wb     : in std_logic_vector(7 downto 0);  -- memory output in WB

        -- outputs
        forward_Rd_beq : out std_logic_vector(7 downto 0);
        forward_Rs_beq : out std_logic_vector(7 downto 0)
    );
end entity forwarding_unit_beq;

architecture rtl of forwarding_unit_beq is
begin
    process(beq, rs_addr_id, rd_addr_id,
            reg1_data_id, reg2_data_id,
            rd_addr_mem, opcode_mem, regwrite_mem,
            alu_result_mem, instr_byte2_mem,
            rd_addr_wb, opcode_wb, regwrite_wb,
            alu_result_wb, instr_byte2_wb, mem_out_wb)
    begin
        forward_Rd_beq <= reg1_data_id; --1 byte
        forward_Rs_beq <= reg2_data_id;

        if ((beq = '1') and (regwrite_mem='1' and opcode_mem/="101") ) then
	if (opcode_mem="100")then
	if(rd_addr_mem=rd_addr_id)then
	forward_Rd_beq <= instr_byte2_mem;
	elsif (rd_addr_mem=rs_addr_id)then
        forward_Rs_beq <= instr_byte2_mem;
	end if;
	else 
	if(rd_addr_mem=rd_addr_id)then
	forward_Rd_beq <= alu_result_mem;
	elsif (rd_addr_mem=rs_addr_id)then
        forward_Rs_beq <= alu_result_mem;
	end if;
        end if;
	end if;

        if ((beq = '1')  and (regwrite_wb='1' ) ) then
	if (opcode_wb="100")then
	if(rd_addr_wb=rd_addr_id)then
	forward_Rd_beq <= instr_byte2_wb;
	elsif (rd_addr_wb=rs_addr_id)then
        forward_Rs_beq <= instr_byte2_wb;
	end if;
	elsif (opcode_wb="101")then
	if(rd_addr_wb=rd_addr_id)then
	forward_Rd_beq <= mem_out_wb;
	elsif (rd_addr_wb=rs_addr_id)then
        forward_Rs_beq <= mem_out_wb;
	end if;
	if(rd_addr_wb=rd_addr_id)then
	forward_Rd_beq <= alu_result_wb;
	elsif (rd_addr_wb=rs_addr_id)then
        forward_Rs_beq <= alu_result_wb;
	end if;
        end if;
	end if;


    end process;
end architecture;

