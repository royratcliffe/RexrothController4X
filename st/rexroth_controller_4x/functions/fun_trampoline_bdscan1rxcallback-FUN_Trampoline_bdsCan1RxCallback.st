(* --- Interface --- *)
FUNCTION FUN_Trampoline_bdsCan1RxCallback
VAR_INPUT
	format_u8   : USINT;
	id_u32      : UDINT;
	numBytes_u8 : USINT;
	data_pau8   : POINTER TO USINT;
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
g_CallbackFanout_fb.FanoutCanRx(bds_can_Chnl_te.BDS_CAN_1_D,
	                            format_u8,
	                            id_u32,
	                            numBytes_u8,
	                            data_pau8,
	                            E_CallbackFanout.CAN1_RX_E);
