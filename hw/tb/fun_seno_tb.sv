`timescale 1ns / 100ps
module tb;

import "DPI-C" function real seno (input real x);


real angulo = 3.1415/2 ;
real resultado;

initial begin
resultado = seno(angulo);
$display("El seno de %f es %f", angulo, resultado);

end

  initial begin
    $timeformat(-9, 1, "ns", 10);
    $fsdbDumpvars;                // Synopsys VCS
  end

endmodule