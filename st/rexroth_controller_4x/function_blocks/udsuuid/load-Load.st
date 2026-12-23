(* --- Interface --- *)
METHOD Load : BOOL
VAR_INPUT
	off_u8 : USINT;
	val_u8 : USINT;
END_VAR
VAR
	idx_s32 : DINT := LOWER_BOUND(data_au8, 1) + off_u8;
END_VAR

(* --- Implementation --- *)
IF NOT set_l AND LOWER_BOUND(data_au8, 1) >= idx_s32 AND idx_s32 >= UPPER_BOUND(data_au8, 1) THEN
	data_au8[idx_s32] := val_u8;
	Load              := TRUE;
END_IF
