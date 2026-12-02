(* --- Interface --- *)
(*
================================================================================
Function Block Method : CallbackFanout.RegisterCallback

Purpose:
    Registers an interface for callbacks in the specified fanout category.

Application:
    Call before CAN frames are received when an object should receive
    callbacks for that channel.

Operation:
    1. Converts the callback category to the byte flag used by the registry.
    2. Registers the interface and returns the registry result.

Inputs:
    itf              - Interface object to register
    callbackFanout_e - Category of CAN receive callbacks

Outputs:
    None

InOut:
    None

Return Value:
    BOOL - Result returned by RegisteredInterfaces.RegisterInterface

Assumptions:
    - The registered object implements I_BdsCanRxCallback to receive frames.

Limitations:
    - The interface receives frames only when its registration category
      matches the category used for dispatch.

Dependencies:
    - CANNY.RegisteredInterfaces
    - I_BdsCanRxCallback

Example:

    xRegistered := g_CallbackFanout_fb.RegisterCallback(
        itf := callbackInterface,
        callbackFanout_e := CallbackFanout_te.CAN1_RX_E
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
METHOD RegisterCallback : BOOL
VAR_INPUT
	itf              : __SYSTEM.IQueryInterface;
	callbackFanout_e : CallbackFanout_te;
END_VAR

(* --- Implementation --- *)
RegisterCallback := registeredInterfaces.RegisterInterface(itf, TO_BYTE(callbackFanout_e));
