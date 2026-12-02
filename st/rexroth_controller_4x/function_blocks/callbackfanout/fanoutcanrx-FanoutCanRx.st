(* --- Interface --- *)
(*
================================================================================
Function Block Method : CallbackFanout.FanoutCanRx

Purpose:
    Dispatches one received CAN frame to registered callbacks for a channel.

Application:
    Called by the channel-specific BDS CAN trampolines when a frame is
    received.

Operation:
    1. Iterates over the registered interfaces.
    2. Selects interfaces implementing I_BdsCanRxCallback whose registration
       flags match callbackFanout_e.
    3. Invokes CanRxCallback with the received frame data.

Inputs:
    chnl_e           - BDS CAN channel that received the frame
    format_u8        - Frame format
    id_u32           - CAN identifier
    numBytes_u8      - Number of data bytes in the frame
    data_pau8        - Pointer to the frame data
    callbackFanout_e - Registration category to dispatch

Outputs:
    None

InOut:
    None

Return Value:
    None

Assumptions:
    - The caller supplies the category associated with the receiving channel.

Limitations:
    - Dispatch is filtered by callbackFanout_e; the method does not validate
      that it corresponds to chnl_e.

Dependencies:
    - CANNY.RegisteredInterfaces
    - I_BdsCanRxCallback

Example:

    g_CallbackFanout_fb.FanoutCanRx(
        chnl_e := bds_can_Chnl_te.BDS_CAN_1_D,
        format_u8 := format_u8,
        id_u32 := id_u32,
        numBytes_u8 := numBytes_u8,
        data_pau8 := data_pau8,
        callbackFanout_e := E_CallbackFanout.CAN1_RX_E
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
METHOD FanoutCanRx
VAR_INPUT
	chnl_e           : bds_can_Chnl_te;
	format_u8        : USINT;
	id_u32           : UDINT;
	numBytes_u8      : USINT;
	data_pau8        : POINTER TO USINT;
	callbackFanout_e : CallbackFanout_te;
END_VAR
VAR
	opaque   : USINT := 0;
	itfHas   : __SYSTEM.IQueryInterface;
	flagsHas : BYTE;
	itf      : I_BdsCanRxCallback;
END_VAR

(* --- Implementation --- *)
WHILE registeredInterfaces.HasNext(opaque, itf => itfHas, flags => flagsHas) DO
	IF __QUERYINTERFACE(itfHas, itf) AND flagsHas = TO_BYTE(callbackFanout_e) THEN
		itf.CanRxCallback(chnl_e, format_u8, id_u32, numBytes_u8, data_pau8);
	END_IF
END_WHILE
