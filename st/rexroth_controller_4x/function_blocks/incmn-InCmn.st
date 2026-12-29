(* --- Interface --- *)
/// Binds a connector-assigned input and polls its measurement while EN is TRUE.
{attribute 'analysis' := '-62'}
FUNCTION_BLOCK ABSTRACT InCmn
VAR_INPUT
	EN : BOOL := TRUE;
END_VAR
VAR_OUTPUT
	/// TRUE when the stored measurement status is bds_inCmn_ok_E.
	/// ENO can retain its value while EN is FALSE; it does not mark a fresh read.
	ENO : BOOL;
END_VAR
VAR
	/// Connector-assigned input signal identifier 
	signal_e : USINT;
	/// Measurement status
	status_e : bds_inCmn_status_te;
END_VAR

(* --- Implementation --- *)
IF EN THEN
	Get();
END_IF

ENO := bds_inCmn_status_te.bds_inCmn_ok_E = status_e;
