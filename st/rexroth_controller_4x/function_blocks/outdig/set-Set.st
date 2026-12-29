(* --- Interface --- *)
/// Requests the digital output state. TRUE means BDS accepted the request,
/// not that the physical output reached the requested state.
{attribute 'analysis' := '-62'}
METHOD Set : BOOL
VAR_INPUT
	flgEna_l : BOOL;
END_VAR
VAR
	set_s : bds_outDig_set_ts;
END_VAR

(* --- Implementation --- *)
set_s       := bds_outDig_set(signal_e, flgEna_l);
statusApi_e := set_s.statusApi_e;
Set         := bds_outCmn_statusApi_te.bds_outCmn_ok_E = set_s.statusApi_e;
