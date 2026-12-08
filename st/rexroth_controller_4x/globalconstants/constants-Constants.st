(* --- Interface --- *)
{attribute 'conditionalshow'}
{attribute 'conditionalshow' := 'DevMode'}
{attribute 'hide'}
VAR_GLOBAL CONSTANT
	diagParam_inhibit_s   : bds_outCmn_diagParam_ts := (diFullDiag_l := TRUE, diCntlAndDiag_l := TRUE, diOpenLoadDetn_l := TRUE, diNonHotSCDetn_l := TRUE);
END_VAR
