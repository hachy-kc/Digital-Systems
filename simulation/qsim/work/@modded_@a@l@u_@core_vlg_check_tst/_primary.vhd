library verilog;
use verilog.vl_types.all;
entity Modded_ALU_Core_vlg_check_tst is
    port(
        back_digit      : in     vl_logic_vector(0 to 6);
        front_digit     : in     vl_logic_vector(0 to 6);
        Sign            : in     vl_logic_vector(0 to 6);
        student_id      : in     vl_logic_vector(0 to 6);
        sampler_rx      : in     vl_logic
    );
end Modded_ALU_Core_vlg_check_tst;
