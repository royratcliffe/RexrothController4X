(* --- Interface --- *)
FUNCTION can_fanOutRx
VAR_INPUT
	chnl_e           : bds_can_Chnl_te;
	format_u8        : USINT;
	id_u32           : UDINT;
	numBytes_u8      : USINT;
	data_pau8        : POINTER TO USINT;
END_VAR
VAR
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_CanRx;
END_VAR

(* --- Implementation --- *)
WHILE callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND (flagsHas = 0 OR ((flagsHas AND SHL(1, TO_INT(chnl_e))) <> 0)) THEN
		itf.CanRxCallback(chnl_e, format_u8, id_u32, numBytes_u8, data_pau8);
	END_IF
END_WHILE
