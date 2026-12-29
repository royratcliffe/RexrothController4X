(* --- Interface --- *)
/// Binds an output, applies pending diagnostic settings, and polls its status.
FUNCTION_BLOCK ABSTRACT OutCmn
VAR_INPUT
	/// Enables polling only; pending diagnostic changes take priority.
	EN : BOOL := TRUE;
END_VAR
VAR_OUTPUT
	/// TRUE when the stored API status is bds_outCmn_ok_E.
	ENO : BOOL;
END_VAR
VAR
	/// Connector-assigned signal name of the output
	signal_e : USINT;
	/// Requested and last successfully applied diagnostic parameters.
	/// BODAS uses disable polarity for these flags; Ena* methods invert ena_l.
	diagParam_as : ARRAY[1..2] OF bds_outCmn_diagParam_ts;
	/// Bit status information of the selected output pin
	statusDiag_b : bds_outCmn_statusDiag_tb;
	/// Status of the latest BDS call; only bds_outCmn_ok_E indicates success.
	statusApi_e : bds_outCmn_statusApi_te;
END_VAR

(* --- Implementation --- *)
(* Pending diagnostic changes take priority over Get() and are applied even when EN is FALSE.
   Commit the requested settings only on success; otherwise Cfg remains TRUE and retries. *)
IF Cfg THEN
	statusApi_e := CfgDiag(diagParam_as[1]);

	IF bds_outCmn_statusApi_te.bds_outCmn_ok_E = statusApi_e THEN
		diagParam_as[2] := diagParam_as[1];
	END_IF
ELSE
	IF EN THEN
		Get();
	END_IF
END_IF

(* EN gates polling only. When EN is FALSE and no configuration is pending,
   statusApi_e is retained, so ENO reports the last call's status, not EN. *)
ENO := bds_outCmn_statusApi_te.bds_outCmn_ok_E = statusApi_e;
