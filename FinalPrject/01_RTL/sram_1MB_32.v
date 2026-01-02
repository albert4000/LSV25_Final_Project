module sram_1MB_32 #(
parameter BW_DATA = 32,
parameter BW_ADDR = 18,  // 2^18
parameter DEPTH = 262144 
)
(
input clk,
input cen,  //chip enable
input wen,  //write enable
input [BW_DATA-1:0] wdata, //write data
input [BW_ADDR-1:0] waddr, //write address
input [BW_ADDR-1:0] raddr, //read address

output reg [BW_DATA-1:0] rdata
);

reg [BW_DATA-1:0] mem [0:DEPTH-1];
reg [BW_DATA-1:0] _rdata;

always @(posedge clk) begin
    if(~cen && ~wen)
        mem[waddr] <= wdata;
end

always @(posedge clk) begin
    if(~cen)
        _rdata <= mem[raddr];
end

always @* begin
    rdata = #(1) _rdata;
end

task load_param(
    input integer index,
    input [BW_DATA-1:0] param_input
);
    mem[index] = param_input;
endtask

endmodule
