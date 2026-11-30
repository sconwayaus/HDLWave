// M3 clock and five-state example. Preserve trailing waveform spaces.
module m3_example;
// @hdlwave-begin
//             ┌───┐   ┌───┐   ┌───┐
// clk         │   │   │   │   │   │
//         ────┘   └───┘   └───┘   └
//             ┌───┐
// control     │   └┄┄┄????XXXX┐
//         ────┘               └────
// @hdlwave-end
endmodule
