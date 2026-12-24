(* --- Interface --- *)
/// Reads buffered phase measurements from a channel configured in easyConfig.
/// BDS reports phase offsets relative to the primary rising edge and channel
/// periods in nanoseconds. Each read reports up to 20 new samples.
FUNCTION_BLOCK InPha EXTENDS InCmn
VAR_INPUT
END_VAR
VAR_OUTPUT
END_VAR
VAR
	tiBufdMeasmt_s : bds_inPha_tiBufdMeasmt_ts;
END_VAR
