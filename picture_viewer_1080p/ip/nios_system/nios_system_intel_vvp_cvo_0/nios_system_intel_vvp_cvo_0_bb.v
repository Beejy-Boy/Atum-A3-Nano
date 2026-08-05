module nios_system_intel_vvp_cvo_0 (
		input  wire [23:0] axi4s_vid_in_tdata,           //     axi4s_vid_in.tdata
		input  wire        axi4s_vid_in_tvalid,          //                 .tvalid
		output wire        axi4s_vid_in_tready,          //                 .tready
		input  wire        axi4s_vid_in_tlast,           //                 .tlast
		input  wire [2:0]  axi4s_vid_in_tuser,           //                 .tuser
		output wire [31:0] axi4s_fr_vid_out_tdata,       // axi4s_fr_vid_out.tdata
		output wire        axi4s_fr_vid_out_tvalid,      //                 .tvalid
		input  wire        axi4s_fr_vid_out_tready,      //                 .tready
		output wire        axi4s_fr_vid_out_tlast,       //                 .tlast
		output wire [3:0]  axi4s_fr_vid_out_tuser,       //                 .tuser
		output wire        vid_status_vid_locked,        //       vid_status.vid_locked
		output wire        vid_status_vid_is_full,       //                 .vid_is_full
		output wire        vid_status_vid_stall_error,   //                 .vid_stall_error
		output wire        vid_status_vid_size_mismatch, //                 .vid_size_mismatch
		input  wire        frame_start_conduit,          //      frame_start.conduit
		input  wire        fr_clock_clk,                 //         fr_clock.clk,              Clock Input
		input  wire        fr_reset_reset,               //         fr_reset.reset
		input  wire        vid_clock_clk,                //        vid_clock.clk,              Clock Input
		input  wire        vid_reset_reset               //        vid_reset.reset
	);
endmodule

