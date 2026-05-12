module memory_array
#(
    parameter DEPTH = 16,
    parameter WIDTH = 8,
    parameter PTR_WIDTH = 4
)
(
    clk,
    wr_en,
    rd_en,
    full,
    empty,
    wr_ptr,
    rd_ptr,
    data_in,
    data_out
);

input clk;

input wr_en;
input rd_en;

input full;
input empty;

input [PTR_WIDTH-1:0] wr_ptr;
input [PTR_WIDTH-1:0] rd_ptr;

input [WIDTH-1:0] data_in;

output reg [WIDTH-1:0] data_out;


reg [WIDTH-1:0] mem [0:DEPTH-1];


always @(posedge clk)
begin

    if (wr_en && !full)
        mem[wr_ptr] <= data_in;

end


always @(posedge clk)
begin

    if (rd_en && !empty)
        data_out <= mem[rd_ptr];

end

endmodule