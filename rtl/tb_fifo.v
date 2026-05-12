module tb_fifo;

parameter DEPTH = 16;
parameter WIDTH = 8;
parameter PTR_WIDTH = 4;

reg clk;
reg rst;

reg wr_en;
reg rd_en;

reg [WIDTH-1:0] data_in;
wire [WIDTH-1:0] data_out;

wire full;
wire empty;


fifo_top
#(
    .DEPTH(DEPTH),
    .WIDTH(WIDTH),
    .PTR_WIDTH(PTR_WIDTH)
)
dut(
    .clk(clk),
    .rst(rst),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);


always #5 clk = ~clk;


initial
begin

    clk = 0;
    rst = 1;

    wr_en = 0;
    rd_en = 0;

    #20;
    rst = 0;

    repeat(4)
    begin

        @(posedge clk);

        wr_en  = 1;
        data_in = $random;

    end

    @(posedge clk);
    wr_en = 0;

    repeat(4)
    begin

        @(posedge clk);

        rd_en = 1;

    end

    @(posedge clk);
    rd_en = 0;

    #50;

    $finish;

end


initial
begin

    $dumpfile("fifo.vcd");
    $dumpvars(0, tb_fifo);

end

endmodule