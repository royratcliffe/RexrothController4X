(* --- Interface --- *)
METHOD EnaCntlAndDiag
VAR_INPUT
	ena_l : BOOL;
END_VAR
VAR
	di_l : BOOL := NOT ena_l;
END_VAR

(* --- Implementation --- *)
cfgDiag_l := diagParam_s.diCntlAndDiag_l <> di_l;
diagParam_s.diCntlAndDiag_l := di_l;
