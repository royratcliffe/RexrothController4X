(* --- Interface --- *)
/// Registers the classic CAN receive trampoline for one channel (1 through 4).
/// Call from a trusted partition. BDS does not invoke this callback for
/// messages routed to a receive databox. Returns the BDS status (0 on success)
/// or BDS_CAN_ERR_CFG_NOTALLOWED_DU16 for an unsupported channel.
{attribute 'analysis' := '-19, -76'}
FUNCTION can_registerRxTrampoline : UINT
VAR_INPUT
	chnl_e : bds_can_Chnl_te;
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
CASE chnl_e OF
bds_can_Chnl_te.BDS_CAN_1_D:
	can_registerRxTrampoline := bds_can_registerRxCallback(bds_can_Chnl_te.BDS_CAN_1_D, ADR(can_trampolineRx1));
bds_can_Chnl_te.BDS_CAN_2_D:
	can_registerRxTrampoline := bds_can_registerRxCallback(bds_can_Chnl_te.BDS_CAN_2_D, ADR(can_trampolineRx2));
bds_can_Chnl_te.BDS_CAN_3_D:
	can_registerRxTrampoline := bds_can_registerRxCallback(bds_can_Chnl_te.BDS_CAN_3_D, ADR(can_trampolineRx3));
bds_can_Chnl_te.BDS_CAN_4_D:
	can_registerRxTrampoline := bds_can_registerRxCallback(bds_can_Chnl_te.BDS_CAN_4_D, ADR(can_trampolineRx4));
ELSE
	can_registerRxTrampoline := BDS_CAN_ERR_CFG_NOTALLOWED_DU16;
END_CASE
