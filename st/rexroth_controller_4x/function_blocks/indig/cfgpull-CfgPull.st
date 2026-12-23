(* --- Interface --- *)
METHOD CfgPull : bds_inCmn_status_te
VAR_INPUT
	(* Pull type. *)
	pullType_e : bds_inCmn_pullType_te;
	(* Pull current strength. *)
	iPull_e : bds_inCmn_iPull_te;
END_VAR
VAR
	pullParam_s : bds_inCmn_pullParam_ts := (pullType_e := pullType_e, iPull_e := iPull_e);
	cfgPull_s   : bds_inDig_cfgPull_ts;
END_VAR

(* --- Implementation --- *)
cfgPull_s := bds_inDig_cfgPull(signal_e, pullParam_s);
CfgPull   := cfgPull_s.status_e;
