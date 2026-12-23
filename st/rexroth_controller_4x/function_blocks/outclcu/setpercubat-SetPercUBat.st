(* --- Interface --- *)
{attribute 'analysis' := '-62'}
METHOD SetPercUBat : BOOL
VAR_INPUT
	ratUBat_permil_u16 : UINT;
END_VAR
VAR
	setPercUBat_s : bds_outClcU_setPercUBat_ts;
END_VAR

(* --- Implementation --- *)
setPercUBat_s := bds_outClcU_setPercUBat(signal_e, ratUBat_permil_u16);
statusApi_e   := setPercUBat_s.statusApi_e;
SetPercUBat   := bds_outCmn_statusApi_te.bds_outCmn_ok_E = setPercUBat_s.statusApi_e;
