(* --- Interface --- *)
FUNCTION registerCanRxCallback : BOOL
VAR_INPUT
	chnl_e : bds_can_Chnl_te;
	itf    : I_BdsCanRxCallback;
END_VAR
VAR
	fanout_e : CallbackFanout_te;
END_VAR

(* --- Implementation --- *)
registerCanRxCallback := FALSE;

CASE chnl_e OF
bds_can_Chnl_te.BDS_CAN_1_D: fanout_e := CallbackFanout_te.CAN1_RX_E;
bds_can_Chnl_te.BDS_CAN_2_D: fanout_e := CallbackFanout_te.CAN2_RX_E;
bds_can_Chnl_te.BDS_CAN_3_D: fanout_e := CallbackFanout_te.CAN3_RX_E;
bds_can_Chnl_te.BDS_CAN_4_D: fanout_e := CallbackFanout_te.CAN4_RX_E;
bds_can_Chnl_te.BDS_CAN_NBR_E: RETURN;
ELSE
	RETURN;
END_CASE

registerCanRxCallback := g_CallbackFanout_fb.RegisterCallback(itf, fanout_e);
