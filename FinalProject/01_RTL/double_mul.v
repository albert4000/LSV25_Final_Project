module double_precision_fpu_multiplier_2stage (
    input  wire        clk,
    input  wire        reset,    // NOTE: active-low as in your code: if (!reset) ...
    input  wire        enable,
    input  wire [63:0] operand1, // IEEE-754 double (assume normal finite, no Inf/NaN/subnormal)
    input  wire [63:0] operand2,
    output reg  [63:0] product,  // IEEE-754 double
    output wire        ovf_udf,
    output wire        product_valid
);

    localparam int EXP_BITS  = 11;
    localparam int FRAC_BITS = 52;
    localparam int BIAS      = 1023;

    // ============================================================
    // Stage 0 combinational (unpack + multiply)
    // ============================================================
    wire s1 = operand1[63];
    wire s2 = operand2[63];
    wire [EXP_BITS-1:0]  e1 = operand1[62:52];
    wire [EXP_BITS-1:0]  e2 = operand2[62:52];
    wire [FRAC_BITS-1:0] f1 = operand1[51:0];
    wire [FRAC_BITS-1:0] f2 = operand2[51:0];

    wire sign_res_w = s1 ^ s2;

    // Zero shortcut (same style as your adder: operand[62:0]==0)
    wire op1_is_zero_w = (operand1[62:0] == 63'd0);
    wire op2_is_zero_w = (operand2[62:0] == 63'd0);
    wire any_zero_w    = op1_is_zero_w || op2_is_zero_w;

    // For mul: if any is zero => signed zero (sign = XOR)
    wire [63:0] mul_zero_result_w = {sign_res_w, 11'd0, 52'd0};

    // Assume normalized => implicit 1
    wire [52:0] m1_w = {1'b1, f1};
    wire [52:0] m2_w = {1'b1, f2};

    // 53x53 -> 106-bit
    wire [105:0] mprod_w = m1_w * m2_w;

    // exponent pre-sum: e1 + e2 - bias
    wire signed [12:0] exp_unadj_w =
        $signed({1'b0, e1}) + $signed({1'b0, e2}) - $signed(BIAS);

    // ============================================================
    // Stage 1 registers (multiply result)
    // ============================================================
    reg        vld_s1;

    reg        any_zero_s1;
    reg [63:0] mul_zero_result_s1;

    reg        sign_res_s1;
    reg signed [12:0] exp_unadj_s1;
    reg [105:0] mprod_s1;

    always @(posedge clk) begin
        if (!reset) begin
            vld_s1              <= 1'b0;

            any_zero_s1         <= 1'b0;
            mul_zero_result_s1  <= 64'd0;

            sign_res_s1         <= 1'b0;
            exp_unadj_s1        <= 13'sd0;
            mprod_s1            <= 106'd0;
        end else begin
            // vld tracks input-valid (bubble automatically when enable=0)
            vld_s1 <= enable;

            // latch stage1 payload only when input is valid
            if (enable) begin
                any_zero_s1        <= any_zero_w;
                mul_zero_result_s1 <= mul_zero_result_w;

                sign_res_s1        <= sign_res_w;
                exp_unadj_s1       <= exp_unadj_w;
                mprod_s1           <= mprod_w;
            end
        end
    end

    // ============================================================
    // Stage 2 combinational (normalize + round + pack)
    // ============================================================
    // Normalize:
    // if mprod[105]==1 => [2,4) => shift right 1, exp+1
    wire        need_shift_s2 = mprod_s1[105];
    wire [105:0] mnorm0_s2    = need_shift_s2 ? (mprod_s1 >> 1) : mprod_s1;
    wire signed [12:0] exp_norm0_s2 = exp_unadj_s1 + (need_shift_s2 ? 13'sd1 : 13'sd0);

    // Extract mantissa + GRS for RNE
    wire [52:0] mant53_s2    = mnorm0_s2[104:52];  // hidden 1 at [52]
    wire [51:0] frac_pre_s2  = mant53_s2[51:0];

    wire guard_bit_s2  = mnorm0_s2[51];
    wire round_bit_s2  = mnorm0_s2[50];
    wire sticky_bit_s2 = |mnorm0_s2[49:0];

    // Round-to-nearest-even
    wire lsb_frac_s2   = frac_pre_s2[0];
    wire round_inc_s2  = guard_bit_s2 && (round_bit_s2 || sticky_bit_s2 || lsb_frac_s2);

    wire [53:0] mant_rounded_ext_s2 = {1'b0, mant53_s2} + (round_inc_s2 ? 54'd1 : 54'd0);

    wire round_carry_s2 = mant_rounded_ext_s2[53];
    wire [52:0] mant53_final_s2 =
        round_carry_s2 ? mant_rounded_ext_s2[53:1] : mant_rounded_ext_s2[52:0];

    wire signed [12:0] exp_final0_s2 = exp_norm0_s2 + (round_carry_s2 ? 13'sd1 : 13'sd0);

    wire [51:0] frac_final_s2 = mant53_final_s2[51:0];

    // Overflow / underflow (simple)
    wire ovf_s2 = (exp_final0_s2 > 13'sd2046);
    wire udf_s2 = (exp_final0_s2 < 13'sd1);

    wire [10:0] exp_out_s2 =
        ovf_s2 ? 11'h7FE :
        udf_s2 ? 11'h000 :
                 exp_final0_s2[10:0];

    wire [51:0] frac_out_s2 =
        ovf_s2 ? {52{1'b1}} :
        udf_s2 ? 52'h0 :
                 frac_final_s2;

    wire [63:0] normal_result_s2 = {sign_res_s1, exp_out_s2, frac_out_s2};

    wire [63:0] product_next_s2 = any_zero_s1 ? mul_zero_result_s1 : normal_result_s2;

    // ============================================================
    // Stage 2 registers (output)
    // ============================================================
    reg vld_s2;

    always @(posedge clk or negedge reset) begin
    if (!reset) begin
        vld_s2  <= 1'b0;
        product <= 64'd0;
    end else begin
        // advance valid every cycle
        vld_s2 <= vld_s1;

        // latch output when stage1 has valid data
        if (vld_s1) begin
        product <= product_next_s2;
        end
    end
    end

    // Flags: only meaningful when stage2 has valid data
    assign ovf_udf        = vld_s2 && ((ovf_s2 || udf_s2) && !any_zero_s1);
    assign product_valid  = vld_s2;

endmodule
