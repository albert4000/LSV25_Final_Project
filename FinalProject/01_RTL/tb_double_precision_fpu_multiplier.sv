`timescale 1ns/1ps

module tb_double_precision_fpu_multiplier_2stage;

  reg         clk;
  reg         reset;
  reg         enable;
  reg  [63:0] operand1;
  reg  [63:0] operand2;
  wire [63:0] product;
  wire        ovf_udf;
  wire        product_valid;

  double_precision_fpu_multiplier_2stage dut (
    .clk          (clk),
    .reset        (reset),
    .enable       (enable),
    .operand1     (operand1),
    .operand2     (operand2),
    .product      (product),
    .ovf_udf      (ovf_udf),
    .product_valid(product_valid)
  );

  initial clk = 1'b0;
  always #5 clk = ~clk;

  function automatic [63:0] dbl_to_bits(input real r);
    dbl_to_bits = $realtobits(r);
  endfunction

  function automatic real bits_to_dbl(input [63:0] b);
    bits_to_dbl = $bitstoreal(b);
  endfunction

  function automatic bit is_normal_finite_nonzero(input [63:0] b);
    reg [10:0] e;
    begin
      e = b[62:52];
      is_normal_finite_nonzero = (e != 11'd0) && (e != 11'h7FF);
    end
  endfunction

  // Drive helper: apply inputs safely on negedge, pulse enable for 1 cycle
  task automatic launch_one(input [63:0] a, input [63:0] b);
    begin
      @(negedge clk);
      operand1 = a;
      operand2 = b;
      enable   = 1'b1;

      @(negedge clk);
      enable   = 1'b0;
    end
  endtask

  task automatic apply_and_check(
      input [63:0] a,
      input [63:0] b,
      input string name
  );
    reg  [63:0] exp_bits;
    reg  [63:0] exp_zero;
    real ar, br, cr;
    reg         a_is_zero, b_is_zero;
    begin
      a_is_zero = (a[62:0] == 63'd0);
      b_is_zero = (b[62:0] == 63'd0);

      // launch transaction
      launch_one(a, b);

      // For your adder-style vld pipeline: product_valid pulses at +1 posedge.
      @(posedge clk); // this is the +1 posedge (one cycle after the launch posedge)
      #1;             // wait for NBA updates

      if (product_valid !== 1'b1) begin
        $display("FAIL [%s]: expected product_valid=1 at +1, got %b", name, product_valid);
        $display("  a=%h b=%h product=%h ovf_udf=%b", a, b, product, ovf_udf);
        $stop;
      end

      if (a_is_zero || b_is_zero) begin
        exp_zero = {(a[63]^b[63]), 11'd0, 52'd0};
        if (product !== exp_zero) begin
          $display("FAIL [%s] ZERO CASE:", name);
          $display("  a=%h", a);
          $display("  b=%h", b);
          $display("  got=%h", product);
          $display("  exp=%h", exp_zero);
          $display("  ovf_udf=%b product_valid=%b", ovf_udf, product_valid);
          $stop;
        end else begin
          $display("PASS [%s] ZERO CASE: product=%h", name, product);
        end
      end else begin
        if (!is_normal_finite_nonzero(a) || !is_normal_finite_nonzero(b)) begin
          $display("SKIP [%s] (input not normal finite): a=%h b=%h", name, a, b);
        end else begin
          ar = bits_to_dbl(a);
          br = bits_to_dbl(b);
          cr = ar * br;
          exp_bits = dbl_to_bits(cr);

          // skip if reference becomes Inf/NaN or subnormal/zero exponent (unsupported)
          if (exp_bits[62:52] == 11'h7FF || exp_bits[62:52] == 11'h000) begin
            $display("SKIP [%s] (reference unsupported): a=%h b=%h ref=%h",
                     name, a, b, exp_bits);
          end else if (product !== exp_bits) begin
            $display("FAIL [%s]:", name);
            $display("  a=%h (%f)", a, ar);
            $display("  b=%h (%f)", b, br);
            $display("  got=%h (%f)", product, bits_to_dbl(product));
            $display("  exp=%h (%f)", exp_bits, cr);
            $display("  ovf_udf=%b product_valid=%b", ovf_udf, product_valid);
            $stop;
          end else begin
            $display("PASS [%s]: a=%f b=%f -> product=%h (%f)",
                     name, ar, br, product, bits_to_dbl(product));
          end
        end
      end

      // optional: ensure valid drops next cycle (bubble)
      @(posedge clk);
      #1;
      if (product_valid !== 1'b0) begin
        $display("FAIL [%s]: expected product_valid=0 at +2, got %b", name, product_valid);
        $stop;
      end
    end
  endtask

  function automatic [63:0] rand_normal();
    reg sign;
    reg [10:0] exp;
    reg [51:0] frac;
    begin
      sign = $urandom_range(0,1);
      exp  = $urandom_range(1,2046);
      frac = { $urandom(), $urandom() }[51:0];
      rand_normal = {sign, exp, frac};
    end
  endfunction

  task automatic check_latency_1cycle(input string name);
    begin
      launch_one(dbl_to_bits(1.5), dbl_to_bits(1.25));

      // +1
      @(posedge clk); #1;
      if (product_valid !== 1'b1) begin
        $display("FAIL [%s] latency: product_valid not asserted at +1", name);
        $stop;
      end

      // +2
      @(posedge clk); #1;
      if (product_valid !== 1'b0) begin
        $display("FAIL [%s] latency: product_valid did not deassert at +2", name);
        $stop;
      end

      $display("PASS [%s] latency looks like +1 (adder-style vld pipeline)", name);
    end
  endtask

  initial begin
    reset    = 1'b0;
    enable   = 1'b0;
    operand1 = 64'd0;
    operand2 = 64'd0;

    repeat (2) @(posedge clk);
    reset = 1'b1;

    check_latency_1cycle("pipe_latency");

    apply_and_check(64'h0000_0000_0000_0000, dbl_to_bits(3.0),  "0 * 3.0");
    apply_and_check(dbl_to_bits(3.0), 64'h0000_0000_0000_0000,  "3.0 * 0");
    apply_and_check(64'h8000_0000_0000_0000, dbl_to_bits(2.0),  "-0 * 2.0");
    apply_and_check(dbl_to_bits(-2.0), 64'h0000_0000_0000_0000, "-2.0 * +0");

    apply_and_check(dbl_to_bits(1.5),  dbl_to_bits(1.25), "1.5 * 1.25");
    apply_and_check(dbl_to_bits(-1.5), dbl_to_bits(1.25), "-1.5 * 1.25");

    begin : rand_tests
      integer i;
      reg [63:0] a, b;
      for (i = 0; i < 200; i = i + 1) begin
        a = rand_normal();
        b = rand_normal();
        apply_and_check(a, b, $sformatf("rand_%0d", i));
      end
    end

    $display("ALL TESTS PASSED");
    $finish;
  end

endmodule
