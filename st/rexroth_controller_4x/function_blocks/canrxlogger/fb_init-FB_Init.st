(* --- Interface --- *)
METHOD FB_Init : BOOL
VAR_INPUT
	bInitRetains : BOOL;
	bInCopyCode  : BOOL;
END_VAR

(* --- Implementation --- *)
(* Register CAN RX callbacks for all CAN channels. *)
FB_Init := registerCanRxCallback(bds_can_Chnl_te.BDS_CAN_1_D, THIS^);
FB_Init := registerCanRxCallback(bds_can_Chnl_te.BDS_CAN_2_D, THIS^);
FB_Init := registerCanRxCallback(bds_can_Chnl_te.BDS_CAN_3_D, THIS^);
FB_Init := registerCanRxCallback(bds_can_Chnl_te.BDS_CAN_4_D, THIS^);
