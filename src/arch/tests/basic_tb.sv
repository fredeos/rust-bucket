module basic_tb ();
    logic [7:0][15:0] opts;
    logic [2:0] sel;
    logic [15:0] out;

    mux8_3 #(.WIDTH(16)) mux (
        .in(opts),
        .sel(sel),
        .y(out)
    );

    initial begin 
        $dumpfile("./gen/basic.vcd");
        $dumpvars(0, basic_tb);

        opts[0] = 16'd11;
        opts[1] = 16'd37;
        opts[2] = 16'd89;
        opts[3] = 16'd2;
        opts[4] = 16'd100;
        opts[5] = 16'd77;
        opts[6] = 16'd0;
        opts[7] = 16'd20;
        sel = 3'b010;

        #20;

        $display("Result: %0d", out);

        $finish;
    end
endmodule