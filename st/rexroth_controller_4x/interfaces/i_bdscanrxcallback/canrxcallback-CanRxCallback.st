(* --- Interface --- *)
METHOD CanRxCallback
VAR_INPUT
	chnl_e      : bds_can_Chnl_te;
	format_u8   : USINT;
	id_u32      : UDINT;
	numBytes_u8 : USINT;
	data_pau8   : POINTER TO USINT;
END_VAR
