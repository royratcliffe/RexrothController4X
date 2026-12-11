(* --- Interface --- *)
FUNCTION can_fanOutBusOff
VAR_INPUT
	chnl_e     : bds_can_Chnl_te;
	status_u16 : UINT;
END_VAR
VAR
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_CanBusOff;
END_VAR

(* --- Implementation --- *)
WHILE callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND (flagsHas = 0 OR ((flagsHas AND SHL(1, TO_INT(chnl_e))) <> 0)) THEN
		itf.CanBusOffCallback(chnl_e, status_u16);
	END_IF
END_WHILE
