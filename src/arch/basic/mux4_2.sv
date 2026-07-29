module mux4_2 #(
    parameter WIDTH = 1 // width (bits) of the input and output signals
)(
    input  logic [3:0][WIDTH-1:0] in,
    input  logic [1:0] sel,
    output logic [WIDTH-1:0] y
);

    logic [WIDTH-1:0] y1, y2;

    mux2_1 #(.WIDTH(WIDTH)) mux1 (
        .a(in[0]),
        .b(in[1]),
        .sel(sel[0]),
        .y(y1)
    );

    mux2_1 #(.WIDTH(WIDTH)) mux2 (
        .a(in[2]),
        .b(in[3]),
        .sel(sel[0]),
        .y(y2)
    );

    assign y = sel[1] ? y2 : y1;

endmodule