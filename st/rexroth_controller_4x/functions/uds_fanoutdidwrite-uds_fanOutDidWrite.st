(* --- Interface --- *)
/// Dispatches the write to matching handlers until one returns TRUE.
/// Non-zero registration flags prefilter on the XOR of the two DID bytes;
/// handlers must check the full DID.
FUNCTION uds_fanOutDidWrite
VAR_INPUT
	/// Active DID.
	activeDid_u16 : UINT;
	/// BDS request buffer that the write handler consumes.
	data_pu8 : POINTER TO BYTE;
END_VAR
VAR
	flags_u8 : BYTE  := TO_BYTE(SHR(activeDid_u16, 8)) XOR TO_BYTE(activeDid_u16);
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_UdsDidWrite;
END_VAR

(* --- Implementation --- *)
WHILE callbackFanoutHasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND (flagsHas = 0 OR (flagsHas AND flags_u8) <> 0) THEN
		IF itf.UdsDidWriteCallback(activeDid_u16, data_pu8) THEN
			EXIT;
		END_IF
	END_IF
END_WHILE
