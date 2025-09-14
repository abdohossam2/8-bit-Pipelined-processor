library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;  -- Needed for to_integer and signed conversion

entity tb_processor_8_bits is
end tb_processor_8_bits;

architecture sim of tb_processor_8_bits is
    signal clk_tb   : std_logic := '0';
    signal reset_tb : std_logic := '1';
    
    -- DUT output connections (std_logic_vector)
    signal pc_current_tb : std_logic_vector(7 downto 0);
    signal pc_next_tb    : std_logic_vector(7 downto 0);
	signal pc_current_wb: std_logic_vector(7 downto 0);
	signal pc_next_wb:  std_logic_vector(7 downto 0);
    signal reg0_tb       : std_logic_vector(7 downto 0);
    signal reg1_tb       : std_logic_vector(7 downto 0);
    signal reg2_tb       : std_logic_vector(7 downto 0);
    signal reg3_tb       : std_logic_vector(7 downto 0);
    signal alu_result_wb_tb       : std_logic_vector(7 downto 0);
    signal alu_overflow_wb_tb       : std_logic;
    
    -- Integer display versions
    signal pc_current_int : integer range -128 to 127;
    signal pc_next_int    : integer range -128 to 127;
    signal pc_current_wb_int: integer range -128 to 127;
    signal pc_next_wb_int    : integer range -128 to 127;
    signal reg0_int       : integer range -128 to 127;
    signal reg1_int       : integer range -128 to 127;
    signal reg2_int       : integer range -128 to 127;
    signal reg3_int       : integer range -128 to 127;
    signal alu_result_int       : integer range -128 to 127;
begin
    clk_process: process
    begin
        while true loop
            clk_tb <= '1';
            wait for 5 ms;
            clk_tb <= '0';
            wait for 5 ms;
        end loop;
    end process;

    DUT: entity work.processor_pipeline
        port map (
            clk            => clk_tb,
            reset          => reset_tb,
            pc_current_out => pc_current_tb,
            pc_next_out    => pc_next_tb,
            pc_current_out_wb => pc_current_wb,
            pc_next_out_wb    => pc_next_wb,
            reg0           => reg0_tb,
            reg1           => reg1_tb,
            reg2           => reg2_tb,
            reg3           => reg3_tb,
	    alu_result_out_wb => alu_result_wb_tb,
	    alu_overflow_out_wb => alu_overflow_wb_tb 
        );

    -- Convert std_logic_vector to integer for display (treat as signed)
    pc_current_int <= to_integer(signed(pc_current_tb));
    pc_next_int    <= to_integer(signed(pc_next_tb));
    pc_current_wb_int <= to_integer(signed(pc_current_wb));
    pc_next_wb_int    <= to_integer(signed(pc_next_wb));
    reg0_int       <= to_integer(signed(reg0_tb));
    reg1_int       <= to_integer(signed(reg1_tb));
    reg2_int       <= to_integer(signed(reg2_tb));
    reg3_int       <= to_integer(signed(reg3_tb));
    alu_result_int <=  to_integer(signed(alu_result_wb_tb));

    stim_proc: process
    begin
        reset_tb <= '1';
        wait for 0.01 ms;
        reset_tb <= '0';
        wait for 240 ms;
        wait;
    end process;
end sim;

