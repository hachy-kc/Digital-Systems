library verilog;
use verilog.vl_types.all;
entity ALU_Core is
    port(
        out1            : out    vl_logic_vector(7 downto 0);
        Reset_A         : in     vl_logic;
        clock           : in     vl_logic;
        A               : in     vl_logic_vector(7 downto 0);
        out2            : out    vl_logic_vector(7 downto 0);
        Reset_B         : in     vl_logic;
        B               : in     vl_logic_vector(7 downto 0);
        R_first_four    : out    vl_logic_vector(0 to 6);
        R_last_four     : out    vl_logic_vector(0 to 6);
        input1          : in     vl_logic_vector(7 downto 0);
        input2          : in     vl_logic_vector(7 downto 0);
        Enable_Decoder  : in     vl_logic;
        data_in         : in     vl_logic;
        FSM_reset       : in     vl_logic;
        res1            : out    vl_logic_vector(3 downto 0);
        res2            : out    vl_logic_vector(3 downto 0);
        Sign            : out    vl_logic_vector(0 to 6);
        student_id      : out    vl_logic_vector(0 to 6)
    );
end ALU_Core;
