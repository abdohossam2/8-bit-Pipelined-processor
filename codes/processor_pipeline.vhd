library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity processor_pipeline is
    Port (
        clk   : in  std_logic;
        reset : in  std_logic;
	pc_current_out: out std_logic_vector(7 downto 0);
	pc_next_out: out std_logic_vector(7 downto 0);
	pc_current_out_wb: out std_logic_vector(7 downto 0);
	pc_next_out_wb: out std_logic_vector(7 downto 0);
	reg0: out std_logic_vector(7 downto 0);
	reg1: out std_logic_vector(7 downto 0);
	reg2: out std_logic_vector(7 downto 0);
	reg3: out std_logic_vector(7 downto 0);
	alu_result_out_wb: out std_logic_vector(7 downto 0);
	alu_overflow_out_wb:out std_logic
    );
end processor_pipeline;

architecture Behavioral of processor_pipeline is

    -- Signals for PC
    signal pc_current, pc_next, pc_current_id, pc_next_id, pc_current_ex, pc_next_ex, pc_current_mem, pc_next_mem,pc_current_wb, pc_next_wb,pc_plus1, pc_beq_input,pc_plus2,pc_jump_input : std_logic_vector(7 downto 0);

    -- Instruction memory outputs
    signal instr_byte1_if, instr_byte2_if ,instr_byte1_id, instr_byte2_id,instr_byte2_ex ,instr_byte2_mem,instr_byte2_wb: std_logic_vector(7 downto 0);

    -- Decoded fields
    signal opcode_if    : std_logic_vector(2 downto 0);
    signal opcode_id    : std_logic_vector(2 downto 0);
    signal opcode_ex    : std_logic_vector(2 downto 0);
    signal opcode_mem   : std_logic_vector(2 downto 0);
    signal opcode_wb    : std_logic_vector(2 downto 0);
    signal rd_addr_id   : std_logic_vector(1 downto 0);
    signal rd_addr_mem   : std_logic_vector(1 downto 0);
    signal rd_addr_ex   : std_logic_vector(1 downto 0);
    signal rd_addr_wb : std_logic_vector(1 downto 0);
    signal rs_addr_id  : std_logic_vector(1 downto 0);
    signal rs_addr_ex   : std_logic_vector(1 downto 0);
    signal rs_addr_wb   : std_logic_vector(1 downto 0);
    signal rs_addr_mem   : std_logic_vector(1 downto 0);
    signal flag1_id     : std_logic;
    signal flag1_if     : std_logic;
    signal flag1_ex    : std_logic;
    signal flag2     : std_logic;

    -- Control signals
    signal beq, li_lw_sw, jump : std_logic;
    signal regdst1_id, regdst2_id, regwrite_id, memread_id, memwrite_id : std_logic;
    signal regdst1_ex, regdst2_ex, regwrite_ex, memread_ex, memwrite_ex : std_logic;
    signal regdst1_mem, regdst2_mem, regwrite_mem, memread_mem, memwrite_mem : std_logic;
    signal regdst1_wb, regdst2_wb, regwrite_wb: std_logic;
    -- Register file connections
    signal reg1_data_id, reg2_data_id, reg_write_data : std_logic_vector(7 downto 0);
    signal reg1_data_ex  , reg2_data_ex , reg1_data_mem : std_logic_vector(7 downto 0);

    -- ALU connections
    signal alu_result_ex : std_logic_vector(7 downto 0);
    signal alu_overflow_ex : std_logic;
    signal alu_result_mem : std_logic_vector(7 downto 0);
    signal alu_overflow_mem : std_logic;
    signal alu_result_wb : std_logic_vector(7 downto 0);
    signal alu_overflow_wb : std_logic;
   --Beq compare output
    signal zero : std_logic;
    -- Data memory
    signal mem_out_mem : std_logic_vector(7 downto 0);
    signal mem_out_wb : std_logic_vector(7 downto 0);

    -- MUX outputs
    signal regdst1_output: std_logic_vector(7 downto 0);

    signal beq_final : std_logic;

    signal bubble : std_logic;
    signal   hazard_id	: std_logic;
    signal   pc_hazard : std_logic;
   signal hazard_if: std_logic;
	signal	en_if_id: std_logic;

    signal forward_Rd_beq: std_logic_vector(7 downto 0);
    signal forward_Rs_beq: std_logic_vector(7 downto 0);
    signal forward_Rd: std_logic_vector(7 downto 0);
    signal forward_Rs: std_logic_vector(7 downto 0);
    signal forward_mem: std_logic_vector(7 downto 0);

