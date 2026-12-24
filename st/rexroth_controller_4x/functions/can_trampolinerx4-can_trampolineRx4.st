(* --- Interface --- *)
(*
================================================================================
Function : can_trampolineRx4

Purpose:
    Forwards BDS CAN 4 receive frames to registered callback objects.

Application:
    Register with can_registerRxTrampoline for CAN 4 receive events.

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
    - Forwards frames only to the CAN 4 callback category.

Example:

    err_u16 := can_registerRxTrampoline(bds_can_Chnl_te.BDS_CAN_4_D);

Revision History:
    ----------------------------------------------------------------------------
    Date         Version  Author           Description
    ----------------------------------------------------------------------------
    N/A          N/A      N/A              Refer to version control history
    ----------------------------------------------------------------------------

SPDX-License-Identifier: MIT
================================================================================
*)
FUNCTION can_trampolineRx4
VAR_INPUT
	format_u8   : USINT;
	id_u32      : UDINT;
	numBytes_u8 : USINT;
	data_pau8   : POINTER TO USINT;
END_VAR
VAR
END_VAR

(* --- Implementation --- *)
can_fanOutRx(bds_can_Chnl_te.BDS_CAN_4_D, format_u8, id_u32, numBytes_u8, data_pau8);
