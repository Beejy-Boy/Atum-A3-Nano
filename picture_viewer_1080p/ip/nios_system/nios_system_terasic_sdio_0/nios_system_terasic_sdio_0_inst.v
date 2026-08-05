	nios_system_terasic_sdio_0 #(
		.CLK_FREQ (INTEGER_VALUE_FOR_CLK_FREQ)
	) u0 (
		.clk           (_connected_to_clk_),           //   input,   width = 1,        clock.clk
		.reset_n       (_connected_to_reset_n_),       //   input,   width = 1,        reset.reset_n
		.avs_address   (_connected_to_avs_address_),   //   input,  width = 12, avalon_slave.address
		.avs_write     (_connected_to_avs_write_),     //   input,   width = 1,             .write
		.avs_read      (_connected_to_avs_read_),      //   input,   width = 1,             .read
		.avs_writedata (_connected_to_avs_writedata_), //   input,   width = 8,             .writedata
		.avs_readdata  (_connected_to_avs_readdata_),  //  output,   width = 8,             .readdata
		.sd_clk        (_connected_to_sd_clk_),        //  output,   width = 1,  conduit_end.sd_clk
		.sd_cmd        (_connected_to_sd_cmd_),        //   inout,   width = 1,             .sd_cmd
		.sd_data       (_connected_to_sd_data_)        //   inout,   width = 4,             .sd_data
	);