begin
pc_current_out <= pc_current;
pc_next_out <= pc_next;
pc_current_out_wb <= pc_current_wb;
pc_next_out_wb <= pc_next_wb;
alu_result_out_wb <= alu_result_wb;
alu_overflow_out_wb <= alu_overflow_wb;

    --------------------------------------------------------------------
-- Instruction Fetch
    --------------------------------------------------------------------

    -- Program Counter
    PC_Inst : entity work.PC
        port map (
            clk    => clk,
            reset  => reset,
	    pc_hazard =>pc_hazard,
            pc_in  => pc_next,
            pc_out => pc_current
        );

    -- PC + 1
    Adder_PC1 : entity work.adder_8_bits
        port map (
            A        => pc_current,
            B        => (others => '0'),
            Cin      => '1',   -- Add 1
            Sum      => pc_plus1,
            Overflow => open,
            Cout     => open
        );

    -- PC + 2
    Adder_PC2 : entity work.adder_8_bits
        port map (
            A        => pc_current,
            B        => std_logic_vector(to_unsigned(2, 8)),
            Cin      => '0',
            Sum      => pc_plus2,
            Overflow => open,
            Cout     => open
        );
	
    -- Instruction Memory
    InstMem : entity work.instruction_memory
        port map (
            Addr1      => pc_current, --main
            Addr2      => pc_plus1,
            inst_read2 => li_lw_sw,
            Data1      => instr_byte1_if, --main
            Data2      => instr_byte2_if
        );

    opcode_if  <= instr_byte1_if(7 downto 5);
li_lw_sw <= '0' when (opcode_if = "000") or 
                      (opcode_if = "001") or 
                      (opcode_if = "010") or 
                      (opcode_if = "011")
            else '1';


    MUX_li_lw_sw: entity work.MUX
    Port map (
        input0 =>pc_plus2,           
        input1 =>pc_plus1,
        sel =>li_lw_sw, 
        out1 =>pc_beq_input                
    );


    MUX_beq: entity work.MUX
    Port map (
        input0 =>instr_byte2_id,                 
        input1 =>pc_beq_input,                   
        sel =>beq_final, 
        out1 =>pc_jump_input                        
    );

jump <= '1' when opcode_if = "111" else '0';

     MUX_jump: entity work.MUX
    Port map (
        input0 =>instr_byte2_if,  
        input1 =>pc_jump_input, 
        sel =>jump, 
        out1 => pc_next 
    );

if_id_register: entity work.if_id_reg
    port map(
        clk =>clk,
        rst=>reset,
	en=>en_if_id,
        hazard_if =>hazard_if, -- pipeline enable (stall = '1')
        instr_byte1_in =>instr_byte1_if,
        instr_byte2_in =>instr_byte2_if,
        instr_byte1_out=>instr_byte1_id,
        instr_byte2_out=>instr_byte2_id,
	bubble=>bubble,
	pc_current_in=>pc_current,
	pc_next_in=>pc_next,
	pc_current_out => pc_current_id,
	pc_next_out => pc_next_id
    );

    --------------------------------------------------------------------
-- Instruction Decode
    --------------------------------------------------------------------

    -- Decode Byte1
    opcode_id <= instr_byte1_id(7 downto 5);
    rd_addr_id <= instr_byte1_id(4 downto 3);
    rs_addr_id <= instr_byte1_id(2 downto 1);
    flag1_id   <= instr_byte1_id(0);
    flag2   <= instr_byte1_id(0);

