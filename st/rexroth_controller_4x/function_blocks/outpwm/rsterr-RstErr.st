(* --- Interface --- *)
{attribute 'analysis' := '-62'}
/// Resets output diagnostic faults and requests that the output be unlocked.
/// After a hot short circuit or over-current fault, BDS keeps a high-power
/// output locked for a two-second reactivation period. This method does not
/// wait for the timer.
///
/// Poll `bds_outPwm_get`. On a successful read, a TRUE value for
/// `statusDiag_b.stReacvnTmrNotElapsed_b1` means the wait is still active.
/// Call this method once the bit is FALSE and the underlying fault has cleared.
/// After a successful over-current reset, use `SetCurrent` or `SetDutyCycle`,
/// as appropriate for the configured mode, if the output needs to be restarted.
METHOD RstErr : BOOL
VAR_INPUT
END_VAR
VAR
	rstErr_s : bds_outPwm_rstErr_ts;
END_VAR

(* --- Implementation --- *)
rstErr_s    := bds_outPwm_rstErr(signal_e);
statusApi_e := rstErr_s.statusApi_e;
RstErr      := bds_outCmn_statusApi_te.bds_outCmn_ok_E = rstErr_s.statusApi_e;
