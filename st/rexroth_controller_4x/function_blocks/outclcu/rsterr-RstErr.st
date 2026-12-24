(* --- Interface --- *)
/// Asks BDS to reset the diagnostic fault and reactivate the voltage output.
/// Requires a trusted partition and returns TRUE on BDS success.
{attribute 'analysis' := '-62'}
METHOD RstErr : BOOL
VAR
	rstErr_s : bds_outClcU_rstErr_ts;
END_VAR

(* --- Implementation --- *)
rstErr_s    := bds_outClcU_rstErr(signal_e);
statusApi_e := rstErr_s.statusApi_e;
RstErr      := bds_outCmn_statusApi_te.bds_outCmn_ok_E = rstErr_s.statusApi_e;
