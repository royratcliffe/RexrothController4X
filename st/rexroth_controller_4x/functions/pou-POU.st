(* --- Interface --- *)
FUNCTION POU : bds_outCmn_statusApi_te
VAR_INPUT
	/// Connector-assigned signal name of the output.
	signal_e : USINT;
END_VAR
VAR
	cfgDiag_s : bds_outDig_cfgDiag_ts;
END_VAR

(* --- Implementation --- *)
cfgDiag_s := bds_outDig_cfgDiag(signal_e, diagParam_inhibit_s);
POU       := cfgDiag_s.statusApi_e;
