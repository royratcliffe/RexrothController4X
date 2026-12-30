(* --- Interface --- *)
/// Reports receipt of DM11 for this instance. BDS handles error clearing.
METHOD IsobusDm11Cbk
VAR_INPUT
	instanceNum_u8 : USINT;
END_VAR
