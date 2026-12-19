(* --- Interface --- *)
METHOD CfgSig
VAR_INPUT
	/// Connector-assigned signal identifier of the output to control
	signal_e : USINT;
END_VAR

(* --- Implementation --- *)
THIS^.signal_e := signal_e;
