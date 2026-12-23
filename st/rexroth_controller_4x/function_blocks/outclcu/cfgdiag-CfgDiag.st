(* --- Interface --- *)
/// Does not configure the diagnostic parameters for the closed-loop controller.
/// The BODAS framework does not provide functionality to configure these parameters
/// for closed-loop outputs.
METHOD PROTECTED CfgDiag : bds_outCmn_statusApi_te
VAR_INPUT
	diagParam_s : bds_outCmn_diagParam_ts;
END_VAR

(* --- Implementation --- *)
CfgDiag := bds_outCmn_statusApi_te.bds_outCmn_ok_E;
