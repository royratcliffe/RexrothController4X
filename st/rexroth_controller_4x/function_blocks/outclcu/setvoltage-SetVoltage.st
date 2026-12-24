(* --- Interface --- *)
/// Requests an absolute voltage setpoint and returns TRUE on BDS success.
/// BDS accepts 0 to 10000 mV for AOV and 0 to 27000 mV for PVG. For a
/// non-zero PVG request, the controller limits the internal setpoint to
/// 25% to 75% of actual battery voltage without reporting the clamp.
{attribute 'analysis' := '-62'}
METHOD SetVoltage : BOOL
VAR_INPUT
	/// Requested voltage in millivolts; zero switches off the output.
	u_mV_u16 : UINT;
END_VAR
VAR
	setVoltage_s : bds_outClcU_setVoltage_ts;
END_VAR

(* --- Implementation --- *)
setVoltage_s := bds_outClcU_setVoltage(signal_e, u_mV_u16);
statusApi_e  := setVoltage_s.statusApi_e;
SetVoltage   := bds_outCmn_statusApi_te.bds_outCmn_ok_E = setVoltage_s.statusApi_e;
