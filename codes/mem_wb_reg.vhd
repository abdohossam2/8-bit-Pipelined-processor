library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mem_wb_reg is
    port (
        clk        : in  std_logic;
        rst        : in  std_logic;

        -- inputs from MEM stage
	opcode_in: in  std_logic_vector(2 downto 0);
        rd_addr_in      : in  std_logic_vector(1 downto 0);
        rs_addr_in      : in  std_logic_vector(1 downto 0);
        regdst1_in      : in  std_logic;
        regdst2_in      : in  std_logic;
        regwrite_in     : in  std_logic;
        alu_result_in   : in  std_logic_vector(7 downto 0);
        mem_data_in     : in  std_logic_vector(7 downto 0);
        alu_overflow_in : in  std_logic;
        instr_byte2_in  : in  std_logic_vector(7 downto 0);
	pc_current_in : in  std_logic_vector(7 downto 0);
	pc_next_in  : in  std_logic_vector(7 downto 0);

        -- outputs to WB stage
	opcode_wb	: out  std_logic_vector(2 downto 0);
        rd_addr_wb      : out std_logic_vector(1 downto 0);
        rs_addr_wb      : out std_logic_vector(1 downto 0);
        regdst1_wb      : out std_logic;
        regdst2_wb      : out std_logic;
        regwrite_wb     : out std_logic;
        alu_result_wb   : out std_logic_vector(7 downto 0);
        mem_data_wb     : out std_logic_vector(7 downto 0);
        alu_overflow_wb : out std_logic;
        instr_byte2_wb  : out std_logic_vector(7 downto 0);
	pc_current_wb : out std_logic_vector(7 downto 0);
	pc_next_wb: out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of mem_wb_reg is
	signal	opcode_q:   std_logic_vector(2 downto 0);
    signal rd_addr_q      : std_logic_vector(1 downto 0);
    signal rs_addr_q      : std_logic_vector(1 downto 0);
    signal regdst1_q      : std_logic;
    signal regdst2_q      : std_logic;
    signal regwrite_q     : std_logic;
    signal alu_result_q   : std_logic_vector(7 downto 0);
    signal mem_data_q     : std_logic_vector(7 downto 0);
    signal alu_overflow_q : std_logic;
    signal instr_byte2_q  : std_logic_vector(7 downto 0);
	 signal pc_current_q : std_logic_vector(7 downto 0);
	 signal pc_next_q : std_logic_vector(7 downto 0);
begin
    process(clk, rst)
    begin
        if rst = '1' then
	    opcode_q   <= (others => '0');
            rd_addr_q      <= (others => '0');
            rs_addr_q      <= (others => '0');
            regdst1_q      <= '0';
            regdst2_q      <= '0';
            regwrite_q     <= '0';
            alu_result_q   <= (others => '0');
            mem_data_q     <= (others => '0');
            alu_overflow_q <= '0';
            instr_byte2_q  <= (others => '0');
	pc_current_q <= (others => '0');
	pc_next_q <= (others => '0');

        elsif falling_edge(clk) then
		opcode_q  <= opcode_in;
                rd_addr_q      <= rd_addr_in;
                rs_addr_q      <= rd_addr_in;
                regdst1_q      <= regdst1_in;
                regdst2_q      <= regdst2_in;
                regwrite_q     <= regwrite_in;
                alu_result_q   <= alu_result_in;
                mem_data_q     <= mem_data_in;
                alu_overflow_q <= alu_overflow_in;
                instr_byte2_q  <= instr_byte2_in;
	pc_current_q <= pc_current_in;
	pc_next_q <= pc_next_in;
        end if;
    end process;

    -- outputs
	opcode_wb <= opcode_q;
    rd_addr_wb      <= rd_addr_q;
    rs_addr_wb      <= rd_addr_q;
    regdst1_wb      <= regdst1_q;
    regdst2_wb      <= regdst2_q;
    regwrite_wb     <= regwrite_q;
    alu_result_wb   <= alu_result_q;
    mem_data_wb     <= mem_data_q;
    alu_overflow_wb <= alu_overflow_q;
    instr_byte2_wb  <= instr_byte2_q;
	pc_current_wb <=  pc_current_q;
	pc_next_wb <= pc_next_q;
end architecture;

