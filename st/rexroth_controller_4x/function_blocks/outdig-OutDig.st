(* --- Interface --- *)
/// Controls a BODAS digital output and its diagnostic configuration.
/// Initialise with the connector-assigned output signal using `signal_u8`.
{attribute 'analysis' := '-62'}
FUNCTION_BLOCK OutDig
VAR_INPUT
END_VAR
VAR_OUTPUT
END_VAR
VAR
	/// Connector-assigned signal name of the output.
	signal_e : USINT;
	outDig_e : OutDig_te := OutDig_te.cfgDiag_E;
	/// Requested output state, refreshed from the BDS status after execution.
	ena_l       : BOOL;
	diagParam_s : bds_outCmn_diagParam_ts;
	cfgDiag_s   : bds_outDig_cfgDiag_ts;
	set_s       : bds_outDig_set_ts;
	get_s       : bds_outDig_get_ts;
	rstErr_s    : bds_outDig_rstErr_ts;
END_VAR
VAR_TEMP
	flgEna_l : BOOL;
END_VAR

(* --- Implementation --- *)
CASE outDig_e OF
OutDig_te.cfgDiag_E: cfgDiag_s := bds_outDig_cfgDiag(signal_e, diagParam_s);
	outDig_e                   := OutDig_te.get_E;
OutDig_te.set_E: IF ena_l <> get_s.stFlgEna_l THEN
		FlgEna   := ena_l;
		outDig_e := OutDig_te.get_E;
	END_IF
OutDig_te.get_E: IF ena_l <> FlgEna THEN
		outDig_e := OutDig_te.set_E;
	END_IF
OutDig_te.rstErr_E: flgEna_l := FlgEna;

	IF get_s.statusDiag_b.stReacvnTmrNotElapsed_b1 = 0 THEN
		outDig_e := OutDig_te.get_E;
	END_IF
END_CASE
