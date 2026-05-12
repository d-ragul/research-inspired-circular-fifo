module fifo_top
#(
    parameter DEPTH = 16,
    parameter WIDTH = 8,
    parameter PTR_WIDTH = 4
)
(
    clk,
    rst,
    wr_en,
    rd_en,
    data_in,
    data_out,
    full,
    empty
);

input clk;
input rst;

input wr_en;
input rd_en;

input [WIDTH-1:0] data_in;

output [WIDTH-1:0] data_out;

output full;
output empty;

wire [PTR_WIDTH-1:0] wr_ptr;
wire [PTR_WIDTH-1:0] rd_ptr;

wire [PTR_WIDTH:0] fifo_count;

wire full_next;
wire empty_next;

reg full;
reg empty;


pointer_logic
#(
    .DEPTH(DEPTH),
    .PTR_WIDTH(PTR_WIDTH)
)
u_pointer_logic(
    .clk(clk),
    .rst(rst),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .full(full),
    .empty(empty),
    .wr_ptr(wr_ptr),
    .rd_ptr(rd_ptr)
);


memory_array
#(
    .DEPTH(DEPTH),
    .WIDTH(WIDTH),
    .PTR_WIDTH(PTR_WIDTH)
)
u_memory_array(
    .clk(clk),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .full(full),
    .empty(empty),
    .wr_ptr(wr_ptr),
    .rd_ptr(rd_ptr),
    .data_in(data_in),
    .data_out(data_out)
);


controller
#(
    .DEPTH(DEPTH),
    .PTR_WIDTH(PTR_WIDTH)
)
u_controller(
    .clk(clk),
    .rst(rst),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .full(full),
    .empty(empty),
    .full_next(full_next),
    .empty_next(empty_next),
    .fifo_count(fifo_count)
);


always @(posedge clk or posedge rst)
begin

    if (rst)
    begin
        full  <= 0;
        empty <= 1;
    end

    else
    begin
        full  <= full_next;
        empty <= empty_next;
    end

end

endmodule