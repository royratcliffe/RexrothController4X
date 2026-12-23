(* --- Interface --- *)
{attribute 'analysis' := '-62'}
METHOD SetVoltage : BOOL
VAR_INPUT
	u_mV_u16 : UINT;
END_VAR
VAR
	setVoltage_s : bds_outClcU_setVoltage_ts;
END_VAR

(* --- Implementation --- *)
setVoltage_s := bds_outClcU_setVoltage(signal_e, u_mV_u16);
statusApi_e  := setVoltage_s.statusApi_e;
SetVoltage   := bds_outCmn_statusApi_te.bds_outCmn_ok_E = setVoltage_s.statusApi_e;
