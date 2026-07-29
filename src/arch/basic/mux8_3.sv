module mux8_3 #(
    parameter WIDTH = 1 // width (bits) of the input and output signals
)(
    input  logic [7:0][WIDTH-1:0] in,
    input  logic [2:0] sel,
    output logic [WIDTH-1:0] y
);

    logic [WIDTH-1:0] y1, y2;

    mux4_2 #(.WIDTH(WIDTH)) mux1 (
        .in(in[3:0]),
        .sel(sel[1:0]),
        .y(y1)
    );

    mux4_2 #(.WIDTH(WIDTH)) mux2 (
        .in(in[7:4]),
        .sel(sel[1:0]),
        .y(y2)
    );

    assign y = sel[2] ? y2 : y1;
endmodule