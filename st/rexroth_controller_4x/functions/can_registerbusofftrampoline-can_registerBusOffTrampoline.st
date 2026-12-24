(* --- Interface --- *)
/// Registers the optional bus-off notification for one CAN channel (1 through 4).
/// Call once per required channel during initialisation in a trusted partition.
/// BDS handles bus recovery automatically. Returns the BDS status (0 on success)
/// or BDS_CAN_ERR_CFG_NOTALLOWED_DU16 for an unsupported channel.
{attribute 'analysis' := '-19, -76'}
FUNCTION can_registerBusOffTrampoline : UINT
VAR_INPUT
	chnl_e : bds_can_Chnl_te;
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
CASE chnl_e OF
bds_can_Chnl_te.BDS_CAN_1_D:
	can_registerBusOffTrampoline := bds_can_registerBusOffCallback(bds_can_Chnl_te.BDS_CAN_1_D, ADR(can_trampolineBusOff1));
bds_can_Chnl_te.BDS_CAN_2_D:
	can_registerBusOffTrampoline := bds_can_registerBusOffCallback(bds_can_Chnl_te.BDS_CAN_2_D, ADR(can_trampolineBusOff2));
bds_can_Chnl_te.BDS_CAN_3_D:
	can_registerBusOffTrampoline := bds_can_registerBusOffCallback(bds_can_Chnl_te.BDS_CAN_3_D, ADR(can_trampolineBusOff3));
bds_can_Chnl_te.BDS_CAN_4_D:
	can_registerBusOffTrampoline := bds_can_registerBusOffCallback(bds_can_Chnl_te.BDS_CAN_4_D, ADR(can_trampolineBusOff4));
ELSE
	can_registerBusOffTrampoline := BDS_CAN_ERR_CFG_NOTALLOWED_DU16;
END_CASE
