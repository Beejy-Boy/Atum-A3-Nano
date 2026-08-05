# (C) 2001-2025 Altera Corporation. All rights reserved.
# Your use of Altera Corporation's design tools, logic functions and other 
# software and tools, and its AMPP partner logic functions, and any output 
# files from any of the foregoing (including device programming or simulation 
# files), and any associated documentation or information are expressly subject 
# to the terms and conditions of the Altera Program License Subscription 
# Agreement, Altera IP License Agreement, or other applicable 
# license agreement, including, without limitation, that your use is for the 
# sole purpose of programming logic devices manufactured by Altera and sold by 
# Altera or its authorized distributors.  Please refer to the applicable 
# agreement for further details.


# Wildcard for all synchronizers
set cdc_reg "
  [get_keepers {u_cdc_reg_0|g_synchronizer_flop[*].u_synchronizer_flop|gen_flop_primitive[0].u_flop_primitive|out_data} -nowarn]
  [get_keepers {u_cdc_reg_1|g_synchronizer_flop[*].u_synchronizer_flop|gen_flop_primitive[0].u_flop_primitive|out_data} -nowarn]
  [get_keepers {u_cdc_reg_2|g_synchronizer_flop[*].u_synchronizer_flop|gen_flop_primitive[0].u_flop_primitive|out_data} -nowarn]
  [get_keepers {u_cdc_reg_3|g_synchronizer_flop[*].u_synchronizer_flop|gen_flop_primitive[0].u_flop_primitive|out_data} -nowarn]
  [get_keepers {u_cdc_reg_4|g_synchronizer_flop[*].u_synchronizer_flop|gen_flop_primitive[0].u_flop_primitive|out_data} -nowarn]
"

foreach to_col $cdc_reg {
  if {[get_collection_size $to_col] > 0} {
    set_min_delay -from [get_keepers *] -to $to_col -100
    set_max_delay -from [get_keepers *] -to $to_col 100
    set_net_delay -from [get_keepers *] -to $to_col -max -get_value_from_clock_period dst_clock_period -value_multiplier 0.8
    if {[get_collection_size $to_col] > 1} {
      set_max_skew  -from [get_keepers *] -to $to_col -get_skew_value_from_clock_period src_clock_period -skew_value_multiplier 0.8
    }
  }
}
