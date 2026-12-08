(* --- Interface --- *)
METHOD FB_Init : BOOL
VAR_INPUT
	bInitRetains : BOOL;
	bInCopyCode  : BOOL;
	signal_u8    : USINT;
END_VAR

(* --- Implementation --- *)
signal_e := signal_u8;
