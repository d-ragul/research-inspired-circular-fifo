module controller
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
    full_next,
    empty_next,
    fifo_count
);

input clk;
input rst;

input wr_en;
input rd_en;

input full;
input empty;

output reg full_next;
output reg empty_next;

output reg [PTR_WIDTH:0] fifo_count;


always @(posedge clk or posedge rst)
begin

    if (rst)
        fifo_count <= 0;

    else
    begin

        case ({wr_en && !full, rd_en && !empty})

            2'b10:
                fifo_count <= fifo_count + 1;

            2'b01:
                fifo_count <= fifo_count - 1;

            default:
                fifo_count <= fifo_count;

        endcase

    end

end


always @(*)
begin

    full_next  = (fifo_count == DEPTH);
    empty_next = (fifo_count == 0);

end

endmodule