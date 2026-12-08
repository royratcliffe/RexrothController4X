(* --- Interface --- *)
/// Controls a BODAS digital output and its diagnostic configuration.
/// Initialise with the connector-assigned output signal using `signal_u8`.
FUNCTION_BLOCK OutDig
VAR_INPUT
END_VAR
VAR_OUTPUT
	/// Status returned by the diagnostic-configuration call.
	statusCfgDiag_e : bds_outCmn_statusApi_te;
	/// Status returned by the output-state set call.
	statusSet_e     : bds_outCmn_statusApi_te;
	/// Status returned by the output-state and diagnostic read call.
	statusGet_e     : bds_outCmn_statusApi_te;
END_VAR
VAR
	/// Connector-assigned signal name of the output.
	signal_e    : USINT;
	/// Applies the diagnostic configuration on the next function-block execution.
	cfgDiag_l   : BOOL := TRUE;
	/// Requested output state, refreshed from the BDS status after execution.
	ena_l       : BOOL;
	diagParam_s : bds_outCmn_diagParam_ts;
	cfgDiag_s   : bds_outDig_cfgDiag_ts;
	set_s       : bds_outDig_set_ts;
	get_s       : bds_outDig_get_ts;
	rstErr_s    : bds_outDig_rstErr_ts;
END_VAR

(* --- Implementation --- *)
IF cfgDiag_l THEN
	cfgDiag_s := bds_outDig_cfgDiag(signal_e, diagParam_s);
	cfgDiag_l := FALSE;
END_IF

IF ena_l <> get_s.stFlgEna_l THEN
	FlgEna := ena_l;
END_IF

ena_l           := FlgEna;
statusCfgDiag_e := cfgDiag_s.statusApi_e;
statusSet_e     := set_s.statusApi_e;
statusGet_e     := get_s.statusApi_e;
