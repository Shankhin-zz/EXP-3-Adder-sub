// gedit tb3.v
module tb3;
    reg A, B;
    wire Sum, Carry;
    wire Diff, Borrow;

    // Instantiate the Half Adder
    half_adder ha_uut (
        .A(A),
        .B(B),
        .Sum(Sum),
        .Carry(Carry)
    );

    // Instantiate the Half Subtractor
    half_subtractor hs_uut (
        .A(A),
        .B(B),
        .Diff(Diff),
        .Borrow(Borrow)
    );

    initial begin
        // ---- VCD dump setup ----
        $dumpfile("half_add_sub.vcd");   // name of the VCD file to be generated
        $dumpvars(0, tb3);                // dump all signals in this testbench hierarchy

        // ---- Apply all 4 input combinations ----
        $monitor("Time=%0t A=%b B=%b | Sum=%b Carry=%b | Diff=%b Borrow=%b",
                   $time, A, B, Sum, Carry, Diff, Borrow);
        A = 0; B = 0; #10;
        A = 0; B = 1; #10;
        A = 1; B = 0; #10;
        A = 1; B = 1; #10;

        #10 $finish;
    end
endmodule
