module cim #(
    parameter NUM_YSRAM = 8,
    parameter NUM_BSRAM = 8,
    parameter NUM_LVALSRAM = 64,
    parameter NUM_LCOLSRAM = 32,
    parameter NUM_LRSRAM = 4,
    parameter BW_DATA = 64,
    parameter BW_ADDR_BSRAM = 17,   // 131072
    parameter BW_ADDR_YSRAM = 17,   // 131072
    parameter BW_ADDR_LVALSRAM = 17,   // 131072
    parameter BW_ADDR_LCOLSRAM = 18,   // 262144
    parameter BW_ADDR_LRSRAM = 18    // 262144
) (
    input clk,
    input rst_n,
    input en,
    input [19:0] size,

    output reg [BW_ADDR_BSRAM-1:0] sram_b_raddr0,
    output reg [BW_ADDR_BSRAM-1:0] sram_b_raddr1,
    output reg [BW_ADDR_BSRAM-1:0] sram_b_raddr2,
    output reg [BW_ADDR_BSRAM-1:0] sram_b_raddr3,
    output reg [BW_ADDR_BSRAM-1:0] sram_b_raddr4,
    output reg [BW_ADDR_BSRAM-1:0] sram_b_raddr5,
    output reg [BW_ADDR_BSRAM-1:0] sram_b_raddr6,
    output reg [BW_ADDR_BSRAM-1:0] sram_b_raddr7,
    input [63:0] sram_b_rdata0,
    input [63:0] sram_b_rdata1,
    input [63:0] sram_b_rdata2,
    input [63:0] sram_b_rdata3,
    input [63:0] sram_b_rdata4,
    input [63:0] sram_b_rdata5,
    input [63:0] sram_b_rdata6,
    input [63:0] sram_b_rdata7,

    input [63:0] sram_y_rdata0,
    input [63:0] sram_y_rdata1,
    input [63:0] sram_y_rdata2,
    input [63:0] sram_y_rdata3,
    input [63:0] sram_y_rdata4,
    input [63:0] sram_y_rdata5,
    input [63:0] sram_y_rdata6,
    input [63:0] sram_y_rdata7,
    output reg [63:0] sram_y_wdata0,
    output reg [63:0] sram_y_wdata1,
    output reg [63:0] sram_y_wdata2,
    output reg [63:0] sram_y_wdata3,
    output reg [63:0] sram_y_wdata4,
    output reg [63:0] sram_y_wdata5,
    output reg [63:0] sram_y_wdata6,
    output reg [63:0] sram_y_wdata7,
    output reg [BW_ADDR_YSRAM-1:0] sram_y_raddr0,
    output reg [BW_ADDR_YSRAM-1:0] sram_y_raddr1,
    output reg [BW_ADDR_YSRAM-1:0] sram_y_raddr2,
    output reg [BW_ADDR_YSRAM-1:0] sram_y_raddr3,
    output reg [BW_ADDR_YSRAM-1:0] sram_y_raddr4,
    output reg [BW_ADDR_YSRAM-1:0] sram_y_raddr5,
    output reg [BW_ADDR_YSRAM-1:0] sram_y_raddr6,
    output reg [BW_ADDR_YSRAM-1:0] sram_y_raddr7,
    output reg [BW_ADDR_YSRAM-1:0] sram_y_waddr0,
    output reg [BW_ADDR_YSRAM-1:0] sram_y_waddr1,
    output reg [BW_ADDR_YSRAM-1:0] sram_y_waddr2,
    output reg [BW_ADDR_YSRAM-1:0] sram_y_waddr3,
    output reg [BW_ADDR_YSRAM-1:0] sram_y_waddr4,
    output reg [BW_ADDR_YSRAM-1:0] sram_y_waddr5,
    output reg [BW_ADDR_YSRAM-1:0] sram_y_waddr6,
    output reg [BW_ADDR_YSRAM-1:0] sram_y_waddr7,
    output reg sram_y_wen0,
    output reg sram_y_wen1,
    output reg sram_y_wen2,
    output reg sram_y_wen3,
    output reg sram_y_wen4,
    output reg sram_y_wen5,
    output reg sram_y_wen6,
    output reg sram_y_wen7,

    input [63:0] sram_LVAL_rdata0,
    input [63:0] sram_LVAL_rdata1,
    input [63:0] sram_LVAL_rdata2,
    input [63:0] sram_LVAL_rdata3,
    input [63:0] sram_LVAL_rdata4,
    input [63:0] sram_LVAL_rdata5,
    input [63:0] sram_LVAL_rdata6,
    input [63:0] sram_LVAL_rdata7,
    input [63:0] sram_LVAL_rdata8,
    input [63:0] sram_LVAL_rdata9,
    input [63:0] sram_LVAL_rdata10,
    input [63:0] sram_LVAL_rdata11,
    input [63:0] sram_LVAL_rdata12,
    input [63:0] sram_LVAL_rdata13,
    input [63:0] sram_LVAL_rdata14,
    input [63:0] sram_LVAL_rdata15,
    input [63:0] sram_LVAL_rdata16,
    input [63:0] sram_LVAL_rdata17,
    input [63:0] sram_LVAL_rdata18,
    input [63:0] sram_LVAL_rdata19,
    input [63:0] sram_LVAL_rdata20,
    input [63:0] sram_LVAL_rdata21,
    input [63:0] sram_LVAL_rdata22,
    input [63:0] sram_LVAL_rdata23,
    input [63:0] sram_LVAL_rdata24,
    input [63:0] sram_LVAL_rdata25,
    input [63:0] sram_LVAL_rdata26,
    input [63:0] sram_LVAL_rdata27,
    input [63:0] sram_LVAL_rdata28,
    input [63:0] sram_LVAL_rdata29,
    input [63:0] sram_LVAL_rdata30,
    input [63:0] sram_LVAL_rdata31,
    input [63:0] sram_LVAL_rdata32,
    input [63:0] sram_LVAL_rdata33,
    input [63:0] sram_LVAL_rdata34,
    input [63:0] sram_LVAL_rdata35,
    input [63:0] sram_LVAL_rdata36,
    input [63:0] sram_LVAL_rdata37,
    input [63:0] sram_LVAL_rdata38,
    input [63:0] sram_LVAL_rdata39,
    input [63:0] sram_LVAL_rdata40,
    input [63:0] sram_LVAL_rdata41,
    input [63:0] sram_LVAL_rdata42,
    input [63:0] sram_LVAL_rdata43,
    input [63:0] sram_LVAL_rdata44,
    input [63:0] sram_LVAL_rdata45,
    input [63:0] sram_LVAL_rdata46,
    input [63:0] sram_LVAL_rdata47,
    input [63:0] sram_LVAL_rdata48,
    input [63:0] sram_LVAL_rdata49,
    input [63:0] sram_LVAL_rdata50,
    input [63:0] sram_LVAL_rdata51,
    input [63:0] sram_LVAL_rdata52,
    input [63:0] sram_LVAL_rdata53,
    input [63:0] sram_LVAL_rdata54,
    input [63:0] sram_LVAL_rdata55,
    input [63:0] sram_LVAL_rdata56,
    input [63:0] sram_LVAL_rdata57,
    input [63:0] sram_LVAL_rdata58,
    input [63:0] sram_LVAL_rdata59,
    input [63:0] sram_LVAL_rdata60,
    input [63:0] sram_LVAL_rdata61,
    input [63:0] sram_LVAL_rdata62,
    input [63:0] sram_LVAL_rdata63,

    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr0,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr1,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr2,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr3,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr4,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr5,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr6,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr7,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr8,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr9,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr10,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr11,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr12,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr13,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr14,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr15,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr16,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr17,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr18,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr19,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr20,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr21,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr22,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr23,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr24,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr25,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr26,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr27,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr28,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr29,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr30,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr31,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr32,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr33,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr34,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr35,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr36,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr37,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr38,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr39,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr40,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr41,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr42,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr43,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr44,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr45,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr46,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr47,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr48,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr49,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr50,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr51,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr52,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr53,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr54,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr55,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr56,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr57,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr58,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr59,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr60,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr61,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr62,
    output reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr63,

    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr0,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr1,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr2,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr3,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr4,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr5,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr6,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr7,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr8,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr9,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr10,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr11,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr12,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr13,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr14,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr15,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr16,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr17,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr18,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr19,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr20,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr21,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr22,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr23,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr24,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr25,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr26,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr27,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr28,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr29,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr30,
    output reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr31,

    input [31:0] sram_LCOL_rdata0,
    input [31:0] sram_LCOL_rdata1,
    input [31:0] sram_LCOL_rdata2,
    input [31:0] sram_LCOL_rdata3,
    input [31:0] sram_LCOL_rdata4,
    input [31:0] sram_LCOL_rdata5,
    input [31:0] sram_LCOL_rdata6,
    input [31:0] sram_LCOL_rdata7,
    input [31:0] sram_LCOL_rdata8,
    input [31:0] sram_LCOL_rdata9,
    input [31:0] sram_LCOL_rdata10,
    input [31:0] sram_LCOL_rdata11,
    input [31:0] sram_LCOL_rdata12,
    input [31:0] sram_LCOL_rdata13,
    input [31:0] sram_LCOL_rdata14,
    input [31:0] sram_LCOL_rdata15,
    input [31:0] sram_LCOL_rdata16,
    input [31:0] sram_LCOL_rdata17,
    input [31:0] sram_LCOL_rdata18,
    input [31:0] sram_LCOL_rdata19,
    input [31:0] sram_LCOL_rdata20,
    input [31:0] sram_LCOL_rdata21,
    input [31:0] sram_LCOL_rdata22,
    input [31:0] sram_LCOL_rdata23,
    input [31:0] sram_LCOL_rdata24,
    input [31:0] sram_LCOL_rdata25,
    input [31:0] sram_LCOL_rdata26,
    input [31:0] sram_LCOL_rdata27,
    input [31:0] sram_LCOL_rdata28,
    input [31:0] sram_LCOL_rdata29,
    input [31:0] sram_LCOL_rdata30,
    input [31:0] sram_LCOL_rdata31,

    input [31:0] sram_LR_rdata0,
    input [31:0] sram_LR_rdata1,
    input [31:0] sram_LR_rdata2,
    input [31:0] sram_LR_rdata3,
    // output reg sram_LR_wen0,
    // output reg sram_LR_wen1,
    // output reg sram_LR_wen2,
    // output reg sram_LR_wen3,
    // output reg [BW_ADDR_LRSRAM-1:0] sram_LR_waddr0,
    // output reg [BW_ADDR_LRSRAM-1:0] sram_LR_waddr1,
    // output reg [BW_ADDR_LRSRAM-1:0] sram_LR_waddr2,
    // output reg [BW_ADDR_LRSRAM-1:0] sram_LR_waddr3,
    // output reg [31:0] sram_LR_wdata0,
    // output reg [31:0] sram_LR_wdata1,
    // output reg [31:0] sram_LR_wdata2,
    // output reg [31:0] sram_LR_wdata3,
    output reg [BW_ADDR_LRSRAM-1:0] sram_LR_raddr0,
    output reg [BW_ADDR_LRSRAM-1:0] sram_LR_raddr1,
    output reg [BW_ADDR_LRSRAM-1:0] sram_LR_raddr2,
    output reg [BW_ADDR_LRSRAM-1:0] sram_LR_raddr3,

    output finish
);

    parameter S_IDLE = 0;
    parameter ST_LVAL_ADDR = 1;   // send LVAL address
    parameter ST_TEMP1 = 2;
    parameter ST_LVAL_REC = 3;    // recieve LVAL data
    parameter ST_Y_ADDR_1 = 4;  // send Y address 1
    parameter ST_Y_ADDR_2 = 5;
    parameter ST_Y_ADDR_3 = 6;
    parameter ST_Y_ADDR_4 = 7;
    parameter ST_TEMP2 = 8;
    parameter ST_MUL_1 = 9;
    parameter ST_ADD_1 = 10;
    parameter ST_ADD_2 = 11;
    parameter ST_ADD_3 = 12;
    parameter ST_DIV = 13;
    parameter ST_Y_WB = 14;     // Y value write back
    parameter ST_FINISH = 15;

    // reg sram_b_wen [0:NUM_BSRAM-1];
    reg [BW_ADDR_BSRAM-1:0] sram_b_raddr [0:NUM_BSRAM-1];
    reg [BW_ADDR_BSRAM-1:0] sram_b_waddr [0:NUM_BSRAM-1];
    reg [63:0] sram_b_rdata [0:NUM_BSRAM-1];
    reg [63:0] sram_b_wdata [0:NUM_BSRAM-1]; 

    // reg sram_b_wen_nx [0:NUM_BSRAM-1];
    reg [BW_ADDR_BSRAM-1:0] sram_b_raddr_nx [0:NUM_BSRAM-1];
    reg [BW_ADDR_BSRAM-1:0] sram_b_waddr_nx [0:NUM_BSRAM-1];
    reg [63:0] sram_b_rdata_nx [0:NUM_BSRAM-1];
    reg [63:0] sram_b_wdata_nx [0:NUM_BSRAM-1]; 

    reg sram_y_wen [0:NUM_YSRAM-1];
    reg [BW_ADDR_YSRAM-1:0] sram_y_raddr [0:NUM_YSRAM-1];
    reg [BW_ADDR_YSRAM-1:0] sram_y_waddr [0:NUM_YSRAM-1];
    reg [63:0] sram_y_rdata [0:NUM_YSRAM-1];
    reg [63:0] sram_y_wdata [0:NUM_YSRAM-1]; 

    reg sram_y_wen_nx [0:NUM_YSRAM-1];
    reg [BW_ADDR_YSRAM-1:0] sram_y_raddr_nx [0:NUM_YSRAM-1];
    reg [BW_ADDR_YSRAM-1:0] sram_y_waddr_nx [0:NUM_YSRAM-1];
    reg [63:0] sram_y_rdata_nx [0:NUM_YSRAM-1];
    reg [63:0] sram_y_wdata_nx [0:NUM_YSRAM-1]; 

    // reg sram_LVAL_wen [0:NUM_LVALSRAM-1];
    reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr [0:NUM_LVALSRAM-1];
    reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_waddr [0:NUM_LVALSRAM-1];
    reg [63:0] sram_LVAL_rdata [0:NUM_LVALSRAM-1];
    reg [63:0] sram_LVAL_wdata [0:NUM_LVALSRAM-1];

    // reg sram_LVAL_wen_nx [0:NUM_LVALSRAM-1];
    reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_raddr_nx [0:NUM_LVALSRAM-1];
    reg [BW_ADDR_LVALSRAM-1:0] sram_LVAL_waddr_nx [0:NUM_LVALSRAM-1];
    reg [63:0] sram_LVAL_rdata_nx [0:NUM_LVALSRAM-1];
    reg [63:0] sram_LVAL_wdata_nx [0:NUM_LVALSRAM-1];

    // reg sram_LCOL_wen [0:NUM_LCOLSRAM-1];
    reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr [0:NUM_LCOLSRAM-1];
    reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_waddr [0:NUM_LCOLSRAM-1];
    reg [63:0] sram_LCOL_rdata [0:NUM_LCOLSRAM-1];
    reg [63:0] sram_LCOL_wdata [0:NUM_LCOLSRAM-1];

    // reg sram_LCOL_wen_nx [0:NUM_LCOLSRAM-1];
    reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_raddr_nx [0:NUM_LCOLSRAM-1];
    reg [BW_ADDR_LCOLSRAM-1:0] sram_LCOL_waddr_nx [0:NUM_LCOLSRAM-1];
    reg [63:0] sram_LCOL_rdata_nx [0:NUM_LCOLSRAM-1];
    reg [63:0] sram_LCOL_wdata_nx [0:NUM_LCOLSRAM-1];

    // reg sram_LR_wen [0:NUM_LRSRAM-1];
    reg [BW_ADDR_LRSRAM-1:0] sram_LR_raddr [0:NUM_LRSRAM-1];
    reg [BW_ADDR_LRSRAM-1:0] sram_LR_waddr [0:NUM_LRSRAM-1];
    reg [31:0] sram_LR_rdata [0:NUM_LRSRAM-1];
    reg [31:0] sram_LR_wdata [0:NUM_LRSRAM-1];

    // reg sram_LR_wen_nx [0:NUM_LRSRAM-1];
    reg [BW_ADDR_LRSRAM-1:0] sram_LR_raddr_nx [0:NUM_LRSRAM-1];
    reg [BW_ADDR_LRSRAM-1:0] sram_LR_waddr_nx [0:NUM_LRSRAM-1];
    reg [31:0] sram_LR_rdata_nx [0:NUM_LRSRAM-1];
    reg [31:0] sram_LR_wdata_nx [0:NUM_LRSRAM-1];



    // internal register or signals
    reg finish_reg;
    reg finish_nx;

    reg [19:0] size_reg;
    reg [19:0] size_reg_nx;

    reg add_mul_stage_cnt;
    reg add_mul_stage_cnt_nx;
    reg add_mul_stage_cnt_d1;

    integer i, j, k;

    reg [BW_DATA-1:0] add_s1_1_in1;
    reg [BW_DATA-1:0] add_s1_1_in2;
    reg [BW_DATA-1:0] add_s1_2_in1;
    reg [BW_DATA-1:0] add_s1_2_in2;
    wire [BW_DATA-1:0] add_result_s1_1;
    wire [BW_DATA-1:0] add_result_s1_2;
    wire [BW_DATA-1:0] add_result_s2_1;
    wire [BW_DATA-1:0] add_result_s3_1;

    reg [BW_DATA-1:0] mul_s1_1_in1;
    reg [BW_DATA-1:0] mul_s1_1_in2;
    reg [BW_DATA-1:0] mul_s1_2_in1;
    reg [BW_DATA-1:0] mul_s1_2_in2;
    reg [BW_DATA-1:0] mul_s1_3_in1;
    reg [BW_DATA-1:0] mul_s1_3_in2;
    reg [BW_DATA-1:0] mul_s1_4_in1;
    reg [BW_DATA-1:0] mul_s1_4_in2;
    wire [BW_DATA-1:0] mul_result_s1_1;
    wire [BW_DATA-1:0] mul_result_s1_2;
    wire [BW_DATA-1:0] mul_result_s1_3;
    wire [BW_DATA-1:0] mul_result_s1_4;

    reg [BW_DATA-1:0] div_in;
    wire [BW_DATA-1:0] div_result;

    reg [4:0] state;
    reg [4:0] state_nx;
    reg [4:0] state_d1;
    reg [4:0] state_d2;

    reg [20-1:0] cycle_cnt;
    reg [20-1:0] cycle_cnt_nx;
    reg [20-1:0] cycle_cnt_d1;

    reg [64-1:0] b_data, b_data_nx;

    reg [7:0] request_mem [0:3];
    reg [7:0] request_mem_nx [0:3];
    reg [3:0] mem_select_LCOL [0:7];
    reg [3:0] mem_select_LCOL_nx [0:7];
    reg [3:0] mem_select_LCOL_d1 [0:7];

    reg [31:0] LCOL [0:3];
    reg [63:0] LVAL [0:3];
    reg [63:0] y [0:3];
    reg [63:0] y_nx [0:3];

    reg [BW_ADDR_LVALSRAM+4-1:0] LVAL_raddr [0:3];
    reg [BW_ADDR_LVALSRAM+4-1:0] LVAL_raddr_nx [0:3];
    reg [BW_ADDR_LCOLSRAM+3-1:0] LCOL_raddr [0:3];
    reg [BW_ADDR_LCOLSRAM+3-1:0] LCOL_raddr_nx [0:3];
    reg [BW_ADDR_YSRAM+3-1:0] y_raddr [0:NUM_YSRAM-1];
    reg [BW_ADDR_YSRAM+3-1:0] y_raddr_nx [0:NUM_YSRAM-1];

    reg [19:0] row_ptr_addr;
    reg [19:0] row_ptr_addr_nx;

    reg [31:0] row_ptr;
    reg [31:0] row_ptr_nx;
    reg [31:0] row_ptr_d1;
    reg [31:0] row_ptr_d2;

    reg [31:0] element_acc;
    reg [31:0] element_acc_nx;
    reg [31:0] element_acc_d1;


    reg same_bank_01, same_bank_02, same_bank_03, same_bank_12, same_bank_13, same_bank_23;
    reg [1:0] same_bank_number;
    reg [19:0] diff_nx;
    reg [19:0] diff;

    reg [63:0] y_data [0:3];
    reg [63:0] y_data_nx [0:3];

    reg flag_keep_b;
    reg flag_keep_b_nx;

    reg [19:0] y_waddr_tp;  // temp sram y write address

    assign finish = finish_reg;
    
    double_precision_fpu_multiplier_2stage u_mul_s1_1(.clk(clk), .reset(rst_n), .enable(1'b1), .operand1(mul_s1_1_in1), .operand2(mul_s1_1_in2), .product(mul_result_s1_1), .ovf_udf(), .product_valid());
    double_precision_fpu_multiplier_2stage u_mul_s1_2(.clk(clk), .reset(rst_n), .enable(1'b1), .operand1(mul_s1_2_in1), .operand2(mul_s1_2_in2), .product(mul_result_s1_2), .ovf_udf(), .product_valid());
    double_precision_fpu_multiplier_2stage u_mul_s1_3(.clk(clk), .reset(rst_n), .enable(1'b1), .operand1(mul_s1_3_in1), .operand2(mul_s1_3_in2), .product(mul_result_s1_3), .ovf_udf(), .product_valid());
    double_precision_fpu_multiplier_2stage u_mul_s1_4(.clk(clk), .reset(rst_n), .enable(1'b1), .operand1(mul_s1_4_in1), .operand2(mul_s1_4_in2), .product(mul_result_s1_4), .ovf_udf(), .product_valid());
    
    double_precision_fpu_adder_2stage u_adder_s1_1(.clk(clk), .reset(rst_n), .enable(1'b1), 
        .operand1(mul_result_s1_1), .operand2(mul_result_s1_2), .product(add_result_s1_1), .ovf_udf(), .product_valid());
    double_precision_fpu_adder_2stage u_adder_s1_2(.clk(clk), .reset(rst_n), .enable(1'b1), 
        .operand1(mul_result_s1_3), .operand2(mul_result_s1_4), .product(add_result_s1_2), .ovf_udf(), .product_valid());
    double_precision_fpu_adder_2stage u_adder_s2_1(.clk(clk), .reset(rst_n), .enable(1'b1), 
        .operand1(add_result_s1_1), .operand2(add_result_s1_2), .product(add_result_s2_1), .ovf_udf(), .product_valid());
    double_precision_fpu_adder_2stage u_adder_s3_1(.clk(clk), .reset(rst_n), .enable(1'b1), 
        .operand1(b_data), .operand2({~add_result_s2_1[63], add_result_s2_1[62:0]}), .product(add_result_s3_1), .ovf_udf(), .product_valid());

    double_precision_fpu_multiplier_2stage u_div_s1_1(.clk(clk), .reset(rst_n), .enable(1'b1), .operand1(div_in), .operand2(add_result_s3_1), .product(div_result), .ovf_udf(), .product_valid());

    always @(*) begin
        for (i = 0; i < 4; i = i + 1) begin
            case (LCOL_raddr[i][BW_ADDR_LCOLSRAM+:3])
                0: LCOL[i] = sram_LCOL_rdata[i+4*0];
                1: LCOL[i] = sram_LCOL_rdata[i+4*1];
                2: LCOL[i] = sram_LCOL_rdata[i+4*2];
                3: LCOL[i] = sram_LCOL_rdata[i+4*3];
                4: LCOL[i] = sram_LCOL_rdata[i+4*4];
                5: LCOL[i] = sram_LCOL_rdata[i+4*5];
                6: LCOL[i] = sram_LCOL_rdata[i+4*6];
                7: LCOL[i] = sram_LCOL_rdata[i+4*7];
            endcase
        end
        same_bank_01 = (LCOL[0][2:0] == LCOL[1][2:0]);
        same_bank_02 = (LCOL[0][2:0] == LCOL[2][2:0]);
        same_bank_03 = (LCOL[0][2:0] == LCOL[3][2:0]);
        same_bank_12 = (LCOL[1][2:0] == LCOL[2][2:0]);
        same_bank_13 = (LCOL[1][2:0] == LCOL[3][2:0]);
        same_bank_23 = (LCOL[2][2:0] == LCOL[3][2:0]);

        if (same_bank_01 && same_bank_02 && same_bank_03) begin
            same_bank_number = 3;
        end else if ((same_bank_01 && same_bank_12) || (same_bank_02 && same_bank_23)  || (same_bank_01 && same_bank_13) || (same_bank_12 && same_bank_23)) begin
            same_bank_number = 2;
        end else if (same_bank_01 || same_bank_02 || same_bank_03 || same_bank_12 || same_bank_13 || same_bank_23) begin
            same_bank_number = 1;
        end else begin
            same_bank_number = 0;
        end

        // which memory bank is requested by which LCOL
        for (i = 0; i < 4; i = i + 1) begin
            request_mem_nx[i] = request_mem[i];
        end
        case (state)
            ST_LVAL_REC: begin
                for (i = 0; i < 4; i=i+1) begin
                    case (LCOL[i][2:0])
                        0: request_mem_nx[i][0] = 1'b1;
                        1: request_mem_nx[i][1] = 1'b1;
                        2: request_mem_nx[i][2] = 1'b1;
                        3: request_mem_nx[i][3] = 1'b1;
                        4: request_mem_nx[i][4] = 1'b1;
                        5: request_mem_nx[i][5] = 1'b1;
                        6: request_mem_nx[i][6] = 1'b1;
                        7: request_mem_nx[i][7] = 1'b1;
                    endcase
                end
            end
            ST_Y_ADDR_1, ST_Y_ADDR_2, ST_Y_ADDR_3, ST_Y_ADDR_4: begin
                for (i = 0; i < 4; i = i + 1) begin
                    for (j = 0; j < 8; j = j + 1) begin
                        if (mem_select_LCOL_nx[j][i] == 1'b1) begin
                            request_mem_nx[i][j] = 1'b0;
                        end
                    end
                end
            end
            ST_TEMP1: begin
                for (i = 0; i < 4; i = i + 1) begin
                    request_mem_nx[i] = 8'b0;
                end
            end
        endcase
        
        // The ith memory bank select which LCOL to read
        for (i = 0; i < 8; i = i + 1) begin
            mem_select_LCOL_nx[i][0] = 1'b0;
            mem_select_LCOL_nx[i][1] = 1'b0;
            mem_select_LCOL_nx[i][2] = 1'b0;
            mem_select_LCOL_nx[i][3] = 1'b0;
            if (request_mem[0][i])      mem_select_LCOL_nx[i][0] = 1'b1;
            else if (request_mem[1][i]) mem_select_LCOL_nx[i][1] = 1'b1;
            else if (request_mem[2][i]) mem_select_LCOL_nx[i][2] = 1'b1;
            else if (request_mem[3][i]) mem_select_LCOL_nx[i][3] = 1'b1;
        end
        
        // assign the read address of each memory bank
        for (i = 0; i < 8; i = i + 1) begin
            y_raddr_nx[i] = y_raddr[i];
            case (mem_select_LCOL_nx[i])
                4'b0001: y_raddr_nx[i] = LCOL[0][19:3];
                4'b0010: y_raddr_nx[i] = LCOL[1][19:3];
                4'b0100: y_raddr_nx[i] = LCOL[2][19:3];
                4'b1000: y_raddr_nx[i] = LCOL[3][19:3];
                default: y_raddr_nx[i] = 0;
            endcase
        end

        row_ptr_addr_nx = cycle_cnt;
        case (row_ptr_addr[19:18])
            0:  row_ptr_nx = sram_LR_rdata[0];
            1:  row_ptr_nx = sram_LR_rdata[1];
            2:  row_ptr_nx = sram_LR_rdata[2];
            3:  row_ptr_nx = sram_LR_rdata[3];
        endcase

        cycle_cnt_nx = cycle_cnt;
        diff_nx = row_ptr - element_acc;
        element_acc_nx = element_acc;
        if (state == ST_ADD_3 && add_mul_stage_cnt) begin
            element_acc_nx = element_acc + 4;
            if (diff <= 4) begin
                element_acc_nx = row_ptr;
            end
        end
        if (state == ST_DIV && add_mul_stage_cnt) begin
            if (diff <= 4) begin
                cycle_cnt_nx = cycle_cnt + 1;
            end
        end

        add_mul_stage_cnt_nx = add_mul_stage_cnt;
        case (state)
            ST_MUL_1, ST_ADD_1, ST_ADD_2, ST_ADD_3, ST_DIV:  add_mul_stage_cnt_nx = add_mul_stage_cnt + 1;
        endcase
    end

    always @(*) begin
        for (i = 0; i < 4; i = i + 1) begin
            case (LVAL_raddr[i][BW_ADDR_LVALSRAM+:4])
                0:  LVAL[i] = sram_LVAL_rdata[i+4*0];
                1:  LVAL[i] = sram_LVAL_rdata[i+4*1];
                2:  LVAL[i] = sram_LVAL_rdata[i+4*2];
                3:  LVAL[i] = sram_LVAL_rdata[i+4*3];
                4:  LVAL[i] = sram_LVAL_rdata[i+4*4];
                5:  LVAL[i] = sram_LVAL_rdata[i+4*5];
                6:  LVAL[i] = sram_LVAL_rdata[i+4*6];
                7:  LVAL[i] = sram_LVAL_rdata[i+4*7];
                8:  LVAL[i] = sram_LVAL_rdata[i+4*8];
                9:  LVAL[i] = sram_LVAL_rdata[i+4*9];
                10: LVAL[i] = sram_LVAL_rdata[i+4*10];
                11: LVAL[i] = sram_LVAL_rdata[i+4*11];
                12: LVAL[i] = sram_LVAL_rdata[i+4*12];
                13: LVAL[i] = sram_LVAL_rdata[i+4*13];
                14: LVAL[i] = sram_LVAL_rdata[i+4*14];
                15: LVAL[i] = sram_LVAL_rdata[i+4*15];
            endcase
        end
    end


    // decide multiplier input
    always @(*) begin
        for (i = 0; i < 4; i = i + 1) begin
            y_nx[i] = y[i];
        end
        case (state_d2)
            ST_Y_ADDR_1, ST_Y_ADDR_2, ST_Y_ADDR_3, ST_Y_ADDR_4: begin
                for (i = 0; i < 4; i = i + 1) begin
                    if (mem_select_LCOL_d1[0][i] == 1'b1)       y_nx[i] = sram_y_rdata[0];
                    else if (mem_select_LCOL_d1[1][i] == 1'b1)  y_nx[i] = sram_y_rdata[1];
                    else if (mem_select_LCOL_d1[2][i] == 1'b1)  y_nx[i] = sram_y_rdata[2];
                    else if (mem_select_LCOL_d1[3][i] == 1'b1)  y_nx[i] = sram_y_rdata[3];
                    else if (mem_select_LCOL_d1[4][i] == 1'b1)  y_nx[i] = sram_y_rdata[4];
                    else if (mem_select_LCOL_d1[5][i] == 1'b1)  y_nx[i] = sram_y_rdata[5];
                    else if (mem_select_LCOL_d1[6][i] == 1'b1)  y_nx[i] = sram_y_rdata[6];
                    else if (mem_select_LCOL_d1[7][i] == 1'b1)  y_nx[i] = sram_y_rdata[7];
                end
                // explanation of the above one term, which is also the expansion
                // if (mem_select_LCOL_d1[0][0] == 1'b1) begin
                //     y_nx[0] = sram_y_rdata[0];
                // end else if (mem_select_LCOL_d1[1][0] == 1'b1) begin
                //     y_nx[0] = sram_y_rdata[1];
                // end else if (mem_select_LCOL_d1[2][0] == 1'b1) begin
                //     y_nx[0] = sram_y_rdata[2];
                // end else if (mem_select_LCOL_d1[3][0] == 1'b1) begin
                //     y_nx[0] = sram_y_rdata[3];
                // end else if (mem_select_LCOL_d1[4][0] == 1'b1) begin
                //     y_nx[0] = sram_y_rdata[4];
                // end else if (mem_select_LCOL_d1[5][0] == 1'b1) begin
                //     y_nx[0] = sram_y_rdata[5];
                // end else if (mem_select_LCOL_d1[6][0] == 1'b1) begin
                //     y_nx[0] = sram_y_rdata[6];
                // end else if (mem_select_LCOL_d1[7][0] == 1'b1) begin
                //     y_nx[0] = sram_y_rdata[7];
                // end
            end
        endcase
        mul_s1_1_in1 = 0;
        mul_s1_1_in2 = 0;
        mul_s1_2_in1 = 0;
        mul_s1_2_in2 = 0;
        mul_s1_3_in1 = 0;
        mul_s1_3_in2 = 0;
        mul_s1_4_in1 = 0;
        mul_s1_4_in2 = 0;
        if (state == ST_MUL_1) begin
            mul_s1_1_in1 = LVAL[0];
            mul_s1_1_in2 = y_nx[0];
            mul_s1_2_in1 = LVAL[1];
            mul_s1_2_in2 = y_nx[1];
            mul_s1_3_in1 = LVAL[2];
            mul_s1_3_in2 = y_nx[2];
            mul_s1_4_in1 = LVAL[3];
            mul_s1_4_in2 = y_nx[3];
            if (cycle_cnt == 0) begin
                mul_s1_1_in1 = 0;
                mul_s1_1_in2 = 0;
                mul_s1_2_in1 = 0;
                mul_s1_2_in2 = 0;
                mul_s1_3_in1 = 0;
                mul_s1_3_in2 = 0;
                mul_s1_4_in1 = 0;
                mul_s1_4_in2 = 0;
            end else if (diff <= 4) begin
                case (diff[1:0])
                    1: begin
                        mul_s1_1_in1 = 0;
                        mul_s1_1_in2 = 0;
                        mul_s1_2_in1 = 0;
                        mul_s1_2_in2 = 0;
                        mul_s1_3_in1 = 0;
                        mul_s1_3_in2 = 0;
                        mul_s1_4_in1 = 0;
                        mul_s1_4_in2 = 0;
                    end
                    2: begin
                        case (element_acc[1:0])
                            0: begin
                                mul_s1_1_in1 = LVAL[0];
                                mul_s1_1_in2 = y_nx[0];
                                mul_s1_2_in1 = 0;
                                mul_s1_2_in2 = 0;
                                mul_s1_3_in1 = 0;
                                mul_s1_3_in2 = 0;
                                mul_s1_4_in1 = 0;
                                mul_s1_4_in2 = 0;
                            end
                            1: begin
                                mul_s1_1_in1 = 0;
                                mul_s1_1_in2 = 0;
                                mul_s1_2_in1 = LVAL[1];
                                mul_s1_2_in2 = y_nx[1];
                                mul_s1_3_in1 = 0;
                                mul_s1_3_in2 = 0;
                                mul_s1_4_in1 = 0;
                                mul_s1_4_in2 = 0;
                            end
                            2: begin
                                mul_s1_1_in1 = 0;
                                mul_s1_1_in2 = 0;
                                mul_s1_2_in1 = 0;
                                mul_s1_2_in2 = 0;
                                mul_s1_3_in1 = LVAL[2];
                                mul_s1_3_in2 = y_nx[2];
                                mul_s1_4_in1 = 0;
                                mul_s1_4_in2 = 0;
                            end
                            3: begin
                                mul_s1_1_in1 = 0;
                                mul_s1_1_in2 = 0;
                                mul_s1_2_in1 = 0;
                                mul_s1_2_in2 = 0;
                                mul_s1_3_in1 = 0;
                                mul_s1_3_in2 = 0;
                                mul_s1_4_in1 = LVAL[3];
                                mul_s1_4_in2 = y_nx[3];
                            end
                        endcase
                    end
                    3: begin
                        case (element_acc[1:0])
                            0: begin
                                mul_s1_1_in1 = LVAL[0];
                                mul_s1_1_in2 = y_nx[0];
                                mul_s1_2_in1 = LVAL[1];
                                mul_s1_2_in2 = y_nx[1];
                                mul_s1_3_in1 = 0;
                                mul_s1_3_in2 = 0;
                                mul_s1_4_in1 = 0;
                                mul_s1_4_in2 = 0;
                            end
                            1: begin
                                mul_s1_1_in1 = 0;
                                mul_s1_1_in2 = 0;
                                mul_s1_2_in1 = LVAL[1];
                                mul_s1_2_in2 = y_nx[1];
                                mul_s1_3_in1 = LVAL[2];
                                mul_s1_3_in2 = y_nx[2];
                                mul_s1_4_in1 = 0;
                                mul_s1_4_in2 = 0;
                            end
                            2: begin
                                mul_s1_1_in1 = 0;
                                mul_s1_1_in2 = 0;
                                mul_s1_2_in1 = 0;
                                mul_s1_2_in2 = 0;
                                mul_s1_3_in1 = LVAL[2];
                                mul_s1_3_in2 = y_nx[2];
                                mul_s1_4_in1 = LVAL[3];
                                mul_s1_4_in2 = y_nx[3];
                            end
                            3: begin
                                mul_s1_1_in1 = LVAL[0];
                                mul_s1_1_in2 = y_nx[0];
                                mul_s1_2_in1 = 0;
                                mul_s1_2_in2 = 0;
                                mul_s1_3_in1 = 0;
                                mul_s1_3_in2 = 0;
                                mul_s1_4_in1 = LVAL[3];
                                mul_s1_4_in2 = y_nx[3];
                            end
                        endcase
                    end
                    0: begin
                        case (element_acc[1:0])
                            0: begin
                                mul_s1_1_in1 = LVAL[0];
                                mul_s1_1_in2 = y_nx[0];
                                mul_s1_2_in1 = LVAL[1];
                                mul_s1_2_in2 = y_nx[1];
                                mul_s1_3_in1 = LVAL[2];
                                mul_s1_3_in2 = y_nx[2];
                                mul_s1_4_in1 = 0;
                                mul_s1_4_in2 = 0;
                            end
                            1: begin
                                mul_s1_1_in1 = 0;
                                mul_s1_1_in2 = 0;
                                mul_s1_2_in1 = LVAL[1];
                                mul_s1_2_in2 = y_nx[1];
                                mul_s1_3_in1 = LVAL[2];
                                mul_s1_3_in2 = y_nx[2];
                                mul_s1_4_in1 = LVAL[3];
                                mul_s1_4_in2 = y_nx[3];
                            end
                            2: begin
                                mul_s1_1_in1 = LVAL[0];
                                mul_s1_1_in2 = y_nx[0];
                                mul_s1_2_in1 = 0;
                                mul_s1_2_in2 = 0;
                                mul_s1_3_in1 = LVAL[2];
                                mul_s1_3_in2 = y_nx[2];
                                mul_s1_4_in1 = LVAL[3];
                                mul_s1_4_in2 = y_nx[3];
                            end
                            3: begin
                                mul_s1_1_in1 = LVAL[0];
                                mul_s1_1_in2 = y_nx[0];
                                mul_s1_2_in1 = LVAL[1];
                                mul_s1_2_in2 = y_nx[1];
                                mul_s1_3_in1 = 0;
                                mul_s1_3_in2 = 0;
                                mul_s1_4_in1 = LVAL[3];
                                mul_s1_4_in2 = y_nx[3];
                            end
                        endcase
                    end
                endcase
            end
        end
    end

    always @(*) begin
        case (diff[1:0])
            1: begin
                case (element_acc_d1[1:0])
                    0: div_in = LVAL[0];
                    1: div_in = LVAL[1];
                    2: div_in = LVAL[2];
                    3: div_in = LVAL[3];
                endcase
            end
            2: begin
                case (element_acc_d1[1:0])
                    0: div_in = LVAL[1];
                    1: div_in = LVAL[2];
                    2: div_in = LVAL[3];
                    3: div_in = LVAL[0];
                endcase
            end
            3: begin
                case (element_acc_d1[1:0])
                    0: div_in = LVAL[2];
                    1: div_in = LVAL[3];
                    2: div_in = LVAL[0];
                    3: div_in = LVAL[1];
                endcase
            end
            0: begin    // diff = 4
                case (element_acc_d1[1:0])
                    0: div_in = LVAL[3];
                    1: div_in = LVAL[0];
                    2: div_in = LVAL[1];
                    3: div_in = LVAL[2];
                endcase
            end
        endcase
    end

    always @(*) begin
        for (i = 0; i < NUM_YSRAM; i=i+1) begin
            sram_y_raddr_nx[i] = 0;
        end
        for (i = 0; i < NUM_YSRAM; i = i + 1) begin
            sram_y_raddr_nx[i] = y_raddr_nx[i];
        end
    end

    always @(*) begin
        for (i=0; i < 4; i = i + 1) begin
            LCOL_raddr_nx[i] = LCOL_raddr[i];
        end
        case (state)
            S_IDLE: begin
                for (i=0; i < 4; i = i + 1) begin
                    LCOL_raddr_nx[i] = 0;
                end
            end 
            ST_LVAL_ADDR: begin
                case (element_acc[1:0])
                    0: begin
                        LCOL_raddr_nx[0] = element_acc[31:2];
                        LCOL_raddr_nx[1] = element_acc[31:2];
                        LCOL_raddr_nx[2] = element_acc[31:2];
                        LCOL_raddr_nx[3] = element_acc[31:2];
                    end
                    1: begin
                        LCOL_raddr_nx[0] = element_acc[31:2] + 1;
                        LCOL_raddr_nx[1] = element_acc[31:2];
                        LCOL_raddr_nx[2] = element_acc[31:2];
                        LCOL_raddr_nx[3] = element_acc[31:2];
                    end
                    2: begin
                        LCOL_raddr_nx[0] = element_acc[31:2] + 1;
                        LCOL_raddr_nx[1] = element_acc[31:2] + 1;
                        LCOL_raddr_nx[2] = element_acc[31:2];
                        LCOL_raddr_nx[3] = element_acc[31:2];
                    end
                    3: begin
                        LCOL_raddr_nx[0] = element_acc[31:2] + 1;
                        LCOL_raddr_nx[1] = element_acc[31:2] + 1;
                        LCOL_raddr_nx[2] = element_acc[31:2] + 1;
                        LCOL_raddr_nx[3] = element_acc[31:2];
                    end
                endcase
            end
        endcase
        for (i = 0; i < NUM_LCOLSRAM; i=i+1) begin
            sram_LCOL_raddr_nx[i] = sram_LCOL_raddr[i];
        end
        case (LCOL_raddr_nx[0][BW_ADDR_LCOLSRAM+:3])
            0: sram_LCOL_raddr_nx[0+0*4] = LCOL_raddr_nx[0];
            1: sram_LCOL_raddr_nx[0+1*4] = LCOL_raddr_nx[0];
            2: sram_LCOL_raddr_nx[0+2*4] = LCOL_raddr_nx[0];
            3: sram_LCOL_raddr_nx[0+3*4] = LCOL_raddr_nx[0];
            4: sram_LCOL_raddr_nx[0+4*4] = LCOL_raddr_nx[0];
            5: sram_LCOL_raddr_nx[0+5*4] = LCOL_raddr_nx[0];
            6: sram_LCOL_raddr_nx[0+6*4] = LCOL_raddr_nx[0];
            7: sram_LCOL_raddr_nx[0+7*4] = LCOL_raddr_nx[0];
        endcase
        case (LCOL_raddr_nx[1][BW_ADDR_LCOLSRAM+:3])
            0: sram_LCOL_raddr_nx[1+0*4] = LCOL_raddr_nx[1];
            1: sram_LCOL_raddr_nx[1+1*4] = LCOL_raddr_nx[1];
            2: sram_LCOL_raddr_nx[1+2*4] = LCOL_raddr_nx[1];
            3: sram_LCOL_raddr_nx[1+3*4] = LCOL_raddr_nx[1];
            4: sram_LCOL_raddr_nx[1+4*4] = LCOL_raddr_nx[1];
            5: sram_LCOL_raddr_nx[1+5*4] = LCOL_raddr_nx[1];
            6: sram_LCOL_raddr_nx[1+6*4] = LCOL_raddr_nx[1];
            7: sram_LCOL_raddr_nx[1+7*4] = LCOL_raddr_nx[1];
        endcase
        case (LCOL_raddr_nx[2][BW_ADDR_LCOLSRAM+:3])
            0: sram_LCOL_raddr_nx[2+0*4] = LCOL_raddr_nx[2];
            1: sram_LCOL_raddr_nx[2+1*4] = LCOL_raddr_nx[2];
            2: sram_LCOL_raddr_nx[2+2*4] = LCOL_raddr_nx[2];
            3: sram_LCOL_raddr_nx[2+3*4] = LCOL_raddr_nx[2];
            4: sram_LCOL_raddr_nx[2+4*4] = LCOL_raddr_nx[2];
            5: sram_LCOL_raddr_nx[2+5*4] = LCOL_raddr_nx[2];
            6: sram_LCOL_raddr_nx[2+6*4] = LCOL_raddr_nx[2];
            7: sram_LCOL_raddr_nx[2+7*4] = LCOL_raddr_nx[2];
        endcase
        case (LCOL_raddr_nx[3][BW_ADDR_LCOLSRAM+:3])
            0:  sram_LCOL_raddr_nx[3+0*4] = LCOL_raddr_nx[3];
            1:  sram_LCOL_raddr_nx[3+1*4] = LCOL_raddr_nx[3];
            2:  sram_LCOL_raddr_nx[3+2*4] = LCOL_raddr_nx[3];
            3:  sram_LCOL_raddr_nx[3+3*4] = LCOL_raddr_nx[3];
            4:  sram_LCOL_raddr_nx[3+4*4] = LCOL_raddr_nx[3];
            5:  sram_LCOL_raddr_nx[3+5*4] = LCOL_raddr_nx[3];
            6:  sram_LCOL_raddr_nx[3+6*4] = LCOL_raddr_nx[3];
            7:  sram_LCOL_raddr_nx[3+7*4] = LCOL_raddr_nx[3];
        endcase
    end

    always @(*) begin
        sram_LR_raddr_nx[0] = sram_LR_raddr[0];
        sram_LR_raddr_nx[1] = sram_LR_raddr[1];
        sram_LR_raddr_nx[2] = sram_LR_raddr[2];
        sram_LR_raddr_nx[3] = sram_LR_raddr[3];
        case (state)
            ST_LVAL_ADDR: begin
                sram_LR_raddr_nx[0] = cycle_cnt[BW_ADDR_LRSRAM-1:0];
                sram_LR_raddr_nx[1] = cycle_cnt[BW_ADDR_LRSRAM-1:0];
                sram_LR_raddr_nx[2] = cycle_cnt[BW_ADDR_LRSRAM-1:0];
                sram_LR_raddr_nx[3] = cycle_cnt[BW_ADDR_LRSRAM-1:0];
            end
            S_IDLE: begin
                sram_LR_raddr_nx[0] = 0;
                sram_LR_raddr_nx[1] = 0;
                sram_LR_raddr_nx[2] = 0;
                sram_LR_raddr_nx[3] = 0;
            end
        endcase

        flag_keep_b_nx = flag_keep_b;
        if (state_d1 == ST_ADD_3 && add_mul_stage_cnt_d1) begin
            if (diff > 4) begin
                flag_keep_b_nx = 1;
            end
        end else if (state == ST_LVAL_REC) begin
            if (diff <= 4) begin
                flag_keep_b_nx = 0;
            end
        end

        b_data_nx = b_data;
        if (state_d1 == ST_ADD_3 && add_mul_stage_cnt_d1) begin
            if (diff > 4) begin
                b_data_nx = add_result_s3_1;
            end
        end else if (state == ST_LVAL_REC) begin
            if (~flag_keep_b) begin
                case (cycle_cnt[BW_ADDR_BSRAM+:3])
                    0: b_data_nx = sram_b_rdata[0];
                    1: b_data_nx = sram_b_rdata[1];
                    2: b_data_nx = sram_b_rdata[2];
                    3: b_data_nx = sram_b_rdata[3];
                    4: b_data_nx = sram_b_rdata[4];
                    5: b_data_nx = sram_b_rdata[5];
                    6: b_data_nx = sram_b_rdata[6];
                    7: b_data_nx = sram_b_rdata[7];
                endcase
            end
        end
    end

    always @(*) begin
        LVAL_raddr_nx[0] = LVAL_raddr[0];
        LVAL_raddr_nx[1] = LVAL_raddr[1];
        LVAL_raddr_nx[2] = LVAL_raddr[2];
        LVAL_raddr_nx[3] = LVAL_raddr[3];
        case (state)
            ST_LVAL_ADDR: begin
                case (element_acc[1:0])
                    0: begin
                        LVAL_raddr_nx[0] = element_acc[31:2];
                        LVAL_raddr_nx[1] = element_acc[31:2];
                        LVAL_raddr_nx[2] = element_acc[31:2];
                        LVAL_raddr_nx[3] = element_acc[31:2];
                    end
                    1: begin
                        LVAL_raddr_nx[0] = element_acc[31:2] + 1;
                        LVAL_raddr_nx[1] = element_acc[31:2];
                        LVAL_raddr_nx[2] = element_acc[31:2];
                        LVAL_raddr_nx[3] = element_acc[31:2];
                    end
                    2: begin
                        LVAL_raddr_nx[0] = element_acc[31:2] + 1;
                        LVAL_raddr_nx[1] = element_acc[31:2] + 1;
                        LVAL_raddr_nx[2] = element_acc[31:2];
                        LVAL_raddr_nx[3] = element_acc[31:2];
                    end
                    3: begin
                        LVAL_raddr_nx[0] = element_acc[31:2] + 1;
                        LVAL_raddr_nx[1] = element_acc[31:2] + 1;
                        LVAL_raddr_nx[2] = element_acc[31:2] + 1;
                        LVAL_raddr_nx[3] = element_acc[31:2];
                    end
                endcase
            end
            S_IDLE: begin
                LVAL_raddr_nx[0] = 0;
                LVAL_raddr_nx[1] = 0;
                LVAL_raddr_nx[2] = 0;
                LVAL_raddr_nx[3] = 0;
            end
        endcase

        for (i = 0; i < NUM_LVALSRAM; i=i+1) begin
            sram_LVAL_raddr_nx[i] = sram_LVAL_raddr[i];
        end
        case (LVAL_raddr_nx[0][BW_ADDR_LVALSRAM+:4])
            0: sram_LVAL_raddr_nx[0+0*4] = LVAL_raddr_nx[0];
            1: sram_LVAL_raddr_nx[0+1*4] = LVAL_raddr_nx[0];
            2: sram_LVAL_raddr_nx[0+2*4] = LVAL_raddr_nx[0];
            3: sram_LVAL_raddr_nx[0+3*4] = LVAL_raddr_nx[0];
            4: sram_LVAL_raddr_nx[0+4*4] = LVAL_raddr_nx[0];
            5: sram_LVAL_raddr_nx[0+5*4] = LVAL_raddr_nx[0];
            6: sram_LVAL_raddr_nx[0+6*4] = LVAL_raddr_nx[0];
            7: sram_LVAL_raddr_nx[0+7*4] = LVAL_raddr_nx[0];
            8: sram_LVAL_raddr_nx[0+8*4] = LVAL_raddr_nx[0];
            9: sram_LVAL_raddr_nx[0+9*4] = LVAL_raddr_nx[0];
            10: sram_LVAL_raddr_nx[0+10*4] = LVAL_raddr_nx[0];
            11: sram_LVAL_raddr_nx[0+11*4] = LVAL_raddr_nx[0];
            12: sram_LVAL_raddr_nx[0+12*4] = LVAL_raddr_nx[0];
            13: sram_LVAL_raddr_nx[0+13*4] = LVAL_raddr_nx[0];
            14: sram_LVAL_raddr_nx[0+14*4] = LVAL_raddr_nx[0];
            15: sram_LVAL_raddr_nx[0+15*4] = LVAL_raddr_nx[0];
        endcase
        case (LVAL_raddr_nx[1][BW_ADDR_LVALSRAM+:4])
            0: sram_LVAL_raddr_nx[1+0*4] = LVAL_raddr_nx[1];
            1: sram_LVAL_raddr_nx[1+1*4] = LVAL_raddr_nx[1];
            2: sram_LVAL_raddr_nx[1+2*4] = LVAL_raddr_nx[1];
            3: sram_LVAL_raddr_nx[1+3*4] = LVAL_raddr_nx[1];
            4: sram_LVAL_raddr_nx[1+4*4] = LVAL_raddr_nx[1];
            5: sram_LVAL_raddr_nx[1+5*4] = LVAL_raddr_nx[1];
            6: sram_LVAL_raddr_nx[1+6*4] = LVAL_raddr_nx[1];
            7: sram_LVAL_raddr_nx[1+7*4] = LVAL_raddr_nx[1];
            8: sram_LVAL_raddr_nx[1+8*4] = LVAL_raddr_nx[1];
            9: sram_LVAL_raddr_nx[1+9*4] = LVAL_raddr_nx[1];
            10: sram_LVAL_raddr_nx[1+10*4] = LVAL_raddr_nx[1];
            11: sram_LVAL_raddr_nx[1+11*4] = LVAL_raddr_nx[1];
            12: sram_LVAL_raddr_nx[1+12*4] = LVAL_raddr_nx[1];
            13: sram_LVAL_raddr_nx[1+13*4] = LVAL_raddr_nx[1];
            14: sram_LVAL_raddr_nx[1+14*4] = LVAL_raddr_nx[1];
            15: sram_LVAL_raddr_nx[1+15*4] = LVAL_raddr_nx[1];
        endcase
        case (LVAL_raddr_nx[2][BW_ADDR_LVALSRAM+:4])
            0: sram_LVAL_raddr_nx[2+0*4] = LVAL_raddr_nx[2];
            1: sram_LVAL_raddr_nx[2+1*4] = LVAL_raddr_nx[2];
            2: sram_LVAL_raddr_nx[2+2*4] = LVAL_raddr_nx[2];
            3: sram_LVAL_raddr_nx[2+3*4] = LVAL_raddr_nx[2];
            4: sram_LVAL_raddr_nx[2+4*4] = LVAL_raddr_nx[2];
            5: sram_LVAL_raddr_nx[2+5*4] = LVAL_raddr_nx[2];
            6: sram_LVAL_raddr_nx[2+6*4] = LVAL_raddr_nx[2];
            7: sram_LVAL_raddr_nx[2+7*4] = LVAL_raddr_nx[2];
            8: sram_LVAL_raddr_nx[2+8*4] = LVAL_raddr_nx[2];
            9: sram_LVAL_raddr_nx[2+9*4] = LVAL_raddr_nx[2];
            10: sram_LVAL_raddr_nx[2+10*4] = LVAL_raddr_nx[2];
            11: sram_LVAL_raddr_nx[2+11*4] = LVAL_raddr_nx[2];
            12: sram_LVAL_raddr_nx[2+12*4] = LVAL_raddr_nx[2];
            13: sram_LVAL_raddr_nx[2+13*4] = LVAL_raddr_nx[2];
            14: sram_LVAL_raddr_nx[2+14*4] = LVAL_raddr_nx[2];
            15: sram_LVAL_raddr_nx[2+15*4] = LVAL_raddr_nx[2];
        endcase
        case (LVAL_raddr_nx[3][BW_ADDR_LVALSRAM+:4])
            0:  sram_LVAL_raddr_nx[3+0*4] = LVAL_raddr_nx[3];
            1:  sram_LVAL_raddr_nx[3+1*4] = LVAL_raddr_nx[3];
            2:  sram_LVAL_raddr_nx[3+2*4] = LVAL_raddr_nx[3];
            3:  sram_LVAL_raddr_nx[3+3*4] = LVAL_raddr_nx[3];
            4:  sram_LVAL_raddr_nx[3+4*4] = LVAL_raddr_nx[3];
            5:  sram_LVAL_raddr_nx[3+5*4] = LVAL_raddr_nx[3];
            6:  sram_LVAL_raddr_nx[3+6*4] = LVAL_raddr_nx[3];
            7:  sram_LVAL_raddr_nx[3+7*4] = LVAL_raddr_nx[3];
            8:  sram_LVAL_raddr_nx[3+8*4] = LVAL_raddr_nx[3];
            9:  sram_LVAL_raddr_nx[3+9*4] = LVAL_raddr_nx[3];
            10: sram_LVAL_raddr_nx[3+10*4] = LVAL_raddr_nx[3];
            11: sram_LVAL_raddr_nx[3+11*4] = LVAL_raddr_nx[3];
            12: sram_LVAL_raddr_nx[3+12*4] = LVAL_raddr_nx[3];
            13: sram_LVAL_raddr_nx[3+13*4] = LVAL_raddr_nx[3];
            14: sram_LVAL_raddr_nx[3+14*4] = LVAL_raddr_nx[3];
            15: sram_LVAL_raddr_nx[3+15*4] = LVAL_raddr_nx[3];
        endcase
    end

    always @(*) begin
        for (i = 0; i < NUM_BSRAM; i = i + 1) begin
            sram_b_raddr_nx[i] = sram_b_raddr[i];
        end
        for (i = 0; i < NUM_YSRAM; i = i + 1) begin
            sram_y_wen_nx[i] = 1;
            // sram_y_waddr_nx[i] = sram_y_waddr[i];
            sram_y_waddr_nx[i] = 0;
            sram_y_wdata_nx[i] = sram_y_wdata[i];
        end
        case (state)
            S_IDLE: begin
                for (i = 0; i < NUM_BSRAM; i = i + 1) begin
                    sram_b_raddr_nx[i] = 0;
                end
                for (i = 0; i < NUM_YSRAM; i = i + 1) begin
                    sram_y_waddr_nx[i] = 0;
                    sram_y_wdata_nx[i] = 0;
                end
            end 
            ST_LVAL_ADDR: begin
                for (i = 0; i < NUM_BSRAM; i = i + 1) begin
                    sram_b_raddr_nx[i] = cycle_cnt;
                end
            end
            ST_Y_WB: begin
                y_waddr_tp = cycle_cnt_d1;
                case (y_waddr_tp[2:0])
                    0:  sram_y_waddr_nx[0] = y_waddr_tp[19:3];
                    1:  sram_y_waddr_nx[1] = y_waddr_tp[19:3];
                    2:  sram_y_waddr_nx[2] = y_waddr_tp[19:3];
                    3:  sram_y_waddr_nx[3] = y_waddr_tp[19:3];
                    4:  sram_y_waddr_nx[4] = y_waddr_tp[19:3];
                    5:  sram_y_waddr_nx[5] = y_waddr_tp[19:3];
                    6:  sram_y_waddr_nx[6] = y_waddr_tp[19:3];
                    7:  sram_y_waddr_nx[7] = y_waddr_tp[19:3];
                endcase
                case (y_waddr_tp[2:0])
                    0:  sram_y_wdata_nx[0] = div_result;
                    1:  sram_y_wdata_nx[1] = div_result;
                    2:  sram_y_wdata_nx[2] = div_result;
                    3:  sram_y_wdata_nx[3] = div_result;
                    4:  sram_y_wdata_nx[4] = div_result;
                    5:  sram_y_wdata_nx[5] = div_result;
                    6:  sram_y_wdata_nx[6] = div_result;
                    7:  sram_y_wdata_nx[7] = div_result;
                endcase
                // activate sram y write enable
                case (y_waddr_tp[2:0])
                    0:  sram_y_wen_nx[0] = 0;
                    1:  sram_y_wen_nx[1] = 0;
                    2:  sram_y_wen_nx[2] = 0;
                    3:  sram_y_wen_nx[3] = 0;
                    4:  sram_y_wen_nx[4] = 0;
                    5:  sram_y_wen_nx[5] = 0;
                    6:  sram_y_wen_nx[6] = 0;
                    7:  sram_y_wen_nx[7] = 0;
                endcase
            end
        endcase
    end

    always @(*) begin
        size_reg_nx = size_reg;
        if (en) begin
            size_reg_nx = size;
        end

        state_nx = state;
        finish_nx = finish_reg;
        case (state)
            S_IDLE: state_nx = (en) ? ST_LVAL_ADDR : S_IDLE;
            ST_LVAL_ADDR: state_nx = ST_TEMP1;
            ST_TEMP1: state_nx = ST_LVAL_REC;
            ST_LVAL_REC: state_nx = ST_Y_ADDR_1;
            ST_Y_ADDR_1: begin
                case (same_bank_number)
                    0: state_nx = ST_TEMP2;
                    1: state_nx = ST_Y_ADDR_4;
                    2: state_nx = ST_Y_ADDR_3;
                    3: state_nx = ST_Y_ADDR_2;
                endcase
            end
            ST_Y_ADDR_2: state_nx = ST_Y_ADDR_3;
            ST_Y_ADDR_3: state_nx = ST_Y_ADDR_4;
            ST_Y_ADDR_4: state_nx = ST_TEMP2;
            ST_TEMP2: state_nx = ST_MUL_1;
            ST_MUL_1: state_nx = (add_mul_stage_cnt) ? ST_ADD_1 : state;
            ST_ADD_1: state_nx = (add_mul_stage_cnt) ? ST_ADD_2 : state;
            ST_ADD_2: state_nx = (add_mul_stage_cnt) ? ST_ADD_3 : state;
            ST_ADD_3: begin
                if (add_mul_stage_cnt) begin
                    if (diff <= 4) begin
                        state_nx = ST_DIV;
                    end else begin
                        state_nx = ST_LVAL_ADDR;
                    end
                end
            end
            ST_DIV: begin
                if (add_mul_stage_cnt) begin
                    state_nx = ST_Y_WB;
                end
            end
            ST_Y_WB: begin 
                if (cycle_cnt == size_reg) begin
                    state_nx = ST_FINISH;
                end else begin
                    state_nx = ST_LVAL_ADDR;
                end
            end
            ST_FINISH: begin
                finish_nx = 1'b1;
            end
        endcase
    end


    always @(posedge clk or negedge rst_n) begin
        if (~rst_n) begin
            finish_reg <= 1'b0;
            size_reg <= 0;

            state <= 0;
            state_d1 <= 0;
            state_d2 <= 0;
            
            cycle_cnt <= 0;
            cycle_cnt_d1 <= 0;
            b_data <= 0;

            for (i = 0; i < 4; i = i + 1) begin
                request_mem[i] <= 0;
            end
            for (i = 0; i < 8; i = i + 1) begin
                mem_select_LCOL[i] <= 0;
                mem_select_LCOL_d1[i] <= 0;
            end
            for (i = 0; i < 4; i = i + 1) begin
                LVAL_raddr[i] <= 0;
                LCOL_raddr[i] <= 0;
                y[i] <= 0;
            end
            for (i = 0; i < 8; i = i+1) begin
                y_raddr[i] <= 0;
            end
            // stage <= 0;
            row_ptr <= 0;
            row_ptr_d1 <= 0;
            row_ptr_d2 <= 0;
            element_acc <= 0;
            element_acc_d1 <= 0;
            add_mul_stage_cnt <= 0;
            add_mul_stage_cnt_d1 <= 0;
            diff <= 0;

            flag_keep_b <= 0;
            row_ptr_addr <= 0;

        end else begin
            finish_reg <= finish_nx;
            size_reg <= size_reg_nx;

            state <= state_nx;
            state_d1 <= state;
            state_d2 <= state_d1;
            cycle_cnt <= cycle_cnt_nx;
            cycle_cnt_d1 <= cycle_cnt;
            b_data <= b_data_nx;

            for (i = 0; i < 4; i = i + 1) begin
                request_mem[i] <= request_mem_nx[i];
            end
            for (i = 0; i < 8; i = i + 1) begin
                mem_select_LCOL[i] <= mem_select_LCOL_nx[i];
                mem_select_LCOL_d1[i] <= mem_select_LCOL[i];
            end
            for (i = 0; i < 4; i = i + 1) begin
                LVAL_raddr[i] <= LVAL_raddr_nx[i];
                LCOL_raddr[i] <= LCOL_raddr_nx[i];
                y[i] <= y_nx[i];
            end
            for (i = 0; i < 8; i = i+1) begin
                y_raddr[i] <= y_raddr_nx[i];
            end
            // stage <= stage_nx;
            row_ptr <= row_ptr_nx;
            row_ptr_d1 <= row_ptr;
            row_ptr_d2 <= row_ptr_d1;
            element_acc <= element_acc_nx;
            element_acc_d1 <= element_acc;
            add_mul_stage_cnt <= add_mul_stage_cnt_nx;
            add_mul_stage_cnt_d1 <= add_mul_stage_cnt;
            diff <= diff_nx;
            flag_keep_b <= flag_keep_b_nx;
            row_ptr_addr <= row_ptr_addr_nx;
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (~rst_n) begin
            for (i = 0; i < NUM_BSRAM; i = i + 1) begin
                // sram_b_wen[i] <= 0;
                sram_b_raddr[i] <= 0;
                // sram_b_waddr[i] <= 0;
                // sram_b_wdata[i] <= 0;
            end
            for (i = 0; i < NUM_YSRAM; i = i + 1) begin
                sram_y_wen[i] <= 1;
                sram_y_raddr[i] <= 0;
                sram_y_waddr[i] <= 0;
                sram_y_wdata[i] <= 0;
            end
            for (i = 0; i < NUM_LVALSRAM; i = i + 1) begin
                // sram_LVAL_wen[i] <= sram_LVAL_wen_nx[i];
                sram_LVAL_raddr[i] <= 0;
                // sram_LVAL_waddr[i] <= 0;
                // sram_LVAL_wdata[i] <= 0;
            end
            for (i = 0; i < NUM_LCOLSRAM; i = i + 1) begin
                sram_LCOL_raddr[i] <= 0;
            end
            for (i = 0; i < NUM_LRSRAM; i = i + 1) begin
                // sram_LR_wen[i] <= sram_LR_wen_nx[i];
                sram_LR_raddr[i] <= 0;
                // sram_LR_waddr[i] <= 0;
                // sram_LR_wdata[i] <= 0;
            end
        end else begin
            for (i = 0; i < NUM_BSRAM; i = i + 1) begin
                // sram_b_wen[i] <= sram_b_wen_nx[i];
                sram_b_raddr[i] <= sram_b_raddr_nx[i];
                // sram_b_waddr[i] <= sram_b_waddr_nx[i];
                // sram_b_wdata[i] <= sram_b_wdata_nx[i];
            end

            for (i = 0; i < NUM_YSRAM; i = i + 1) begin
                sram_y_wen[i] <= sram_y_wen_nx[i];
                sram_y_raddr[i] <= sram_y_raddr_nx[i];
                sram_y_waddr[i] <= sram_y_waddr_nx[i];
                sram_y_wdata[i] <= sram_y_wdata_nx[i];
            end

            for (i = 0; i < NUM_LVALSRAM; i = i + 1) begin
                // sram_LVAL_wen[i] <= sram_LVAL_wen_nx[i];
                sram_LVAL_raddr[i] <= sram_LVAL_raddr_nx[i];
                // sram_LVAL_waddr[i] <= sram_LVAL_waddr_nx[i];
                // sram_LVAL_wdata[i] <= sram_LVAL_wdata_nx[i];
            end
            for (i = 0; i < NUM_LCOLSRAM; i = i + 1) begin
                sram_LCOL_raddr[i] <= sram_LCOL_raddr_nx[i];
            end
            for (i = 0; i < NUM_LRSRAM; i = i + 1) begin
                // sram_LR_wen[i] <= sram_LR_wen_nx[i];
                sram_LR_raddr[i] <= sram_LR_raddr_nx[i];
                // sram_LR_waddr[i] <= sram_LR_waddr_nx[i];
                // sram_LR_wdata[i] <= sram_LR_wdata_nx[i];
            end
        end
    end

    always @(*) begin
        // sram_b_wen0 = sram_b_wen[0];
        // sram_b_wen1 = sram_b_wen[1];
        // sram_b_wen2 = sram_b_wen[2];
        // sram_b_wen3 = sram_b_wen[3];
        // sram_b_wen4 = sram_b_wen[4];
        // sram_b_wen5 = sram_b_wen[5];
        // sram_b_wen6 = sram_b_wen[6];
        // sram_b_wen7 = sram_b_wen[7];
        sram_b_raddr0 = sram_b_raddr[0];
        sram_b_raddr1 = sram_b_raddr[1];
        sram_b_raddr2 = sram_b_raddr[2];
        sram_b_raddr3 = sram_b_raddr[3];
        sram_b_raddr4 = sram_b_raddr[4];
        sram_b_raddr5 = sram_b_raddr[5];
        sram_b_raddr6 = sram_b_raddr[6];
        sram_b_raddr7 = sram_b_raddr[7];
        // sram_b_waddr0 = sram_b_waddr[0];
        // sram_b_waddr1 = sram_b_waddr[1];
        // sram_b_waddr2 = sram_b_waddr[2];
        // sram_b_waddr3 = sram_b_waddr[3];
        // sram_b_waddr4 = sram_b_waddr[4];
        // sram_b_waddr5 = sram_b_waddr[5];
        // sram_b_waddr6 = sram_b_waddr[6];
        // sram_b_waddr7 = sram_b_waddr[7];
        // sram_b_wdata0 = sram_b_wdata[0];
        // sram_b_wdata1 = sram_b_wdata[1];
        // sram_b_wdata2 = sram_b_wdata[2];
        // sram_b_wdata3 = sram_b_wdata[3];
        // sram_b_wdata4 = sram_b_wdata[4];
        // sram_b_wdata5 = sram_b_wdata[5];
        // sram_b_wdata6 = sram_b_wdata[6];
        // sram_b_wdata7 = sram_b_wdata[7];

        sram_b_rdata[0] = sram_b_rdata0;
        sram_b_rdata[1] = sram_b_rdata1;
        sram_b_rdata[2] = sram_b_rdata2;
        sram_b_rdata[3] = sram_b_rdata3;
        sram_b_rdata[4] = sram_b_rdata4;
        sram_b_rdata[5] = sram_b_rdata5;
        sram_b_rdata[6] = sram_b_rdata6;
        sram_b_rdata[7] = sram_b_rdata7;

        // Similar assignments for sram_y and sram_LVAL and sram_LR
        sram_y_wen0 = sram_y_wen[0];
        sram_y_wen1 = sram_y_wen[1];
        sram_y_wen2 = sram_y_wen[2];
        sram_y_wen3 = sram_y_wen[3];
        sram_y_wen4 = sram_y_wen[4];
        sram_y_wen5 = sram_y_wen[5];
        sram_y_wen6 = sram_y_wen[6];
        sram_y_wen7 = sram_y_wen[7];
        sram_y_raddr0 = sram_y_raddr[0];
        sram_y_raddr1 = sram_y_raddr[1];
        sram_y_raddr2 = sram_y_raddr[2];
        sram_y_raddr3 = sram_y_raddr[3];
        sram_y_raddr4 = sram_y_raddr[4];
        sram_y_raddr5 = sram_y_raddr[5];
        sram_y_raddr6 = sram_y_raddr[6];
        sram_y_raddr7 = sram_y_raddr[7];
        sram_y_waddr0 = sram_y_waddr[0];
        sram_y_waddr1 = sram_y_waddr[1];
        sram_y_waddr2 = sram_y_waddr[2];
        sram_y_waddr3 = sram_y_waddr[3];
        sram_y_waddr4 = sram_y_waddr[4];
        sram_y_waddr5 = sram_y_waddr[5];
        sram_y_waddr6 = sram_y_waddr[6];
        sram_y_waddr7 = sram_y_waddr[7];
        sram_y_wdata0 = sram_y_wdata[0];
        sram_y_wdata1 = sram_y_wdata[1];
        sram_y_wdata2 = sram_y_wdata[2];
        sram_y_wdata3 = sram_y_wdata[3];
        sram_y_wdata4 = sram_y_wdata[4];
        sram_y_wdata5 = sram_y_wdata[5];
        sram_y_wdata6 = sram_y_wdata[6];
        sram_y_wdata7 = sram_y_wdata[7];


        sram_y_rdata[0] = sram_y_rdata0;
        sram_y_rdata[1] = sram_y_rdata1;
        sram_y_rdata[2] = sram_y_rdata2;
        sram_y_rdata[3] = sram_y_rdata3;
        sram_y_rdata[4] = sram_y_rdata4;
        sram_y_rdata[5] = sram_y_rdata5;
        sram_y_rdata[6] = sram_y_rdata6;
        sram_y_rdata[7] = sram_y_rdata7;
       
        // sram_LVAL_wen0 = sram_LVAL_wen[0];
        // sram_LVAL_wen1 = sram_LVAL_wen[1];
        // sram_LVAL_wen2 = sram_LVAL_wen[2];
        // sram_LVAL_wen3 = sram_LVAL_wen[3];
        // sram_LVAL_wen4 = sram_LVAL_wen[4];
        // sram_LVAL_wen5 = sram_LVAL_wen[5];
        // sram_LVAL_wen6 = sram_LVAL_wen[6];
        // sram_LVAL_wen7 = sram_LVAL_wen[7];
        // sram_LVAL_wen8 = sram_LVAL_wen[8];
        // sram_LVAL_wen9 = sram_LVAL_wen[9];
        // sram_LVAL_wen10 = sram_LVAL_wen[10];
        // sram_LVAL_wen11 = sram_LVAL_wen[11];
        // sram_LVAL_wen12 = sram_LVAL_wen[12];
        // sram_LVAL_wen13 = sram_LVAL_wen[13];
        // sram_LVAL_wen14 = sram_LVAL_wen[14];
        // sram_LVAL_wen15 = sram_LVAL_wen[15];
        // sram_LVAL_wen16 = sram_LVAL_wen[16];
        // sram_LVAL_wen17 = sram_LVAL_wen[17];
        // sram_LVAL_wen18 = sram_LVAL_wen[18];
        // sram_LVAL_wen19 = sram_LVAL_wen[19];
        // sram_LVAL_wen20 = sram_LVAL_wen[20];
        // sram_LVAL_wen21 = sram_LVAL_wen[21];
        // sram_LVAL_wen22 = sram_LVAL_wen[22];
        // sram_LVAL_wen23 = sram_LVAL_wen[23];
        // sram_LVAL_wen24 = sram_LVAL_wen[24];
        // sram_LVAL_wen25 = sram_LVAL_wen[25];
        // sram_LVAL_wen26 = sram_LVAL_wen[26];
        // sram_LVAL_wen27 = sram_LVAL_wen[27];
        // sram_LVAL_wen28 = sram_LVAL_wen[28];
        // sram_LVAL_wen29 = sram_LVAL_wen[29];
        // sram_LVAL_wen30 = sram_LVAL_wen[30];
        // sram_LVAL_wen31 = sram_LVAL_wen[31];
        // sram_LVAL_wen32 = sram_LVAL_wen[32];
        // sram_LVAL_wen33 = sram_LVAL_wen[33];
        // sram_LVAL_wen34 = sram_LVAL_wen[34];
        // sram_LVAL_wen35 = sram_LVAL_wen[35];
        // sram_LVAL_wen36 = sram_LVAL_wen[36];
        // sram_LVAL_wen37 = sram_LVAL_wen[37];
        // sram_LVAL_wen38 = sram_LVAL_wen[38];
        // sram_LVAL_wen39 = sram_LVAL_wen[39];
        // sram_LVAL_wen40 = sram_LVAL_wen[40];
        // sram_LVAL_wen41 = sram_LVAL_wen[41];
        // sram_LVAL_wen42 = sram_LVAL_wen[42];
        // sram_LVAL_wen43 = sram_LVAL_wen[43];
        // sram_LVAL_wen44 = sram_LVAL_wen[44];
        // sram_LVAL_wen45 = sram_LVAL_wen[45];
        // sram_LVAL_wen46 = sram_LVAL_wen[46];
        // sram_LVAL_wen47 = sram_LVAL_wen[47];
        // sram_LVAL_wen48 = sram_LVAL_wen[48];
        // sram_LVAL_wen49 = sram_LVAL_wen[49];
        // sram_LVAL_wen50 = sram_LVAL_wen[50];
        // sram_LVAL_wen51 = sram_LVAL_wen[51];
        // sram_LVAL_wen52 = sram_LVAL_wen[52];
        // sram_LVAL_wen53 = sram_LVAL_wen[53];
        // sram_LVAL_wen54 = sram_LVAL_wen[54];
        // sram_LVAL_wen55 = sram_LVAL_wen[55];
        // sram_LVAL_wen56 = sram_LVAL_wen[56];
        // sram_LVAL_wen57 = sram_LVAL_wen[57];
        // sram_LVAL_wen58 = sram_LVAL_wen[58];
        // sram_LVAL_wen59 = sram_LVAL_wen[59];

        sram_LVAL_raddr0  = sram_LVAL_raddr[0];
        sram_LVAL_raddr1  = sram_LVAL_raddr[1];
        sram_LVAL_raddr2  = sram_LVAL_raddr[2];
        sram_LVAL_raddr3  = sram_LVAL_raddr[3];
        sram_LVAL_raddr4  = sram_LVAL_raddr[4];
        sram_LVAL_raddr5  = sram_LVAL_raddr[5];
        sram_LVAL_raddr6  = sram_LVAL_raddr[6];
        sram_LVAL_raddr7  = sram_LVAL_raddr[7];
        sram_LVAL_raddr8  = sram_LVAL_raddr[8];
        sram_LVAL_raddr9  = sram_LVAL_raddr[9];
        sram_LVAL_raddr10 = sram_LVAL_raddr[10];
        sram_LVAL_raddr11 = sram_LVAL_raddr[11];
        sram_LVAL_raddr12 = sram_LVAL_raddr[12];
        sram_LVAL_raddr13 = sram_LVAL_raddr[13];
        sram_LVAL_raddr14 = sram_LVAL_raddr[14];
        sram_LVAL_raddr15 = sram_LVAL_raddr[15];
        sram_LVAL_raddr16 = sram_LVAL_raddr[16];
        sram_LVAL_raddr17 = sram_LVAL_raddr[17];
        sram_LVAL_raddr18 = sram_LVAL_raddr[18];
        sram_LVAL_raddr19 = sram_LVAL_raddr[19];
        sram_LVAL_raddr20 = sram_LVAL_raddr[20];
        sram_LVAL_raddr21 = sram_LVAL_raddr[21];
        sram_LVAL_raddr22 = sram_LVAL_raddr[22];
        sram_LVAL_raddr23 = sram_LVAL_raddr[23];
        sram_LVAL_raddr24 = sram_LVAL_raddr[24];
        sram_LVAL_raddr25 = sram_LVAL_raddr[25];
        sram_LVAL_raddr26 = sram_LVAL_raddr[26];
        sram_LVAL_raddr27 = sram_LVAL_raddr[27];
        sram_LVAL_raddr28 = sram_LVAL_raddr[28];
        sram_LVAL_raddr29 = sram_LVAL_raddr[29];
        sram_LVAL_raddr30 = sram_LVAL_raddr[30];
        sram_LVAL_raddr31 = sram_LVAL_raddr[31];
        sram_LVAL_raddr32 = sram_LVAL_raddr[32];
        sram_LVAL_raddr33 = sram_LVAL_raddr[33];
        sram_LVAL_raddr34 = sram_LVAL_raddr[34];
        sram_LVAL_raddr35 = sram_LVAL_raddr[35];
        sram_LVAL_raddr36 = sram_LVAL_raddr[36];
        sram_LVAL_raddr37 = sram_LVAL_raddr[37];
        sram_LVAL_raddr38 = sram_LVAL_raddr[38];
        sram_LVAL_raddr39 = sram_LVAL_raddr[39];
        sram_LVAL_raddr40 = sram_LVAL_raddr[40];
        sram_LVAL_raddr41 = sram_LVAL_raddr[41];
        sram_LVAL_raddr42 = sram_LVAL_raddr[42];
        sram_LVAL_raddr43 = sram_LVAL_raddr[43];
        sram_LVAL_raddr44 = sram_LVAL_raddr[44];
        sram_LVAL_raddr45 = sram_LVAL_raddr[45];
        sram_LVAL_raddr46 = sram_LVAL_raddr[46];
        sram_LVAL_raddr47 = sram_LVAL_raddr[47];
        sram_LVAL_raddr48 = sram_LVAL_raddr[48];
        sram_LVAL_raddr49 = sram_LVAL_raddr[49];
        sram_LVAL_raddr50 = sram_LVAL_raddr[50];
        sram_LVAL_raddr51 = sram_LVAL_raddr[51];
        sram_LVAL_raddr52 = sram_LVAL_raddr[52];
        sram_LVAL_raddr53 = sram_LVAL_raddr[53];
        sram_LVAL_raddr54 = sram_LVAL_raddr[54];
        sram_LVAL_raddr55 = sram_LVAL_raddr[55];
        sram_LVAL_raddr56 = sram_LVAL_raddr[56];
        sram_LVAL_raddr57 = sram_LVAL_raddr[57];
        sram_LVAL_raddr58 = sram_LVAL_raddr[58];
        sram_LVAL_raddr59 = sram_LVAL_raddr[59];
        sram_LVAL_raddr60 = sram_LVAL_raddr[60];
        sram_LVAL_raddr61 = sram_LVAL_raddr[61];
        sram_LVAL_raddr62 = sram_LVAL_raddr[62];
        sram_LVAL_raddr63 = sram_LVAL_raddr[63];


        sram_LVAL_rdata[0]  = sram_LVAL_rdata0;
        sram_LVAL_rdata[1]  = sram_LVAL_rdata1;
        sram_LVAL_rdata[2]  = sram_LVAL_rdata2;
        sram_LVAL_rdata[3]  = sram_LVAL_rdata3;
        sram_LVAL_rdata[4]  = sram_LVAL_rdata4;
        sram_LVAL_rdata[5]  = sram_LVAL_rdata5;
        sram_LVAL_rdata[6]  = sram_LVAL_rdata6;
        sram_LVAL_rdata[7]  = sram_LVAL_rdata7;
        sram_LVAL_rdata[8]  = sram_LVAL_rdata8;
        sram_LVAL_rdata[9]  = sram_LVAL_rdata9;
        sram_LVAL_rdata[10] = sram_LVAL_rdata10;
        sram_LVAL_rdata[11] = sram_LVAL_rdata11;
        sram_LVAL_rdata[12] = sram_LVAL_rdata12;
        sram_LVAL_rdata[13] = sram_LVAL_rdata13;
        sram_LVAL_rdata[14] = sram_LVAL_rdata14;
        sram_LVAL_rdata[15] = sram_LVAL_rdata15;
        sram_LVAL_rdata[16] = sram_LVAL_rdata16;
        sram_LVAL_rdata[17] = sram_LVAL_rdata17;
        sram_LVAL_rdata[18] = sram_LVAL_rdata18;
        sram_LVAL_rdata[19] = sram_LVAL_rdata19;
        sram_LVAL_rdata[20] = sram_LVAL_rdata20;
        sram_LVAL_rdata[21] = sram_LVAL_rdata21;
        sram_LVAL_rdata[22] = sram_LVAL_rdata22;
        sram_LVAL_rdata[23] = sram_LVAL_rdata23;
        sram_LVAL_rdata[24] = sram_LVAL_rdata24;
        sram_LVAL_rdata[25] = sram_LVAL_rdata25;
        sram_LVAL_rdata[26] = sram_LVAL_rdata26;
        sram_LVAL_rdata[27] = sram_LVAL_rdata27;
        sram_LVAL_rdata[28] = sram_LVAL_rdata28;
        sram_LVAL_rdata[29] = sram_LVAL_rdata29;
        sram_LVAL_rdata[30] = sram_LVAL_rdata30;
        sram_LVAL_rdata[31] = sram_LVAL_rdata31;
        sram_LVAL_rdata[32] = sram_LVAL_rdata32;
        sram_LVAL_rdata[33] = sram_LVAL_rdata33;
        sram_LVAL_rdata[34] = sram_LVAL_rdata34;
        sram_LVAL_rdata[35] = sram_LVAL_rdata35;
        sram_LVAL_rdata[36] = sram_LVAL_rdata36;
        sram_LVAL_rdata[37] = sram_LVAL_rdata37;
        sram_LVAL_rdata[38] = sram_LVAL_rdata38;
        sram_LVAL_rdata[39] = sram_LVAL_rdata39;
        sram_LVAL_rdata[40] = sram_LVAL_rdata40;
        sram_LVAL_rdata[41] = sram_LVAL_rdata41;
        sram_LVAL_rdata[42] = sram_LVAL_rdata42;
        sram_LVAL_rdata[43] = sram_LVAL_rdata43;
        sram_LVAL_rdata[44] = sram_LVAL_rdata44;
        sram_LVAL_rdata[45] = sram_LVAL_rdata45;
        sram_LVAL_rdata[46] = sram_LVAL_rdata46;
        sram_LVAL_rdata[47] = sram_LVAL_rdata47;
        sram_LVAL_rdata[48] = sram_LVAL_rdata48;
        sram_LVAL_rdata[49] = sram_LVAL_rdata49;
        sram_LVAL_rdata[50] = sram_LVAL_rdata50;
        sram_LVAL_rdata[51] = sram_LVAL_rdata51;
        sram_LVAL_rdata[52] = sram_LVAL_rdata52;
        sram_LVAL_rdata[53] = sram_LVAL_rdata53;
        sram_LVAL_rdata[54] = sram_LVAL_rdata54;
        sram_LVAL_rdata[55] = sram_LVAL_rdata55;
        sram_LVAL_rdata[56] = sram_LVAL_rdata56;
        sram_LVAL_rdata[57] = sram_LVAL_rdata57;
        sram_LVAL_rdata[58] = sram_LVAL_rdata58;
        sram_LVAL_rdata[59] = sram_LVAL_rdata59;
        sram_LVAL_rdata[60] = sram_LVAL_rdata60;
        sram_LVAL_rdata[61] = sram_LVAL_rdata61;
        sram_LVAL_rdata[62] = sram_LVAL_rdata62;
        sram_LVAL_rdata[63] = sram_LVAL_rdata63;


        sram_LCOL_raddr0  = sram_LCOL_raddr[0];
        sram_LCOL_raddr1  = sram_LCOL_raddr[1];
        sram_LCOL_raddr2  = sram_LCOL_raddr[2];
        sram_LCOL_raddr3  = sram_LCOL_raddr[3];
        sram_LCOL_raddr4  = sram_LCOL_raddr[4];
        sram_LCOL_raddr5  = sram_LCOL_raddr[5];
        sram_LCOL_raddr6  = sram_LCOL_raddr[6];
        sram_LCOL_raddr7  = sram_LCOL_raddr[7];
        sram_LCOL_raddr8  = sram_LCOL_raddr[8];
        sram_LCOL_raddr9  = sram_LCOL_raddr[9];
        sram_LCOL_raddr10 = sram_LCOL_raddr[10];
        sram_LCOL_raddr11 = sram_LCOL_raddr[11];
        sram_LCOL_raddr12 = sram_LCOL_raddr[12];
        sram_LCOL_raddr13 = sram_LCOL_raddr[13];
        sram_LCOL_raddr14 = sram_LCOL_raddr[14];
        sram_LCOL_raddr15 = sram_LCOL_raddr[15];
        sram_LCOL_raddr16 = sram_LCOL_raddr[16];
        sram_LCOL_raddr17 = sram_LCOL_raddr[17];
        sram_LCOL_raddr18 = sram_LCOL_raddr[18];
        sram_LCOL_raddr19 = sram_LCOL_raddr[19];
        sram_LCOL_raddr20 = sram_LCOL_raddr[20];
        sram_LCOL_raddr21 = sram_LCOL_raddr[21];
        sram_LCOL_raddr22 = sram_LCOL_raddr[22];
        sram_LCOL_raddr23 = sram_LCOL_raddr[23];
        sram_LCOL_raddr24 = sram_LCOL_raddr[24];
        sram_LCOL_raddr25 = sram_LCOL_raddr[25];
        sram_LCOL_raddr26 = sram_LCOL_raddr[26];
        sram_LCOL_raddr27 = sram_LCOL_raddr[27];
        sram_LCOL_raddr28 = sram_LCOL_raddr[28];
        sram_LCOL_raddr29 = sram_LCOL_raddr[29];
        sram_LCOL_raddr30 = sram_LCOL_raddr[30];
        sram_LCOL_raddr31 = sram_LCOL_raddr[31];

        sram_LCOL_rdata[0]  = sram_LCOL_rdata0;
        sram_LCOL_rdata[1]  = sram_LCOL_rdata1;
        sram_LCOL_rdata[2]  = sram_LCOL_rdata2;
        sram_LCOL_rdata[3]  = sram_LCOL_rdata3;
        sram_LCOL_rdata[4]  = sram_LCOL_rdata4;
        sram_LCOL_rdata[5]  = sram_LCOL_rdata5;
        sram_LCOL_rdata[6]  = sram_LCOL_rdata6;
        sram_LCOL_rdata[7]  = sram_LCOL_rdata7;
        sram_LCOL_rdata[8]  = sram_LCOL_rdata8;
        sram_LCOL_rdata[9]  = sram_LCOL_rdata9;
        sram_LCOL_rdata[10] = sram_LCOL_rdata10;
        sram_LCOL_rdata[11] = sram_LCOL_rdata11;
        sram_LCOL_rdata[12] = sram_LCOL_rdata12;
        sram_LCOL_rdata[13] = sram_LCOL_rdata13;
        sram_LCOL_rdata[14] = sram_LCOL_rdata14;
        sram_LCOL_rdata[15] = sram_LCOL_rdata15;
        sram_LCOL_rdata[16] = sram_LCOL_rdata16;
        sram_LCOL_rdata[17] = sram_LCOL_rdata17;
        sram_LCOL_rdata[18] = sram_LCOL_rdata18;
        sram_LCOL_rdata[19] = sram_LCOL_rdata19;
        sram_LCOL_rdata[20] = sram_LCOL_rdata20;
        sram_LCOL_rdata[21] = sram_LCOL_rdata21;
        sram_LCOL_rdata[22] = sram_LCOL_rdata22;
        sram_LCOL_rdata[23] = sram_LCOL_rdata23;
        sram_LCOL_rdata[24] = sram_LCOL_rdata24;
        sram_LCOL_rdata[25] = sram_LCOL_rdata25;
        sram_LCOL_rdata[26] = sram_LCOL_rdata26;
        sram_LCOL_rdata[27] = sram_LCOL_rdata27;
        sram_LCOL_rdata[28] = sram_LCOL_rdata28;
        sram_LCOL_rdata[29] = sram_LCOL_rdata29;
        sram_LCOL_rdata[30] = sram_LCOL_rdata30;
        sram_LCOL_rdata[31] = sram_LCOL_rdata31;


        // sram_LR_wen0 = sram_LR_wen[0];
        // sram_LR_wen1 = sram_LR_wen[1];
        // sram_LR_wen2 = sram_LR_wen[2];
        // sram_LR_wen3 = sram_LR_wen[3];
        sram_LR_raddr0 = sram_LR_raddr[0];
        sram_LR_raddr1 = sram_LR_raddr[1];
        sram_LR_raddr2 = sram_LR_raddr[2];
        sram_LR_raddr3 = sram_LR_raddr[3];
        // sram_LR_waddr0 = sram_LR_waddr[0];
        // sram_LR_waddr1 = sram_LR_waddr[1];
        // sram_LR_waddr2 = sram_LR_waddr[2];
        // sram_LR_waddr3 = sram_LR_waddr[3];
        // sram_LR_wdata0 = sram_LR_wdata[0];
        // sram_LR_wdata1 = sram_LR_wdata[1];
        // sram_LR_wdata2 = sram_LR_wdata[2];
        // sram_LR_wdata3 = sram_LR_wdata[3];

        sram_LR_rdata[0] = sram_LR_rdata0;
        sram_LR_rdata[1] = sram_LR_rdata1;
        sram_LR_rdata[2] = sram_LR_rdata2;
        sram_LR_rdata[3] = sram_LR_rdata3;
    end
endmodule