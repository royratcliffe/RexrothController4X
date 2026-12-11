(* --- Interface --- *)
METHOD CanRxCallback
VAR_INPUT
	chnl_e      : bds_can_Chnl_te;
	format_u8   : USINT;
	id_u32      : UDINT;
	numBytes_u8 : USINT;
	data_pau8   : POINTER TO USINT;
END_VAR
VAR
	ordinal_u8 : USINT;
END_VAR

(* --- Implementation --- *)
IF can_chnlOrdinal(chnl_e, ordinal_u8 => ordinal_u8) THEN
	IF LOWER_BOUND(callbackCounters_u32, 1) <= ordinal_u8 AND ordinal_u8 <= UPPER_BOUND(callbackCounters_u32, 1) THEN
		callbackCounters_u32[ordinal_u8] := callbackCounters_u32[ordinal_u8] + 1;
	END_IF
END_IF
