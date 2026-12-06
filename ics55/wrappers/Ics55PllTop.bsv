package Ics55PllTop;

// BSV blackbox wrapper for ICS55 PLL_TOP (PLL_V02p1) and 15 us startup lock timer.

interface Ics55PllRaw;
  (* always_ready, always_enabled, prefix = "" *)
  method Action ctrl((* port = "EN" *)     Bit#(1) en,
                     (* port = "BP" *)     Bit#(1) bp,
                     (* port = "N" *)      Bit#(8) n,
                     (* port = "SELECT" *) Bit#(1) sel,
                     (* port = "OD" *)     Bit#(2) od);
  interface Clock ckout1;
  interface Clock ckout2;
  interface Clock cktst;
endinterface

import "BVI" PLL_TOP =
module mkIcs55PllRaw(Ics55PllRaw);
  default_clock refclk(REFCLK);
  default_reset no_reset;

  method ctrl(EN, BP, N, SELECT, OD) enable((*inhigh*) en_unused);

  output_clock ckout1(CKOUT1);
  output_clock ckout2(CKOUT2);
  output_clock cktst(CKTST);

  schedule (ctrl) C (ctrl);
endmodule

interface Ics55PllLockTimer;
  method Action enable(Bool en);
  (* always_ready *) method Bool locked;
endinterface

module mkIcs55PllLockTimer#(Integer refMhz)(Ics55PllLockTimer);
  Integer lockCycles = 15 * refMhz;
  Reg#(UInt#(16)) cnt <- mkReg(0);
  Wire#(Bool) enW <- mkDWire(False);

  rule tick;
    if (!enW) cnt <= 0;
    else if (cnt < fromInteger(lockCycles)) cnt <= cnt + 1;
  endrule

  method Action enable(Bool en);
    enW <= en;
  endmethod
  method Bool locked = enW && (cnt >= fromInteger(lockCycles));
endmodule

endpackage
