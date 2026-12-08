(* --- Interface --- *)
/// Stores the connector-assigned output signal for this instance.
METHOD FB_Init : BOOL
VAR_INPUT
	bInitRetains : BOOL;
	bInCopyCode  : BOOL;
	/// Connector-assigned signal identifier of the output to control.
	signal_u8    : USINT;
END_VAR

(* --- Implementation --- *)
signal_e := signal_u8;
