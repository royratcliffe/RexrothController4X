(* --- Interface --- *)
{attribute 'analysis' := '-62'}
FUNCTION_BLOCK InPwm EXTENDS InCmn
VAR_INPUT
END_VAR
VAR_OUTPUT
	cntPlsPerCyc_u32 : UDINT;
END_VAR
VAR
	/// Input frequency in 0.1 Hz
	frq_dHz_u32 : UDINT;
	/// Duty cycle in "per mil" units
	dutyCyc_permil_u16 : UINT;
	/// Pulses received (15 bit counter)
	cntPls_u32 : UDINT;
END_VAR
VAR_TEMP
	ok_l          : BOOL;
	cntPlsWas_u32 : UDINT;
END_VAR

(* --- Implementation --- *)
IF NOT EN THEN
	RETURN;
END_IF

cntPlsWas_u32 := cntPls_u32;
SUPER^();
ok_l := bds_inCmn_status_te.bds_inCmn_ok_E = status_e;

IF ok_l THEN
	cntPlsPerCyc_u32 := cntPls_u32 - cntPlsWas_u32;
END_IF

ENO := ok_l;
