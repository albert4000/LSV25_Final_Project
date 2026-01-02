`timescale 1ns/1ps

module tb_double_precision_fpu_adder_2stage;

  reg         clk;
  reg         reset;
  reg         enable;
  reg  [63:0] operand1;
  reg  [63:0] operand2;
  wire [63:0] product;
  wire        ovf_udf;
  wire        product_valid;

  double_precision_fpu_adder_2stage dut (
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
  always #5 clk = ~clk;  // 100MHz

  function automatic [63:0] dbl_to_bits(input real r);
    dbl_to_bits = $realtobits(r);
  endfunction

  function automatic real bits_to_dbl(input [63:0] b);
    bits_to_dbl = $bitstoreal(b);
  endfunction

  function automatic bit is_zero(input [63:0] b);
    is_zero = (b[62:0] == 63'd0);
  endfunction

  function automatic bit is_inf_or_nan(input [63:0] b);
    is_inf_or_nan = (b[62:52] == 11'h7FF);
  endfunction

  function automatic bit is_subnormal(input [63:0] b);
    is_subnormal = (b[62:52] == 11'd0) && (b[51:0] != 52'd0);
  endfunction

  function automatic bit is_normal(input [63:0] b);
    is_normal = (b[62:52] != 11'd0) && (b[62:52] != 11'h7FF);
  endfunction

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

  // ------------------------------------------------------------
  // apply_and_check (VALID-BASED)
  // - Drive inputs on negedge
  // - Hold enable=1 across a posedge (deassert on next negedge)
  // - Then WAIT for product_valid
  // ------------------------------------------------------------
  task automatic apply_and_check(
      input [63:0] a,
      input [63:0] b,
      input string name
  );
    reg  [63:0] exp_bits;
    real ar, br, cr;
    begin
      // Setup away from posedge
      @(negedge clk);
      operand1 = a;
      operand2 = b;
      enable   = 1'b1;

      // Keep enable high across one posedge, then drop on next negedge
      @(negedge clk);
      enable   = 1'b0;

      // Wait until DUT says output is valid
      wait (product_valid === 1'b1);
      #1;

      $display("DBG [%s] t=%0t product_valid=1 product=%h ovf_udf=%b",
               name, $time, product, ovf_udf);

      // ----------------------------
      // Checks (your original logic)
      // ----------------------------
      if (is_zero(a) && is_normal(b)) begin
        if (product !== b) begin
          $display("FAIL [%s] 0 + normal:", name);
          $display("  a=%h (+/-0)", a);
          $display("  b=%h (%e)", b, bits_to_dbl(b));
          $display("  got=%h (%e)", product, bits_to_dbl(product));
          $display("  exp=%h (%e)", b, bits_to_dbl(b));
          $display("  ovf_udf=%b", ovf_udf);
          $stop;
        end else begin
          $display("PASS [%s] 0 + normal: got=%h (%e)", name, product, bits_to_dbl(product));
        end
      end else if (is_zero(b) && is_normal(a)) begin
        if (product !== a) begin
          $display("FAIL [%s] normal + 0:", name);
          $display("  a=%h (%e)", a, bits_to_dbl(a));
          $display("  b=%h (+/-0)", b);
          $display("  got=%h (%e)", product, bits_to_dbl(product));
          $display("  exp=%h (%e)", a, bits_to_dbl(a));
          $display("  ovf_udf=%b", ovf_udf);
          $stop;
        end else begin
          $display("PASS [%s] normal + 0: got=%h (%e)", name, product, bits_to_dbl(product));
        end
      end else begin
        ar = bits_to_dbl(a);
        br = bits_to_dbl(b);
        cr = ar + br;
        exp_bits = dbl_to_bits(cr);

        if (is_inf_or_nan(exp_bits)) begin
          $display("SKIP [%s] (reference Inf/NaN): a=%h b=%h", name, a, b);
        end else if (is_subnormal(exp_bits)) begin
          $display("SKIP [%s] (reference subnormal): a=%h b=%h exp=%h", name, a, b, exp_bits);
        end else if (!is_normal(exp_bits) && !is_zero(exp_bits)) begin
          $display("SKIP [%s] (reference not normal/zero): a=%h b=%h exp=%h", name, a, b, exp_bits);
        end else begin
          if (product !== exp_bits) begin
            $display("FAIL [%s]:", name);
            $display("  a=%h (%e)", a, ar);
            $display("  b=%h (%e)", b, br);
            $display("  got=%h (%e)", product, bits_to_dbl(product));
            $display("  exp=%h (%e)", exp_bits, cr);
            $display("  ovf_udf=%b", ovf_udf);
            $stop;
          end else begin
            $display("PASS [%s]: a=%e b=%e -> product=%h (%e)",
                     name, ar, br, product, bits_to_dbl(product));
          end
        end
      end

      // spacing: wait one cycle so product_valid can drop / next txn clean
      @(posedge clk);
    end
  endtask

  initial begin
    reset    = 1'b0;
    enable   = 1'b0;
    operand1 = 64'd0;
    operand2 = 64'd0;

    repeat (2) @(posedge clk);
    reset = 1'b1;
    @(posedge clk);

    apply_and_check(64'h0000_0000_0000_0000, dbl_to_bits(3.0),  "0 + 3.0");
    apply_and_check(dbl_to_bits(3.0), 64'h0000_0000_0000_0000,  "3.0 + 0");
    apply_and_check(64'h8000_0000_0000_0000, dbl_to_bits(2.0),  "-0 + 2.0");
    apply_and_check(dbl_to_bits(-2.0), 64'h0000_0000_0000_0000, "-2.0 + +0");

    apply_and_check(dbl_to_bits(1.5),  dbl_to_bits(1.25), "1.5 + 1.25");
    apply_and_check(dbl_to_bits(-1.5), dbl_to_bits(1.25), "-1.5 + 1.25");
    apply_and_check(dbl_to_bits(2.0),  dbl_to_bits(-2.0), "2.0 + -2.0 (may be +0)");
    apply_and_check(dbl_to_bits(0.75), dbl_to_bits(0.5),  "0.75 + 0.5");

    begin : rand_tests
      integer i;
      reg [63:0] a, b;
      for (i = 0; i < 500; i = i + 1) begin
        a = rand_normal();
        b = rand_normal();
        apply_and_check(a, b, $sformatf("rand_%0d", i));
      end
    end

    $display("ALL TESTS COMPLETED");
    $finish;
  end

endmodule
