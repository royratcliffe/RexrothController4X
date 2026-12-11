(* --- Interface --- *)
FUNCTION can_chnlCardinal : BOOL
VAR_INPUT
	chnl_e : bds_can_Chnl_te;
END_VAR
VAR_OUTPUT
	cardinal_u8 : USINT;
END_VAR

(* --- Implementation --- *)
can_chnlCardinal := TRUE;

CASE chnl_e OF
bds_can_Chnl_te.BDS_CAN_1_D: cardinal_u8        := 0;
bds_can_Chnl_te.BDS_CAN_2_D: cardinal_u8        := 1;
bds_can_Chnl_te.BDS_CAN_3_D: cardinal_u8        := 2;
bds_can_Chnl_te.BDS_CAN_4_D: cardinal_u8        := 3;
bds_can_Chnl_te.BDS_CAN_NBR_E: can_chnlCardinal := FALSE;
ELSE
	can_chnlCardinal := FALSE;
END_CASE
