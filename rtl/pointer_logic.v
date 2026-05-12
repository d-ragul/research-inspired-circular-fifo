module pointer_logic
#(
    parameter DEPTH = 16,
    parameter PTR_WIDTH = 4
)
(
    clk,
    rst,
    wr_en,
    rd_en,
    full,
    empty,
    wr_ptr,
    rd_ptr
);

input clk;
input rst;

input wr_en;
input rd_en;

input full;
input empty;

output reg [PTR_WIDTH-1:0] wr_ptr;
output reg [PTR_WIDTH-1:0] rd_ptr;


always @(posedge clk or posedge rst)
begin

    if (rst)
        wr_ptr <= 0;

    else if (wr_en && !full)
    begin

        if (wr_ptr == DEPTH-1)
            wr_ptr <= 0;
        else
            wr_ptr <= wr_ptr + 1;

    end

end


always @(posedge clk or posedge rst)
begin

    if (rst)
        rd_ptr <= 0;

    else if (rd_en && !empty)
    begin

        if (rd_ptr == DEPTH-1)
            rd_ptr <= 0;
        else
            rd_ptr <= rd_ptr + 1;

    end

end

endmodule