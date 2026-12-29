(* --- Interface --- *)
/// Sets a PVG (proportional voltage output) target as a fraction of the
/// actual battery voltage. For example, 500 requests 12 V with a 24 V supply.
/// The output requires an external load. Returns TRUE on BDS success.
{attribute 'analysis' := '-62'}
METHOD SetPercUBat : BOOL
VAR_INPUT
	/// Ratio in parts per thousand: 0 switches off the output; 250 to 750
	/// requests 25% to 75% of battery voltage.
	ratUBat_permil_u16 : UINT;
END_VAR
VAR
	setPercUBat_s : bds_outClcU_setPercUBat_ts;
END_VAR

(* --- Implementation --- *)
setPercUBat_s := bds_outClcU_setPercUBat(signal_e, ratUBat_permil_u16);
statusApi_e   := setPercUBat_s.statusApi_e;
SetPercUBat   := bds_outCmn_statusApi_te.bds_outCmn_ok_E = setPercUBat_s.statusApi_e;
