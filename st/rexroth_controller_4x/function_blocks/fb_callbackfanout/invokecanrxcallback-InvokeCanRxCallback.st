(* --- Interface --- *)
METHOD InvokeCanRxCallback
VAR_INPUT
	chnl_e      : bds_can_Chnl_te;
	format_u8   : USINT;
	id_u32      : UDINT;
	numBytes_u8 : USINT;
	data_pau8   : POINTER TO USINT;
END_VAR
VAR
	opaque : USINT := 0;
	itfHas : __SYSTEM.IQueryInterface;
	itf    : I_BdsCanRxCallback;
END_VAR

(* --- Implementation --- *)
WHILE registeredInterfaces.HasNext(opaque, itf => itfHas) DO
	IF __QUERYINTERFACE(itfHas, itf) THEN
		itf.CanRxCallback(chnl_e, format_u8, id_u32, numBytes_u8, data_pau8);
	END_IF
END_WHILE
