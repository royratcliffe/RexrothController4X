(* --- Interface --- *)
/// Reports receipt of DM3 for this instance. BDS handles error clearing.
METHOD IsobusDm3Cbk
VAR_INPUT
	instanceNum_u8 : USINT;
END_VAR
