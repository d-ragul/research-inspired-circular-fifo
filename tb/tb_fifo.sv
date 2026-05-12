module tb_fifo;

parameter DEPTH = 16;
parameter WIDTH = 8;

logic clk;
logic rst;

logic wr_en;
logic rd_en;

logic [WIDTH-1:0] data_in;
logic [WIDTH-1:0] data_out;

logic full;
logic empty;


fifo_top #(
    .DEPTH(DEPTH),
    .WIDTH(WIDTH)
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


initial begin

    clk = 0;
    rst = 1;

    wr_en = 0;
    rd_en = 0;

    #20;
    rst = 0;

    // WRITE TEST
    repeat(4) begin
        @(posedge clk);

        wr_en  = 1;
        data_in = $random;
    end

    @(posedge clk);
    wr_en = 0;

    // READ TEST
    repeat(4) begin
        @(posedge clk);

        rd_en = 1;
    end

    @(posedge clk);
    rd_en = 0;

    #50;
    $finish;

end


initial begin
    $dumpfile("fifo.vcd");
    $dumpvars(0, tb_fifo);
end

endmodule