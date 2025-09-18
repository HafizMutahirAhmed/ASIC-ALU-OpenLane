set ::env(DESIGN_NAME) "ALU"
set ::env(VERILOG_FILES) [glob $::env(DESIGN_DIR)/src/*.sv]

# clock info
set ::env(CLOCK_PORT) "clk"
set ::env(CLOCK_PERIOD) "10.0"   ;# 100 MHz (adjust for assignment frequencies)

# core vs die area
set ::env(FP_SIZING) "absolute"
set ::env(DIE_AREA) "0.0 0.0 220.0 220.0"
set ::env(CORE_AREA) "10.0 10.0 210.0 210.0"

# placement settings
set ::env(PL_TARGET_DENSITY) "0.50"
set ::env(FP_CORE_UTIL) "40"

# PDN
set ::env(FP_PDN_AUTO_ADJUST) "1"
set ::env(FP_PDN_VPITCH) "100.0"
set ::env(FP_PDN_HPITCH) "100.0"
set ::env(FP_PDN_VOFFSET) "10.0"
set ::env(FP_PDN_HOFFSET) "10.0"
