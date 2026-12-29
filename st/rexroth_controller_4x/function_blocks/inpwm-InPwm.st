(* --- Interface --- *)
/// Reads a frequency input configured in easyConfig through bds_inPwm_getFrq.
/// BDS reports frequencies from 10 to 200000 dHz. Use a trusted partition;
/// this block does not call the FFI variant.
{attribute 'analysis' := '-62'}
FUNCTION_BLOCK InPwm EXTENDS InCmn
VAR_INPUT
END_VAR
VAR_OUTPUT
	/// Pulse-count delta modulo 32768. A failed read can replace the baseline.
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
	(* The pulse counter has 15-bits of resolution only. A transition
	   from 32,767 to 0 represents one pulse. Consequently, compute the
	   delta modulo 32,768 so that the per-cycle pulse count remains
	   correct across the rollover. *)
	IF cntPls_u32 >= cntPlsWas_u32 THEN
		cntPlsPerCyc_u32 := cntPls_u32 - cntPlsWas_u32;
	ELSE
		cntPlsPerCyc_u32 := 32768 - cntPlsWas_u32 + cntPls_u32;
	END_IF
END_IF

ENO := ok_l;
