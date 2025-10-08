➢ DESIGN SOURCE

module binary_to_bcd (

input [7:0] binary, // 8-bit binary input

output [3:0] ones, // Ones digit

output [3:0] tens

);

Data flow modeling

assign tens = (binary / 10) % 10;

assign ones = binary % 10;

endmodule

➢ TESTBENCH SIMULATION SOURCE

module tb();

 reg [3:0] binary;

 wire [3:0] ones, tens;

 binary_to_bcd_gate uut (

 .binary(binary),

 .ones(ones),

 .tens(tens)

 );

 initial begin

 binary = 4'd0; #10;

 binary = 4'd5; #10;

 binary = 4'd9; #10;

 binary = 4'd10; #10;

 binary = 4'd15; #10;

 $stop;

 end

endmodule
