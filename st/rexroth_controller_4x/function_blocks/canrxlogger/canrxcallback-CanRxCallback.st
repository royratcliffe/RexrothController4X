(* --- Interface --- *)
{attribute 'analysis' := '-76'}
METHOD CanRxCallback
VAR_INPUT
	chnl_e      : bds_can_Chnl_te;
	format_u8   : USINT;
	id_u32      : UDINT;
	numBytes_u8 : USINT;
	data_pau8   : POINTER TO USINT;
END_VAR
VAR
	channel : DINT;
END_VAR

(* --- Implementation --- *)
CASE chnl_e OF
bds_can_Chnl_te.BDS_CAN_1_D: channel := 1;
bds_can_Chnl_te.BDS_CAN_2_D: channel := 2;
bds_can_Chnl_te.BDS_CAN_3_D: channel := 3;
bds_can_Chnl_te.BDS_CAN_4_D: channel := 4;
ELSE
	RETURN;
END_CASE

callbackCounters_u32[channel] := callbackCounters_u32[channel] + 1;
