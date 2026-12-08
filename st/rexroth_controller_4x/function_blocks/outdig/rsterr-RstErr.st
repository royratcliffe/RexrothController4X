(* --- Interface --- *)
/// Resets output diagnostic faults and requests that the output be unlocked.
/// After a hot short circuit or over-current fault, BDS keeps a high-power
/// output locked for a two-second reactivation period. This method does not
/// wait for the timer.
///
/// Poll `bds_outDig_get`. On a successful read, a TRUE value for
/// `statusDiag_b.stReacvnTmrNotElapsed_b1` means the wait is still active.
/// Call this method once the bit is FALSE and the underlying fault has cleared.
/// After a successful over-current reset, use `bds_outDig_set` to switch the
/// output on again if needed; the reset alone does not switch it on.
METHOD RstErr
VAR_INPUT
END_VAR

(* --- Implementation --- *)
IF outDig_e <> OutDig_te.rstErr_E THEN
	rstErr_s := bds_outDig_rstErr(signal_e);
	outDig_e := OutDig_te.rstErr_E;
END_IF
