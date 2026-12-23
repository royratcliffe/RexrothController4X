(* --- Interface --- *)
FUNCTION can_chnlOrdinal : BOOL
VAR_INPUT
	chnl_e : bds_can_Chnl_te;
END_VAR
VAR_OUTPUT
	ordinal_u8 : USINT;
END_VAR
VAR
	hasCardinal_l : BOOL;
	cardinal_u8   : USINT;
END_VAR

(* --- Implementation --- *)
hasCardinal_l := can_chnlCardinal(chnl_e, cardinal_u8 => cardinal_u8);

IF hasCardinal_l THEN
	ordinal_u8 := 1 + cardinal_u8;
END_IF

can_chnlOrdinal := hasCardinal_l;
