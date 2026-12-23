(* --- Interface --- *)
VAR
END_VAR

(* --- Implementation --- *)
Cfg := diagParam_as[1].diFullDiag_l <> diagParam_as[2].diFullDiag_l OR
       diagParam_as[1].diCntlAndDiag_l <> diagParam_as[2].diCntlAndDiag_l OR
       diagParam_as[1].diOpenLoadDetn_l <> diagParam_as[2].diOpenLoadDetn_l OR
       diagParam_as[1].diNonHotSCDetn_l <> diagParam_as[2].diNonHotSCDetn_l;
