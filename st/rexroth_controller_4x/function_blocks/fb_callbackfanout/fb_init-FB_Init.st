(* --- Interface --- *)
{attribute 'analysis' := '-19'}
METHOD FB_Init : BOOL
VAR_INPUT
	bInitRetains : BOOL;
	bInCopyCode  : BOOL;
END_VAR
VAR
	err_u16 : UINT;
END_VAR

(* --- Implementation --- *)
err_u16 := bds_can_registerRxCallback(bds_can_Chnl_te.BDS_CAN_1_D, ADR(FUN_Trampoline_bdsCan1RxCallback));
err_u16 := bds_can_registerRxCallback(bds_can_Chnl_te.BDS_CAN_2_D, ADR(FUN_Trampoline_bdsCan2RxCallback));
err_u16 := bds_can_registerRxCallback(bds_can_Chnl_te.BDS_CAN_3_D, ADR(FUN_Trampoline_bdsCan3RxCallback));
err_u16 := bds_can_registerRxCallback(bds_can_Chnl_te.BDS_CAN_4_D, ADR(FUN_Trampoline_bdsCan4RxCallback));