U_forwarding_beq : entity work.forwarding_unit_beq
    port map(
        -- inputs
        beq            => beq,
        rs_addr_id     => rs_addr_id,
        rd_addr_id     => rd_addr_id,
        reg1_data_id   => reg1_data_id,
        reg2_data_id   => reg2_data_id,

        rd_addr_mem    => rd_addr_mem,
        opcode_mem     => opcode_mem,
        regwrite_mem   => regwrite_mem,
        alu_result_mem => alu_result_mem,
        instr_byte2_mem=> instr_byte2_mem,

        rd_addr_wb     => rd_addr_wb,
        opcode_wb      => opcode_wb,
        regwrite_wb    => regwrite_wb,
        alu_result_wb  => alu_result_wb,
        instr_byte2_wb => instr_byte2_wb,
        mem_out_wb     => mem_out_wb,

        -- outputs
        forward_Rd_beq => forward_Rd_beq,
        forward_Rs_beq => forward_Rs_beq
    );


 beq_com: entity work.beg_compare
    Port map(
        A    =>forward_Rd_beq,
        B     =>forward_Rs_beq,
        out1  =>zero
    );

   hazard_detection:entity work.hazard_unit
    port map(
        beq       => beq,
        zero      => zero,
        id_rs     => rd_addr_id,
        id_rt     => rs_addr_id,
        ex_rd     => rd_addr_ex,
        ex_regwrite => regwrite_ex,
        mem_rd    => rd_addr_mem,
	id_regwrite=> regwrite_id,
	id_opcode=> opcode_id,
	ex_opcode => opcode_ex,
	ex_memread => memread_ex,
	mem_memread => memread_mem,
        beq_final => beq_final,
        hazard_if => hazard_if,
        hazard_id => hazard_id,
        pc_hazard => pc_hazard,
	en_if_id => en_if_id
    );

    -- Control Unit
    CU : entity work.control_unit
        port map (
	    hazard_id =>hazard_id,
	    bubble=>bubble,
            opcode      => opcode_id,
            flag2       => flag2,
            beq         => beq,
            regdst1     => regdst1_id,
            regdst2     => regdst2_id,
            regwrite    => regwrite_id,
            memread     => memread_id,
            memwrite    => memwrite_id
        );

    -- Register File

    RegFile : entity work.reg_file
        port map (
            clk         => clk,
            RegWrite    => regwrite_wb,
            read1_addr  => rd_addr_id,
            read2_addr  => rs_addr_id,
            write_reg   => rd_addr_wb,
            write_data  => reg_write_data,
            read1_data  => reg1_data_id,
            read2_data  => reg2_data_id,
	    print0 => reg0,
	    print1 => reg1,
	    print2 => reg2,
	    print3 => reg3
        );


id_ex_register: entity work.id_ex_reg
    port map(
        clk          => clk,
        rst          => reset,

        opcode_in    => opcode_id,
        rd_addr_in   => rd_addr_id,
        rs_addr_in   => rs_addr_id,
        flag1_in     => flag1_id,
        regdst1_in   => regdst1_id,
        regdst2_in   => regdst2_id,
        regwrite_in  => regwrite_id,
        memread_in   => memread_id,
        memwrite_in  => memwrite_id,
        reg1_data_in => reg1_data_id,
        reg2_data_in => reg2_data_id,
	instr_byte2_in =>instr_byte2_id,
	pc_current_in => pc_current_id,
	pc_next_in => pc_next_id,

        opcode_ex    => opcode_ex,
        rd_addr_ex   => rd_addr_ex,
        rs_addr_ex   => rs_addr_ex,
        flag1_ex     => flag1_ex,
        regdst1_ex   => regdst1_ex,
        regdst2_ex   => regdst2_ex,
        regwrite_ex  => regwrite_ex,
        memread_ex   => memread_ex,
        memwrite_ex  => memwrite_ex,
        reg1_data_ex => reg1_data_ex,
        reg2_data_ex => reg2_data_ex,
	instr_byte2_ex =>instr_byte2_ex,
	pc_current_ex => pc_current_ex,
	pc_next_ex=> pc_next_ex
    );

    --------------------------------------------------------------------
-- Excuete
    --------------------------------------------------------------------
U1_forwarding: entity work.forwarding_unit
    port map(
        reg1_data_ex    => reg1_data_ex,
        reg2_data_ex    => reg2_data_ex,
        rd_addr_ex      => rd_addr_ex,
        rs_addr_ex      => rs_addr_ex,
        regwrite_mem    => regwrite_mem,
        regwrite_ex     => regwrite_ex,
        regwrite_wb     => regwrite_wb,
        rd_addr_mem     => rd_addr_mem,
        rd_addr_wb      => rd_addr_wb,
        alu_result_mem  => alu_result_mem,
        mem_out_wb      => mem_out_wb,
        instr_byte2_mem => instr_byte2_mem,
        instr_byte2_wb  => instr_byte2_wb,
        opcode_mem      => opcode_mem,
        opcode_wb       => opcode_wb,
        forward_Rd      => forward_Rd,
        forward_Rs      => forward_Rs,
        forward_mem      => forward_mem,
	alu_result_wb  => alu_result_wb,
	memwrite_mem    => memwrite_mem ,
	reg1_data_mem =>reg1_data_mem
    );

    -- ALU
    ALU_Inst : entity work.alu
        port map (
	    regwrite =>regwrite_ex,
            opcode    => opcode_ex,
            flag1     => flag1_ex,
            operand1  => forward_Rd,
            operand2  => forward_Rs,
            result    => alu_result_ex,
            overflow  => alu_overflow_ex
        );

