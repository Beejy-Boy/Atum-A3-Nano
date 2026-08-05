	nios_system_intel_vvp_fr2cv_0 u0 (
		.cv_clk_out_clk           (_connected_to_cv_clk_out_clk_),           //  output,   width = 1,      cv_clk_out.clk
		.cv_vid_out_vid_data      (_connected_to_cv_vid_out_vid_data_),      //  output,  width = 24,      cv_vid_out.vid_data
		.cv_vid_out_underflow     (_connected_to_cv_vid_out_underflow_),     //  output,   width = 1,                .underflow
		.cv_vid_out_vid_datavalid (_connected_to_cv_vid_out_vid_datavalid_), //  output,   width = 1,                .vid_datavalid
		.cv_vid_out_vid_v_sync    (_connected_to_cv_vid_out_vid_v_sync_),    //  output,   width = 1,                .vid_v_sync
		.cv_vid_out_vid_h_sync    (_connected_to_cv_vid_out_vid_h_sync_),    //  output,   width = 1,                .vid_h_sync
		.cv_vid_out_vid_f         (_connected_to_cv_vid_out_vid_f_),         //  output,   width = 1,                .vid_f
		.cv_vid_out_vid_h         (_connected_to_cv_vid_out_vid_h_),         //  output,   width = 1,                .vid_h
		.cv_vid_out_vid_v         (_connected_to_cv_vid_out_vid_v_),         //  output,   width = 1,                .vid_v
		.axi4s_fr_vid_in_tdata    (_connected_to_axi4s_fr_vid_in_tdata_),    //   input,  width = 32, axi4s_fr_vid_in.tdata
		.axi4s_fr_vid_in_tvalid   (_connected_to_axi4s_fr_vid_in_tvalid_),   //   input,   width = 1,                .tvalid
		.axi4s_fr_vid_in_tready   (_connected_to_axi4s_fr_vid_in_tready_),   //  output,   width = 1,                .tready
		.axi4s_fr_vid_in_tlast    (_connected_to_axi4s_fr_vid_in_tlast_),    //   input,   width = 1,                .tlast
		.axi4s_fr_vid_in_tuser    (_connected_to_axi4s_fr_vid_in_tuser_),    //   input,   width = 4,                .tuser
		.vid_clock_clk            (_connected_to_vid_clock_clk_),            //   input,   width = 1,       vid_clock.clk
		.vid_reset_reset          (_connected_to_vid_reset_reset_)           //   input,   width = 1,       vid_reset.reset
	);

