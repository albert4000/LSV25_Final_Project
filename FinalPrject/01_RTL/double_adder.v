module double_precision_fpu_adder_2stage (
    input  wire        clk,
    input  wire        reset,    // NOTE: your original code treats reset as active-low (!reset)
    input  wire        enable,
    input  wire [63:0] operand1,
    input  wire [63:0] operand2,
    output reg  [63:0] product,
    output wire        ovf_udf,
    output wire        product_valid
);


    localparam int EXP_BITS  = 11;
    localparam int FRAC_BITS = 52;

    // ----------------------------
    // Helper: right shift with sticky
    // ----------------------------
    function automatic [55:0] shr_sticky(input [55:0] in, input [10:0] sh);
        reg [55:0] tmp;
        reg        stk;
        reg [55:0] mask;
        begin
            if (sh == 0) begin
                shr_sticky = in;
            end else if (sh >= 56) begin
                shr_sticky = 56'd0;
                shr_sticky[0] = |in;
            end else begin
                tmp  = in >> sh;
                mask = (56'd1 << sh) - 56'd1;
                stk  = |(in & mask);
                tmp[0] = tmp[0] | stk;
                shr_sticky = tmp;
            end
        end
    endfunction

    // Leading-zero count on 53-bit
    function automatic [5:0] lzc53(input [52:0] x);
        integer i;
        reg found_one;
        begin
            lzc53     = 0;
            found_one = 1'b0;
            for (i = 52; i >= 0; i = i - 1) begin
                if (!found_one) begin
                    if (x[i]) found_one = 1'b1;
                    else      lzc53 = lzc53 + 1;
                end
            end
        end
    endfunction

    // ============================================================
    // Stage 0 combinational (input unpack) -> used by Stage 1 regs
    // ============================================================
    wire s1 = operand1[63];
    wire s2 = operand2[63];
    wire [EXP_BITS-1:0]  e1 = operand1[62:52];
    wire [EXP_BITS-1:0]  e2 = operand2[62:52];
    wire [FRAC_BITS-1:0] f1 = operand1[51:0];
    wire [FRAC_BITS-1:0] f2 = operand2[51:0];

    wire op1_is_zero = (operand1[62:0] == 63'd0);
    wire op2_is_zero = (operand2[62:0] == 63'd0);
    wire any_zero_w  = op1_is_zero || op2_is_zero;

    wire [63:0] zero_sum_w = 64'h0000_0000_0000_0000;
    wire [63:0] add_zero_result_w =
        (op1_is_zero && op2_is_zero) ? zero_sum_w :
        (op1_is_zero) ? operand2 :
                        operand1;

    // Restore hidden 1 (normalized assumption)
    wire [52:0] m1_53 = {1'b1, f1};
    wire [52:0] m2_53 = {1'b1, f2};

    // Extend mantissas with GRS bits
    wire [55:0] m1_ext = {m1_53, 3'b000};
    wire [55:0] m2_ext = {m2_53, 3'b000};

    // pick bigger magnitude (exp, then mant)
    wire op1_bigger_mag_w =
        (e1 > e2) || ((e1 == e2) && (m1_ext >= m2_ext));

    wire [10:0] exp_big_w   = op1_bigger_mag_w ? e1 : e2;
    wire [10:0] exp_small_w = op1_bigger_mag_w ? e2 : e1;

    wire s_big_w   = op1_bigger_mag_w ? s1 : s2;
    wire s_small_w = op1_bigger_mag_w ? s2 : s1;

    wire [55:0] mant_big_w   = op1_bigger_mag_w ? m1_ext : m2_ext;
    wire [55:0] mant_small_w = op1_bigger_mag_w ? m2_ext : m1_ext;

    wire [10:0] exp_diff_w = exp_big_w - exp_small_w;

    wire [55:0] mant_small_aligned_w = shr_sticky(mant_small_w, exp_diff_w);
    wire [55:0] mant_big_aligned_w   = mant_big_w;

    wire do_add_w   = (s_big_w == s_small_w);
    wire sign_res_w = s_big_w;

    wire [56:0] mant_sum_ext_w = do_add_w
        ? ({1'b0, mant_big_aligned_w} + {1'b0, mant_small_aligned_w})
        : ({1'b0, mant_big_aligned_w} - {1'b0, mant_small_aligned_w});

    // ============================================================
    // Stage 1 registers (align + add/sub result)
    // ============================================================
    reg        vld_s1;

    reg        any_zero_s1;
    reg [63:0] add_zero_result_s1;

    reg        do_add_s1;
    reg        sign_res_s1;
    reg [10:0] exp_big_s1;
    reg [56:0] mant_sum_ext_s1;

always @(posedge clk) begin
    if (!reset) begin
        vld_s1              <= 1'b0;
        any_zero_s1         <= 1'b0;
        add_zero_result_s1  <= 64'd0;
        do_add_s1           <= 1'b0;
        sign_res_s1         <= 1'b0;
        exp_big_s1          <= 11'd0;
        mant_sum_ext_s1     <= 57'd0;
    end else begin
        // vld tracks input-valid (bubble automatically when enable=0)
        vld_s1 <= enable;

        // latch stage1 payload only when input is valid
        if (enable) begin
            any_zero_s1         <= any_zero_w;
            add_zero_result_s1  <= add_zero_result_w;
            do_add_s1           <= do_add_w;
            sign_res_s1         <= sign_res_w;
            exp_big_s1          <= exp_big_w;
            mant_sum_ext_s1     <= mant_sum_ext_w;
        end
    end
end


    // ============================================================
    // Stage 2 combinational (normalize + round + pack)
    // ============================================================
    reg  [55:0]        mant_norm_s2;
    reg  signed [12:0] exp_norm_s2;

    always @(*) begin
        exp_norm_s2  = $signed({1'b0, exp_big_s1});
        mant_norm_s2 = mant_sum_ext_s1[55:0];

        if (do_add_s1) begin
            if (mant_sum_ext_s1[56]) begin
                mant_norm_s2 = mant_sum_ext_s1[56:1];
                mant_norm_s2[0] = mant_norm_s2[0] | mant_sum_ext_s1[0]; // keep sticky
                exp_norm_s2 = exp_norm_s2 + 13'sd1;
            end
        end else begin
            if (mant_sum_ext_s1[55:3] == 53'd0) begin
                mant_norm_s2 = 56'd0;
                exp_norm_s2  = 13'sd0;
            end else begin
                reg [5:0] shift_left;
                shift_left  = lzc53(mant_sum_ext_s1[55:3]);
                mant_norm_s2 = mant_sum_ext_s1[55:0] << shift_left;
                exp_norm_s2  = exp_norm_s2 - $signed({7'd0, shift_left});
            end
        end
    end

    // RNE rounding using GRS
    wire [52:0] mant53_s2   = mant_norm_s2[55:3];
    wire [51:0] frac_pre_s2 = mant53_s2[51:0];

    wire guard_bit_s2  = mant_norm_s2[2];
    wire round_bit_s2  = mant_norm_s2[1];
    wire sticky_bit_s2 = mant_norm_s2[0];

    wire lsb_frac_s2   = frac_pre_s2[0];
    wire round_inc_s2  = guard_bit_s2 && (round_bit_s2 || sticky_bit_s2 || lsb_frac_s2);

    wire [53:0] mant_rounded_ext_s2 = {1'b0, mant53_s2} + (round_inc_s2 ? 54'd1 : 54'd0);

    wire round_carry_s2 = mant_rounded_ext_s2[53];
    wire [52:0] mant53_final_s2 = round_carry_s2 ? mant_rounded_ext_s2[53:1] : mant_rounded_ext_s2[52:0];
    wire signed [12:0] exp_final0_s2 = exp_norm_s2 + (round_carry_s2 ? 13'sd1 : 13'sd0);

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

    wire [63:0] product_next_s2 = any_zero_s1 ? add_zero_result_s1 : normal_result_s2;

    // valid for stage2 and output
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
    assign ovf_udf = vld_s2 && ( (ovf_s2 || udf_s2) && !any_zero_s1 );

    assign product_valid = vld_s2;


endmodule
