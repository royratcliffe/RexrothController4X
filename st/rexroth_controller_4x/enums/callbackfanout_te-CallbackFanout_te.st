(* --- Interface --- *)
{attribute 'qualified_only'}
{attribute 'strict'}
(* Identifies the CAN receive callback category used for registration and
   dispatch by CallbackFanout. *)
TYPE CallbackFanout_te : (
		UDS_ROUTINE_F000_E,
		(* Receive callbacks for BDS CAN channel 1. *)
		CAN1_RX_E,
		(* Receive callbacks for BDS CAN channel 2. *)
		CAN2_RX_E,
		(* Receive callbacks for BDS CAN channel 3. *)
		CAN3_RX_E,
		(* Receive callbacks for BDS CAN channel 4. *)
		CAN4_RX_E
	);
END_TYPE
