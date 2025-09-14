library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity id_ex_reg is
    port (
        clk        : in  std_logic;
        rst        : in  std_logic;

        -- inputs from ID stage
        opcode_in      : in  std_logic_vector(2 downto 0);
        rd_addr_in     : in  std_logic_vector(1 downto 0);
        rs_addr_in     : in  std_logic_vector(1 downto 0);
        flag1_in       : in  std_logic;
        regdst1_in     : in  std_logic;
        regdst2_in     : in  std_logic;
        regwrite_in    : in  std_logic;
        memread_in     : in  std_logic;
        memwrite_in    : in  std_logic;
        reg1_data_in   : in  std_logic_vector(7 downto 0);
        reg2_data_in   : in  std_logic_vector(7 downto 0);
	instr_byte2_in : in  std_logic_vector(7 downto 0);
	pc_current_in  : in  std_logic_vector(7 downto 0);
	pc_next_in     : in  std_logic_vector(7 downto 0);

        -- outputs to EX stage
        opcode_ex      : out std_logic_vector(2 downto 0);
        rd_addr_ex     : out std_logic_vector(1 downto 0);
        rs_addr_ex     : out std_logic_vector(1 downto 0);
        flag1_ex       : out std_logic;
        regdst1_ex     : out std_logic;
        regdst2_ex     : out std_logic;
        regwrite_ex    : out std_logic;
        memread_ex     : out std_logic;
        memwrite_ex    : out std_logic;
        reg1_data_ex   : out std_logic_vector(7 downto 0);
        reg2_data_ex   : out std_logic_vector(7 downto 0);
	instr_byte2_ex : out  std_logic_vector(7 downto 0);
	pc_current_ex  : out  std_logic_vector(7 downto 0);
	pc_next_ex     : out  std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of id_ex_reg is
    -- internal storage
    signal opcode_q      : std_logic_vector(2 downto 0);
    signal rd_addr_q     : std_logic_vector(1 downto 0);
    signal rs_addr_q     : std_logic_vector(1 downto 0);
    signal flag1_q       : std_logic;
    signal regdst1_q     : std_logic;
    signal regdst2_q     : std_logic;
    signal regwrite_q    : std_logic;
    signal memread_q     : std_logic;
    signal memwrite_q    : std_logic;
    signal reg1_data_q   : std_logic_vector(7 downto 0);
    signal reg2_data_q   : std_logic_vector(7 downto 0);
    signal instr_byte2_q : std_logic_vector(7 downto 0);
	signal pc_current_q : std_logic_vector(7 downto 0);
	signal pc_next_q : std_logic_vector(7 downto 0);
begin
    process(clk, rst)
    begin
        if rst = '1' then
            opcode_q      <= (others => '0');
            rd_addr_q     <= (others => '0');
            rs_addr_q     <= (others => '0');
            flag1_q       <= '0';
            regdst1_q     <= '0';
            regdst2_q     <= '0';
            regwrite_q    <= '0';
            memread_q     <= '0';
            memwrite_q    <= '0';
            reg1_data_q   <= (others => '0');
            reg2_data_q   <= (others => '0');
	    instr_byte2_q <= (others => '0');
	pc_current_q <= (others => '0');
	pc_next_q <= (others => '0');

        elsif falling_edge(clk)  then
                opcode_q      <= opcode_in;
                rd_addr_q     <= rd_addr_in;
                rs_addr_q     <= rs_addr_in;
                flag1_q       <= flag1_in;
                regdst1_q     <= regdst1_in;
                regdst2_q     <= regdst2_in;
                regwrite_q    <= regwrite_in;
                memread_q     <= memread_in;
                memwrite_q    <= memwrite_in;
                reg1_data_q   <= reg1_data_in;
                reg2_data_q   <= reg2_data_in;
		instr_byte2_q <= instr_byte2_in;
	pc_current_q <=pc_current_in;
	pc_next_q <=pc_next_in;
        end if;
    end process;

    -- outputs
    opcode_ex    <= opcode_q;
    rd_addr_ex   <= rd_addr_q;
    rs_addr_ex   <= rs_addr_q;
    flag1_ex     <= flag1_q;
    regdst1_ex   <= regdst1_q;
    regdst2_ex   <= regdst2_q;
    regwrite_ex  <= regwrite_q;
    memread_ex   <= memread_q;
    memwrite_ex  <= memwrite_q;
    reg1_data_ex <= reg1_data_q;
    reg2_data_ex <= reg2_data_q;
    instr_byte2_ex <= instr_byte2_q;
	pc_current_ex<=pc_current_q;
	pc_next_ex<=pc_next_q;

end architecture;

