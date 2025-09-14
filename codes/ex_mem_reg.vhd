library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ex_mem_reg is
    port (
        clk        : in  std_logic;
        rst        : in  std_logic;

        -- inputs from EX stage
	opcode_in: in  std_logic_vector(2 downto 0);
        rd_addr_in      : in  std_logic_vector(1 downto 0);
        rs_addr_in      : in  std_logic_vector(1 downto 0);
        regdst1_in      : in  std_logic;
        regdst2_in      : in  std_logic;
        regwrite_in     : in  std_logic;
        memread_in      : in  std_logic;
        memwrite_in     : in  std_logic;
        alu_result_in   : in  std_logic_vector(7 downto 0);
        reg1_data_in    : in  std_logic_vector(7 downto 0);
        alu_overflow_in : in  std_logic;
	instr_byte2_in : in  std_logic_vector(7 downto 0);
	pc_current_in : in  std_logic_vector(7 downto 0);
	pc_next_in: in  std_logic_vector(7 downto 0);

        -- outputs to MEM stage
	opcode_mem: out  std_logic_vector(2 downto 0);
        rd_addr_mem      : out std_logic_vector(1 downto 0);
        rs_addr_mem      : out std_logic_vector(1 downto 0);
        regdst1_mem      : out std_logic;
        regdst2_mem      : out std_logic;
        regwrite_mem     : out std_logic;
        memread_mem      : out std_logic;
        memwrite_mem     : out std_logic;
        alu_result_mem   : out std_logic_vector(7 downto 0);
        reg1_data_mem    : out std_logic_vector(7 downto 0);
        alu_overflow_mem : out std_logic;
	instr_byte2_mem : out  std_logic_vector(7 downto 0);
	pc_current_mem : out  std_logic_vector(7 downto 0);
	pc_next_mem: out  std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of ex_mem_reg is
    -- internal registers
signal opcode_q: std_logic_vector(2 downto 0);
    signal rd_addr_q      : std_logic_vector(1 downto 0);
    signal rs_addr_q      : std_logic_vector(1 downto 0);
    signal regdst1_q      : std_logic;
    signal regdst2_q      : std_logic;
    signal regwrite_q     : std_logic;
    signal memread_q      : std_logic;
    signal memwrite_q     : std_logic;
    signal alu_result_q   : std_logic_vector(7 downto 0);
    signal reg1_data_q    : std_logic_vector(7 downto 0);
    signal alu_overflow_q : std_logic;
	signal instr_byte2_q :std_logic_vector(7 downto 0);
	signal pc_current_q :std_logic_vector(7 downto 0);
	signal pc_next_q:std_logic_vector(7 downto 0);
begin
    process(clk, rst)
    begin
        if rst = '1' then
		opcode_q<= (others => '0');
            rd_addr_q      <= (others => '0');
            rs_addr_q      <= (others => '0');
            regdst1_q      <= '0';
            regdst2_q      <= '0';
            regwrite_q     <= '0';
            memread_q      <= '0';
            memwrite_q     <= '0';
            alu_result_q   <= (others => '0');
            reg1_data_q    <= (others => '0');
            alu_overflow_q <= '0';
		instr_byte2_q <= (others => '0');
	pc_current_q <= (others => '0');
	pc_next_q<= (others => '0');

        elsif falling_edge(clk) then
		opcode_q  <= opcode_in;
                rd_addr_q      <= rd_addr_in;
                rs_addr_q      <= rs_addr_in;
                regdst1_q      <= regdst1_in;
                regdst2_q      <= regdst2_in;
                regwrite_q     <= regwrite_in;
                memread_q      <= memread_in;
                memwrite_q     <= memwrite_in;
                alu_result_q   <= alu_result_in;
                reg1_data_q    <= reg1_data_in;
                alu_overflow_q <= alu_overflow_in;
	instr_byte2_q <= instr_byte2_in;
	pc_current_q <= pc_current_in;
	pc_next_q <= pc_next_in;
        end if;
    end process;

    -- outputs
    opcode_mem  <= opcode_q;
    rd_addr_mem      <= rd_addr_q;
    rs_addr_mem      <= rs_addr_q;
    regdst1_mem      <= regdst1_q;
    regdst2_mem      <= regdst2_q;
    regwrite_mem     <= regwrite_q;
    memread_mem      <= memread_q;
    memwrite_mem     <= memwrite_q;
    alu_result_mem   <= alu_result_q;
    reg1_data_mem    <= reg1_data_q;
    alu_overflow_mem <= alu_overflow_q;
	instr_byte2_mem <= instr_byte2_q;
	pc_current_mem <= pc_current_q;
	pc_next_mem<= pc_next_q;
end architecture;

