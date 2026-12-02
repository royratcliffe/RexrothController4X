(* --- Interface --- *)
(*
================================================================================
Function : FUN_Trampoline_bdsCan3RxCallback

Purpose:
    Forwards BDS CAN 3 receive frames to registered callback objects.

Application:
    Registered with BDS during CallbackFanout initialisation and invoked
    for CAN 3 receive events.

Inputs:
    format_u8   - Frame format
    id_u32      - CAN identifier
    numBytes_u8 - Number of data bytes in the frame
    data_pau8   - Pointer to the frame data

Return Value:
    None

Assumptions:
    - BDS supplies the frame fields when invoking the registered callback.

Limitations:
    - Forwards frames only to the CAN 3 callback category.

Example:

    err_u16 := bds_can_registerRxCallback(
        bds_can_Chnl_te.BDS_CAN_3_D,
        ADR(FUN_Trampoline_bdsCan3RxCallback)
    );

Revision History:
    ----------------------------------------------------------------------------
    Date         Version  Author           Description
    ----------------------------------------------------------------------------
    N/A          N/A      N/A              Refer to version control history
    ----------------------------------------------------------------------------

SPDX-License-Identifier: MIT
================================================================================
*)
FUNCTION Trampoline_bdsCan3RxCallback
VAR_INPUT
	format_u8   : USINT;
	id_u32      : UDINT;
	numBytes_u8 : USINT;
	data_pau8   : POINTER TO USINT;
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
g_CallbackFanout_fb.FanoutCanRx(bds_can_Chnl_te.BDS_CAN_3_D,
	                            format_u8,
	                            id_u32,
	                            numBytes_u8,
	                            data_pau8,
	                            CallbackFanout_te.CAN3_RX_E);
