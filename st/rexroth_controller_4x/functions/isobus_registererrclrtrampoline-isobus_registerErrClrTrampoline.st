(* --- Interface --- *)
/// Registers the optional DM11 and DM3 notifications for one configured ISOBUS instance.
/// Call during initialisation in a trusted partition. Returns the BDS result unchanged.
/// Returns FALSE without calling BDS for an instance outside 1 through 10 or if both notifications are disabled.
{attribute 'analysis' := '-19, -76'}
FUNCTION isobus_registerErrClrTrampoline : BOOL
VAR_INPUT
	instanceNum_u8 : USINT;
	dm11_l         : BOOL := TRUE;
	dm3_l          : BOOL := TRUE;
END_VAR
VAR
	dm11_pf : POINTER TO BOOL;
	dm3_pf  : POINTER TO BOOL;
END_VAR

(* --- Implementation --- *)
IF NOT (dm11_l OR dm3_l) THEN
	isobus_registerErrClrTrampoline := FALSE;
	RETURN;
END_IF

CASE instanceNum_u8 OF
1:
	dm11_pf := ADR(isobus_trampolineDm11_1);
	dm3_pf  := ADR(isobus_trampolineDm3_1);
2:
	dm11_pf := ADR(isobus_trampolineDm11_2);
	dm3_pf  := ADR(isobus_trampolineDm3_2);
3:
	dm11_pf := ADR(isobus_trampolineDm11_3);
	dm3_pf  := ADR(isobus_trampolineDm3_3);
4:
	dm11_pf := ADR(isobus_trampolineDm11_4);
	dm3_pf  := ADR(isobus_trampolineDm3_4);
5:
	dm11_pf := ADR(isobus_trampolineDm11_5);
	dm3_pf  := ADR(isobus_trampolineDm3_5);
6:
	dm11_pf := ADR(isobus_trampolineDm11_6);
	dm3_pf  := ADR(isobus_trampolineDm3_6);
7:
	dm11_pf := ADR(isobus_trampolineDm11_7);
	dm3_pf  := ADR(isobus_trampolineDm3_7);
8:
	dm11_pf := ADR(isobus_trampolineDm11_8);
	dm3_pf  := ADR(isobus_trampolineDm3_8);
9:
	dm11_pf := ADR(isobus_trampolineDm11_9);
	dm3_pf  := ADR(isobus_trampolineDm3_9);
10:
	dm11_pf := ADR(isobus_trampolineDm11_10);
	dm3_pf  := ADR(isobus_trampolineDm3_10);
ELSE
	isobus_registerErrClrTrampoline := FALSE;
	RETURN;
END_CASE

IF NOT dm11_l THEN
	dm11_pf := 0;
END_IF

IF NOT dm3_l THEN
	dm3_pf := 0;
END_IF

isobus_registerErrClrTrampoline := bds_isobus_registerErrClrCbk(instanceNum_u8, dm11_pf, dm3_pf);
