(* --- Interface --- *)
{attribute 'analysis' := '-62'}
METHOD CfgClc : BOOL
VAR_INPUT
	Kp_u16 : UINT;
	Ki_u16 : UINT;
END_VAR
VAR
	clcParams_s : bds_outClcU_clcParams_ts := (Kp_u16 := Kp_u16, Ki_u16 := Ki_u16);
	cfgClc_s    : bds_outClcU_cfgClc_ts;
END_VAR

(* --- Implementation --- *)
cfgClc_s    := bds_outClcU_cfgClc(signal_e, clcParams_s);
statusApi_e := cfgClc_s.statusApi_e;
CfgClc      := bds_outCmn_statusApi_te.bds_outCmn_ok_E = cfgClc_s.statusApi_e;
