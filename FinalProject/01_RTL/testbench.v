`timescale 1ps/1ps
`define SDFFILE "./cim_syn.sdf"     //Modify your sdf file name
`define CYCLE 2000.0
`define MAX_CYCLE 10_000_000.0
// `define MAX_CYCLE 10000*200*100
module test;

    `ifdef tb0
        parameter test_pat = 0;
    `elsif tb1
        parameter test_pat = 1;
    `elsif tb2
        parameter test_pat = 2;
    `elsif tb3
        parameter test_pat = 3;
    `elsif tb4
        parameter test_pat = 4;
    `elsif tb5
        parameter test_pat = 5;
    `elsif tb6
        parameter test_pat = 6;
    `elsif tb7
        parameter test_pat = 7;
    `elsif tb8
        parameter test_pat = 8;
    `elsif tb9
        parameter test_pat = 9;
    `elsif tb10
        parameter test_pat = 10;
    `elsif tb11
        parameter test_pat = 11;
    `elsif tb12
        parameter test_pat = 12;
    `else
        parameter test_pat = 1;
    `endif

    `ifdef SDF
        initial       $sdf_annotate(`SDFFILE, u_cim );
    `endif

    parameter BW_DATA = 64;
    parameter BW_ADDR_YSRAM = 17;   // 131072
    parameter BW_ADDR_BSRAM = 17;   // 131072
    parameter BW_ADDR_LVALSRAM = 17;   // 87381
    parameter BW_ADDR_LRSRAM = 18;   // 262144
    parameter BW_ADDR_LCOLSRAM = 18;   // 262144

    parameter DEPTH_BSRAM = 131072;
    parameter DEPTH_YSRAM = 131072;
    parameter DEPTH_LVALSRAM = 131072;
    parameter DEPTH_LRSRAM = 262144;
    parameter DEPTH_LCOLSRAM = 262144;

    parameter NUM_YSRAM = 8;
    parameter NUM_BSRAM = 8;
    parameter NUM_LVALSRAM = 64;
    parameter NUM_LCOLSRAM = 32;
    parameter NUM_LRSRAM = 4;

    // parameter mat_size = 13681;

    // initial begin
    //     `ifdef TEST_MAT1
    //         test_mat = "s3dkt3m2_s526";
    //     // `elsif 
    //     `else
    //         test_layer = SOFTMAX;
    //     `endif
    // end

    // Write out waveform file
    initial begin
    $fsdbDumpfile("cim.fsdb");
    $fsdbDumpvars(0, test);
    // $fsdbDumpvars(0, u_cim, "+mda");
    // $fsdbDumpvars(0, test, "+mda");
    end
    
    // file path
    reg [100*8-1:0] golden_y1_file;     // store 100 char
    reg [100*8-1:0] golden_y2_file;
    reg [100*8-1:0] golden_y3_file;
    reg [100*8-1:0] golden_y4_file;
    reg [100*8-1:0] golden_y5_file;
    reg [100*8-1:0] golden_y6_file;
    reg [100*8-1:0] golden_y7_file;
    reg [100*8-1:0] golden_y8_file;

    reg [100*8-1:0] golden_b1_file;     // store 100 char
    reg [100*8-1:0] golden_b2_file;
    reg [100*8-1:0] golden_b3_file;
    reg [100*8-1:0] golden_b4_file;
    reg [100*8-1:0] golden_b5_file;
    reg [100*8-1:0] golden_b6_file;
    reg [100*8-1:0] golden_b7_file;
    reg [100*8-1:0] golden_b8_file;

    reg [150*8-1:0] golden_LVAL1_1_file;
    reg [150*8-1:0] golden_LVAL1_2_file;
    reg [150*8-1:0] golden_LVAL1_3_file;
    reg [150*8-1:0] golden_LVAL1_4_file;
    reg [150*8-1:0] golden_LVAL1_5_file;
    reg [150*8-1:0] golden_LVAL1_6_file;
    reg [150*8-1:0] golden_LVAL1_7_file;
    reg [150*8-1:0] golden_LVAL1_8_file;
    reg [150*8-1:0] golden_LVAL1_9_file;
    reg [150*8-1:0] golden_LVAL1_10_file;
    reg [150*8-1:0] golden_LVAL1_11_file;
    reg [150*8-1:0] golden_LVAL1_12_file;
    reg [150*8-1:0] golden_LVAL1_13_file;
    reg [150*8-1:0] golden_LVAL1_14_file;
    reg [150*8-1:0] golden_LVAL1_15_file;
    reg [150*8-1:0] golden_LVAL1_16_file;
    
    reg [150*8-1:0] golden_LVAL2_1_file;
    reg [150*8-1:0] golden_LVAL2_2_file;
    reg [150*8-1:0] golden_LVAL2_3_file;
    reg [150*8-1:0] golden_LVAL2_4_file;
    reg [150*8-1:0] golden_LVAL2_5_file;
    reg [150*8-1:0] golden_LVAL2_6_file;
    reg [150*8-1:0] golden_LVAL2_7_file;
    reg [150*8-1:0] golden_LVAL2_8_file;
    reg [150*8-1:0] golden_LVAL2_9_file;
    reg [150*8-1:0] golden_LVAL2_10_file;
    reg [150*8-1:0] golden_LVAL2_11_file;
    reg [150*8-1:0] golden_LVAL2_12_file;
    reg [150*8-1:0] golden_LVAL2_13_file;
    reg [150*8-1:0] golden_LVAL2_14_file;
    reg [150*8-1:0] golden_LVAL2_15_file;
    reg [150*8-1:0] golden_LVAL2_16_file;

    reg [150*8-1:0] golden_LVAL3_1_file;
    reg [150*8-1:0] golden_LVAL3_2_file;
    reg [150*8-1:0] golden_LVAL3_3_file;
    reg [150*8-1:0] golden_LVAL3_4_file;
    reg [150*8-1:0] golden_LVAL3_5_file;
    reg [150*8-1:0] golden_LVAL3_6_file;
    reg [150*8-1:0] golden_LVAL3_7_file;
    reg [150*8-1:0] golden_LVAL3_8_file;
    reg [150*8-1:0] golden_LVAL3_9_file;
    reg [150*8-1:0] golden_LVAL3_10_file;
    reg [150*8-1:0] golden_LVAL3_11_file;
    reg [150*8-1:0] golden_LVAL3_12_file;
    reg [150*8-1:0] golden_LVAL3_13_file;
    reg [150*8-1:0] golden_LVAL3_14_file;
    reg [150*8-1:0] golden_LVAL3_15_file;
    reg [150*8-1:0] golden_LVAL3_16_file;

    reg [150*8-1:0] golden_LVAL4_1_file;
    reg [150*8-1:0] golden_LVAL4_2_file;
    reg [150*8-1:0] golden_LVAL4_3_file;
    reg [150*8-1:0] golden_LVAL4_4_file;
    reg [150*8-1:0] golden_LVAL4_5_file;
    reg [150*8-1:0] golden_LVAL4_6_file;
    reg [150*8-1:0] golden_LVAL4_7_file;
    reg [150*8-1:0] golden_LVAL4_8_file;
    reg [150*8-1:0] golden_LVAL4_9_file;
    reg [150*8-1:0] golden_LVAL4_10_file;
    reg [150*8-1:0] golden_LVAL4_11_file;
    reg [150*8-1:0] golden_LVAL4_12_file;
    reg [150*8-1:0] golden_LVAL4_13_file;
    reg [150*8-1:0] golden_LVAL4_14_file;
    reg [150*8-1:0] golden_LVAL4_15_file;
    reg [150*8-1:0] golden_LVAL4_16_file;

    reg [150*8-1:0] golden_LCOL1_1_file;
    reg [150*8-1:0] golden_LCOL1_2_file;
    reg [150*8-1:0] golden_LCOL1_3_file;
    reg [150*8-1:0] golden_LCOL1_4_file;
    reg [150*8-1:0] golden_LCOL1_5_file;
    reg [150*8-1:0] golden_LCOL1_6_file;
    reg [150*8-1:0] golden_LCOL1_7_file;
    reg [150*8-1:0] golden_LCOL1_8_file;
    
    reg [150*8-1:0] golden_LCOL2_1_file;
    reg [150*8-1:0] golden_LCOL2_2_file;
    reg [150*8-1:0] golden_LCOL2_3_file;
    reg [150*8-1:0] golden_LCOL2_4_file;
    reg [150*8-1:0] golden_LCOL2_5_file;
    reg [150*8-1:0] golden_LCOL2_6_file;
    reg [150*8-1:0] golden_LCOL2_7_file;
    reg [150*8-1:0] golden_LCOL2_8_file;

    reg [150*8-1:0] golden_LCOL3_1_file;
    reg [150*8-1:0] golden_LCOL3_2_file;
    reg [150*8-1:0] golden_LCOL3_3_file;
    reg [150*8-1:0] golden_LCOL3_4_file;
    reg [150*8-1:0] golden_LCOL3_5_file;
    reg [150*8-1:0] golden_LCOL3_6_file;
    reg [150*8-1:0] golden_LCOL3_7_file;
    reg [150*8-1:0] golden_LCOL3_8_file;

    reg [150*8-1:0] golden_LCOL4_1_file;
    reg [150*8-1:0] golden_LCOL4_2_file;
    reg [150*8-1:0] golden_LCOL4_3_file;
    reg [150*8-1:0] golden_LCOL4_4_file;
    reg [150*8-1:0] golden_LCOL4_5_file;
    reg [150*8-1:0] golden_LCOL4_6_file;
    reg [150*8-1:0] golden_LCOL4_7_file;
    reg [150*8-1:0] golden_LCOL4_8_file;

    reg [150*8-1:0] golden_LR1_file;
    reg [150*8-1:0] golden_LR2_file;
    reg [150*8-1:0] golden_LR3_file;
    reg [150*8-1:0] golden_LR4_file;


    // golden pattern
    reg [96-1:0] golden_y [0:NUM_YSRAM-1] [0:DEPTH_YSRAM-1];

    reg [96-1:0] golden_y0 [0:DEPTH_YSRAM-1];
    reg [96-1:0] golden_y1 [0:DEPTH_YSRAM-1];
    reg [96-1:0] golden_y2 [0:DEPTH_YSRAM-1];
    reg [96-1:0] golden_y3 [0:DEPTH_YSRAM-1];
    reg [96-1:0] golden_y4 [0:DEPTH_YSRAM-1];
    reg [96-1:0] golden_y5 [0:DEPTH_YSRAM-1];
    reg [96-1:0] golden_y6 [0:DEPTH_YSRAM-1];
    reg [96-1:0] golden_y7 [0:DEPTH_YSRAM-1];
    reg [96-1:0] golden_y8 [0:DEPTH_YSRAM-1];


    reg [BW_DATA-1:0] golden_b1 [0:DEPTH_BSRAM-1];
    reg [BW_DATA-1:0] golden_b2 [0:DEPTH_BSRAM-1];
    reg [BW_DATA-1:0] golden_b3 [0:DEPTH_BSRAM-1];
    reg [BW_DATA-1:0] golden_b4 [0:DEPTH_BSRAM-1];
    reg [BW_DATA-1:0] golden_b5 [0:DEPTH_BSRAM-1];
    reg [BW_DATA-1:0] golden_b6 [0:DEPTH_BSRAM-1];
    reg [BW_DATA-1:0] golden_b7 [0:DEPTH_BSRAM-1];
    reg [BW_DATA-1:0] golden_b8 [0:DEPTH_BSRAM-1];

    
    reg [64-1:0] golden_LVAL1_1 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL1_2 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL1_3 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL1_4 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL1_5 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL1_6 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL1_7 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL1_8 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL1_9 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL1_10 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL1_11 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL1_12 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL1_13 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL1_14 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL1_15 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL1_16 [0:DEPTH_LVALSRAM-1];

    reg [64-1:0] golden_LVAL2_1 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL2_2 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL2_3 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL2_4 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL2_5 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL2_6 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL2_7 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL2_8 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL2_9 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL2_10 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL2_11 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL2_12 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL2_13 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL2_14 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL2_15 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL2_16 [0:DEPTH_LVALSRAM-1];

    reg [64-1:0] golden_LVAL3_1 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL3_2 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL3_3 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL3_4 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL3_5 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL3_6 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL3_7 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL3_8 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL3_9 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL3_10 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL3_11 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL3_12 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL3_13 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL3_14 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL3_15 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL3_16 [0:DEPTH_LVALSRAM-1];

    reg [64-1:0] golden_LVAL4_1 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL4_2 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL4_3 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL4_4 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL4_5 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL4_6 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL4_7 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL4_8 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL4_9 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL4_10 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL4_11 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL4_12 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL4_13 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL4_14 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL4_15 [0:DEPTH_LVALSRAM-1];
    reg [64-1:0] golden_LVAL4_16 [0:DEPTH_LVALSRAM-1];

    reg [32-1:0] golden_LR1 [0:DEPTH_LRSRAM-1];
    reg [32-1:0] golden_LR2 [0:DEPTH_LRSRAM-1];
    reg [32-1:0] golden_LR3 [0:DEPTH_LRSRAM-1];
    reg [32-1:0] golden_LR4 [0:DEPTH_LRSRAM-1];


    reg [32-1:0] golden_LCOL1_1 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL1_2 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL1_3 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL1_4 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL1_5 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL1_6 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL1_7 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL1_8 [0:DEPTH_LCOLSRAM-1];

    reg [32-1:0] golden_LCOL2_1 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL2_2 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL2_3 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL2_4 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL2_5 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL2_6 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL2_7 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL2_8 [0:DEPTH_LCOLSRAM-1];

    reg [32-1:0] golden_LCOL3_1 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL3_2 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL3_3 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL3_4 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL3_5 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL3_6 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL3_7 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL3_8 [0:DEPTH_LCOLSRAM-1];

    reg [32-1:0] golden_LCOL4_1 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL4_2 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL4_3 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL4_4 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL4_5 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL4_6 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL4_7 [0:DEPTH_LCOLSRAM-1];
    reg [32-1:0] golden_LCOL4_8 [0:DEPTH_LCOLSRAM-1];

    // wire connection of sram b
    wire [BW_DATA-1:0] sram_b_rdata [0:NUM_BSRAM-1];
    wire sram_b_cen [0:NUM_BSRAM-1];
    wire sram_b_wen [0:NUM_BSRAM-1];
    wire [BW_ADDR_BSRAM-1:0] sram_b_waddr [0:NUM_BSRAM-1];
    wire [BW_DATA-1:0] sram_b_wdata [0:NUM_BSRAM-1];
    wire [BW_ADDR_BSRAM-1:0] sram_b_raddr [0:NUM_BSRAM-1];

    // y sram per 1MB, 64b*131072
    reg [63:0] sram_y_rdata [0:NUM_BSRAM-1];
    reg sram_y_wen [0:NUM_BSRAM-1];
    reg [BW_ADDR_YSRAM-1:0] sram_y_waddr [0:NUM_BSRAM-1];
    reg [63:0] sram_y_wdata [0:NUM_BSRAM-1];
    reg [BW_ADDR_YSRAM-1:0] sram_y_raddr [0:NUM_BSRAM-1];

    // L data sram 
    reg [63:0] sram_LVAL_rdata [0:NUM_LVALSRAM-1];
    reg sram_LVAL_wen [0:NUM_LVALSRAM-1];
    reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_waddr [0:NUM_LVALSRAM-1];
    reg [63:0] sram_LVAL_wdata [0:NUM_LVALSRAM-1];
    reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr [0:NUM_LVALSRAM-1];

    reg [31:0] sram_LCOL_rdata [0:NUM_LCOLSRAM-1];
    reg sram_LCOL_wen [0:NUM_LCOLSRAM-1];
    reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_waddr [0:NUM_LCOLSRAM-1];
    reg [31:0] sram_LCOL_wdata [0:NUM_LCOLSRAM-1];
    reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr [0:NUM_LCOLSRAM-1];

    reg [31:0] sram_LR_rdata [0:4-1];
    reg sram_LR_wen [0:4-1];
    reg [BW_ADDR_LRSRAM-1:0] sram_LR_waddr [0:4-1];
    reg [31:0] sram_LR_wdata [0:4-1];
    reg [BW_ADDR_LRSRAM-1:0] sram_LR_raddr [0:4-1];


    // wire connection of sram L matrix
    // wire [BW_DATA-1:0] sram_y_rdata [0:8-1];
    // wire [BW_DATA-1:0] sram_y_cen [0:8-1];
    // wire [BW_DATA-1:0] sram_y_wen [0:8-1];
    // wire [BW_DATA-1:0] sram_y_waddr [0:8-1];
    // wire [BW_DATA-1:0] sram_y_wdata [0:8-1];
    // wire [BW_DATA-1:0] sram_y_idata [0:8-1];

    reg clk;
    reg rst_n;
    reg en;
    reg [19:0] size;
    wire finish;

    integer error = 0;
    integer correct = 0;
    integer small_diff = 0;
    integer mediate_diff = 0;
    // integer test_pat = 1;
    integer mat_size = 13681;

    integer y_num = 0;

    integer i, j, k;


    reg [63:0] sram_y_data;
    reg [63:0] golden_y_data;
    real err_rate = 0.0;
    real largest_diff_rate = 0.0;

    initial begin
        case (test_pat)
            0:  mat_size = 13681;   // cbuckle
            1:  mat_size = 90449;   // s3dkt3m2
            2:  mat_size = 81920;   // shallow_water1
            3:  mat_size = 89400;   // denormal
            4:  mat_size = 62451;   // cant
            5:  mat_size = 36417;   // pdb1HYS
            6:  mat_size = 715176;   // apache2
            7:  mat_size = 29736;   // thread
            8:  mat_size = 999999;   // ecology2 
            9:  mat_size = 726713;   // tmt_sym
            10: mat_size = 259789;   // offshore
            11: mat_size = 83334;   // consph
            12: mat_size = 140874;   // shipsec1
            default: mat_size = 13681;
        endcase
    end


    genvar gi;
    generate
        for (gi = 0; gi < 8; gi = gi + 1) begin : sram_b
            sram_1MB_64 u_sram_b (
                .rdata  (sram_b_rdata[gi]),
                .clk(clk),
                // .cen(sram_b_cen[gi]),
                .cen(1'b0),
                // .wen(sram_b_wen[gi]),
                .wen(1'b1),
                .waddr  (sram_b_waddr[gi]),
                .wdata  (sram_b_wdata[gi]),
                .raddr  (sram_b_raddr[gi])
            );
        end
    endgenerate

    generate
        for (gi = 0; gi < 8; gi = gi + 1) begin : sram_y
            sram_1MB_64 u_sram_y (
                .rdata  (sram_y_rdata[gi]),
                .clk    (clk),
                // .cen(sram_y_cen[gi]),
                .cen    (1'b0),
                .wen    (sram_y_wen[gi]),
                .waddr  (sram_y_waddr[gi]),
                .wdata  (sram_y_wdata[gi]),
                .raddr  (sram_y_raddr[gi])
            );
        end
    endgenerate


    // L data
    generate
        for (gi = 0; gi < NUM_LVALSRAM; gi = gi + 1) begin : sram_LVAL
            sram_1MB_64 u_sram_LVAL (
                .rdata  (sram_LVAL_rdata[gi]),
                .clk(clk),
                // .cen(sram_b_cen[gi]),
                .cen(1'b0),
                // .wen(sram_LVAL_wen[gi]),
                .wen(1'b1),
                .waddr  (sram_LVAL_waddr[gi]),
                .wdata  (sram_LVAL_wdata[gi]),
                .raddr  (sram_LVAL_raddr[gi])
            );
        end
    endgenerate

    generate
        for (gi = 0; gi < NUM_LRSRAM; gi = gi + 1) begin : sram_LR
            sram_1MB_32 u_sram_LR (
                .rdata  (sram_LR_rdata[gi]),
                .clk(clk),
                // .cen(sram_b_cen[gi]),
                .cen(1'b0),
                // .wen(sram_LR_wen[gi]),
                .wen(1'b1),
                .waddr  (sram_LR_waddr[gi]),
                .wdata  (sram_LR_wdata[gi]),
                .raddr  (sram_LR_raddr[gi])
            );
        end
    endgenerate

    generate
        for (gi = 0; gi < NUM_LCOLSRAM; gi = gi + 1) begin : sram_LCOL
            sram_1MB_32 u_sram_LCOL (
                .rdata  (sram_LCOL_rdata[gi]),
                .clk(clk),
                // .cen(sram_b_cen[gi]),
                .cen(1'b0),
                // .wen(sram_LCOL_wen[gi]),
                .wen(1'b1),
                .waddr  (sram_LCOL_waddr[gi]),
                .wdata  (sram_LCOL_wdata[gi]),
                .raddr  (sram_LCOL_raddr[gi])
            );
        end
    endgenerate

    cim u_cim(.clk(clk), .rst_n(rst_n), .en(en), .size(size), .finish(finish),
        // .sram_b_wen0(sram_b_wen[0]),
        // .sram_b_wen1(sram_b_wen[1]),
        // .sram_b_wen2(sram_b_wen[2]),
        // .sram_b_wen3(sram_b_wen[3]),
        // .sram_b_wen4(sram_b_wen[4]),
        // .sram_b_wen5(sram_b_wen[5]),
        // .sram_b_wen6(sram_b_wen[6]),
        // .sram_b_wen7(sram_b_wen[7]),
        .sram_b_raddr0(sram_b_raddr[0]),
        .sram_b_raddr1(sram_b_raddr[1]),
        .sram_b_raddr2(sram_b_raddr[2]),
        .sram_b_raddr3(sram_b_raddr[3]),
        .sram_b_raddr4(sram_b_raddr[4]),
        .sram_b_raddr5(sram_b_raddr[5]),
        .sram_b_raddr6(sram_b_raddr[6]),
        .sram_b_raddr7(sram_b_raddr[7]),
        // .sram_b_waddr0(sram_b_waddr[0]),
        // .sram_b_waddr1(sram_b_waddr[1]),
        // .sram_b_waddr2(sram_b_waddr[2]),
        // .sram_b_waddr3(sram_b_waddr[3]),
        // .sram_b_waddr4(sram_b_waddr[4]),
        // .sram_b_waddr5(sram_b_waddr[5]),
        // .sram_b_waddr6(sram_b_waddr[6]),
        // .sram_b_waddr7(sram_b_waddr[7]),
        // .sram_b_wdata0(sram_b_wdata[0]),
        // .sram_b_wdata1(sram_b_wdata[1]),
        // .sram_b_wdata2(sram_b_wdata[2]),
        // .sram_b_wdata3(sram_b_wdata[3]),
        // .sram_b_wdata4(sram_b_wdata[4]),
        // .sram_b_wdata5(sram_b_wdata[5]),
        // .sram_b_wdata6(sram_b_wdata[6]),
        // .sram_b_wdata7(sram_b_wdata[7]),
        .sram_b_rdata0(sram_b_rdata[0]),
        .sram_b_rdata1(sram_b_rdata[1]),
        .sram_b_rdata2(sram_b_rdata[2]),
        .sram_b_rdata3(sram_b_rdata[3]),
        .sram_b_rdata4(sram_b_rdata[4]),
        .sram_b_rdata5(sram_b_rdata[5]),
        .sram_b_rdata6(sram_b_rdata[6]),
        .sram_b_rdata7(sram_b_rdata[7]),

        .sram_y_wen0(sram_y_wen[0]),
        .sram_y_wen1(sram_y_wen[1]),
        .sram_y_wen2(sram_y_wen[2]),
        .sram_y_wen3(sram_y_wen[3]),
        .sram_y_wen4(sram_y_wen[4]),
        .sram_y_wen5(sram_y_wen[5]),
        .sram_y_wen6(sram_y_wen[6]),
        .sram_y_wen7(sram_y_wen[7]),
        .sram_y_raddr0(sram_y_raddr[0]),
        .sram_y_raddr1(sram_y_raddr[1]),
        .sram_y_raddr2(sram_y_raddr[2]),
        .sram_y_raddr3(sram_y_raddr[3]),
        .sram_y_raddr4(sram_y_raddr[4]),
        .sram_y_raddr5(sram_y_raddr[5]),
        .sram_y_raddr6(sram_y_raddr[6]),
        .sram_y_raddr7(sram_y_raddr[7]),
        .sram_y_waddr0(sram_y_waddr[0]),
        .sram_y_waddr1(sram_y_waddr[1]),
        .sram_y_waddr2(sram_y_waddr[2]),
        .sram_y_waddr3(sram_y_waddr[3]),
        .sram_y_waddr4(sram_y_waddr[4]),
        .sram_y_waddr5(sram_y_waddr[5]),
        .sram_y_waddr6(sram_y_waddr[6]),
        .sram_y_waddr7(sram_y_waddr[7]),
        .sram_y_wdata0(sram_y_wdata[0]),
        .sram_y_wdata1(sram_y_wdata[1]),
        .sram_y_wdata2(sram_y_wdata[2]),
        .sram_y_wdata3(sram_y_wdata[3]),
        .sram_y_wdata4(sram_y_wdata[4]),
        .sram_y_wdata5(sram_y_wdata[5]),
        .sram_y_wdata6(sram_y_wdata[6]),
        .sram_y_wdata7(sram_y_wdata[7]),
        .sram_y_rdata0(sram_y_rdata[0]),
        .sram_y_rdata1(sram_y_rdata[1]),
        .sram_y_rdata2(sram_y_rdata[2]),
        .sram_y_rdata3(sram_y_rdata[3]),
        .sram_y_rdata4(sram_y_rdata[4]),
        .sram_y_rdata5(sram_y_rdata[5]),
        .sram_y_rdata6(sram_y_rdata[6]),
        .sram_y_rdata7(sram_y_rdata[7]),

        .sram_LVAL_rdata0(sram_LVAL_rdata[0]),
        .sram_LVAL_rdata1(sram_LVAL_rdata[1]),
        .sram_LVAL_rdata2(sram_LVAL_rdata[2]),
        .sram_LVAL_rdata3(sram_LVAL_rdata[3]),
        .sram_LVAL_rdata4(sram_LVAL_rdata[4]),
        .sram_LVAL_rdata5(sram_LVAL_rdata[5]),
        .sram_LVAL_rdata6(sram_LVAL_rdata[6]),
        .sram_LVAL_rdata7(sram_LVAL_rdata[7]),
        .sram_LVAL_rdata8(sram_LVAL_rdata[8]),
        .sram_LVAL_rdata9(sram_LVAL_rdata[9]),
        .sram_LVAL_rdata10(sram_LVAL_rdata[10]),
        .sram_LVAL_rdata11(sram_LVAL_rdata[11]),
        .sram_LVAL_rdata12(sram_LVAL_rdata[12]),
        .sram_LVAL_rdata13(sram_LVAL_rdata[13]),
        .sram_LVAL_rdata14(sram_LVAL_rdata[14]),
        .sram_LVAL_rdata15(sram_LVAL_rdata[15]),
        .sram_LVAL_rdata16(sram_LVAL_rdata[16]),
        .sram_LVAL_rdata17(sram_LVAL_rdata[17]),
        .sram_LVAL_rdata18(sram_LVAL_rdata[18]),
        .sram_LVAL_rdata19(sram_LVAL_rdata[19]),
        .sram_LVAL_rdata20(sram_LVAL_rdata[20]),
        .sram_LVAL_rdata21(sram_LVAL_rdata[21]),
        .sram_LVAL_rdata22(sram_LVAL_rdata[22]),
        .sram_LVAL_rdata23(sram_LVAL_rdata[23]),
        .sram_LVAL_rdata24(sram_LVAL_rdata[24]),
        .sram_LVAL_rdata25(sram_LVAL_rdata[25]),
        .sram_LVAL_rdata26(sram_LVAL_rdata[26]),
        .sram_LVAL_rdata27(sram_LVAL_rdata[27]),
        .sram_LVAL_rdata28(sram_LVAL_rdata[28]),
        .sram_LVAL_rdata29(sram_LVAL_rdata[29]),
        .sram_LVAL_rdata30(sram_LVAL_rdata[30]),
        .sram_LVAL_rdata31(sram_LVAL_rdata[31]),
        .sram_LVAL_rdata32(sram_LVAL_rdata[32]),
        .sram_LVAL_rdata33(sram_LVAL_rdata[33]),
        .sram_LVAL_rdata34(sram_LVAL_rdata[34]),
        .sram_LVAL_rdata35(sram_LVAL_rdata[35]),
        .sram_LVAL_rdata36(sram_LVAL_rdata[36]),
        .sram_LVAL_rdata37(sram_LVAL_rdata[37]),
        .sram_LVAL_rdata38(sram_LVAL_rdata[38]),
        .sram_LVAL_rdata39(sram_LVAL_rdata[39]),
        .sram_LVAL_rdata40(sram_LVAL_rdata[40]),
        .sram_LVAL_rdata41(sram_LVAL_rdata[41]),
        .sram_LVAL_rdata42(sram_LVAL_rdata[42]),
        .sram_LVAL_rdata43(sram_LVAL_rdata[43]),
        .sram_LVAL_rdata44(sram_LVAL_rdata[44]),
        .sram_LVAL_rdata45(sram_LVAL_rdata[45]),
        .sram_LVAL_rdata46(sram_LVAL_rdata[46]),
        .sram_LVAL_rdata47(sram_LVAL_rdata[47]),
        .sram_LVAL_rdata48(sram_LVAL_rdata[48]),
        .sram_LVAL_rdata49(sram_LVAL_rdata[49]),
        .sram_LVAL_rdata50(sram_LVAL_rdata[50]),
        .sram_LVAL_rdata51(sram_LVAL_rdata[51]),
        .sram_LVAL_rdata52(sram_LVAL_rdata[52]),
        .sram_LVAL_rdata53(sram_LVAL_rdata[53]),
        .sram_LVAL_rdata54(sram_LVAL_rdata[54]),
        .sram_LVAL_rdata55(sram_LVAL_rdata[55]),
        .sram_LVAL_rdata56(sram_LVAL_rdata[56]),
        .sram_LVAL_rdata57(sram_LVAL_rdata[57]),
        .sram_LVAL_rdata58(sram_LVAL_rdata[58]),
        .sram_LVAL_rdata59(sram_LVAL_rdata[59]),
        .sram_LVAL_rdata60(sram_LVAL_rdata[60]),
        .sram_LVAL_rdata61(sram_LVAL_rdata[61]),
        .sram_LVAL_rdata62(sram_LVAL_rdata[62]),
        .sram_LVAL_rdata63(sram_LVAL_rdata[63]),
        
        .sram_LVAL_raddr0(sram_LVAL_raddr[0]),
        .sram_LVAL_raddr1(sram_LVAL_raddr[1]),
        .sram_LVAL_raddr2(sram_LVAL_raddr[2]),
        .sram_LVAL_raddr3(sram_LVAL_raddr[3]),
        .sram_LVAL_raddr4(sram_LVAL_raddr[4]),
        .sram_LVAL_raddr5(sram_LVAL_raddr[5]),
        .sram_LVAL_raddr6(sram_LVAL_raddr[6]),
        .sram_LVAL_raddr7(sram_LVAL_raddr[7]),
        .sram_LVAL_raddr8(sram_LVAL_raddr[8]),
        .sram_LVAL_raddr9(sram_LVAL_raddr[9]),
        .sram_LVAL_raddr10(sram_LVAL_raddr[10]),
        .sram_LVAL_raddr11(sram_LVAL_raddr[11]),
        .sram_LVAL_raddr12(sram_LVAL_raddr[12]),
        .sram_LVAL_raddr13(sram_LVAL_raddr[13]),
        .sram_LVAL_raddr14(sram_LVAL_raddr[14]),
        .sram_LVAL_raddr15(sram_LVAL_raddr[15]),
        .sram_LVAL_raddr16(sram_LVAL_raddr[16]),
        .sram_LVAL_raddr17(sram_LVAL_raddr[17]),
        .sram_LVAL_raddr18(sram_LVAL_raddr[18]),
        .sram_LVAL_raddr19(sram_LVAL_raddr[19]),
        .sram_LVAL_raddr20(sram_LVAL_raddr[20]),
        .sram_LVAL_raddr21(sram_LVAL_raddr[21]),
        .sram_LVAL_raddr22(sram_LVAL_raddr[22]),
        .sram_LVAL_raddr23(sram_LVAL_raddr[23]),
        .sram_LVAL_raddr24(sram_LVAL_raddr[24]),
        .sram_LVAL_raddr25(sram_LVAL_raddr[25]),
        .sram_LVAL_raddr26(sram_LVAL_raddr[26]),
        .sram_LVAL_raddr27(sram_LVAL_raddr[27]),
        .sram_LVAL_raddr28(sram_LVAL_raddr[28]),
        .sram_LVAL_raddr29(sram_LVAL_raddr[29]),
        .sram_LVAL_raddr30(sram_LVAL_raddr[30]),
        .sram_LVAL_raddr31(sram_LVAL_raddr[31]),
        .sram_LVAL_raddr32(sram_LVAL_raddr[32]),
        .sram_LVAL_raddr33(sram_LVAL_raddr[33]),
        .sram_LVAL_raddr34(sram_LVAL_raddr[34]),
        .sram_LVAL_raddr35(sram_LVAL_raddr[35]),
        .sram_LVAL_raddr36(sram_LVAL_raddr[36]),
        .sram_LVAL_raddr37(sram_LVAL_raddr[37]),
        .sram_LVAL_raddr38(sram_LVAL_raddr[38]),
        .sram_LVAL_raddr39(sram_LVAL_raddr[39]),
        .sram_LVAL_raddr40(sram_LVAL_raddr[40]),
        .sram_LVAL_raddr41(sram_LVAL_raddr[41]),
        .sram_LVAL_raddr42(sram_LVAL_raddr[42]),
        .sram_LVAL_raddr43(sram_LVAL_raddr[43]),
        .sram_LVAL_raddr44(sram_LVAL_raddr[44]),
        .sram_LVAL_raddr45(sram_LVAL_raddr[45]),
        .sram_LVAL_raddr46(sram_LVAL_raddr[46]),
        .sram_LVAL_raddr47(sram_LVAL_raddr[47]),
        .sram_LVAL_raddr48(sram_LVAL_raddr[48]),
        .sram_LVAL_raddr49(sram_LVAL_raddr[49]),
        .sram_LVAL_raddr50(sram_LVAL_raddr[50]),
        .sram_LVAL_raddr51(sram_LVAL_raddr[51]),
        .sram_LVAL_raddr52(sram_LVAL_raddr[52]),
        .sram_LVAL_raddr53(sram_LVAL_raddr[53]),
        .sram_LVAL_raddr54(sram_LVAL_raddr[54]),
        .sram_LVAL_raddr55(sram_LVAL_raddr[55]),
        .sram_LVAL_raddr56(sram_LVAL_raddr[56]),
        .sram_LVAL_raddr57(sram_LVAL_raddr[57]),
        .sram_LVAL_raddr58(sram_LVAL_raddr[58]),
        .sram_LVAL_raddr59(sram_LVAL_raddr[59]),
        .sram_LVAL_raddr60(sram_LVAL_raddr[60]),
        .sram_LVAL_raddr61(sram_LVAL_raddr[61]),
        .sram_LVAL_raddr62(sram_LVAL_raddr[62]),
        .sram_LVAL_raddr63(sram_LVAL_raddr[63]),

        .sram_LCOL_rdata0(sram_LCOL_rdata[0]),
        .sram_LCOL_rdata1(sram_LCOL_rdata[1]),
        .sram_LCOL_rdata2(sram_LCOL_rdata[2]),
        .sram_LCOL_rdata3(sram_LCOL_rdata[3]),
        .sram_LCOL_rdata4(sram_LCOL_rdata[4]),
        .sram_LCOL_rdata5(sram_LCOL_rdata[5]),
        .sram_LCOL_rdata6(sram_LCOL_rdata[6]),
        .sram_LCOL_rdata7(sram_LCOL_rdata[7]),
        .sram_LCOL_rdata8(sram_LCOL_rdata[8]),
        .sram_LCOL_rdata9(sram_LCOL_rdata[9]),
        .sram_LCOL_rdata10(sram_LCOL_rdata[10]),
        .sram_LCOL_rdata11(sram_LCOL_rdata[11]),
        .sram_LCOL_rdata12(sram_LCOL_rdata[12]),
        .sram_LCOL_rdata13(sram_LCOL_rdata[13]),
        .sram_LCOL_rdata14(sram_LCOL_rdata[14]),
        .sram_LCOL_rdata15(sram_LCOL_rdata[15]),
        .sram_LCOL_rdata16(sram_LCOL_rdata[16]),
        .sram_LCOL_rdata17(sram_LCOL_rdata[17]),
        .sram_LCOL_rdata18(sram_LCOL_rdata[18]),
        .sram_LCOL_rdata19(sram_LCOL_rdata[19]),
        .sram_LCOL_rdata20(sram_LCOL_rdata[20]),
        .sram_LCOL_rdata21(sram_LCOL_rdata[21]),
        .sram_LCOL_rdata22(sram_LCOL_rdata[22]),
        .sram_LCOL_rdata23(sram_LCOL_rdata[23]),
        .sram_LCOL_rdata24(sram_LCOL_rdata[24]),
        .sram_LCOL_rdata25(sram_LCOL_rdata[25]),
        .sram_LCOL_rdata26(sram_LCOL_rdata[26]),
        .sram_LCOL_rdata27(sram_LCOL_rdata[27]),
        .sram_LCOL_rdata28(sram_LCOL_rdata[28]),
        .sram_LCOL_rdata29(sram_LCOL_rdata[29]),
        .sram_LCOL_rdata30(sram_LCOL_rdata[30]),
        .sram_LCOL_rdata31(sram_LCOL_rdata[31]),

        .sram_LCOL_raddr0(sram_LCOL_raddr[0]),
        .sram_LCOL_raddr1(sram_LCOL_raddr[1]),
        .sram_LCOL_raddr2(sram_LCOL_raddr[2]),
        .sram_LCOL_raddr3(sram_LCOL_raddr[3]),
        .sram_LCOL_raddr4(sram_LCOL_raddr[4]),
        .sram_LCOL_raddr5(sram_LCOL_raddr[5]),
        .sram_LCOL_raddr6(sram_LCOL_raddr[6]),
        .sram_LCOL_raddr7(sram_LCOL_raddr[7]),
        .sram_LCOL_raddr8(sram_LCOL_raddr[8]),
        .sram_LCOL_raddr9(sram_LCOL_raddr[9]),
        .sram_LCOL_raddr10(sram_LCOL_raddr[10]),
        .sram_LCOL_raddr11(sram_LCOL_raddr[11]),
        .sram_LCOL_raddr12(sram_LCOL_raddr[12]),
        .sram_LCOL_raddr13(sram_LCOL_raddr[13]),
        .sram_LCOL_raddr14(sram_LCOL_raddr[14]),
        .sram_LCOL_raddr15(sram_LCOL_raddr[15]),
        .sram_LCOL_raddr16(sram_LCOL_raddr[16]),
        .sram_LCOL_raddr17(sram_LCOL_raddr[17]),
        .sram_LCOL_raddr18(sram_LCOL_raddr[18]),
        .sram_LCOL_raddr19(sram_LCOL_raddr[19]),
        .sram_LCOL_raddr20(sram_LCOL_raddr[20]),
        .sram_LCOL_raddr21(sram_LCOL_raddr[21]),
        .sram_LCOL_raddr22(sram_LCOL_raddr[22]),
        .sram_LCOL_raddr23(sram_LCOL_raddr[23]),
        .sram_LCOL_raddr24(sram_LCOL_raddr[24]),
        .sram_LCOL_raddr25(sram_LCOL_raddr[25]),
        .sram_LCOL_raddr26(sram_LCOL_raddr[26]),
        .sram_LCOL_raddr27(sram_LCOL_raddr[27]),
        .sram_LCOL_raddr28(sram_LCOL_raddr[28]),
        .sram_LCOL_raddr29(sram_LCOL_raddr[29]),
        .sram_LCOL_raddr30(sram_LCOL_raddr[30]),
        .sram_LCOL_raddr31(sram_LCOL_raddr[31]),

        .sram_LR_rdata0(sram_LR_rdata[0]),
        .sram_LR_rdata1(sram_LR_rdata[1]),
        .sram_LR_rdata2(sram_LR_rdata[2]),
        .sram_LR_rdata3(sram_LR_rdata[3]),
        // .sram_LR_wen0(sram_LR_wen[0]),
        // .sram_LR_wen1(sram_LR_wen[1]),
        // .sram_LR_wen2(sram_LR_wen[2]),
        // .sram_LR_wen3(sram_LR_wen[3]),
        // .sram_LR_waddr0(sram_LR_waddr[0]),
        // .sram_LR_waddr1(sram_LR_waddr[1]),
        // .sram_LR_waddr2(sram_LR_waddr[2]),
        // .sram_LR_waddr3(sram_LR_waddr[3]),
        // .sram_LR_wdata0(sram_LR_wdata[0]),
        // .sram_LR_wdata1(sram_LR_wdata[1]),
        // .sram_LR_wdata2(sram_LR_wdata[2]),
        // .sram_LR_wdata3(sram_LR_wdata[3]),
        .sram_LR_raddr0(sram_LR_raddr[0]),
        .sram_LR_raddr1(sram_LR_raddr[1]),
        .sram_LR_raddr2(sram_LR_raddr[2]),
        .sram_LR_raddr3(sram_LR_raddr[3])
    );
    
    // Clock generation
    initial clk = 1'b0;
    always begin #(`CYCLE/2) clk = ~clk; end

    initial begin
        rst_n = 1; en = 0; size = 0;
        # (`CYCLE / 2) rst_n = 0;
        # (`CYCLE / 2) rst_n = 1;
        # (`CYCLE * 2);
        en = 1; size = mat_size;
        # (`CYCLE); en = 0; size = 0;
    end

    initial begin
        # (`MAX_CYCLE * `CYCLE);
        @(posedge clk)
        $display("=======================================");
        $display("start checking sram y!");
        $display("=======================================");

        @(posedge clk) 
        // for (i = 0; i < (mat_size/8); i=i+1) begin
        for (i = 0; i < (mat_size/8 + 1); i=i+1) begin
            for (j = 0; j < NUM_YSRAM; j = j + 1) begin
                if (y_num <= (mat_size-1)) begin
                    y_num = y_num + 1;
                    case (j)
                        0: begin sram_y_data = sram_y[0].u_sram_y.mem[i]; golden_y_data = golden_y0[i][63:0]; end
                        1: begin sram_y_data = sram_y[1].u_sram_y.mem[i]; golden_y_data = golden_y1[i][63:0]; end
                        2: begin sram_y_data = sram_y[2].u_sram_y.mem[i]; golden_y_data = golden_y2[i][63:0]; end
                        3: begin sram_y_data = sram_y[3].u_sram_y.mem[i]; golden_y_data = golden_y3[i][63:0]; end
                        4: begin sram_y_data = sram_y[4].u_sram_y.mem[i]; golden_y_data = golden_y4[i][63:0]; end
                        5: begin sram_y_data = sram_y[5].u_sram_y.mem[i]; golden_y_data = golden_y5[i][63:0]; end
                        6: begin sram_y_data = sram_y[6].u_sram_y.mem[i]; golden_y_data = golden_y6[i][63:0]; end
                        7: begin sram_y_data = sram_y[7].u_sram_y.mem[i]; golden_y_data = golden_y7[i][63:0]; end
                    endcase

                    if (sram_y_data !== golden_y_data) begin
                        err_rate = calc_err_rate(sram_y_data, golden_y_data);
                        if (err_rate > 100) begin
                            err_rate = 100.0;
                        end
                        $display("y%2d, error   at sram_y[%2d] address[%2d] golden data = %h, wrong data = %h, error rate = %.20f%%", (j+8*i), j, i, golden_y_data, sram_y_data, err_rate);
                        error = error + 1;
                        if (err_rate > largest_diff_rate) largest_diff_rate = err_rate;

                        if (err_rate < 0.00000001) begin
                            small_diff = small_diff + 1;
                        end else begin
                            mediate_diff = mediate_diff + 1;
                        end
                    end else if (sram_y_data === golden_y_data) begin
                        $display("y%2d, correct at sram_y[%2d] address[%2d] golden data = %h", (j+8*i), j, i, golden_y_data);
                        correct = correct + 1;
                    end
                end
            end
        end

        // $display("-----------------------------");
        // $display("rightnow_cycle_cnt = %5d", u_cim.cycle_cnt);
        // $display("-----------------------------");

        $display("=======================================");
        $display("matrix size                = %5d by %5d", mat_size, mat_size);
        $display("error num                  = %5d", error);
        $display("correct num                = %5d", correct);
        $display("# error less than 10^-10   = %5d", small_diff);
        $display("largest error rate         = %.20f%%", largest_diff_rate);
        $display("mediate error num          = %5d", mediate_diff);
        $display("runtime                    = %0d", $time);
        $display("cycle for computation      = %0d", $time/`CYCLE);
        $display("=======================================");
        $display("Error! Runtime exceeded!");
        $finish;
    end


    initial begin
        error = 0;
        correct = 0;

        // reset
        wait (rst_n === 1'b0);
        wait (rst_n === 1'b1);


        wait(finish === 1)
        $display("=======================================");
        $display("start checking sram y!");
        $display("=======================================");
        @(posedge clk) 
        @(posedge clk) 
        // for (i = 0; i < (mat_size/8); i=i+1) begin
        for (i = 0; i < (mat_size/8 + 1); i=i+1) begin
            for (j = 0; j < NUM_YSRAM; j = j + 1) begin
                if (y_num <= (mat_size-1)) begin
                    y_num = y_num + 1;
                    case (j)
                        0: begin sram_y_data = sram_y[0].u_sram_y.mem[i]; golden_y_data = golden_y0[i][63:0]; end
                        1: begin sram_y_data = sram_y[1].u_sram_y.mem[i]; golden_y_data = golden_y1[i][63:0]; end
                        2: begin sram_y_data = sram_y[2].u_sram_y.mem[i]; golden_y_data = golden_y2[i][63:0]; end
                        3: begin sram_y_data = sram_y[3].u_sram_y.mem[i]; golden_y_data = golden_y3[i][63:0]; end
                        4: begin sram_y_data = sram_y[4].u_sram_y.mem[i]; golden_y_data = golden_y4[i][63:0]; end
                        5: begin sram_y_data = sram_y[5].u_sram_y.mem[i]; golden_y_data = golden_y5[i][63:0]; end
                        6: begin sram_y_data = sram_y[6].u_sram_y.mem[i]; golden_y_data = golden_y6[i][63:0]; end
                        7: begin sram_y_data = sram_y[7].u_sram_y.mem[i]; golden_y_data = golden_y7[i][63:0]; end
                    endcase

                    if (sram_y_data !== golden_y_data) begin
                        err_rate = calc_err_rate(sram_y_data, golden_y_data);
                        if (err_rate > 100) begin
                            err_rate = 100.0;
                        end
                        $display("y%2d, error   at sram_y[%2d] address[%2d] golden data = %h, wrong data = %h, error rate = %.20f%%", (j+8*i), j, i, golden_y_data, sram_y_data, err_rate);
                        error = error + 1;
                        if (err_rate > largest_diff_rate) largest_diff_rate = err_rate;

                        if (err_rate < 0.00000001) begin
                            small_diff = small_diff + 1;
                        end else begin
                            mediate_diff = mediate_diff + 1;
                        end
                    end else if (sram_y_data === golden_y_data) begin
                        $display("y%2d, correct at sram_y[%2d] address[%2d] golden data = %h", (j+8*i), j, i, golden_y_data);
                        correct = correct + 1;
                    end
                end
            end
        end

        $display("=======================================");
        $display("matrix size                = %5d", mat_size);
        $display("error num                  = %5d", error);
        $display("correct num                = %5d", correct);
        $display("# error less than 10^-10   = %5d", small_diff);
        $display("largest error rate         = %.20f%%", largest_diff_rate);
        $display("mediate error num          = %5d", mediate_diff);
        $display("runtime                    = %0d", $time);
        $display("cycle for computation      = %0d", $time/`CYCLE);
        $display("=======================================");
        $finish();
    end

    initial begin
        while(1) begin
            #(`CYCLE * 1000000)
            // $display("#still running, cycle_cnt = %0d, execute row = %0d", $time/`CYCLE, u_cim.cycle_cnt);
            $display("#still running, cycle_cnt = %0d", $time/`CYCLE);
        end
    end

    // sram_1MB y1_sram(.clk(clk), .csb(), .wsb(), .wdata(), .waddr(), .raddr(), .rdata());
    // `ifdef tb0
    //     initial begin
    initial begin
        if (test_pat == 1) begin
            // y vector golden pattern file path
            golden_y1_file = "../00_TEST/s3dkt3m2/yvec_pat/s3dkt3m2_s526_y1.dat";
            golden_y2_file = "../00_TEST/s3dkt3m2/yvec_pat/s3dkt3m2_s526_y2.dat";
            golden_y3_file = "../00_TEST/s3dkt3m2/yvec_pat/s3dkt3m2_s526_y3.dat";
            golden_y4_file = "../00_TEST/s3dkt3m2/yvec_pat/s3dkt3m2_s526_y4.dat";
            golden_y5_file = "../00_TEST/s3dkt3m2/yvec_pat/s3dkt3m2_s526_y5.dat";
            golden_y6_file = "../00_TEST/s3dkt3m2/yvec_pat/s3dkt3m2_s526_y6.dat";
            golden_y7_file = "../00_TEST/s3dkt3m2/yvec_pat/s3dkt3m2_s526_y7.dat";
            golden_y8_file = "../00_TEST/s3dkt3m2/yvec_pat/s3dkt3m2_s526_y8.dat";
            
            // b
            golden_b1_file = "../00_TEST/s3dkt3m2/bvec_pat/s3dkt3m2_s526_b1.dat";
            golden_b2_file = "../00_TEST/s3dkt3m2/bvec_pat/s3dkt3m2_s526_b2.dat";
            golden_b3_file = "../00_TEST/s3dkt3m2/bvec_pat/s3dkt3m2_s526_b3.dat";
            golden_b4_file = "../00_TEST/s3dkt3m2/bvec_pat/s3dkt3m2_s526_b4.dat";
            golden_b5_file = "../00_TEST/s3dkt3m2/bvec_pat/s3dkt3m2_s526_b5.dat";
            golden_b6_file = "../00_TEST/s3dkt3m2/bvec_pat/s3dkt3m2_s526_b6.dat";
            golden_b7_file = "../00_TEST/s3dkt3m2/bvec_pat/s3dkt3m2_s526_b7.dat";
            golden_b8_file = "../00_TEST/s3dkt3m2/bvec_pat/s3dkt3m2_s526_b8.dat";

            // L matrix
            golden_LVAL1_1_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL1_1.dat";
            golden_LVAL1_2_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL1_2.dat";
            golden_LVAL1_3_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL1_3.dat";
            golden_LVAL1_4_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL1_4.dat";
            golden_LVAL1_5_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL1_5.dat";
            golden_LVAL1_6_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL1_6.dat";
            golden_LVAL1_7_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL1_7.dat";
            golden_LVAL1_8_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL1_8.dat";
            golden_LVAL1_9_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL1_9.dat";
            golden_LVAL1_10_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL1_10.dat";
            golden_LVAL1_11_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL1_11.dat";
            golden_LVAL1_12_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL1_12.dat";
            golden_LVAL1_13_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL1_13.dat";
            golden_LVAL1_14_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL1_14.dat";
            golden_LVAL1_15_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL1_15.dat";
            golden_LVAL1_16_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL1_16.dat";

            golden_LVAL2_1_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL2_1.dat";
            golden_LVAL2_2_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL2_2.dat";
            golden_LVAL2_3_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL2_3.dat";
            golden_LVAL2_4_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL2_4.dat";
            golden_LVAL2_5_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL2_5.dat";
            golden_LVAL2_6_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL2_6.dat";
            golden_LVAL2_7_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL2_7.dat";
            golden_LVAL2_8_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL2_8.dat";
            golden_LVAL2_9_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL2_9.dat";
            golden_LVAL2_10_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL2_10.dat";
            golden_LVAL2_11_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL2_11.dat";
            golden_LVAL2_12_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL2_12.dat";
            golden_LVAL2_13_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL2_13.dat";
            golden_LVAL2_14_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL2_14.dat";
            golden_LVAL2_15_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL2_15.dat";
            golden_LVAL2_16_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL2_16.dat";

            golden_LVAL3_1_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL3_1.dat";
            golden_LVAL3_2_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL3_2.dat";
            golden_LVAL3_3_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL3_3.dat";
            golden_LVAL3_4_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL3_4.dat";
            golden_LVAL3_5_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL3_5.dat";
            golden_LVAL3_6_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL3_6.dat";
            golden_LVAL3_7_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL3_7.dat";
            golden_LVAL3_8_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL3_8.dat";
            golden_LVAL3_9_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL3_9.dat";
            golden_LVAL3_10_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL3_10.dat";
            golden_LVAL3_11_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL3_11.dat";
            golden_LVAL3_12_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL3_12.dat";
            golden_LVAL3_13_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL3_13.dat";
            golden_LVAL3_14_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL3_14.dat";
            golden_LVAL3_15_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL3_15.dat";
            golden_LVAL3_16_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL3_16.dat";

            golden_LVAL4_1_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL4_1.dat";
            golden_LVAL4_2_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL4_2.dat";
            golden_LVAL4_3_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL4_3.dat";
            golden_LVAL4_4_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL4_4.dat";
            golden_LVAL4_5_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL4_5.dat";
            golden_LVAL4_6_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL4_6.dat";
            golden_LVAL4_7_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL4_7.dat";
            golden_LVAL4_8_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL4_8.dat";
            golden_LVAL4_9_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL4_9.dat";
            golden_LVAL4_10_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL4_10.dat";
            golden_LVAL4_11_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL4_11.dat";
            golden_LVAL4_12_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL4_12.dat";
            golden_LVAL4_13_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL4_13.dat";
            golden_LVAL4_14_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL4_14.dat";
            golden_LVAL4_15_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL4_15.dat";
            golden_LVAL4_16_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LVAL4_16.dat";

            // L matrix
            golden_LCOL1_1_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL1_1.dat";
            golden_LCOL1_2_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL1_2.dat";
            golden_LCOL1_3_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL1_3.dat";
            golden_LCOL1_4_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL1_4.dat";
            golden_LCOL1_5_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL1_5.dat";
            golden_LCOL1_6_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL1_6.dat";
            golden_LCOL1_7_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL1_7.dat";
            golden_LCOL1_8_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL1_8.dat";

            golden_LCOL2_1_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL2_1.dat";
            golden_LCOL2_2_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL2_2.dat";
            golden_LCOL2_3_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL2_3.dat";
            golden_LCOL2_4_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL2_4.dat";
            golden_LCOL2_5_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL2_5.dat";
            golden_LCOL2_6_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL2_6.dat";
            golden_LCOL2_7_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL2_7.dat";
            golden_LCOL2_8_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL2_8.dat";

            golden_LCOL3_1_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL3_1.dat";
            golden_LCOL3_2_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL3_2.dat";
            golden_LCOL3_3_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL3_3.dat";
            golden_LCOL3_4_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL3_4.dat";
            golden_LCOL3_5_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL3_5.dat";
            golden_LCOL3_6_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL3_6.dat";
            golden_LCOL3_7_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL3_7.dat";
            golden_LCOL3_8_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL3_8.dat";

            golden_LCOL4_1_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL4_1.dat";
            golden_LCOL4_2_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL4_2.dat";
            golden_LCOL4_3_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL4_3.dat";
            golden_LCOL4_4_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL4_4.dat";
            golden_LCOL4_5_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL4_5.dat";
            golden_LCOL4_6_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL4_6.dat";
            golden_LCOL4_7_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL4_7.dat";
            golden_LCOL4_8_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LCOL4_8.dat";

            golden_LR1_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LRP1.dat";
            golden_LR2_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LRP2.dat";
            golden_LR3_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LRP3.dat";
            golden_LR4_file = "../00_TEST/s3dkt3m2/L_data_pat/s3dkt3m2_s526_LRP4.dat";
        end else if (test_pat == 2) begin
            // y vector golden pattern file path
            golden_y1_file = "../00_TEST/shallow_water1/yvec_pat/shallow_water1_s526_y1.dat";
            golden_y2_file = "../00_TEST/shallow_water1/yvec_pat/shallow_water1_s526_y2.dat";
            golden_y3_file = "../00_TEST/shallow_water1/yvec_pat/shallow_water1_s526_y3.dat";
            golden_y4_file = "../00_TEST/shallow_water1/yvec_pat/shallow_water1_s526_y4.dat";
            golden_y5_file = "../00_TEST/shallow_water1/yvec_pat/shallow_water1_s526_y5.dat";
            golden_y6_file = "../00_TEST/shallow_water1/yvec_pat/shallow_water1_s526_y6.dat";
            golden_y7_file = "../00_TEST/shallow_water1/yvec_pat/shallow_water1_s526_y7.dat";
            golden_y8_file = "../00_TEST/shallow_water1/yvec_pat/shallow_water1_s526_y8.dat";
            
            // b
            golden_b1_file = "../00_TEST/shallow_water1/bvec_pat/shallow_water1_s526_b1.dat";
            golden_b2_file = "../00_TEST/shallow_water1/bvec_pat/shallow_water1_s526_b2.dat";
            golden_b3_file = "../00_TEST/shallow_water1/bvec_pat/shallow_water1_s526_b3.dat";
            golden_b4_file = "../00_TEST/shallow_water1/bvec_pat/shallow_water1_s526_b4.dat";
            golden_b5_file = "../00_TEST/shallow_water1/bvec_pat/shallow_water1_s526_b5.dat";
            golden_b6_file = "../00_TEST/shallow_water1/bvec_pat/shallow_water1_s526_b6.dat";
            golden_b7_file = "../00_TEST/shallow_water1/bvec_pat/shallow_water1_s526_b7.dat";
            golden_b8_file = "../00_TEST/shallow_water1/bvec_pat/shallow_water1_s526_b8.dat";

            // L matrix
            golden_LVAL1_1_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL1_1.dat";
            golden_LVAL1_2_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL1_2.dat";
            golden_LVAL1_3_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL1_3.dat";
            golden_LVAL1_4_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL1_4.dat";
            golden_LVAL1_5_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL1_5.dat";
            golden_LVAL1_6_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL1_6.dat";
            golden_LVAL1_7_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL1_7.dat";
            golden_LVAL1_8_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL1_8.dat";
            golden_LVAL1_9_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL1_9.dat";
            golden_LVAL1_10_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL1_10.dat";
            golden_LVAL1_11_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL1_11.dat";
            golden_LVAL1_12_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL1_12.dat";
            golden_LVAL1_13_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL1_13.dat";
            golden_LVAL1_14_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL1_14.dat";
            golden_LVAL1_15_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL1_15.dat";
            golden_LVAL1_16_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL1_16.dat";

            golden_LVAL2_1_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL2_1.dat";
            golden_LVAL2_2_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL2_2.dat";
            golden_LVAL2_3_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL2_3.dat";
            golden_LVAL2_4_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL2_4.dat";
            golden_LVAL2_5_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL2_5.dat";
            golden_LVAL2_6_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL2_6.dat";
            golden_LVAL2_7_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL2_7.dat";
            golden_LVAL2_8_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL2_8.dat";
            golden_LVAL2_9_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL2_9.dat";
            golden_LVAL2_10_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL2_10.dat";
            golden_LVAL2_11_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL2_11.dat";
            golden_LVAL2_12_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL2_12.dat";
            golden_LVAL2_13_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL2_13.dat";
            golden_LVAL2_14_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL2_14.dat";
            golden_LVAL2_15_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL2_15.dat";
            golden_LVAL2_16_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL2_16.dat";

            golden_LVAL3_1_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL3_1.dat";
            golden_LVAL3_2_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL3_2.dat";
            golden_LVAL3_3_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL3_3.dat";
            golden_LVAL3_4_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL3_4.dat";
            golden_LVAL3_5_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL3_5.dat";
            golden_LVAL3_6_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL3_6.dat";
            golden_LVAL3_7_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL3_7.dat";
            golden_LVAL3_8_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL3_8.dat";
            golden_LVAL3_9_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL3_9.dat";
            golden_LVAL3_10_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL3_10.dat";
            golden_LVAL3_11_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL3_11.dat";
            golden_LVAL3_12_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL3_12.dat";
            golden_LVAL3_13_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL3_13.dat";
            golden_LVAL3_14_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL3_14.dat";
            golden_LVAL3_15_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL3_15.dat";
            golden_LVAL3_16_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL3_16.dat";

            golden_LVAL4_1_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL4_1.dat";
            golden_LVAL4_2_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL4_2.dat";
            golden_LVAL4_3_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL4_3.dat";
            golden_LVAL4_4_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL4_4.dat";
            golden_LVAL4_5_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL4_5.dat";
            golden_LVAL4_6_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL4_6.dat";
            golden_LVAL4_7_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL4_7.dat";
            golden_LVAL4_8_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL4_8.dat";
            golden_LVAL4_9_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL4_9.dat";
            golden_LVAL4_10_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL4_10.dat";
            golden_LVAL4_11_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL4_11.dat";
            golden_LVAL4_12_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL4_12.dat";
            golden_LVAL4_13_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL4_13.dat";
            golden_LVAL4_14_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL4_14.dat";
            golden_LVAL4_15_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL4_15.dat";
            golden_LVAL4_16_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LVAL4_16.dat";

            // L matrix
            golden_LCOL1_1_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL1_1.dat";
            golden_LCOL1_2_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL1_2.dat";
            golden_LCOL1_3_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL1_3.dat";
            golden_LCOL1_4_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL1_4.dat";
            golden_LCOL1_5_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL1_5.dat";
            golden_LCOL1_6_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL1_6.dat";
            golden_LCOL1_7_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL1_7.dat";
            golden_LCOL1_8_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL1_8.dat";

            golden_LCOL2_1_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL2_1.dat";
            golden_LCOL2_2_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL2_2.dat";
            golden_LCOL2_3_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL2_3.dat";
            golden_LCOL2_4_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL2_4.dat";
            golden_LCOL2_5_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL2_5.dat";
            golden_LCOL2_6_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL2_6.dat";
            golden_LCOL2_7_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL2_7.dat";
            golden_LCOL2_8_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL2_8.dat";

            golden_LCOL3_1_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL3_1.dat";
            golden_LCOL3_2_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL3_2.dat";
            golden_LCOL3_3_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL3_3.dat";
            golden_LCOL3_4_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL3_4.dat";
            golden_LCOL3_5_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL3_5.dat";
            golden_LCOL3_6_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL3_6.dat";
            golden_LCOL3_7_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL3_7.dat";
            golden_LCOL3_8_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL3_8.dat";

            golden_LCOL4_1_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL4_1.dat";
            golden_LCOL4_2_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL4_2.dat";
            golden_LCOL4_3_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL4_3.dat";
            golden_LCOL4_4_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL4_4.dat";
            golden_LCOL4_5_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL4_5.dat";
            golden_LCOL4_6_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL4_6.dat";
            golden_LCOL4_7_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL4_7.dat";
            golden_LCOL4_8_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LCOL4_8.dat";

            golden_LR1_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LRP1.dat";
            golden_LR2_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LRP2.dat";
            golden_LR3_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LRP3.dat";
            golden_LR4_file = "../00_TEST/shallow_water1/L_data_pat/shallow_water1_s526_LRP4.dat";
    end else if (test_pat == 3) begin
            // y vector golden pattern file path
            golden_y1_file = "../00_TEST/denormal/yvec_pat/denormal_s526_y1.dat";
            golden_y2_file = "../00_TEST/denormal/yvec_pat/denormal_s526_y2.dat";
            golden_y3_file = "../00_TEST/denormal/yvec_pat/denormal_s526_y3.dat";
            golden_y4_file = "../00_TEST/denormal/yvec_pat/denormal_s526_y4.dat";
            golden_y5_file = "../00_TEST/denormal/yvec_pat/denormal_s526_y5.dat";
            golden_y6_file = "../00_TEST/denormal/yvec_pat/denormal_s526_y6.dat";
            golden_y7_file = "../00_TEST/denormal/yvec_pat/denormal_s526_y7.dat";
            golden_y8_file = "../00_TEST/denormal/yvec_pat/denormal_s526_y8.dat";
            
            // b
            golden_b1_file = "../00_TEST/denormal/bvec_pat/denormal_s526_b1.dat";
            golden_b2_file = "../00_TEST/denormal/bvec_pat/denormal_s526_b2.dat";
            golden_b3_file = "../00_TEST/denormal/bvec_pat/denormal_s526_b3.dat";
            golden_b4_file = "../00_TEST/denormal/bvec_pat/denormal_s526_b4.dat";
            golden_b5_file = "../00_TEST/denormal/bvec_pat/denormal_s526_b5.dat";
            golden_b6_file = "../00_TEST/denormal/bvec_pat/denormal_s526_b6.dat";
            golden_b7_file = "../00_TEST/denormal/bvec_pat/denormal_s526_b7.dat";
            golden_b8_file = "../00_TEST/denormal/bvec_pat/denormal_s526_b8.dat";

            // L matrix
            golden_LVAL1_1_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL1_1.dat";
            golden_LVAL1_2_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL1_2.dat";
            golden_LVAL1_3_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL1_3.dat";
            golden_LVAL1_4_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL1_4.dat";
            golden_LVAL1_5_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL1_5.dat";
            golden_LVAL1_6_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL1_6.dat";
            golden_LVAL1_7_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL1_7.dat";
            golden_LVAL1_8_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL1_8.dat";
            golden_LVAL1_9_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL1_9.dat";
            golden_LVAL1_10_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL1_10.dat";
            golden_LVAL1_11_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL1_11.dat";
            golden_LVAL1_12_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL1_12.dat";
            golden_LVAL1_13_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL1_13.dat";
            golden_LVAL1_14_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL1_14.dat";
            golden_LVAL1_15_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL1_15.dat";
            golden_LVAL1_16_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL1_16.dat";

            golden_LVAL2_1_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL2_1.dat";
            golden_LVAL2_2_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL2_2.dat";
            golden_LVAL2_3_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL2_3.dat";
            golden_LVAL2_4_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL2_4.dat";
            golden_LVAL2_5_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL2_5.dat";
            golden_LVAL2_6_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL2_6.dat";
            golden_LVAL2_7_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL2_7.dat";
            golden_LVAL2_8_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL2_8.dat";
            golden_LVAL2_9_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL2_9.dat";
            golden_LVAL2_10_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL2_10.dat";
            golden_LVAL2_11_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL2_11.dat";
            golden_LVAL2_12_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL2_12.dat";
            golden_LVAL2_13_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL2_13.dat";
            golden_LVAL2_14_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL2_14.dat";
            golden_LVAL2_15_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL2_15.dat";
            golden_LVAL2_16_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL2_16.dat";

            golden_LVAL3_1_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL3_1.dat";
            golden_LVAL3_2_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL3_2.dat";
            golden_LVAL3_3_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL3_3.dat";
            golden_LVAL3_4_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL3_4.dat";
            golden_LVAL3_5_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL3_5.dat";
            golden_LVAL3_6_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL3_6.dat";
            golden_LVAL3_7_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL3_7.dat";
            golden_LVAL3_8_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL3_8.dat";
            golden_LVAL3_9_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL3_9.dat";
            golden_LVAL3_10_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL3_10.dat";
            golden_LVAL3_11_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL3_11.dat";
            golden_LVAL3_12_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL3_12.dat";
            golden_LVAL3_13_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL3_13.dat";
            golden_LVAL3_14_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL3_14.dat";
            golden_LVAL3_15_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL3_15.dat";
            golden_LVAL3_16_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL3_16.dat";

            golden_LVAL4_1_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL4_1.dat";
            golden_LVAL4_2_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL4_2.dat";
            golden_LVAL4_3_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL4_3.dat";
            golden_LVAL4_4_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL4_4.dat";
            golden_LVAL4_5_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL4_5.dat";
            golden_LVAL4_6_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL4_6.dat";
            golden_LVAL4_7_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL4_7.dat";
            golden_LVAL4_8_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL4_8.dat";
            golden_LVAL4_9_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL4_9.dat";
            golden_LVAL4_10_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL4_10.dat";
            golden_LVAL4_11_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL4_11.dat";
            golden_LVAL4_12_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL4_12.dat";
            golden_LVAL4_13_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL4_13.dat";
            golden_LVAL4_14_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL4_14.dat";
            golden_LVAL4_15_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL4_15.dat";
            golden_LVAL4_16_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LVAL4_16.dat";

            // L matrix
            golden_LCOL1_1_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL1_1.dat";
            golden_LCOL1_2_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL1_2.dat";
            golden_LCOL1_3_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL1_3.dat";
            golden_LCOL1_4_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL1_4.dat";
            golden_LCOL1_5_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL1_5.dat";
            golden_LCOL1_6_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL1_6.dat";
            golden_LCOL1_7_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL1_7.dat";
            golden_LCOL1_8_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL1_8.dat";

            golden_LCOL2_1_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL2_1.dat";
            golden_LCOL2_2_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL2_2.dat";
            golden_LCOL2_3_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL2_3.dat";
            golden_LCOL2_4_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL2_4.dat";
            golden_LCOL2_5_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL2_5.dat";
            golden_LCOL2_6_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL2_6.dat";
            golden_LCOL2_7_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL2_7.dat";
            golden_LCOL2_8_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL2_8.dat";

            golden_LCOL3_1_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL3_1.dat";
            golden_LCOL3_2_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL3_2.dat";
            golden_LCOL3_3_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL3_3.dat";
            golden_LCOL3_4_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL3_4.dat";
            golden_LCOL3_5_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL3_5.dat";
            golden_LCOL3_6_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL3_6.dat";
            golden_LCOL3_7_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL3_7.dat";
            golden_LCOL3_8_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL3_8.dat";

            golden_LCOL4_1_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL4_1.dat";
            golden_LCOL4_2_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL4_2.dat";
            golden_LCOL4_3_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL4_3.dat";
            golden_LCOL4_4_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL4_4.dat";
            golden_LCOL4_5_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL4_5.dat";
            golden_LCOL4_6_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL4_6.dat";
            golden_LCOL4_7_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL4_7.dat";
            golden_LCOL4_8_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LCOL4_8.dat";

            golden_LR1_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LRP1.dat";
            golden_LR2_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LRP2.dat";
            golden_LR3_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LRP3.dat";
            golden_LR4_file = "../00_TEST/denormal/L_data_pat/denormal_s526_LRP4.dat";
    end else if (test_pat == 4) begin
            // y vector golden pattern file path
            golden_y1_file = "../00_TEST/cant/yvec_pat/cant_s526_y1.dat";
            golden_y2_file = "../00_TEST/cant/yvec_pat/cant_s526_y2.dat";
            golden_y3_file = "../00_TEST/cant/yvec_pat/cant_s526_y3.dat";
            golden_y4_file = "../00_TEST/cant/yvec_pat/cant_s526_y4.dat";
            golden_y5_file = "../00_TEST/cant/yvec_pat/cant_s526_y5.dat";
            golden_y6_file = "../00_TEST/cant/yvec_pat/cant_s526_y6.dat";
            golden_y7_file = "../00_TEST/cant/yvec_pat/cant_s526_y7.dat";
            golden_y8_file = "../00_TEST/cant/yvec_pat/cant_s526_y8.dat";
            
            // b
            golden_b1_file = "../00_TEST/cant/bvec_pat/cant_s526_b1.dat";
            golden_b2_file = "../00_TEST/cant/bvec_pat/cant_s526_b2.dat";
            golden_b3_file = "../00_TEST/cant/bvec_pat/cant_s526_b3.dat";
            golden_b4_file = "../00_TEST/cant/bvec_pat/cant_s526_b4.dat";
            golden_b5_file = "../00_TEST/cant/bvec_pat/cant_s526_b5.dat";
            golden_b6_file = "../00_TEST/cant/bvec_pat/cant_s526_b6.dat";
            golden_b7_file = "../00_TEST/cant/bvec_pat/cant_s526_b7.dat";
            golden_b8_file = "../00_TEST/cant/bvec_pat/cant_s526_b8.dat";

            // L matrix
            golden_LVAL1_1_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL1_1.dat";
            golden_LVAL1_2_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL1_2.dat";
            golden_LVAL1_3_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL1_3.dat";
            golden_LVAL1_4_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL1_4.dat";
            golden_LVAL1_5_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL1_5.dat";
            golden_LVAL1_6_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL1_6.dat";
            golden_LVAL1_7_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL1_7.dat";
            golden_LVAL1_8_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL1_8.dat";
            golden_LVAL1_9_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL1_9.dat";
            golden_LVAL1_10_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL1_10.dat";
            golden_LVAL1_11_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL1_11.dat";
            golden_LVAL1_12_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL1_12.dat";
            golden_LVAL1_13_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL1_13.dat";
            golden_LVAL1_14_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL1_14.dat";
            golden_LVAL1_15_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL1_15.dat";
            golden_LVAL1_16_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL1_16.dat";

            golden_LVAL2_1_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL2_1.dat";
            golden_LVAL2_2_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL2_2.dat";
            golden_LVAL2_3_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL2_3.dat";
            golden_LVAL2_4_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL2_4.dat";
            golden_LVAL2_5_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL2_5.dat";
            golden_LVAL2_6_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL2_6.dat";
            golden_LVAL2_7_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL2_7.dat";
            golden_LVAL2_8_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL2_8.dat";
            golden_LVAL2_9_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL2_9.dat";
            golden_LVAL2_10_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL2_10.dat";
            golden_LVAL2_11_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL2_11.dat";
            golden_LVAL2_12_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL2_12.dat";
            golden_LVAL2_13_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL2_13.dat";
            golden_LVAL2_14_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL2_14.dat";
            golden_LVAL2_15_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL2_15.dat";
            golden_LVAL2_16_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL2_16.dat";

            golden_LVAL3_1_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL3_1.dat";
            golden_LVAL3_2_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL3_2.dat";
            golden_LVAL3_3_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL3_3.dat";
            golden_LVAL3_4_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL3_4.dat";
            golden_LVAL3_5_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL3_5.dat";
            golden_LVAL3_6_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL3_6.dat";
            golden_LVAL3_7_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL3_7.dat";
            golden_LVAL3_8_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL3_8.dat";
            golden_LVAL3_9_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL3_9.dat";
            golden_LVAL3_10_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL3_10.dat";
            golden_LVAL3_11_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL3_11.dat";
            golden_LVAL3_12_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL3_12.dat";
            golden_LVAL3_13_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL3_13.dat";
            golden_LVAL3_14_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL3_14.dat";
            golden_LVAL3_15_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL3_15.dat";
            golden_LVAL3_16_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL3_16.dat";

            golden_LVAL4_1_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL4_1.dat";
            golden_LVAL4_2_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL4_2.dat";
            golden_LVAL4_3_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL4_3.dat";
            golden_LVAL4_4_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL4_4.dat";
            golden_LVAL4_5_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL4_5.dat";
            golden_LVAL4_6_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL4_6.dat";
            golden_LVAL4_7_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL4_7.dat";
            golden_LVAL4_8_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL4_8.dat";
            golden_LVAL4_9_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL4_9.dat";
            golden_LVAL4_10_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL4_10.dat";
            golden_LVAL4_11_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL4_11.dat";
            golden_LVAL4_12_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL4_12.dat";
            golden_LVAL4_13_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL4_13.dat";
            golden_LVAL4_14_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL4_14.dat";
            golden_LVAL4_15_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL4_15.dat";
            golden_LVAL4_16_file = "../00_TEST/cant/L_data_pat/cant_s526_LVAL4_16.dat";

            // L matrix
            golden_LCOL1_1_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL1_1.dat";
            golden_LCOL1_2_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL1_2.dat";
            golden_LCOL1_3_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL1_3.dat";
            golden_LCOL1_4_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL1_4.dat";
            golden_LCOL1_5_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL1_5.dat";
            golden_LCOL1_6_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL1_6.dat";
            golden_LCOL1_7_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL1_7.dat";
            golden_LCOL1_8_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL1_8.dat";

            golden_LCOL2_1_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL2_1.dat";
            golden_LCOL2_2_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL2_2.dat";
            golden_LCOL2_3_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL2_3.dat";
            golden_LCOL2_4_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL2_4.dat";
            golden_LCOL2_5_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL2_5.dat";
            golden_LCOL2_6_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL2_6.dat";
            golden_LCOL2_7_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL2_7.dat";
            golden_LCOL2_8_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL2_8.dat";

            golden_LCOL3_1_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL3_1.dat";
            golden_LCOL3_2_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL3_2.dat";
            golden_LCOL3_3_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL3_3.dat";
            golden_LCOL3_4_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL3_4.dat";
            golden_LCOL3_5_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL3_5.dat";
            golden_LCOL3_6_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL3_6.dat";
            golden_LCOL3_7_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL3_7.dat";
            golden_LCOL3_8_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL3_8.dat";

            golden_LCOL4_1_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL4_1.dat";
            golden_LCOL4_2_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL4_2.dat";
            golden_LCOL4_3_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL4_3.dat";
            golden_LCOL4_4_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL4_4.dat";
            golden_LCOL4_5_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL4_5.dat";
            golden_LCOL4_6_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL4_6.dat";
            golden_LCOL4_7_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL4_7.dat";
            golden_LCOL4_8_file = "../00_TEST/cant/L_data_pat/cant_s526_LCOL4_8.dat";

            golden_LR1_file = "../00_TEST/cant/L_data_pat/cant_s526_LRP1.dat";
            golden_LR2_file = "../00_TEST/cant/L_data_pat/cant_s526_LRP2.dat";
            golden_LR3_file = "../00_TEST/cant/L_data_pat/cant_s526_LRP3.dat";
            golden_LR4_file = "../00_TEST/cant/L_data_pat/cant_s526_LRP4.dat";
    end else if (test_pat == 5) begin
            // y vector golden pattern file path
            golden_y1_file       = "../00_TEST/pdb1HYS/yvec_pat/pdb1HYS_s526_y1.dat";
            golden_y2_file       = "../00_TEST/pdb1HYS/yvec_pat/pdb1HYS_s526_y2.dat";
            golden_y3_file       = "../00_TEST/pdb1HYS/yvec_pat/pdb1HYS_s526_y3.dat";
            golden_y4_file       = "../00_TEST/pdb1HYS/yvec_pat/pdb1HYS_s526_y4.dat";
            golden_y5_file       = "../00_TEST/pdb1HYS/yvec_pat/pdb1HYS_s526_y5.dat";
            golden_y6_file       = "../00_TEST/pdb1HYS/yvec_pat/pdb1HYS_s526_y6.dat";
            golden_y7_file       = "../00_TEST/pdb1HYS/yvec_pat/pdb1HYS_s526_y7.dat";
            golden_y8_file       = "../00_TEST/pdb1HYS/yvec_pat/pdb1HYS_s526_y8.dat";
            
            // b         
            golden_b1_file       = "../00_TEST/pdb1HYS/bvec_pat/pdb1HYS_s526_b1.dat";
            golden_b2_file       = "../00_TEST/pdb1HYS/bvec_pat/pdb1HYS_s526_b2.dat";
            golden_b3_file       = "../00_TEST/pdb1HYS/bvec_pat/pdb1HYS_s526_b3.dat";
            golden_b4_file       = "../00_TEST/pdb1HYS/bvec_pat/pdb1HYS_s526_b4.dat";
            golden_b5_file       = "../00_TEST/pdb1HYS/bvec_pat/pdb1HYS_s526_b5.dat";
            golden_b6_file       = "../00_TEST/pdb1HYS/bvec_pat/pdb1HYS_s526_b6.dat";
            golden_b7_file       = "../00_TEST/pdb1HYS/bvec_pat/pdb1HYS_s526_b7.dat";
            golden_b8_file       = "../00_TEST/pdb1HYS/bvec_pat/pdb1HYS_s526_b8.dat";

            // L matrix
            golden_LVAL1_1_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL1_1.dat";
            golden_LVAL1_2_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL1_2.dat";
            golden_LVAL1_3_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL1_3.dat";
            golden_LVAL1_4_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL1_4.dat";
            golden_LVAL1_5_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL1_5.dat";
            golden_LVAL1_6_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL1_6.dat";
            golden_LVAL1_7_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL1_7.dat";
            golden_LVAL1_8_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL1_8.dat";
            golden_LVAL1_9_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL1_9.dat";
            golden_LVAL1_10_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL1_10.dat";
            golden_LVAL1_11_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL1_11.dat";
            golden_LVAL1_12_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL1_12.dat";
            golden_LVAL1_13_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL1_13.dat";
            golden_LVAL1_14_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL1_14.dat";
            golden_LVAL1_15_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL1_15.dat";
            golden_LVAL1_16_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL1_16.dat";

            golden_LVAL2_1_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL2_1.dat";
            golden_LVAL2_2_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL2_2.dat";
            golden_LVAL2_3_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL2_3.dat";
            golden_LVAL2_4_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL2_4.dat";
            golden_LVAL2_5_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL2_5.dat";
            golden_LVAL2_6_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL2_6.dat";
            golden_LVAL2_7_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL2_7.dat";
            golden_LVAL2_8_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL2_8.dat";
            golden_LVAL2_9_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL2_9.dat";
            golden_LVAL2_10_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL2_10.dat";
            golden_LVAL2_11_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL2_11.dat";
            golden_LVAL2_12_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL2_12.dat";
            golden_LVAL2_13_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL2_13.dat";
            golden_LVAL2_14_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL2_14.dat";
            golden_LVAL2_15_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL2_15.dat";
            golden_LVAL2_16_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL2_16.dat";

            golden_LVAL3_1_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL3_1.dat";
            golden_LVAL3_2_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL3_2.dat";
            golden_LVAL3_3_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL3_3.dat";
            golden_LVAL3_4_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL3_4.dat";
            golden_LVAL3_5_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL3_5.dat";
            golden_LVAL3_6_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL3_6.dat";
            golden_LVAL3_7_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL3_7.dat";
            golden_LVAL3_8_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL3_8.dat";
            golden_LVAL3_9_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL3_9.dat";
            golden_LVAL3_10_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL3_10.dat";
            golden_LVAL3_11_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL3_11.dat";
            golden_LVAL3_12_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL3_12.dat";
            golden_LVAL3_13_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL3_13.dat";
            golden_LVAL3_14_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL3_14.dat";
            golden_LVAL3_15_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL3_15.dat";
            golden_LVAL3_16_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL3_16.dat";

            golden_LVAL4_1_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL4_1.dat";
            golden_LVAL4_2_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL4_2.dat";
            golden_LVAL4_3_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL4_3.dat";
            golden_LVAL4_4_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL4_4.dat";
            golden_LVAL4_5_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL4_5.dat";
            golden_LVAL4_6_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL4_6.dat";
            golden_LVAL4_7_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL4_7.dat";
            golden_LVAL4_8_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL4_8.dat";
            golden_LVAL4_9_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL4_9.dat";
            golden_LVAL4_10_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL4_10.dat";
            golden_LVAL4_11_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL4_11.dat";
            golden_LVAL4_12_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL4_12.dat";
            golden_LVAL4_13_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL4_13.dat";
            golden_LVAL4_14_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL4_14.dat";
            golden_LVAL4_15_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL4_15.dat";
            golden_LVAL4_16_file = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LVAL4_16.dat";

            // L matrix
            golden_LCOL1_1_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL1_1.dat";
            golden_LCOL1_2_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL1_2.dat";
            golden_LCOL1_3_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL1_3.dat";
            golden_LCOL1_4_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL1_4.dat";
            golden_LCOL1_5_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL1_5.dat";
            golden_LCOL1_6_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL1_6.dat";
            golden_LCOL1_7_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL1_7.dat";
            golden_LCOL1_8_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL1_8.dat";
 
            golden_LCOL2_1_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL2_1.dat";
            golden_LCOL2_2_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL2_2.dat";
            golden_LCOL2_3_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL2_3.dat";
            golden_LCOL2_4_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL2_4.dat";
            golden_LCOL2_5_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL2_5.dat";
            golden_LCOL2_6_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL2_6.dat";
            golden_LCOL2_7_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL2_7.dat";
            golden_LCOL2_8_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL2_8.dat";
 
            golden_LCOL3_1_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL3_1.dat";
            golden_LCOL3_2_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL3_2.dat";
            golden_LCOL3_3_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL3_3.dat";
            golden_LCOL3_4_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL3_4.dat";
            golden_LCOL3_5_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL3_5.dat";
            golden_LCOL3_6_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL3_6.dat";
            golden_LCOL3_7_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL3_7.dat";
            golden_LCOL3_8_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL3_8.dat";
 
            golden_LCOL4_1_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL4_1.dat";
            golden_LCOL4_2_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL4_2.dat";
            golden_LCOL4_3_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL4_3.dat";
            golden_LCOL4_4_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL4_4.dat";
            golden_LCOL4_5_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL4_5.dat";
            golden_LCOL4_6_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL4_6.dat";
            golden_LCOL4_7_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL4_7.dat";
            golden_LCOL4_8_file  = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LCOL4_8.dat";
 
            golden_LR1_file      = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LRP1.dat";
            golden_LR2_file      = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LRP2.dat";
            golden_LR3_file      = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LRP3.dat";
            golden_LR4_file      = "../00_TEST/pdb1HYS/L_data_pat/pdb1HYS_s526_LRP4.dat";
    end else if (test_pat == 6) begin
            // y vector golden pattern file path
            golden_y1_file       = "../00_TEST/apache2/yvec_pat/apache2_s526_y1.dat";
            golden_y2_file       = "../00_TEST/apache2/yvec_pat/apache2_s526_y2.dat";
            golden_y3_file       = "../00_TEST/apache2/yvec_pat/apache2_s526_y3.dat";
            golden_y4_file       = "../00_TEST/apache2/yvec_pat/apache2_s526_y4.dat";
            golden_y5_file       = "../00_TEST/apache2/yvec_pat/apache2_s526_y5.dat";
            golden_y6_file       = "../00_TEST/apache2/yvec_pat/apache2_s526_y6.dat";
            golden_y7_file       = "../00_TEST/apache2/yvec_pat/apache2_s526_y7.dat";
            golden_y8_file       = "../00_TEST/apache2/yvec_pat/apache2_s526_y8.dat";
            // b         _s
            golden_b1_file       = "../00_TEST/apache2/bvec_pat/apache2_s526_b1.dat";
            golden_b2_file       = "../00_TEST/apache2/bvec_pat/apache2_s526_b2.dat";
            golden_b3_file       = "../00_TEST/apache2/bvec_pat/apache2_s526_b3.dat";
            golden_b4_file       = "../00_TEST/apache2/bvec_pat/apache2_s526_b4.dat";
            golden_b5_file       = "../00_TEST/apache2/bvec_pat/apache2_s526_b5.dat";
            golden_b6_file       = "../00_TEST/apache2/bvec_pat/apache2_s526_b6.dat";
            golden_b7_file       = "../00_TEST/apache2/bvec_pat/apache2_s526_b7.dat";
            golden_b8_file       = "../00_TEST/apache2/bvec_pat/apache2_s526_b8.dat";

            // L matrix
            golden_LVAL1_1_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL1_1.dat";
            golden_LVAL1_2_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL1_2.dat";
            golden_LVAL1_3_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL1_3.dat";
            golden_LVAL1_4_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL1_4.dat";
            golden_LVAL1_5_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL1_5.dat";
            golden_LVAL1_6_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL1_6.dat";
            golden_LVAL1_7_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL1_7.dat";
            golden_LVAL1_8_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL1_8.dat";
            golden_LVAL1_9_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL1_9.dat";
            golden_LVAL1_10_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL1_10.dat";
            golden_LVAL1_11_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL1_11.dat";
            golden_LVAL1_12_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL1_12.dat";
            golden_LVAL1_13_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL1_13.dat";
            golden_LVAL1_14_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL1_14.dat";
            golden_LVAL1_15_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL1_15.dat";
            golden_LVAL1_16_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL1_16.dat";

            golden_LVAL2_1_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL2_1.dat";
            golden_LVAL2_2_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL2_2.dat";
            golden_LVAL2_3_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL2_3.dat";
            golden_LVAL2_4_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL2_4.dat";
            golden_LVAL2_5_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL2_5.dat";
            golden_LVAL2_6_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL2_6.dat";
            golden_LVAL2_7_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL2_7.dat";
            golden_LVAL2_8_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL2_8.dat";
            golden_LVAL2_9_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL2_9.dat";
            golden_LVAL2_10_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL2_10.dat";
            golden_LVAL2_11_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL2_11.dat";
            golden_LVAL2_12_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL2_12.dat";
            golden_LVAL2_13_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL2_13.dat";
            golden_LVAL2_14_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL2_14.dat";
            golden_LVAL2_15_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL2_15.dat";
            golden_LVAL2_16_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL2_16.dat";

            golden_LVAL3_1_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL3_1.dat";
            golden_LVAL3_2_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL3_2.dat";
            golden_LVAL3_3_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL3_3.dat";
            golden_LVAL3_4_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL3_4.dat";
            golden_LVAL3_5_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL3_5.dat";
            golden_LVAL3_6_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL3_6.dat";
            golden_LVAL3_7_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL3_7.dat";
            golden_LVAL3_8_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL3_8.dat";
            golden_LVAL3_9_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL3_9.dat";
            golden_LVAL3_10_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL3_10.dat";
            golden_LVAL3_11_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL3_11.dat";
            golden_LVAL3_12_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL3_12.dat";
            golden_LVAL3_13_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL3_13.dat";
            golden_LVAL3_14_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL3_14.dat";
            golden_LVAL3_15_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL3_15.dat";
            golden_LVAL3_16_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL3_16.dat";

            golden_LVAL4_1_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL4_1.dat";
            golden_LVAL4_2_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL4_2.dat";
            golden_LVAL4_3_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL4_3.dat";
            golden_LVAL4_4_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL4_4.dat";
            golden_LVAL4_5_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL4_5.dat";
            golden_LVAL4_6_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL4_6.dat";
            golden_LVAL4_7_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL4_7.dat";
            golden_LVAL4_8_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL4_8.dat";
            golden_LVAL4_9_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL4_9.dat";
            golden_LVAL4_10_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL4_10.dat";
            golden_LVAL4_11_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL4_11.dat";
            golden_LVAL4_12_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL4_12.dat";
            golden_LVAL4_13_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL4_13.dat";
            golden_LVAL4_14_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL4_14.dat";
            golden_LVAL4_15_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL4_15.dat";
            golden_LVAL4_16_file = "../00_TEST/apache2/L_data_pat/apache2_s526_LVAL4_16.dat";

            // L matrix
            golden_LCOL1_1_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL1_1.dat";
            golden_LCOL1_2_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL1_2.dat";
            golden_LCOL1_3_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL1_3.dat";
            golden_LCOL1_4_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL1_4.dat";
            golden_LCOL1_5_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL1_5.dat";
            golden_LCOL1_6_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL1_6.dat";
            golden_LCOL1_7_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL1_7.dat";
            golden_LCOL1_8_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL1_8.dat";
 
            golden_LCOL2_1_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL2_1.dat";
            golden_LCOL2_2_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL2_2.dat";
            golden_LCOL2_3_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL2_3.dat";
            golden_LCOL2_4_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL2_4.dat";
            golden_LCOL2_5_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL2_5.dat";
            golden_LCOL2_6_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL2_6.dat";
            golden_LCOL2_7_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL2_7.dat";
            golden_LCOL2_8_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL2_8.dat";
 
            golden_LCOL3_1_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL3_1.dat";
            golden_LCOL3_2_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL3_2.dat";
            golden_LCOL3_3_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL3_3.dat";
            golden_LCOL3_4_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL3_4.dat";
            golden_LCOL3_5_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL3_5.dat";
            golden_LCOL3_6_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL3_6.dat";
            golden_LCOL3_7_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL3_7.dat";
            golden_LCOL3_8_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL3_8.dat";
 
            golden_LCOL4_1_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL4_1.dat";
            golden_LCOL4_2_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL4_2.dat";
            golden_LCOL4_3_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL4_3.dat";
            golden_LCOL4_4_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL4_4.dat";
            golden_LCOL4_5_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL4_5.dat";
            golden_LCOL4_6_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL4_6.dat";
            golden_LCOL4_7_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL4_7.dat";
            golden_LCOL4_8_file  = "../00_TEST/apache2/L_data_pat/apache2_s526_LCOL4_8.dat";
 
            golden_LR1_file      = "../00_TEST/apache2/L_data_pat/apache2_s526_LRP1.dat";
            golden_LR2_file      = "../00_TEST/apache2/L_data_pat/apache2_s526_LRP2.dat";
            golden_LR3_file      = "../00_TEST/apache2/L_data_pat/apache2_s526_LRP3.dat";
            golden_LR4_file      = "../00_TEST/apache2/L_data_pat/apache2_s526_LRP4.dat";
    end else if (test_pat == 7) begin
            // y vector golden pattern file path
            golden_y1_file       = "../00_TEST/thread/yvec_pat/thread_s526_y1.dat";
            golden_y2_file       = "../00_TEST/thread/yvec_pat/thread_s526_y2.dat";
            golden_y3_file       = "../00_TEST/thread/yvec_pat/thread_s526_y3.dat";
            golden_y4_file       = "../00_TEST/thread/yvec_pat/thread_s526_y4.dat";
            golden_y5_file       = "../00_TEST/thread/yvec_pat/thread_s526_y5.dat";
            golden_y6_file       = "../00_TEST/thread/yvec_pat/thread_s526_y6.dat";
            golden_y7_file       = "../00_TEST/thread/yvec_pat/thread_s526_y7.dat";
            golden_y8_file       = "../00_TEST/thread/yvec_pat/thread_s526_y8.dat";
            
            // b         
            golden_b1_file       = "../00_TEST/thread/bvec_pat/thread_s526_b1.dat";
            golden_b2_file       = "../00_TEST/thread/bvec_pat/thread_s526_b2.dat";
            golden_b3_file       = "../00_TEST/thread/bvec_pat/thread_s526_b3.dat";
            golden_b4_file       = "../00_TEST/thread/bvec_pat/thread_s526_b4.dat";
            golden_b5_file       = "../00_TEST/thread/bvec_pat/thread_s526_b5.dat";
            golden_b6_file       = "../00_TEST/thread/bvec_pat/thread_s526_b6.dat";
            golden_b7_file       = "../00_TEST/thread/bvec_pat/thread_s526_b7.dat";
            golden_b8_file       = "../00_TEST/thread/bvec_pat/thread_s526_b8.dat";

            // L matrix
            golden_LVAL1_1_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL1_1.dat";
            golden_LVAL1_2_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL1_2.dat";
            golden_LVAL1_3_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL1_3.dat";
            golden_LVAL1_4_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL1_4.dat";
            golden_LVAL1_5_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL1_5.dat";
            golden_LVAL1_6_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL1_6.dat";
            golden_LVAL1_7_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL1_7.dat";
            golden_LVAL1_8_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL1_8.dat";
            golden_LVAL1_9_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL1_9.dat";
            golden_LVAL1_10_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL1_10.dat";
            golden_LVAL1_11_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL1_11.dat";
            golden_LVAL1_12_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL1_12.dat";
            golden_LVAL1_13_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL1_13.dat";
            golden_LVAL1_14_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL1_14.dat";
            golden_LVAL1_15_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL1_15.dat";
            golden_LVAL1_16_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL1_16.dat";

            golden_LVAL2_1_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL2_1.dat";
            golden_LVAL2_2_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL2_2.dat";
            golden_LVAL2_3_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL2_3.dat";
            golden_LVAL2_4_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL2_4.dat";
            golden_LVAL2_5_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL2_5.dat";
            golden_LVAL2_6_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL2_6.dat";
            golden_LVAL2_7_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL2_7.dat";
            golden_LVAL2_8_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL2_8.dat";
            golden_LVAL2_9_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL2_9.dat";
            golden_LVAL2_10_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL2_10.dat";
            golden_LVAL2_11_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL2_11.dat";
            golden_LVAL2_12_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL2_12.dat";
            golden_LVAL2_13_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL2_13.dat";
            golden_LVAL2_14_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL2_14.dat";
            golden_LVAL2_15_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL2_15.dat";
            golden_LVAL2_16_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL2_16.dat";

            golden_LVAL3_1_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL3_1.dat";
            golden_LVAL3_2_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL3_2.dat";
            golden_LVAL3_3_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL3_3.dat";
            golden_LVAL3_4_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL3_4.dat";
            golden_LVAL3_5_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL3_5.dat";
            golden_LVAL3_6_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL3_6.dat";
            golden_LVAL3_7_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL3_7.dat";
            golden_LVAL3_8_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL3_8.dat";
            golden_LVAL3_9_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL3_9.dat";
            golden_LVAL3_10_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL3_10.dat";
            golden_LVAL3_11_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL3_11.dat";
            golden_LVAL3_12_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL3_12.dat";
            golden_LVAL3_13_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL3_13.dat";
            golden_LVAL3_14_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL3_14.dat";
            golden_LVAL3_15_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL3_15.dat";
            golden_LVAL3_16_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL3_16.dat";

            golden_LVAL4_1_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL4_1.dat";
            golden_LVAL4_2_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL4_2.dat";
            golden_LVAL4_3_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL4_3.dat";
            golden_LVAL4_4_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL4_4.dat";
            golden_LVAL4_5_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL4_5.dat";
            golden_LVAL4_6_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL4_6.dat";
            golden_LVAL4_7_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL4_7.dat";
            golden_LVAL4_8_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL4_8.dat";
            golden_LVAL4_9_file  = "../00_TEST/thread/L_data_pat/thread_s526_LVAL4_9.dat";
            golden_LVAL4_10_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL4_10.dat";
            golden_LVAL4_11_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL4_11.dat";
            golden_LVAL4_12_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL4_12.dat";
            golden_LVAL4_13_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL4_13.dat";
            golden_LVAL4_14_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL4_14.dat";
            golden_LVAL4_15_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL4_15.dat";
            golden_LVAL4_16_file = "../00_TEST/thread/L_data_pat/thread_s526_LVAL4_16.dat";

            // L matrix
            golden_LCOL1_1_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL1_1.dat";
            golden_LCOL1_2_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL1_2.dat";
            golden_LCOL1_3_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL1_3.dat";
            golden_LCOL1_4_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL1_4.dat";
            golden_LCOL1_5_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL1_5.dat";
            golden_LCOL1_6_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL1_6.dat";
            golden_LCOL1_7_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL1_7.dat";
            golden_LCOL1_8_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL1_8.dat";
 
            golden_LCOL2_1_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL2_1.dat";
            golden_LCOL2_2_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL2_2.dat";
            golden_LCOL2_3_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL2_3.dat";
            golden_LCOL2_4_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL2_4.dat";
            golden_LCOL2_5_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL2_5.dat";
            golden_LCOL2_6_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL2_6.dat";
            golden_LCOL2_7_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL2_7.dat";
            golden_LCOL2_8_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL2_8.dat";
 
            golden_LCOL3_1_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL3_1.dat";
            golden_LCOL3_2_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL3_2.dat";
            golden_LCOL3_3_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL3_3.dat";
            golden_LCOL3_4_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL3_4.dat";
            golden_LCOL3_5_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL3_5.dat";
            golden_LCOL3_6_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL3_6.dat";
            golden_LCOL3_7_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL3_7.dat";
            golden_LCOL3_8_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL3_8.dat";
 
            golden_LCOL4_1_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL4_1.dat";
            golden_LCOL4_2_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL4_2.dat";
            golden_LCOL4_3_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL4_3.dat";
            golden_LCOL4_4_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL4_4.dat";
            golden_LCOL4_5_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL4_5.dat";
            golden_LCOL4_6_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL4_6.dat";
            golden_LCOL4_7_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL4_7.dat";
            golden_LCOL4_8_file  = "../00_TEST/thread/L_data_pat/thread_s526_LCOL4_8.dat";
 
            golden_LR1_file      = "../00_TEST/thread/L_data_pat/thread_s526_LRP1.dat";
            golden_LR2_file      = "../00_TEST/thread/L_data_pat/thread_s526_LRP2.dat";
            golden_LR3_file      = "../00_TEST/thread/L_data_pat/thread_s526_LRP3.dat";
            golden_LR4_file      = "../00_TEST/thread/L_data_pat/thread_s526_LRP4.dat";
    end else if (test_pat == 8) begin
            // y vector golden pattern file path
            golden_y1_file       = "../00_TEST/ecology2/yvec_pat/ecology2_s526_y1.dat";
            golden_y2_file       = "../00_TEST/ecology2/yvec_pat/ecology2_s526_y2.dat";
            golden_y3_file       = "../00_TEST/ecology2/yvec_pat/ecology2_s526_y3.dat";
            golden_y4_file       = "../00_TEST/ecology2/yvec_pat/ecology2_s526_y4.dat";
            golden_y5_file       = "../00_TEST/ecology2/yvec_pat/ecology2_s526_y5.dat";
            golden_y6_file       = "../00_TEST/ecology2/yvec_pat/ecology2_s526_y6.dat";
            golden_y7_file       = "../00_TEST/ecology2/yvec_pat/ecology2_s526_y7.dat";
            golden_y8_file       = "../00_TEST/ecology2/yvec_pat/ecology2_s526_y8.dat";
            
            // b         
            golden_b1_file       = "../00_TEST/ecology2/bvec_pat/ecology2_s526_b1.dat";
            golden_b2_file       = "../00_TEST/ecology2/bvec_pat/ecology2_s526_b2.dat";
            golden_b3_file       = "../00_TEST/ecology2/bvec_pat/ecology2_s526_b3.dat";
            golden_b4_file       = "../00_TEST/ecology2/bvec_pat/ecology2_s526_b4.dat";
            golden_b5_file       = "../00_TEST/ecology2/bvec_pat/ecology2_s526_b5.dat";
            golden_b6_file       = "../00_TEST/ecology2/bvec_pat/ecology2_s526_b6.dat";
            golden_b7_file       = "../00_TEST/ecology2/bvec_pat/ecology2_s526_b7.dat";
            golden_b8_file       = "../00_TEST/ecology2/bvec_pat/ecology2_s526_b8.dat";

            // L matrix
            golden_LVAL1_1_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL1_1.dat";
            golden_LVAL1_2_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL1_2.dat";
            golden_LVAL1_3_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL1_3.dat";
            golden_LVAL1_4_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL1_4.dat";
            golden_LVAL1_5_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL1_5.dat";
            golden_LVAL1_6_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL1_6.dat";
            golden_LVAL1_7_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL1_7.dat";
            golden_LVAL1_8_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL1_8.dat";
            golden_LVAL1_9_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL1_9.dat";
            golden_LVAL1_10_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL1_10.dat";
            golden_LVAL1_11_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL1_11.dat";
            golden_LVAL1_12_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL1_12.dat";
            golden_LVAL1_13_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL1_13.dat";
            golden_LVAL1_14_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL1_14.dat";
            golden_LVAL1_15_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL1_15.dat";
            golden_LVAL1_16_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL1_16.dat";

            golden_LVAL2_1_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL2_1.dat";
            golden_LVAL2_2_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL2_2.dat";
            golden_LVAL2_3_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL2_3.dat";
            golden_LVAL2_4_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL2_4.dat";
            golden_LVAL2_5_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL2_5.dat";
            golden_LVAL2_6_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL2_6.dat";
            golden_LVAL2_7_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL2_7.dat";
            golden_LVAL2_8_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL2_8.dat";
            golden_LVAL2_9_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL2_9.dat";
            golden_LVAL2_10_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL2_10.dat";
            golden_LVAL2_11_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL2_11.dat";
            golden_LVAL2_12_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL2_12.dat";
            golden_LVAL2_13_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL2_13.dat";
            golden_LVAL2_14_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL2_14.dat";
            golden_LVAL2_15_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL2_15.dat";
            golden_LVAL2_16_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL2_16.dat";

            golden_LVAL3_1_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL3_1.dat";
            golden_LVAL3_2_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL3_2.dat";
            golden_LVAL3_3_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL3_3.dat";
            golden_LVAL3_4_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL3_4.dat";
            golden_LVAL3_5_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL3_5.dat";
            golden_LVAL3_6_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL3_6.dat";
            golden_LVAL3_7_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL3_7.dat";
            golden_LVAL3_8_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL3_8.dat";
            golden_LVAL3_9_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL3_9.dat";
            golden_LVAL3_10_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL3_10.dat";
            golden_LVAL3_11_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL3_11.dat";
            golden_LVAL3_12_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL3_12.dat";
            golden_LVAL3_13_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL3_13.dat";
            golden_LVAL3_14_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL3_14.dat";
            golden_LVAL3_15_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL3_15.dat";
            golden_LVAL3_16_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL3_16.dat";

            golden_LVAL4_1_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL4_1.dat";
            golden_LVAL4_2_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL4_2.dat";
            golden_LVAL4_3_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL4_3.dat";
            golden_LVAL4_4_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL4_4.dat";
            golden_LVAL4_5_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL4_5.dat";
            golden_LVAL4_6_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL4_6.dat";
            golden_LVAL4_7_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL4_7.dat";
            golden_LVAL4_8_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL4_8.dat";
            golden_LVAL4_9_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL4_9.dat";
            golden_LVAL4_10_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL4_10.dat";
            golden_LVAL4_11_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL4_11.dat";
            golden_LVAL4_12_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL4_12.dat";
            golden_LVAL4_13_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL4_13.dat";
            golden_LVAL4_14_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL4_14.dat";
            golden_LVAL4_15_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL4_15.dat";
            golden_LVAL4_16_file = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LVAL4_16.dat";

            // L matrix
            golden_LCOL1_1_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL1_1.dat";
            golden_LCOL1_2_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL1_2.dat";
            golden_LCOL1_3_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL1_3.dat";
            golden_LCOL1_4_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL1_4.dat";
            golden_LCOL1_5_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL1_5.dat";
            golden_LCOL1_6_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL1_6.dat";
            golden_LCOL1_7_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL1_7.dat";
            golden_LCOL1_8_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL1_8.dat";
 
            golden_LCOL2_1_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL2_1.dat";
            golden_LCOL2_2_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL2_2.dat";
            golden_LCOL2_3_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL2_3.dat";
            golden_LCOL2_4_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL2_4.dat";
            golden_LCOL2_5_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL2_5.dat";
            golden_LCOL2_6_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL2_6.dat";
            golden_LCOL2_7_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL2_7.dat";
            golden_LCOL2_8_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL2_8.dat";
 
            golden_LCOL3_1_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL3_1.dat";
            golden_LCOL3_2_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL3_2.dat";
            golden_LCOL3_3_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL3_3.dat";
            golden_LCOL3_4_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL3_4.dat";
            golden_LCOL3_5_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL3_5.dat";
            golden_LCOL3_6_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL3_6.dat";
            golden_LCOL3_7_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL3_7.dat";
            golden_LCOL3_8_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL3_8.dat";
 
            golden_LCOL4_1_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL4_1.dat";
            golden_LCOL4_2_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL4_2.dat";
            golden_LCOL4_3_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL4_3.dat";
            golden_LCOL4_4_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL4_4.dat";
            golden_LCOL4_5_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL4_5.dat";
            golden_LCOL4_6_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL4_6.dat";
            golden_LCOL4_7_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL4_7.dat";
            golden_LCOL4_8_file  = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LCOL4_8.dat";
 
            golden_LR1_file      = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LRP1.dat";
            golden_LR2_file      = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LRP2.dat";
            golden_LR3_file      = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LRP3.dat";
            golden_LR4_file      = "../00_TEST/ecology2/L_data_pat/ecology2_s526_LRP4.dat";
    end else if (test_pat == 9) begin
            // y vector golden pattern file path
            golden_y1_file       = "../00_TEST/tmt_sym/yvec_pat/tmt_sym_s526_y1.dat";
            golden_y2_file       = "../00_TEST/tmt_sym/yvec_pat/tmt_sym_s526_y2.dat";
            golden_y3_file       = "../00_TEST/tmt_sym/yvec_pat/tmt_sym_s526_y3.dat";
            golden_y4_file       = "../00_TEST/tmt_sym/yvec_pat/tmt_sym_s526_y4.dat";
            golden_y5_file       = "../00_TEST/tmt_sym/yvec_pat/tmt_sym_s526_y5.dat";
            golden_y6_file       = "../00_TEST/tmt_sym/yvec_pat/tmt_sym_s526_y6.dat";
            golden_y7_file       = "../00_TEST/tmt_sym/yvec_pat/tmt_sym_s526_y7.dat";
            golden_y8_file       = "../00_TEST/tmt_sym/yvec_pat/tmt_sym_s526_y8.dat";
            
            // b         
            golden_b1_file       = "../00_TEST/tmt_sym/bvec_pat/tmt_sym_s526_b1.dat";
            golden_b2_file       = "../00_TEST/tmt_sym/bvec_pat/tmt_sym_s526_b2.dat";
            golden_b3_file       = "../00_TEST/tmt_sym/bvec_pat/tmt_sym_s526_b3.dat";
            golden_b4_file       = "../00_TEST/tmt_sym/bvec_pat/tmt_sym_s526_b4.dat";
            golden_b5_file       = "../00_TEST/tmt_sym/bvec_pat/tmt_sym_s526_b5.dat";
            golden_b6_file       = "../00_TEST/tmt_sym/bvec_pat/tmt_sym_s526_b6.dat";
            golden_b7_file       = "../00_TEST/tmt_sym/bvec_pat/tmt_sym_s526_b7.dat";
            golden_b8_file       = "../00_TEST/tmt_sym/bvec_pat/tmt_sym_s526_b8.dat";

            // L matrix
            golden_LVAL1_1_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL1_1.dat";
            golden_LVAL1_2_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL1_2.dat";
            golden_LVAL1_3_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL1_3.dat";
            golden_LVAL1_4_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL1_4.dat";
            golden_LVAL1_5_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL1_5.dat";
            golden_LVAL1_6_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL1_6.dat";
            golden_LVAL1_7_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL1_7.dat";
            golden_LVAL1_8_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL1_8.dat";
            golden_LVAL1_9_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL1_9.dat";
            golden_LVAL1_10_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL1_10.dat";
            golden_LVAL1_11_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL1_11.dat";
            golden_LVAL1_12_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL1_12.dat";
            golden_LVAL1_13_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL1_13.dat";
            golden_LVAL1_14_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL1_14.dat";
            golden_LVAL1_15_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL1_15.dat";
            golden_LVAL1_16_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL1_16.dat";

            golden_LVAL2_1_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL2_1.dat";
            golden_LVAL2_2_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL2_2.dat";
            golden_LVAL2_3_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL2_3.dat";
            golden_LVAL2_4_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL2_4.dat";
            golden_LVAL2_5_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL2_5.dat";
            golden_LVAL2_6_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL2_6.dat";
            golden_LVAL2_7_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL2_7.dat";
            golden_LVAL2_8_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL2_8.dat";
            golden_LVAL2_9_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL2_9.dat";
            golden_LVAL2_10_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL2_10.dat";
            golden_LVAL2_11_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL2_11.dat";
            golden_LVAL2_12_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL2_12.dat";
            golden_LVAL2_13_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL2_13.dat";
            golden_LVAL2_14_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL2_14.dat";
            golden_LVAL2_15_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL2_15.dat";
            golden_LVAL2_16_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL2_16.dat";

            golden_LVAL3_1_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL3_1.dat";
            golden_LVAL3_2_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL3_2.dat";
            golden_LVAL3_3_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL3_3.dat";
            golden_LVAL3_4_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL3_4.dat";
            golden_LVAL3_5_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL3_5.dat";
            golden_LVAL3_6_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL3_6.dat";
            golden_LVAL3_7_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL3_7.dat";
            golden_LVAL3_8_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL3_8.dat";
            golden_LVAL3_9_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL3_9.dat";
            golden_LVAL3_10_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL3_10.dat";
            golden_LVAL3_11_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL3_11.dat";
            golden_LVAL3_12_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL3_12.dat";
            golden_LVAL3_13_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL3_13.dat";
            golden_LVAL3_14_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL3_14.dat";
            golden_LVAL3_15_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL3_15.dat";
            golden_LVAL3_16_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL3_16.dat";

            golden_LVAL4_1_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL4_1.dat";
            golden_LVAL4_2_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL4_2.dat";
            golden_LVAL4_3_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL4_3.dat";
            golden_LVAL4_4_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL4_4.dat";
            golden_LVAL4_5_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL4_5.dat";
            golden_LVAL4_6_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL4_6.dat";
            golden_LVAL4_7_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL4_7.dat";
            golden_LVAL4_8_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL4_8.dat";
            golden_LVAL4_9_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL4_9.dat";
            golden_LVAL4_10_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL4_10.dat";
            golden_LVAL4_11_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL4_11.dat";
            golden_LVAL4_12_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL4_12.dat";
            golden_LVAL4_13_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL4_13.dat";
            golden_LVAL4_14_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL4_14.dat";
            golden_LVAL4_15_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL4_15.dat";
            golden_LVAL4_16_file = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LVAL4_16.dat";

            // L matrix
            golden_LCOL1_1_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL1_1.dat";
            golden_LCOL1_2_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL1_2.dat";
            golden_LCOL1_3_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL1_3.dat";
            golden_LCOL1_4_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL1_4.dat";
            golden_LCOL1_5_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL1_5.dat";
            golden_LCOL1_6_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL1_6.dat";
            golden_LCOL1_7_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL1_7.dat";
            golden_LCOL1_8_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL1_8.dat";
 
            golden_LCOL2_1_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL2_1.dat";
            golden_LCOL2_2_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL2_2.dat";
            golden_LCOL2_3_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL2_3.dat";
            golden_LCOL2_4_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL2_4.dat";
            golden_LCOL2_5_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL2_5.dat";
            golden_LCOL2_6_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL2_6.dat";
            golden_LCOL2_7_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL2_7.dat";
            golden_LCOL2_8_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL2_8.dat";
 
            golden_LCOL3_1_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL3_1.dat";
            golden_LCOL3_2_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL3_2.dat";
            golden_LCOL3_3_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL3_3.dat";
            golden_LCOL3_4_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL3_4.dat";
            golden_LCOL3_5_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL3_5.dat";
            golden_LCOL3_6_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL3_6.dat";
            golden_LCOL3_7_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL3_7.dat";
            golden_LCOL3_8_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL3_8.dat";
 
            golden_LCOL4_1_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL4_1.dat";
            golden_LCOL4_2_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL4_2.dat";
            golden_LCOL4_3_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL4_3.dat";
            golden_LCOL4_4_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL4_4.dat";
            golden_LCOL4_5_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL4_5.dat";
            golden_LCOL4_6_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL4_6.dat";
            golden_LCOL4_7_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL4_7.dat";
            golden_LCOL4_8_file  = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LCOL4_8.dat";
 
            golden_LR1_file      = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LRP1.dat";
            golden_LR2_file      = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LRP2.dat";
            golden_LR3_file      = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LRP3.dat";
            golden_LR4_file      = "../00_TEST/tmt_sym/L_data_pat/tmt_sym_s526_LRP4.dat";
    end else if (test_pat == 10) begin
            // y vector golden pattern file path
            golden_y1_file       = "../00_TEST/offshore/yvec_pat/offshore_s526_y1.dat";
            golden_y2_file       = "../00_TEST/offshore/yvec_pat/offshore_s526_y2.dat";
            golden_y3_file       = "../00_TEST/offshore/yvec_pat/offshore_s526_y3.dat";
            golden_y4_file       = "../00_TEST/offshore/yvec_pat/offshore_s526_y4.dat";
            golden_y5_file       = "../00_TEST/offshore/yvec_pat/offshore_s526_y5.dat";
            golden_y6_file       = "../00_TEST/offshore/yvec_pat/offshore_s526_y6.dat";
            golden_y7_file       = "../00_TEST/offshore/yvec_pat/offshore_s526_y7.dat";
            golden_y8_file       = "../00_TEST/offshore/yvec_pat/offshore_s526_y8.dat";
            
            // b         
            golden_b1_file       = "../00_TEST/offshore/bvec_pat/offshore_s526_b1.dat";
            golden_b2_file       = "../00_TEST/offshore/bvec_pat/offshore_s526_b2.dat";
            golden_b3_file       = "../00_TEST/offshore/bvec_pat/offshore_s526_b3.dat";
            golden_b4_file       = "../00_TEST/offshore/bvec_pat/offshore_s526_b4.dat";
            golden_b5_file       = "../00_TEST/offshore/bvec_pat/offshore_s526_b5.dat";
            golden_b6_file       = "../00_TEST/offshore/bvec_pat/offshore_s526_b6.dat";
            golden_b7_file       = "../00_TEST/offshore/bvec_pat/offshore_s526_b7.dat";
            golden_b8_file       = "../00_TEST/offshore/bvec_pat/offshore_s526_b8.dat";

            // L matrix
            golden_LVAL1_1_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL1_1.dat";
            golden_LVAL1_2_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL1_2.dat";
            golden_LVAL1_3_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL1_3.dat";
            golden_LVAL1_4_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL1_4.dat";
            golden_LVAL1_5_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL1_5.dat";
            golden_LVAL1_6_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL1_6.dat";
            golden_LVAL1_7_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL1_7.dat";
            golden_LVAL1_8_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL1_8.dat";
            golden_LVAL1_9_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL1_9.dat";
            golden_LVAL1_10_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL1_10.dat";
            golden_LVAL1_11_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL1_11.dat";
            golden_LVAL1_12_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL1_12.dat";
            golden_LVAL1_13_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL1_13.dat";
            golden_LVAL1_14_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL1_14.dat";
            golden_LVAL1_15_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL1_15.dat";
            golden_LVAL1_16_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL1_16.dat";

            golden_LVAL2_1_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL2_1.dat";
            golden_LVAL2_2_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL2_2.dat";
            golden_LVAL2_3_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL2_3.dat";
            golden_LVAL2_4_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL2_4.dat";
            golden_LVAL2_5_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL2_5.dat";
            golden_LVAL2_6_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL2_6.dat";
            golden_LVAL2_7_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL2_7.dat";
            golden_LVAL2_8_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL2_8.dat";
            golden_LVAL2_9_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL2_9.dat";
            golden_LVAL2_10_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL2_10.dat";
            golden_LVAL2_11_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL2_11.dat";
            golden_LVAL2_12_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL2_12.dat";
            golden_LVAL2_13_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL2_13.dat";
            golden_LVAL2_14_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL2_14.dat";
            golden_LVAL2_15_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL2_15.dat";
            golden_LVAL2_16_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL2_16.dat";

            golden_LVAL3_1_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL3_1.dat";
            golden_LVAL3_2_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL3_2.dat";
            golden_LVAL3_3_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL3_3.dat";
            golden_LVAL3_4_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL3_4.dat";
            golden_LVAL3_5_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL3_5.dat";
            golden_LVAL3_6_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL3_6.dat";
            golden_LVAL3_7_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL3_7.dat";
            golden_LVAL3_8_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL3_8.dat";
            golden_LVAL3_9_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL3_9.dat";
            golden_LVAL3_10_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL3_10.dat";
            golden_LVAL3_11_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL3_11.dat";
            golden_LVAL3_12_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL3_12.dat";
            golden_LVAL3_13_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL3_13.dat";
            golden_LVAL3_14_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL3_14.dat";
            golden_LVAL3_15_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL3_15.dat";
            golden_LVAL3_16_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL3_16.dat";

            golden_LVAL4_1_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL4_1.dat";
            golden_LVAL4_2_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL4_2.dat";
            golden_LVAL4_3_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL4_3.dat";
            golden_LVAL4_4_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL4_4.dat";
            golden_LVAL4_5_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL4_5.dat";
            golden_LVAL4_6_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL4_6.dat";
            golden_LVAL4_7_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL4_7.dat";
            golden_LVAL4_8_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL4_8.dat";
            golden_LVAL4_9_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL4_9.dat";
            golden_LVAL4_10_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL4_10.dat";
            golden_LVAL4_11_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL4_11.dat";
            golden_LVAL4_12_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL4_12.dat";
            golden_LVAL4_13_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL4_13.dat";
            golden_LVAL4_14_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL4_14.dat";
            golden_LVAL4_15_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL4_15.dat";
            golden_LVAL4_16_file = "../00_TEST/offshore/L_data_pat/offshore_s526_LVAL4_16.dat";

            // L matrix
            golden_LCOL1_1_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL1_1.dat";
            golden_LCOL1_2_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL1_2.dat";
            golden_LCOL1_3_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL1_3.dat";
            golden_LCOL1_4_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL1_4.dat";
            golden_LCOL1_5_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL1_5.dat";
            golden_LCOL1_6_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL1_6.dat";
            golden_LCOL1_7_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL1_7.dat";
            golden_LCOL1_8_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL1_8.dat";
 
            golden_LCOL2_1_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL2_1.dat";
            golden_LCOL2_2_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL2_2.dat";
            golden_LCOL2_3_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL2_3.dat";
            golden_LCOL2_4_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL2_4.dat";
            golden_LCOL2_5_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL2_5.dat";
            golden_LCOL2_6_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL2_6.dat";
            golden_LCOL2_7_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL2_7.dat";
            golden_LCOL2_8_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL2_8.dat";
 
            golden_LCOL3_1_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL3_1.dat";
            golden_LCOL3_2_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL3_2.dat";
            golden_LCOL3_3_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL3_3.dat";
            golden_LCOL3_4_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL3_4.dat";
            golden_LCOL3_5_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL3_5.dat";
            golden_LCOL3_6_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL3_6.dat";
            golden_LCOL3_7_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL3_7.dat";
            golden_LCOL3_8_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL3_8.dat";
 
            golden_LCOL4_1_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL4_1.dat";
            golden_LCOL4_2_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL4_2.dat";
            golden_LCOL4_3_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL4_3.dat";
            golden_LCOL4_4_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL4_4.dat";
            golden_LCOL4_5_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL4_5.dat";
            golden_LCOL4_6_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL4_6.dat";
            golden_LCOL4_7_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL4_7.dat";
            golden_LCOL4_8_file  = "../00_TEST/offshore/L_data_pat/offshore_s526_LCOL4_8.dat";
 
            golden_LR1_file      = "../00_TEST/offshore/L_data_pat/offshore_s526_LRP1.dat";
            golden_LR2_file      = "../00_TEST/offshore/L_data_pat/offshore_s526_LRP2.dat";
            golden_LR3_file      = "../00_TEST/offshore/L_data_pat/offshore_s526_LRP3.dat";
            golden_LR4_file      = "../00_TEST/offshore/L_data_pat/offshore_s526_LRP4.dat";
    end else if (test_pat == 11) begin
            // y vector golden pattern file path
            golden_y1_file       = "../00_TEST/consph/yvec_pat/consph_s526_y1.dat";
            golden_y2_file       = "../00_TEST/consph/yvec_pat/consph_s526_y2.dat";
            golden_y3_file       = "../00_TEST/consph/yvec_pat/consph_s526_y3.dat";
            golden_y4_file       = "../00_TEST/consph/yvec_pat/consph_s526_y4.dat";
            golden_y5_file       = "../00_TEST/consph/yvec_pat/consph_s526_y5.dat";
            golden_y6_file       = "../00_TEST/consph/yvec_pat/consph_s526_y6.dat";
            golden_y7_file       = "../00_TEST/consph/yvec_pat/consph_s526_y7.dat";
            golden_y8_file       = "../00_TEST/consph/yvec_pat/consph_s526_y8.dat";
            
            // b         
            golden_b1_file       = "../00_TEST/consph/bvec_pat/consph_s526_b1.dat";
            golden_b2_file       = "../00_TEST/consph/bvec_pat/consph_s526_b2.dat";
            golden_b3_file       = "../00_TEST/consph/bvec_pat/consph_s526_b3.dat";
            golden_b4_file       = "../00_TEST/consph/bvec_pat/consph_s526_b4.dat";
            golden_b5_file       = "../00_TEST/consph/bvec_pat/consph_s526_b5.dat";
            golden_b6_file       = "../00_TEST/consph/bvec_pat/consph_s526_b6.dat";
            golden_b7_file       = "../00_TEST/consph/bvec_pat/consph_s526_b7.dat";
            golden_b8_file       = "../00_TEST/consph/bvec_pat/consph_s526_b8.dat";

            // L matrix
            golden_LVAL1_1_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL1_1.dat";
            golden_LVAL1_2_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL1_2.dat";
            golden_LVAL1_3_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL1_3.dat";
            golden_LVAL1_4_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL1_4.dat";
            golden_LVAL1_5_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL1_5.dat";
            golden_LVAL1_6_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL1_6.dat";
            golden_LVAL1_7_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL1_7.dat";
            golden_LVAL1_8_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL1_8.dat";
            golden_LVAL1_9_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL1_9.dat";
            golden_LVAL1_10_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL1_10.dat";
            golden_LVAL1_11_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL1_11.dat";
            golden_LVAL1_12_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL1_12.dat";
            golden_LVAL1_13_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL1_13.dat";
            golden_LVAL1_14_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL1_14.dat";
            golden_LVAL1_15_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL1_15.dat";
            golden_LVAL1_16_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL1_16.dat";

            golden_LVAL2_1_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL2_1.dat";
            golden_LVAL2_2_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL2_2.dat";
            golden_LVAL2_3_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL2_3.dat";
            golden_LVAL2_4_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL2_4.dat";
            golden_LVAL2_5_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL2_5.dat";
            golden_LVAL2_6_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL2_6.dat";
            golden_LVAL2_7_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL2_7.dat";
            golden_LVAL2_8_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL2_8.dat";
            golden_LVAL2_9_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL2_9.dat";
            golden_LVAL2_10_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL2_10.dat";
            golden_LVAL2_11_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL2_11.dat";
            golden_LVAL2_12_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL2_12.dat";
            golden_LVAL2_13_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL2_13.dat";
            golden_LVAL2_14_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL2_14.dat";
            golden_LVAL2_15_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL2_15.dat";
            golden_LVAL2_16_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL2_16.dat";

            golden_LVAL3_1_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL3_1.dat";
            golden_LVAL3_2_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL3_2.dat";
            golden_LVAL3_3_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL3_3.dat";
            golden_LVAL3_4_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL3_4.dat";
            golden_LVAL3_5_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL3_5.dat";
            golden_LVAL3_6_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL3_6.dat";
            golden_LVAL3_7_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL3_7.dat";
            golden_LVAL3_8_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL3_8.dat";
            golden_LVAL3_9_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL3_9.dat";
            golden_LVAL3_10_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL3_10.dat";
            golden_LVAL3_11_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL3_11.dat";
            golden_LVAL3_12_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL3_12.dat";
            golden_LVAL3_13_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL3_13.dat";
            golden_LVAL3_14_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL3_14.dat";
            golden_LVAL3_15_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL3_15.dat";
            golden_LVAL3_16_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL3_16.dat";

            golden_LVAL4_1_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL4_1.dat";
            golden_LVAL4_2_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL4_2.dat";
            golden_LVAL4_3_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL4_3.dat";
            golden_LVAL4_4_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL4_4.dat";
            golden_LVAL4_5_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL4_5.dat";
            golden_LVAL4_6_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL4_6.dat";
            golden_LVAL4_7_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL4_7.dat";
            golden_LVAL4_8_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL4_8.dat";
            golden_LVAL4_9_file  = "../00_TEST/consph/L_data_pat/consph_s526_LVAL4_9.dat";
            golden_LVAL4_10_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL4_10.dat";
            golden_LVAL4_11_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL4_11.dat";
            golden_LVAL4_12_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL4_12.dat";
            golden_LVAL4_13_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL4_13.dat";
            golden_LVAL4_14_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL4_14.dat";
            golden_LVAL4_15_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL4_15.dat";
            golden_LVAL4_16_file = "../00_TEST/consph/L_data_pat/consph_s526_LVAL4_16.dat";

            // L matrix
            golden_LCOL1_1_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL1_1.dat";
            golden_LCOL1_2_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL1_2.dat";
            golden_LCOL1_3_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL1_3.dat";
            golden_LCOL1_4_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL1_4.dat";
            golden_LCOL1_5_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL1_5.dat";
            golden_LCOL1_6_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL1_6.dat";
            golden_LCOL1_7_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL1_7.dat";
            golden_LCOL1_8_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL1_8.dat";
 
            golden_LCOL2_1_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL2_1.dat";
            golden_LCOL2_2_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL2_2.dat";
            golden_LCOL2_3_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL2_3.dat";
            golden_LCOL2_4_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL2_4.dat";
            golden_LCOL2_5_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL2_5.dat";
            golden_LCOL2_6_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL2_6.dat";
            golden_LCOL2_7_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL2_7.dat";
            golden_LCOL2_8_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL2_8.dat";
 
            golden_LCOL3_1_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL3_1.dat";
            golden_LCOL3_2_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL3_2.dat";
            golden_LCOL3_3_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL3_3.dat";
            golden_LCOL3_4_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL3_4.dat";
            golden_LCOL3_5_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL3_5.dat";
            golden_LCOL3_6_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL3_6.dat";
            golden_LCOL3_7_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL3_7.dat";
            golden_LCOL3_8_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL3_8.dat";
 
            golden_LCOL4_1_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL4_1.dat";
            golden_LCOL4_2_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL4_2.dat";
            golden_LCOL4_3_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL4_3.dat";
            golden_LCOL4_4_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL4_4.dat";
            golden_LCOL4_5_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL4_5.dat";
            golden_LCOL4_6_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL4_6.dat";
            golden_LCOL4_7_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL4_7.dat";
            golden_LCOL4_8_file  = "../00_TEST/consph/L_data_pat/consph_s526_LCOL4_8.dat";
 
            golden_LR1_file      = "../00_TEST/consph/L_data_pat/consph_s526_LRP1.dat";
            golden_LR2_file      = "../00_TEST/consph/L_data_pat/consph_s526_LRP2.dat";
            golden_LR3_file      = "../00_TEST/consph/L_data_pat/consph_s526_LRP3.dat";
            golden_LR4_file      = "../00_TEST/consph/L_data_pat/consph_s526_LRP4.dat";
    end else if (test_pat == 12) begin
            // y vector golden pattern file path
            golden_y1_file       = "../00_TEST/shipsec1/yvec_pat/shipsec1_s526_y1.dat";
            golden_y2_file       = "../00_TEST/shipsec1/yvec_pat/shipsec1_s526_y2.dat";
            golden_y3_file       = "../00_TEST/shipsec1/yvec_pat/shipsec1_s526_y3.dat";
            golden_y4_file       = "../00_TEST/shipsec1/yvec_pat/shipsec1_s526_y4.dat";
            golden_y5_file       = "../00_TEST/shipsec1/yvec_pat/shipsec1_s526_y5.dat";
            golden_y6_file       = "../00_TEST/shipsec1/yvec_pat/shipsec1_s526_y6.dat";
            golden_y7_file       = "../00_TEST/shipsec1/yvec_pat/shipsec1_s526_y7.dat";
            golden_y8_file       = "../00_TEST/shipsec1/yvec_pat/shipsec1_s526_y8.dat";
            
            // b         _s
            golden_b1_file       = "../00_TEST/shipsec1/bvec_pat/shipsec1_s526_b1.dat";
            golden_b2_file       = "../00_TEST/shipsec1/bvec_pat/shipsec1_s526_b2.dat";
            golden_b3_file       = "../00_TEST/shipsec1/bvec_pat/shipsec1_s526_b3.dat";
            golden_b4_file       = "../00_TEST/shipsec1/bvec_pat/shipsec1_s526_b4.dat";
            golden_b5_file       = "../00_TEST/shipsec1/bvec_pat/shipsec1_s526_b5.dat";
            golden_b6_file       = "../00_TEST/shipsec1/bvec_pat/shipsec1_s526_b6.dat";
            golden_b7_file       = "../00_TEST/shipsec1/bvec_pat/shipsec1_s526_b7.dat";
            golden_b8_file       = "../00_TEST/shipsec1/bvec_pat/shipsec1_s526_b8.dat";

            // L matrix
            golden_LVAL1_1_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL1_1.dat";
            golden_LVAL1_2_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL1_2.dat";
            golden_LVAL1_3_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL1_3.dat";
            golden_LVAL1_4_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL1_4.dat";
            golden_LVAL1_5_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL1_5.dat";
            golden_LVAL1_6_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL1_6.dat";
            golden_LVAL1_7_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL1_7.dat";
            golden_LVAL1_8_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL1_8.dat";
            golden_LVAL1_9_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL1_9.dat";
            golden_LVAL1_10_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL1_10.dat";
            golden_LVAL1_11_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL1_11.dat";
            golden_LVAL1_12_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL1_12.dat";
            golden_LVAL1_13_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL1_13.dat";
            golden_LVAL1_14_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL1_14.dat";
            golden_LVAL1_15_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL1_15.dat";
            golden_LVAL1_16_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL1_16.dat";

            golden_LVAL2_1_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL2_1.dat";
            golden_LVAL2_2_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL2_2.dat";
            golden_LVAL2_3_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL2_3.dat";
            golden_LVAL2_4_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL2_4.dat";
            golden_LVAL2_5_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL2_5.dat";
            golden_LVAL2_6_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL2_6.dat";
            golden_LVAL2_7_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL2_7.dat";
            golden_LVAL2_8_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL2_8.dat";
            golden_LVAL2_9_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL2_9.dat";
            golden_LVAL2_10_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL2_10.dat";
            golden_LVAL2_11_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL2_11.dat";
            golden_LVAL2_12_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL2_12.dat";
            golden_LVAL2_13_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL2_13.dat";
            golden_LVAL2_14_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL2_14.dat";
            golden_LVAL2_15_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL2_15.dat";
            golden_LVAL2_16_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL2_16.dat";

            golden_LVAL3_1_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL3_1.dat";
            golden_LVAL3_2_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL3_2.dat";
            golden_LVAL3_3_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL3_3.dat";
            golden_LVAL3_4_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL3_4.dat";
            golden_LVAL3_5_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL3_5.dat";
            golden_LVAL3_6_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL3_6.dat";
            golden_LVAL3_7_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL3_7.dat";
            golden_LVAL3_8_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL3_8.dat";
            golden_LVAL3_9_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL3_9.dat";
            golden_LVAL3_10_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL3_10.dat";
            golden_LVAL3_11_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL3_11.dat";
            golden_LVAL3_12_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL3_12.dat";
            golden_LVAL3_13_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL3_13.dat";
            golden_LVAL3_14_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL3_14.dat";
            golden_LVAL3_15_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL3_15.dat";
            golden_LVAL3_16_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL3_16.dat";

            golden_LVAL4_1_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL4_1.dat";
            golden_LVAL4_2_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL4_2.dat";
            golden_LVAL4_3_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL4_3.dat";
            golden_LVAL4_4_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL4_4.dat";
            golden_LVAL4_5_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL4_5.dat";
            golden_LVAL4_6_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL4_6.dat";
            golden_LVAL4_7_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL4_7.dat";
            golden_LVAL4_8_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL4_8.dat";
            golden_LVAL4_9_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL4_9.dat";
            golden_LVAL4_10_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL4_10.dat";
            golden_LVAL4_11_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL4_11.dat";
            golden_LVAL4_12_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL4_12.dat";
            golden_LVAL4_13_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL4_13.dat";
            golden_LVAL4_14_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL4_14.dat";
            golden_LVAL4_15_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL4_15.dat";
            golden_LVAL4_16_file = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LVAL4_16.dat";

            // L matrix
            golden_LCOL1_1_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL1_1.dat";
            golden_LCOL1_2_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL1_2.dat";
            golden_LCOL1_3_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL1_3.dat";
            golden_LCOL1_4_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL1_4.dat";
            golden_LCOL1_5_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL1_5.dat";
            golden_LCOL1_6_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL1_6.dat";
            golden_LCOL1_7_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL1_7.dat";
            golden_LCOL1_8_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL1_8.dat";
 
            golden_LCOL2_1_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL2_1.dat";
            golden_LCOL2_2_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL2_2.dat";
            golden_LCOL2_3_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL2_3.dat";
            golden_LCOL2_4_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL2_4.dat";
            golden_LCOL2_5_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL2_5.dat";
            golden_LCOL2_6_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL2_6.dat";
            golden_LCOL2_7_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL2_7.dat";
            golden_LCOL2_8_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL2_8.dat";
 
            golden_LCOL3_1_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL3_1.dat";
            golden_LCOL3_2_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL3_2.dat";
            golden_LCOL3_3_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL3_3.dat";
            golden_LCOL3_4_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL3_4.dat";
            golden_LCOL3_5_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL3_5.dat";
            golden_LCOL3_6_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL3_6.dat";
            golden_LCOL3_7_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL3_7.dat";
            golden_LCOL3_8_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL3_8.dat";
 
            golden_LCOL4_1_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL4_1.dat";
            golden_LCOL4_2_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL4_2.dat";
            golden_LCOL4_3_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL4_3.dat";
            golden_LCOL4_4_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL4_4.dat";
            golden_LCOL4_5_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL4_5.dat";
            golden_LCOL4_6_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL4_6.dat";
            golden_LCOL4_7_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL4_7.dat";
            golden_LCOL4_8_file  = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LCOL4_8.dat";
 
            golden_LR1_file      = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LRP1.dat";
            golden_LR2_file      = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LRP2.dat";
            golden_LR3_file      = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LRP3.dat";
            golden_LR4_file      = "../00_TEST/shipsec1/L_data_pat/shipsec1_s526_LRP4.dat";
    end else if (test_pat == 0) begin
            golden_y1_file = "../00_TEST/yvec_pat/cbuckle_s526_y1.dat";
            golden_y2_file = "../00_TEST/yvec_pat/cbuckle_s526_y2.dat";
            golden_y3_file = "../00_TEST/yvec_pat/cbuckle_s526_y3.dat";
            golden_y4_file = "../00_TEST/yvec_pat/cbuckle_s526_y4.dat";
            golden_y5_file = "../00_TEST/yvec_pat/cbuckle_s526_y5.dat";
            golden_y6_file = "../00_TEST/yvec_pat/cbuckle_s526_y6.dat";
            golden_y7_file = "../00_TEST/yvec_pat/cbuckle_s526_y7.dat";
            golden_y8_file = "../00_TEST/yvec_pat/cbuckle_s526_y8.dat";
            
            // b
            golden_b1_file = "../00_TEST/bvec_pat/cbuckle_s526_b1.dat";
            golden_b2_file = "../00_TEST/bvec_pat/cbuckle_s526_b2.dat";
            golden_b3_file = "../00_TEST/bvec_pat/cbuckle_s526_b3.dat";
            golden_b4_file = "../00_TEST/bvec_pat/cbuckle_s526_b4.dat";
            golden_b5_file = "../00_TEST/bvec_pat/cbuckle_s526_b5.dat";
            golden_b6_file = "../00_TEST/bvec_pat/cbuckle_s526_b6.dat";
            golden_b7_file = "../00_TEST/bvec_pat/cbuckle_s526_b7.dat";
            golden_b8_file = "../00_TEST/bvec_pat/cbuckle_s526_b8.dat";

            // L matrix
            golden_LVAL1_1_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL1_1.dat";
            golden_LVAL1_2_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL1_2.dat";
            golden_LVAL1_3_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL1_3.dat";
            golden_LVAL1_4_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL1_4.dat";
            golden_LVAL1_5_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL1_5.dat";
            golden_LVAL1_6_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL1_6.dat";
            golden_LVAL1_7_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL1_7.dat";
            golden_LVAL1_8_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL1_8.dat";
            golden_LVAL1_9_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL1_9.dat";
            golden_LVAL1_10_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL1_10.dat";
            golden_LVAL1_11_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL1_11.dat";
            golden_LVAL1_12_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL1_12.dat";
            golden_LVAL1_13_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL1_13.dat";
            golden_LVAL1_14_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL1_14.dat";
            golden_LVAL1_15_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL1_15.dat";
            golden_LVAL1_16_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL1_16.dat";

            golden_LVAL2_1_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL2_1.dat";
            golden_LVAL2_2_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL2_2.dat";
            golden_LVAL2_3_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL2_3.dat";
            golden_LVAL2_4_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL2_4.dat";
            golden_LVAL2_5_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL2_5.dat";
            golden_LVAL2_6_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL2_6.dat";
            golden_LVAL2_7_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL2_7.dat";
            golden_LVAL2_8_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL2_8.dat";
            golden_LVAL2_9_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL2_9.dat";
            golden_LVAL2_10_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL2_10.dat";
            golden_LVAL2_11_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL2_11.dat";
            golden_LVAL2_12_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL2_12.dat";
            golden_LVAL2_13_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL2_13.dat";
            golden_LVAL2_14_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL2_14.dat";
            golden_LVAL2_15_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL2_15.dat";
            golden_LVAL2_16_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL2_16.dat";

            golden_LVAL3_1_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL3_1.dat";
            golden_LVAL3_2_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL3_2.dat";
            golden_LVAL3_3_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL3_3.dat";
            golden_LVAL3_4_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL3_4.dat";
            golden_LVAL3_5_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL3_5.dat";
            golden_LVAL3_6_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL3_6.dat";
            golden_LVAL3_7_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL3_7.dat";
            golden_LVAL3_8_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL3_8.dat";
            golden_LVAL3_9_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL3_9.dat";
            golden_LVAL3_10_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL3_10.dat";
            golden_LVAL3_11_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL3_11.dat";
            golden_LVAL3_12_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL3_12.dat";
            golden_LVAL3_13_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL3_13.dat";
            golden_LVAL3_14_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL3_14.dat";
            golden_LVAL3_15_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL3_15.dat";
            golden_LVAL3_16_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL3_16.dat";

            golden_LVAL4_1_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL4_1.dat";
            golden_LVAL4_2_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL4_2.dat";
            golden_LVAL4_3_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL4_3.dat";
            golden_LVAL4_4_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL4_4.dat";
            golden_LVAL4_5_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL4_5.dat";
            golden_LVAL4_6_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL4_6.dat";
            golden_LVAL4_7_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL4_7.dat";
            golden_LVAL4_8_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL4_8.dat";
            golden_LVAL4_9_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL4_9.dat";
            golden_LVAL4_10_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL4_10.dat";
            golden_LVAL4_11_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL4_11.dat";
            golden_LVAL4_12_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL4_12.dat";
            golden_LVAL4_13_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL4_13.dat";
            golden_LVAL4_14_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL4_14.dat";
            golden_LVAL4_15_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL4_15.dat";
            golden_LVAL4_16_file = "../00_TEST/L_data_pat/cbuckle_s526_LVAL4_16.dat";

            // L matrix
            golden_LCOL1_1_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL1_1.dat";
            golden_LCOL1_2_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL1_2.dat";
            golden_LCOL1_3_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL1_3.dat";
            golden_LCOL1_4_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL1_4.dat";
            golden_LCOL1_5_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL1_5.dat";
            golden_LCOL1_6_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL1_6.dat";
            golden_LCOL1_7_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL1_7.dat";
            golden_LCOL1_8_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL1_8.dat";

            golden_LCOL2_1_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL2_1.dat";
            golden_LCOL2_2_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL2_2.dat";
            golden_LCOL2_3_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL2_3.dat";
            golden_LCOL2_4_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL2_4.dat";
            golden_LCOL2_5_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL2_5.dat";
            golden_LCOL2_6_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL2_6.dat";
            golden_LCOL2_7_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL2_7.dat";
            golden_LCOL2_8_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL2_8.dat";

            golden_LCOL3_1_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL3_1.dat";
            golden_LCOL3_2_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL3_2.dat";
            golden_LCOL3_3_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL3_3.dat";
            golden_LCOL3_4_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL3_4.dat";
            golden_LCOL3_5_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL3_5.dat";
            golden_LCOL3_6_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL3_6.dat";
            golden_LCOL3_7_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL3_7.dat";
            golden_LCOL3_8_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL3_8.dat";

            golden_LCOL4_1_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL4_1.dat";
            golden_LCOL4_2_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL4_2.dat";
            golden_LCOL4_3_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL4_3.dat";
            golden_LCOL4_4_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL4_4.dat";
            golden_LCOL4_5_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL4_5.dat";
            golden_LCOL4_6_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL4_6.dat";
            golden_LCOL4_7_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL4_7.dat";
            golden_LCOL4_8_file = "../00_TEST/L_data_pat/cbuckle_s526_LCOL4_8.dat";

            golden_LR1_file = "../00_TEST/L_data_pat/cbuckle_s526_LRP1.dat";
            golden_LR2_file = "../00_TEST/L_data_pat/cbuckle_s526_LRP2.dat";
            golden_LR3_file = "../00_TEST/L_data_pat/cbuckle_s526_LRP3.dat";
            golden_LR4_file = "../00_TEST/L_data_pat/cbuckle_s526_LRP4.dat";
        end
    end


    initial begin
        // read golden y vector
        $readmemh(golden_y1_file, golden_y[0]);
        $readmemh(golden_y2_file, golden_y[1]);
        $readmemh(golden_y3_file, golden_y[2]);
        $readmemh(golden_y4_file, golden_y[3]);
        $readmemh(golden_y5_file, golden_y[4]);
        $readmemh(golden_y6_file, golden_y[5]);
        $readmemh(golden_y7_file, golden_y[6]);
        $readmemh(golden_y8_file, golden_y[7]);

        $readmemh(golden_y1_file, golden_y0);
        $readmemh(golden_y2_file, golden_y1);
        $readmemh(golden_y3_file, golden_y2);
        $readmemh(golden_y4_file, golden_y3);
        $readmemh(golden_y5_file, golden_y4);
        $readmemh(golden_y6_file, golden_y5);
        $readmemh(golden_y7_file, golden_y6);
        $readmemh(golden_y8_file, golden_y7);
        
        for (i=0; i<DEPTH_YSRAM; i=i+1)begin
            sram_y[0].u_sram_y.reset_sram;
            sram_y[1].u_sram_y.reset_sram;
            sram_y[2].u_sram_y.reset_sram;
            sram_y[3].u_sram_y.reset_sram;
            sram_y[4].u_sram_y.reset_sram;
            sram_y[5].u_sram_y.reset_sram;
            sram_y[6].u_sram_y.reset_sram;
            sram_y[7].u_sram_y.reset_sram;
        end

        // b vector input data load
        $readmemh(golden_b1_file, golden_b1);
        $readmemh(golden_b2_file, golden_b2);
        $readmemh(golden_b3_file, golden_b3);
        $readmemh(golden_b4_file, golden_b4);
        $readmemh(golden_b5_file, golden_b5);
        $readmemh(golden_b6_file, golden_b6);
        $readmemh(golden_b7_file, golden_b7);
        $readmemh(golden_b8_file, golden_b8);

        for (i=0; i<DEPTH_BSRAM; i=i+1)begin
            sram_b[0].u_sram_b.load_param(i, golden_b1[i]);
            sram_b[1].u_sram_b.load_param(i, golden_b2[i]);
            sram_b[2].u_sram_b.load_param(i, golden_b3[i]);
            sram_b[3].u_sram_b.load_param(i, golden_b4[i]);
            sram_b[4].u_sram_b.load_param(i, golden_b5[i]);
            sram_b[5].u_sram_b.load_param(i, golden_b6[i]);
            sram_b[6].u_sram_b.load_param(i, golden_b7[i]);
            sram_b[7].u_sram_b.load_param(i, golden_b8[i]);
        end

        // L data
        $readmemh(golden_LVAL1_1_file , golden_LVAL1_1);
        $readmemh(golden_LVAL1_2_file , golden_LVAL1_2);
        $readmemh(golden_LVAL1_3_file , golden_LVAL1_3);
        $readmemh(golden_LVAL1_4_file , golden_LVAL1_4);
        $readmemh(golden_LVAL1_5_file , golden_LVAL1_5);
        $readmemh(golden_LVAL1_6_file , golden_LVAL1_6);
        $readmemh(golden_LVAL1_7_file , golden_LVAL1_7);
        $readmemh(golden_LVAL1_8_file , golden_LVAL1_8);
        $readmemh(golden_LVAL1_9_file , golden_LVAL1_9);
        $readmemh(golden_LVAL1_10_file, golden_LVAL1_10);
        $readmemh(golden_LVAL1_11_file, golden_LVAL1_11);
        $readmemh(golden_LVAL1_12_file, golden_LVAL1_12);
        $readmemh(golden_LVAL1_13_file, golden_LVAL1_13);
        $readmemh(golden_LVAL1_14_file, golden_LVAL1_14);
        $readmemh(golden_LVAL1_15_file, golden_LVAL1_15);
        $readmemh(golden_LVAL1_16_file, golden_LVAL1_16);

        $readmemh(golden_LVAL2_1_file , golden_LVAL2_1);
        $readmemh(golden_LVAL2_2_file , golden_LVAL2_2);
        $readmemh(golden_LVAL2_3_file , golden_LVAL2_3);
        $readmemh(golden_LVAL2_4_file , golden_LVAL2_4);
        $readmemh(golden_LVAL2_5_file , golden_LVAL2_5);
        $readmemh(golden_LVAL2_6_file , golden_LVAL2_6);
        $readmemh(golden_LVAL2_7_file , golden_LVAL2_7);
        $readmemh(golden_LVAL2_8_file , golden_LVAL2_8);
        $readmemh(golden_LVAL2_9_file , golden_LVAL2_9);
        $readmemh(golden_LVAL2_10_file, golden_LVAL2_10);
        $readmemh(golden_LVAL2_11_file, golden_LVAL2_11);
        $readmemh(golden_LVAL2_12_file, golden_LVAL2_12);
        $readmemh(golden_LVAL2_13_file, golden_LVAL2_13);
        $readmemh(golden_LVAL2_14_file, golden_LVAL2_14);
        $readmemh(golden_LVAL2_15_file, golden_LVAL2_15);
        $readmemh(golden_LVAL2_16_file, golden_LVAL2_16);

        $readmemh(golden_LVAL3_1_file , golden_LVAL3_1);
        $readmemh(golden_LVAL3_2_file , golden_LVAL3_2);
        $readmemh(golden_LVAL3_3_file , golden_LVAL3_3);
        $readmemh(golden_LVAL3_4_file , golden_LVAL3_4);
        $readmemh(golden_LVAL3_5_file , golden_LVAL3_5);
        $readmemh(golden_LVAL3_6_file , golden_LVAL3_6);
        $readmemh(golden_LVAL3_7_file , golden_LVAL3_7);
        $readmemh(golden_LVAL3_8_file , golden_LVAL3_8);
        $readmemh(golden_LVAL3_9_file , golden_LVAL3_9);
        $readmemh(golden_LVAL3_10_file, golden_LVAL3_10);
        $readmemh(golden_LVAL3_11_file, golden_LVAL3_11);
        $readmemh(golden_LVAL3_12_file, golden_LVAL3_12);
        $readmemh(golden_LVAL3_13_file, golden_LVAL3_13);
        $readmemh(golden_LVAL3_14_file, golden_LVAL3_14);
        $readmemh(golden_LVAL3_15_file, golden_LVAL3_15);
        $readmemh(golden_LVAL3_16_file, golden_LVAL3_16);

        $readmemh(golden_LVAL4_1_file , golden_LVAL4_1);
        $readmemh(golden_LVAL4_2_file , golden_LVAL4_2);
        $readmemh(golden_LVAL4_3_file , golden_LVAL4_3);
        $readmemh(golden_LVAL4_4_file , golden_LVAL4_4);
        $readmemh(golden_LVAL4_5_file , golden_LVAL4_5);
        $readmemh(golden_LVAL4_6_file , golden_LVAL4_6);
        $readmemh(golden_LVAL4_7_file , golden_LVAL4_7);
        $readmemh(golden_LVAL4_8_file , golden_LVAL4_8);
        $readmemh(golden_LVAL4_9_file , golden_LVAL4_9);
        $readmemh(golden_LVAL4_10_file, golden_LVAL4_10);
        $readmemh(golden_LVAL4_11_file, golden_LVAL4_11);
        $readmemh(golden_LVAL4_12_file, golden_LVAL4_12);
        $readmemh(golden_LVAL4_13_file, golden_LVAL4_13);
        $readmemh(golden_LVAL4_14_file, golden_LVAL4_14);
        $readmemh(golden_LVAL4_15_file, golden_LVAL4_15);
        $readmemh(golden_LVAL4_16_file, golden_LVAL4_16);

        for (i=0; i<DEPTH_LVALSRAM; i=i+1)begin
            sram_LVAL[0].u_sram_LVAL.load_param(i, golden_LVAL1_1[i]);
            sram_LVAL[1].u_sram_LVAL.load_param(i, golden_LVAL2_1[i]);
            sram_LVAL[2].u_sram_LVAL.load_param(i, golden_LVAL3_1[i]);
            sram_LVAL[3].u_sram_LVAL.load_param(i, golden_LVAL4_1[i]);
            sram_LVAL[4].u_sram_LVAL.load_param(i, golden_LVAL1_2[i]);
            sram_LVAL[5].u_sram_LVAL.load_param(i, golden_LVAL2_2[i]);
            sram_LVAL[6].u_sram_LVAL.load_param(i, golden_LVAL3_2[i]);
            sram_LVAL[7].u_sram_LVAL.load_param(i, golden_LVAL4_2[i]);
            sram_LVAL[8].u_sram_LVAL.load_param(i, golden_LVAL1_3[i]);
            sram_LVAL[9].u_sram_LVAL.load_param(i, golden_LVAL2_3[i]);
            sram_LVAL[10].u_sram_LVAL.load_param(i, golden_LVAL3_3[i]);
            sram_LVAL[11].u_sram_LVAL.load_param(i, golden_LVAL4_3[i]);
            sram_LVAL[12].u_sram_LVAL.load_param(i, golden_LVAL1_4[i]);
            sram_LVAL[13].u_sram_LVAL.load_param(i, golden_LVAL2_4[i]);
            sram_LVAL[14].u_sram_LVAL.load_param(i, golden_LVAL3_4[i]);
            sram_LVAL[15].u_sram_LVAL.load_param(i, golden_LVAL4_4[i]);
            sram_LVAL[16].u_sram_LVAL.load_param(i, golden_LVAL1_5[i]);
            sram_LVAL[17].u_sram_LVAL.load_param(i, golden_LVAL2_5[i]);
            sram_LVAL[18].u_sram_LVAL.load_param(i, golden_LVAL3_5[i]);
            sram_LVAL[19].u_sram_LVAL.load_param(i, golden_LVAL4_5[i]);
            sram_LVAL[20].u_sram_LVAL.load_param(i, golden_LVAL1_6[i]);
            sram_LVAL[21].u_sram_LVAL.load_param(i, golden_LVAL2_6[i]);
            sram_LVAL[22].u_sram_LVAL.load_param(i, golden_LVAL3_6[i]);
            sram_LVAL[23].u_sram_LVAL.load_param(i, golden_LVAL4_6[i]);
            sram_LVAL[24].u_sram_LVAL.load_param(i, golden_LVAL1_7[i]);
            sram_LVAL[25].u_sram_LVAL.load_param(i, golden_LVAL2_7[i]);
            sram_LVAL[26].u_sram_LVAL.load_param(i, golden_LVAL3_7[i]);
            sram_LVAL[27].u_sram_LVAL.load_param(i, golden_LVAL4_7[i]);
            sram_LVAL[28].u_sram_LVAL.load_param(i, golden_LVAL1_8[i]);
            sram_LVAL[29].u_sram_LVAL.load_param(i, golden_LVAL2_8[i]);
            sram_LVAL[30].u_sram_LVAL.load_param(i, golden_LVAL3_8[i]);
            sram_LVAL[31].u_sram_LVAL.load_param(i, golden_LVAL4_8[i]);
            sram_LVAL[32].u_sram_LVAL.load_param(i, golden_LVAL1_9[i]);
            sram_LVAL[33].u_sram_LVAL.load_param(i, golden_LVAL2_9[i]);
            sram_LVAL[34].u_sram_LVAL.load_param(i, golden_LVAL3_9[i]);
            sram_LVAL[35].u_sram_LVAL.load_param(i, golden_LVAL4_9[i]);
            sram_LVAL[36].u_sram_LVAL.load_param(i, golden_LVAL1_10[i]);
            sram_LVAL[37].u_sram_LVAL.load_param(i, golden_LVAL2_10[i]);
            sram_LVAL[38].u_sram_LVAL.load_param(i, golden_LVAL3_10[i]);
            sram_LVAL[39].u_sram_LVAL.load_param(i, golden_LVAL4_10[i]);
            sram_LVAL[40].u_sram_LVAL.load_param(i, golden_LVAL1_11[i]);
            sram_LVAL[41].u_sram_LVAL.load_param(i, golden_LVAL2_11[i]);
            sram_LVAL[42].u_sram_LVAL.load_param(i, golden_LVAL3_11[i]);
            sram_LVAL[43].u_sram_LVAL.load_param(i, golden_LVAL4_11[i]);
            sram_LVAL[44].u_sram_LVAL.load_param(i, golden_LVAL1_12[i]);
            sram_LVAL[45].u_sram_LVAL.load_param(i, golden_LVAL2_12[i]);
            sram_LVAL[46].u_sram_LVAL.load_param(i, golden_LVAL3_12[i]);
            sram_LVAL[47].u_sram_LVAL.load_param(i, golden_LVAL4_12[i]);
            sram_LVAL[48].u_sram_LVAL.load_param(i, golden_LVAL1_13[i]);
            sram_LVAL[49].u_sram_LVAL.load_param(i, golden_LVAL2_13[i]);
            sram_LVAL[50].u_sram_LVAL.load_param(i, golden_LVAL3_13[i]);
            sram_LVAL[51].u_sram_LVAL.load_param(i, golden_LVAL4_13[i]);
            sram_LVAL[52].u_sram_LVAL.load_param(i, golden_LVAL1_14[i]);
            sram_LVAL[53].u_sram_LVAL.load_param(i, golden_LVAL2_14[i]);
            sram_LVAL[54].u_sram_LVAL.load_param(i, golden_LVAL3_14[i]);
            sram_LVAL[55].u_sram_LVAL.load_param(i, golden_LVAL4_14[i]);
            sram_LVAL[56].u_sram_LVAL.load_param(i, golden_LVAL1_15[i]);
            sram_LVAL[57].u_sram_LVAL.load_param(i, golden_LVAL2_15[i]);
            sram_LVAL[58].u_sram_LVAL.load_param(i, golden_LVAL3_15[i]);
            sram_LVAL[59].u_sram_LVAL.load_param(i, golden_LVAL4_15[i]);
            sram_LVAL[60].u_sram_LVAL.load_param(i, golden_LVAL1_16[i]);
            sram_LVAL[61].u_sram_LVAL.load_param(i, golden_LVAL2_16[i]);
            sram_LVAL[62].u_sram_LVAL.load_param(i, golden_LVAL3_16[i]);
            sram_LVAL[63].u_sram_LVAL.load_param(i, golden_LVAL4_16[i]);
        end
        
        $readmemh(golden_LCOL1_1_file , golden_LCOL1_1);
        $readmemh(golden_LCOL1_2_file , golden_LCOL1_2);
        $readmemh(golden_LCOL1_3_file , golden_LCOL1_3);
        $readmemh(golden_LCOL1_4_file , golden_LCOL1_4);
        $readmemh(golden_LCOL1_5_file , golden_LCOL1_5);
        $readmemh(golden_LCOL1_6_file , golden_LCOL1_6);
        $readmemh(golden_LCOL1_7_file , golden_LCOL1_7);
        $readmemh(golden_LCOL1_8_file , golden_LCOL1_8);

        $readmemh(golden_LCOL2_1_file , golden_LCOL2_1);
        $readmemh(golden_LCOL2_2_file , golden_LCOL2_2);
        $readmemh(golden_LCOL2_3_file , golden_LCOL2_3);
        $readmemh(golden_LCOL2_4_file , golden_LCOL2_4);
        $readmemh(golden_LCOL2_5_file , golden_LCOL2_5);
        $readmemh(golden_LCOL2_6_file , golden_LCOL2_6);
        $readmemh(golden_LCOL2_7_file , golden_LCOL2_7);
        $readmemh(golden_LCOL2_8_file , golden_LCOL2_8);

        $readmemh(golden_LCOL3_1_file , golden_LCOL3_1);
        $readmemh(golden_LCOL3_2_file , golden_LCOL3_2);
        $readmemh(golden_LCOL3_3_file , golden_LCOL3_3);
        $readmemh(golden_LCOL3_4_file , golden_LCOL3_4);
        $readmemh(golden_LCOL3_5_file , golden_LCOL3_5);
        $readmemh(golden_LCOL3_6_file , golden_LCOL3_6);
        $readmemh(golden_LCOL3_7_file , golden_LCOL3_7);
        $readmemh(golden_LCOL3_8_file , golden_LCOL3_8);

        $readmemh(golden_LCOL4_1_file , golden_LCOL4_1);
        $readmemh(golden_LCOL4_2_file , golden_LCOL4_2);
        $readmemh(golden_LCOL4_3_file , golden_LCOL4_3);
        $readmemh(golden_LCOL4_4_file , golden_LCOL4_4);
        $readmemh(golden_LCOL4_5_file , golden_LCOL4_5);
        $readmemh(golden_LCOL4_6_file , golden_LCOL4_6);
        $readmemh(golden_LCOL4_7_file , golden_LCOL4_7);
        $readmemh(golden_LCOL4_8_file , golden_LCOL4_8);

        for (i=0; i<DEPTH_LCOLSRAM; i=i+1)begin
            sram_LCOL[0].u_sram_LCOL.load_param(i, golden_LCOL1_1[i]);
            sram_LCOL[1].u_sram_LCOL.load_param(i, golden_LCOL2_1[i]);
            sram_LCOL[2].u_sram_LCOL.load_param(i, golden_LCOL3_1[i]);
            sram_LCOL[3].u_sram_LCOL.load_param(i, golden_LCOL4_1[i]);
            sram_LCOL[4].u_sram_LCOL.load_param(i, golden_LCOL1_2[i]);
            sram_LCOL[5].u_sram_LCOL.load_param(i, golden_LCOL2_2[i]);
            sram_LCOL[6].u_sram_LCOL.load_param(i, golden_LCOL3_2[i]);
            sram_LCOL[7].u_sram_LCOL.load_param(i, golden_LCOL4_2[i]);
            sram_LCOL[8].u_sram_LCOL.load_param(i, golden_LCOL1_3[i]);
            sram_LCOL[9].u_sram_LCOL.load_param(i, golden_LCOL2_3[i]);
            sram_LCOL[10].u_sram_LCOL.load_param(i, golden_LCOL3_3[i]);
            sram_LCOL[11].u_sram_LCOL.load_param(i, golden_LCOL4_3[i]);
            sram_LCOL[12].u_sram_LCOL.load_param(i, golden_LCOL1_4[i]);
            sram_LCOL[13].u_sram_LCOL.load_param(i, golden_LCOL2_4[i]);
            sram_LCOL[14].u_sram_LCOL.load_param(i, golden_LCOL3_4[i]);
            sram_LCOL[15].u_sram_LCOL.load_param(i, golden_LCOL4_4[i]);
            sram_LCOL[16].u_sram_LCOL.load_param(i, golden_LCOL1_5[i]);
            sram_LCOL[17].u_sram_LCOL.load_param(i, golden_LCOL2_5[i]);
            sram_LCOL[18].u_sram_LCOL.load_param(i, golden_LCOL3_5[i]);
            sram_LCOL[19].u_sram_LCOL.load_param(i, golden_LCOL4_5[i]);
            sram_LCOL[20].u_sram_LCOL.load_param(i, golden_LCOL1_6[i]);
            sram_LCOL[21].u_sram_LCOL.load_param(i, golden_LCOL2_6[i]);
            sram_LCOL[22].u_sram_LCOL.load_param(i, golden_LCOL3_6[i]);
            sram_LCOL[23].u_sram_LCOL.load_param(i, golden_LCOL4_6[i]);
            sram_LCOL[24].u_sram_LCOL.load_param(i, golden_LCOL1_7[i]);
            sram_LCOL[25].u_sram_LCOL.load_param(i, golden_LCOL2_7[i]);
            sram_LCOL[26].u_sram_LCOL.load_param(i, golden_LCOL3_7[i]);
            sram_LCOL[27].u_sram_LCOL.load_param(i, golden_LCOL4_7[i]);
            sram_LCOL[28].u_sram_LCOL.load_param(i, golden_LCOL1_8[i]);
            sram_LCOL[29].u_sram_LCOL.load_param(i, golden_LCOL2_8[i]);
            sram_LCOL[30].u_sram_LCOL.load_param(i, golden_LCOL3_8[i]);
            sram_LCOL[31].u_sram_LCOL.load_param(i, golden_LCOL4_8[i]);
        end

        // L row
        $readmemh(golden_LR1_file , golden_LR1);
        $readmemh(golden_LR2_file , golden_LR2);
        $readmemh(golden_LR3_file , golden_LR3);
        $readmemh(golden_LR4_file , golden_LR4);
        for (i=0; i<DEPTH_LRSRAM; i=i+1)begin
            sram_LR[0].u_sram_LR.load_param(i, golden_LR1[i]);
            sram_LR[1].u_sram_LR.load_param(i, golden_LR2[i]);
            sram_LR[2].u_sram_LR.load_param(i, golden_LR3[i]);
            sram_LR[3].u_sram_LR.load_param(i, golden_LR4[i]);
        end
    end

endmodule

function real calc_err_rate;
    input [63:0] dut_bits;
    input [63:0] gold_bits;
    real d_val, g_val, diff;
begin
    d_val = $bitstoreal(dut_bits);
    g_val = $bitstoreal(gold_bits);
    diff = d_val - g_val;
    
    if (g_val == 0.0) begin
        calc_err_rate = 0.0;
    end else begin
        calc_err_rate = (diff / g_val) * 100.0;
        if (calc_err_rate < 0) calc_err_rate = -calc_err_rate;
    end
end
endfunction