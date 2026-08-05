	component nios_system_intel_vvp_vfr_0 is
		port (
			main_clock_clk                    : in  std_logic                      := 'X';             -- clk
			main_reset_reset                  : in  std_logic                      := 'X';             -- reset
			mem_clock_clk                     : in  std_logic                      := 'X';             -- clk
			mem_reset_reset                   : in  std_logic                      := 'X';             -- reset
			axi4s_vid_out_tdata               : out std_logic_vector(23 downto 0);                     -- tdata
			axi4s_vid_out_tvalid              : out std_logic;                                         -- tvalid
			axi4s_vid_out_tready              : in  std_logic                      := 'X';             -- tready
			axi4s_vid_out_tlast               : out std_logic;                                         -- tlast
			axi4s_vid_out_tuser               : out std_logic_vector(2 downto 0);                      -- tuser
			fsync_in_read                     : in  std_logic                      := 'X';             -- read
			av_mm_mem_read_host_address       : out std_logic_vector(31 downto 0);                     -- address
			av_mm_mem_read_host_waitrequest   : in  std_logic                      := 'X';             -- waitrequest
			av_mm_mem_read_host_burstcount    : out std_logic_vector(5 downto 0);                      -- burstcount
			av_mm_mem_read_host_read          : out std_logic;                                         -- read
			av_mm_mem_read_host_readdata      : in  std_logic_vector(255 downto 0) := (others => 'X'); -- readdata
			av_mm_mem_read_host_readdatavalid : in  std_logic                      := 'X';             -- readdatavalid
			control_clock_clk                 : in  std_logic                      := 'X';             -- clk
			control_reset_reset               : in  std_logic                      := 'X';             -- reset
			av_mm_control_agent_address       : in  std_logic_vector(7 downto 0)   := (others => 'X'); -- address
			av_mm_control_agent_write         : in  std_logic                      := 'X';             -- write
			av_mm_control_agent_byteenable    : in  std_logic_vector(3 downto 0)   := (others => 'X'); -- byteenable
			av_mm_control_agent_writedata     : in  std_logic_vector(31 downto 0)  := (others => 'X'); -- writedata
			av_mm_control_agent_read          : in  std_logic                      := 'X';             -- read
			av_mm_control_agent_readdata      : out std_logic_vector(31 downto 0);                     -- readdata
			av_mm_control_agent_readdatavalid : out std_logic;                                         -- readdatavalid
			av_mm_control_agent_waitrequest   : out std_logic;                                         -- waitrequest
			frame_reader_int_irq              : out std_logic                                          -- irq
		);
	end component nios_system_intel_vvp_vfr_0;

	u0 : component nios_system_intel_vvp_vfr_0
		port map (
			main_clock_clk                    => CONNECTED_TO_main_clock_clk,                    --          main_clock.clk
			main_reset_reset                  => CONNECTED_TO_main_reset_reset,                  --          main_reset.reset
			mem_clock_clk                     => CONNECTED_TO_mem_clock_clk,                     --           mem_clock.clk
			mem_reset_reset                   => CONNECTED_TO_mem_reset_reset,                   --           mem_reset.reset
			axi4s_vid_out_tdata               => CONNECTED_TO_axi4s_vid_out_tdata,               --       axi4s_vid_out.tdata
			axi4s_vid_out_tvalid              => CONNECTED_TO_axi4s_vid_out_tvalid,              --                    .tvalid
			axi4s_vid_out_tready              => CONNECTED_TO_axi4s_vid_out_tready,              --                    .tready
			axi4s_vid_out_tlast               => CONNECTED_TO_axi4s_vid_out_tlast,               --                    .tlast
			axi4s_vid_out_tuser               => CONNECTED_TO_axi4s_vid_out_tuser,               --                    .tuser
			fsync_in_read                     => CONNECTED_TO_fsync_in_read,                     --            fsync_in.read
			av_mm_mem_read_host_address       => CONNECTED_TO_av_mm_mem_read_host_address,       -- av_mm_mem_read_host.address
			av_mm_mem_read_host_waitrequest   => CONNECTED_TO_av_mm_mem_read_host_waitrequest,   --                    .waitrequest
			av_mm_mem_read_host_burstcount    => CONNECTED_TO_av_mm_mem_read_host_burstcount,    --                    .burstcount
			av_mm_mem_read_host_read          => CONNECTED_TO_av_mm_mem_read_host_read,          --                    .read
			av_mm_mem_read_host_readdata      => CONNECTED_TO_av_mm_mem_read_host_readdata,      --                    .readdata
			av_mm_mem_read_host_readdatavalid => CONNECTED_TO_av_mm_mem_read_host_readdatavalid, --                    .readdatavalid
			control_clock_clk                 => CONNECTED_TO_control_clock_clk,                 --       control_clock.clk
			control_reset_reset               => CONNECTED_TO_control_reset_reset,               --       control_reset.reset
			av_mm_control_agent_address       => CONNECTED_TO_av_mm_control_agent_address,       -- av_mm_control_agent.address
			av_mm_control_agent_write         => CONNECTED_TO_av_mm_control_agent_write,         --                    .write
			av_mm_control_agent_byteenable    => CONNECTED_TO_av_mm_control_agent_byteenable,    --                    .byteenable
			av_mm_control_agent_writedata     => CONNECTED_TO_av_mm_control_agent_writedata,     --                    .writedata
			av_mm_control_agent_read          => CONNECTED_TO_av_mm_control_agent_read,          --                    .read
			av_mm_control_agent_readdata      => CONNECTED_TO_av_mm_control_agent_readdata,      --                    .readdata
			av_mm_control_agent_readdatavalid => CONNECTED_TO_av_mm_control_agent_readdatavalid, --                    .readdatavalid
			av_mm_control_agent_waitrequest   => CONNECTED_TO_av_mm_control_agent_waitrequest,   --                    .waitrequest
			frame_reader_int_irq              => CONNECTED_TO_frame_reader_int_irq               --    frame_reader_int.irq
		);

