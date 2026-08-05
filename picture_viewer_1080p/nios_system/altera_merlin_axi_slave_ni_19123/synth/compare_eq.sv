// (C) 2001-2025 Altera Corporation. All rights reserved.
// Your use of Altera Corporation's design tools, logic functions and other 
// software and tools, and its AMPP partner logic functions, and any output 
// files from any of the foregoing (including device programming or simulation 
// files), and any associated documentation or information are expressly subject 
// to the terms and conditions of the Altera Program License Subscription 
// Agreement, Altera IP License Agreement, or other applicable 
// license agreement, including, without limitation, that your use is for the 
// sole purpose of programming logic devices manufactured by Altera and sold by 
// Altera or its authorized distributors.  Please refer to the applicable 
// agreement for further details.


`timescale 1ps/1ps

module compare_eq #(
    parameter WIDTH=10
) (
    input [WIDTH-1:0]  in_a,
    input [WIDTH-1:0]  in_b,
    output             equal
);

assign equal = (in_a==in_b);

endmodule 
`ifdef QUESTA_INTEL_OEM
`pragma questa_oem_00 "pHkNffi7iWdhgH/vP7Nrr5okpDh/ePG5J4w4ngx4Rbtmau/eLMXylu/LFOT+NnF6SXEJ4SsUJX00D8P5HXEh35wNTNZ8hNnrL3rRfiJ5r0JMZdoSeNB5cz2atDTPBlCy69NKsBHC4jBWUD8x+po817+5jvn/4hpaVZrE/6K6Kl/2Z+Kkq3ucmtg9rHJRRqUMqgl0R3pDQh3xK6tdiJ8bmBx1eqMP0SI5XY/2FFS9x9wICnJ/7YRaL4QFKPoGTMRKIf1ltYeKYJOI81YaWPIEunVQE1nFmpQUK2bV9JhONK+ok2dfH+XOSgPPHM62P9k49yGOAJIEnKcV91syJoS8a9jw7e7R0VB5QjjeBRDJ/IB+eZlCllhbGtgL2P9GqwZUtPt0ST7Dlg7f2gGSedCV5nFkhE/V2rdhsJgMFBJraC6S3VcFfxfmH0a+JVL5mBX903vAZAlPCNVBYuIlURWv+Vk+0c6yWs2DGABi6NxWAiGPjzXSiLNVJYiBuRN2TBRRITVOjwsHYKsUPio/+m3XmiSn729pgEgb7OCytzIgi/40GwJUVgCxGFBQHhVzQlUMd/kzbJR8CYqvMRazZrh4U8EbhRDzoJum4FKUkt8PCCNSI6J4C7sIFqOKgj9NMaewq25iXN475cOw9J4Kzx5/q6m+ohlnsW6qQWHmgB8EpU9kTbJgIz6impij4JdxsiZJgQy+0N+5hrmqETbYw8IzPJM1mQYxP7LnBJGmPHL2IgOwryWis96Wg6PTSpwuaiuT+zoUAcENAAevYE/KAxCaKMTci8o2STXhJWjnnJYn3H3I9eY5cln8Do3nHtLyC+j3+eDgQWnLVdajsKIL3ctyM00wj9XqhMi1QyAih6GRq/wEu+yDW6ZmCBluhQF7DqNuIOxjQHn4/e36zgyr5A6ioAFE/J99V1W6RA51e/RanvD6CVa9RoX105MeuSpGAxZupNuMCBX5gD0uOaki65TFRMIWBBd94Y7RxVTtgDHMV4lr4OoIX22/29Ow+7Yvxtos"
`endif