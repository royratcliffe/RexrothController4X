(* --- Interface --- *)
/// Resets output diagnostic faults and requests that the output be unlocked.
/// The fault must be cleared first; high-power outputs may require a two-second
/// reactivation wait after a hot short circuit or over-current fault.
METHOD RstErr
VAR_INPUT
END_VAR

(* --- Implementation --- *)
rstErr_s := bds_outDig_rstErr(signal_e);
