(* --- Interface --- *)
FUNCTION can_trampolineBusOff2
VAR_INPUT
	status_u16 : UINT;
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
can_fanOutBusOff(bds_can_Chnl_te.BDS_CAN_2_D, status_u16);
