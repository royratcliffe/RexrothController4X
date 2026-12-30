(* --- Interface --- *)
/// Registers address-claim notifications for one configured ISOBUS instance (1 through 10).
/// Call before bds_isobus_initComm in a trusted partition.
/// Returns the BDS status, or the invalid-instance code if no trampoline exists.
{attribute 'analysis' := '-19, -76'}
FUNCTION isobus_registerCaAddrInfoTrampoline : UINT
VAR_INPUT
	instanceNum_u8 : USINT;
END_VAR
VAR
	callback_pf : POINTER TO UINT;
END_VAR

(* --- Implementation --- *)
CASE instanceNum_u8 OF
1:
	callback_pf := ADR(isobus_trampolineCaAddrInfo1);
2:
	callback_pf := ADR(isobus_trampolineCaAddrInfo2);
3:
	callback_pf := ADR(isobus_trampolineCaAddrInfo3);
4:
	callback_pf := ADR(isobus_trampolineCaAddrInfo4);
5:
	callback_pf := ADR(isobus_trampolineCaAddrInfo5);
6:
	callback_pf := ADR(isobus_trampolineCaAddrInfo6);
7:
	callback_pf := ADR(isobus_trampolineCaAddrInfo7);
8:
	callback_pf := ADR(isobus_trampolineCaAddrInfo8);
9:
	callback_pf := ADR(isobus_trampolineCaAddrInfo9);
10:
	callback_pf := ADR(isobus_trampolineCaAddrInfo10);
ELSE
	isobus_registerCaAddrInfoTrampoline := BDS_ISOBUS_RC_INV_INST_NUM_DU16;
	RETURN;
END_CASE

isobus_registerCaAddrInfoTrampoline := bds_isobus_registerCaAddrInfoCbk(instanceNum_u8, callback_pf);
