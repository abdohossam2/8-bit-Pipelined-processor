library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity forwarding_unit is
    port(
        -- inputs
        rs_addr_ex     : in  std_logic_vector(1 downto 0);  -- rs in EX
        rd_addr_ex     : in  std_logic_vector(1 downto 0);  -- rd in EX
        reg1_data_ex   : in  std_logic_vector(7 downto 0);  -- register value 1
        reg2_data_ex   : in  std_logic_vector(7 downto 0);  -- register value 2
        regwrite_ex    : in  std_logic;

        rd_addr_mem    : in  std_logic_vector(1 downto 0);
        opcode_mem     : in  std_logic_vector(2 downto 0);
        regwrite_mem   : in  std_logic;
        alu_result_mem : in  std_logic_vector(7 downto 0);
        instr_byte2_mem: in  std_logic_vector(7 downto 0);
        alu_result_wb : in  std_logic_vector(7 downto 0);       
	memwrite_mem    : in  std_logic;						
	reg1_data_mem	: in  std_logic_vector(7 downto 0);			

        rd_addr_wb     : in  std_logic_vector(1 downto 0);
        opcode_wb      : in  std_logic_vector(2 downto 0);
        regwrite_wb    : in  std_logic;
        instr_byte2_wb : in  std_logic_vector(7 downto 0);
        mem_out_wb     : in  std_logic_vector(7 downto 0);

        -- outputs
       forward_mem    : out std_logic_vector(7 downto 0);      
        forward_Rd     : out std_logic_vector(7 downto 0);
        forward_Rs     : out std_logic_vector(7 downto 0)
    );
end entity forwarding_unit;

architecture rtl of forwarding_unit is
begin
    process(rs_addr_ex, rd_addr_ex, reg1_data_ex, reg2_data_ex,
            regwrite_ex,
            rd_addr_mem, opcode_mem, regwrite_mem, alu_result_mem, instr_byte2_mem,
            rd_addr_wb, opcode_wb, regwrite_wb, instr_byte2_wb, mem_out_wb)
    begin
        forward_Rd <= reg1_data_ex; -- 1 byte
        forward_Rs <= reg2_data_ex;

        if (regwrite_mem = '1' and regwrite_ex = '1' and opcode_wb/="101") then
	if (opcode_mem="100")then     
            if (rd_addr_mem = rd_addr_ex) then
                forward_Rd <= instr_byte2_mem;
            end if;
            if (rd_addr_mem = rs_addr_ex) then
                forward_Rs <= instr_byte2_mem;
            end if;
	 else
            if (rd_addr_mem = rd_addr_ex) then
                forward_Rd <= alu_result_mem;
            end if;
            if (rd_addr_mem = rs_addr_ex) then
                forward_Rs <= alu_result_mem;
            end if;
        end if;
	end if;

        if (regwrite_wb = '1' and regwrite_ex = '1' ) then
	if (opcode_wb="100")then     
            if (rd_addr_wb = rd_addr_ex) then
                forward_Rd <= instr_byte2_wb;
            end if;
            if (rd_addr_wb = rs_addr_ex) then
                forward_Rs <= instr_byte2_wb;
            end if;
	 elsif(opcode_wb="101") then
            if (rd_addr_wb = rd_addr_ex) then
                forward_Rd <= mem_out_wb;
            end if;
            if (rd_addr_wb = rs_addr_ex) then
                forward_Rs <= mem_out_wb;
            end if;
	else
            if (rd_addr_wb = rd_addr_ex) then
                forward_Rd <= alu_result_wb;
            end if;
            if (rd_addr_wb = rs_addr_ex) then
                forward_Rs <= alu_result_wb;
            end if;
        end if;
	end if;
	
	        if (regwrite_wb = '1' and memwrite_mem = '1' ) then
	if (opcode_wb="100")then     
            if (rd_addr_wb = rd_addr_mem) then
                forward_mem <= instr_byte2_wb;
            end if;
	 elsif(opcode_wb="101") then
            if (rd_addr_wb = rd_addr_mem) then
                forward_mem <= mem_out_wb;
            end if;
	 else
            if (rd_addr_wb = rd_addr_mem) then
                forward_mem <= alu_result_wb;
            end if;
        end if;
	else
	forward_mem <=reg1_data_mem;
	end if;

    end process;
end architecture;