ex_mem_register: entity work.ex_mem_reg
    port map(
        clk          => clk,
        rst          => reset,

        -- inputs from EX stage
        opcode_in    => opcode_ex,
        rd_addr_in   => rd_addr_ex,
        rs_addr_in   => rs_addr_ex,
        regdst1_in   => regdst1_ex,
        regdst2_in   => regdst2_ex,
        regwrite_in  => regwrite_ex,
        memread_in   => memread_ex,
        memwrite_in  => memwrite_ex,
        alu_result_in => alu_result_ex,
        reg1_data_in  => reg1_data_ex,   
        alu_overflow_in => alu_overflow_ex,
	instr_byte2_in =>instr_byte2_ex,
	pc_current_in => pc_current_ex,
	pc_next_in=> pc_next_ex,
        -- outputs to MEM stage
        opcode_mem    => opcode_mem,
        rd_addr_mem   => rd_addr_mem,
        rs_addr_mem   => rs_addr_mem,
        regdst1_mem   => regdst1_mem,
        regdst2_mem   => regdst2_mem,
        regwrite_mem  => regwrite_mem,
        memread_mem   => memread_mem,
        memwrite_mem  => memwrite_mem,
        alu_result_mem => alu_result_mem,
        reg1_data_mem  => reg1_data_mem,
        alu_overflow_mem => alu_overflow_mem,
	instr_byte2_mem =>instr_byte2_mem,
	pc_current_mem => pc_current_mem,
	pc_next_mem=> pc_next_mem
    );


    --------------------------------------------------------------------
    -- Data access
    --------------------------------------------------------------------

    -- Data Memory
    DataMem : entity work.Data_Memory
        port map (
            clk          => clk,
            addr         => instr_byte2_mem,   -- Byte2 as address
            data_in      => forward_mem,
            data_out     => mem_out_mem,
            read_enable  => memread_mem,
            write_enable => memwrite_mem
        );


mem_wb_register: entity work.mem_wb_reg
    port map(
        clk        => clk,
        rst        => reset,
        -- inputs from MEM stage
        opcode_in    => opcode_mem,
        rd_addr_in      => rd_addr_mem,
        rs_addr_in      => rs_addr_mem,
        regdst1_in      => regdst1_mem,
        regdst2_in      => regdst2_mem,
        regwrite_in     => regwrite_mem,
        alu_result_in   => alu_result_mem,
        mem_data_in     => mem_out_mem,
        alu_overflow_in => alu_overflow_mem,
        instr_byte2_in  => instr_byte2_mem,
	pc_current_in => pc_current_mem,
	pc_next_in=> pc_next_mem,

        -- outputs to WB stage
        opcode_wb    => opcode_wb,
        rd_addr_wb      => rd_addr_wb,
        rs_addr_wb      => rs_addr_wb,
        regdst1_wb      => regdst1_wb,
        regdst2_wb      => regdst2_wb,
        regwrite_wb     => regwrite_wb,
        alu_result_wb   => alu_result_wb,
        mem_data_wb     => mem_out_wb,
        alu_overflow_wb => alu_overflow_wb,
        instr_byte2_wb  => instr_byte2_wb,
	pc_current_wb => pc_current_wb,
	pc_next_wb=> pc_next_wb
    );

    --------------------------------------------------------------------
    -- Write-back 
    --------------------------------------------------------------------
    MUX_regdst1: entity work.MUX
    Port map (
        input0 =>instr_byte2_wb,  
        input1 =>alu_result_wb, 
        sel =>regdst1_wb, 
        out1 =>regdst1_output  
    );
    MUX_regdst2: entity work.MUX
    Port map (
        input0 =>mem_out_wb,  
        input1 =>regdst1_output, 
        sel =>regdst2_wb, 
        out1 =>reg_write_data  
    );
end Behavioral;

