(* --- Interface --- *)
METHOD CfgDither : BOOL
VAR_INPUT
	/// Dither frequency [Hz]
	ditherFrq_Hz_e : bds_outPwm_cfgDither_te;
	/// Dither amplitude [mA]
	ditherAmp_mA_u16 : UINT;
END_VAR
VAR
	ditherParams_s : bds_outPwm_ditherParams_ts := (ditherFrq_Hz_e := ditherFrq_Hz_e, ditherAmp_mA_u16 := ditherAmp_mA_u16);
	cfgDither_s    : bds_outPwm_cfgDither_ts;
END_VAR

(* --- Implementation --- *)
cfgDither_s := bds_outPwm_cfgDither(signal_e, ditherParams_s);
statusApi_e := cfgDither_s.statusApi_e;
CfgDither   := Ok;
