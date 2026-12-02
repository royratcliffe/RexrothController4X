(* --- Interface --- *)
METHOD FanoutCanRx
VAR_INPUT
	chnl_e           : bds_can_Chnl_te;
	format_u8        : USINT;
	id_u32           : UDINT;
	numBytes_u8      : USINT;
	data_pau8        : POINTER TO USINT;
	callbackFanout_e : E_CallbackFanout;
END_VAR
VAR
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_BdsCanRxCallback;
END_VAR

(* --- Implementation --- *)
WHILE registeredInterfaces.HasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND flagsHas = TO_BYTE(callbackFanout_e) THEN
		itf.CanRxCallback(chnl_e, format_u8, id_u32, numBytes_u8, data_pau8);
	END_IF
END_WHILE
