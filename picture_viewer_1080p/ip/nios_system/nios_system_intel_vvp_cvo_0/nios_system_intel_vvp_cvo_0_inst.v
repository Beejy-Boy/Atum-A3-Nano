	nios_system_intel_vvp_cvo_0 u0 (
		.axi4s_vid_in_tdata           (_connected_to_axi4s_vid_in_tdata_),           //   input,  width = 24,     axi4s_vid_in.tdata
		.axi4s_vid_in_tvalid          (_connected_to_axi4s_vid_in_tvalid_),          //   input,   width = 1,                 .tvalid
		.axi4s_vid_in_tready          (_connected_to_axi4s_vid_in_tready_),          //  output,   width = 1,                 .tready
		.axi4s_vid_in_tlast           (_connected_to_axi4s_vid_in_tlast_),           //   input,   width = 1,                 .tlast
		.axi4s_vid_in_tuser           (_connected_to_axi4s_vid_in_tuser_),           //   input,   width = 3,                 .tuser
		.axi4s_fr_vid_out_tdata       (_connected_to_axi4s_fr_vid_out_tdata_),       //  output,  width = 32, axi4s_fr_vid_out.tdata
		.axi4s_fr_vid_out_tvalid      (_connected_to_axi4s_fr_vid_out_tvalid_),      //  output,   width = 1,                 .tvalid
		.axi4s_fr_vid_out_tready      (_connected_to_axi4s_fr_vid_out_tready_),      //   input,   width = 1,                 .tready
		.axi4s_fr_vid_out_tlast       (_connected_to_axi4s_fr_vid_out_tlast_),       //  output,   width = 1,                 .tlast
		.axi4s_fr_vid_out_tuser       (_connected_to_axi4s_fr_vid_out_tuser_),       //  output,   width = 4,                 .tuser
		.vid_status_vid_locked        (_connected_to_vid_status_vid_locked_),        //  output,   width = 1,       vid_status.vid_locked
		.vid_status_vid_is_full       (_connected_to_vid_status_vid_is_full_),       //  output,   width = 1,                 .vid_is_full
		.vid_status_vid_stall_error   (_connected_to_vid_status_vid_stall_error_),   //  output,   width = 1,                 .vid_stall_error
		.vid_status_vid_size_mismatch (_connected_to_vid_status_vid_size_mismatch_), //  output,   width = 1,                 .vid_size_mismatch
		.frame_start_conduit          (_connected_to_frame_start_conduit_),          //   input,   width = 1,      frame_start.conduit
		.fr_clock_clk                 (_connected_to_fr_clock_clk_),                 //   input,   width = 1,         fr_clock.clk
		.fr_reset_reset               (_connected_to_fr_reset_reset_),               //   input,   width = 1,         fr_reset.reset
		.vid_clock_clk                (_connected_to_vid_clock_clk_),                //   input,   width = 1,        vid_clock.clk
		.vid_reset_reset              (_connected_to_vid_reset_reset_)               //   input,   width = 1,        vid_reset.reset
	);

