(* --- Interface --- *)
(*
================================================================================
Function Block Method : CallbackFanout.UnregisterCallback

Purpose:
    Removes an interface from the specified callback fanout category.

Application:
    Call when an object should no longer receive callbacks for a CAN channel.

Inputs:
    itf              - Callback interface object to remove
    callbackFanout_e - Category from which to remove the object

Outputs:
    None

InOut:
    None

Return Value:
    BOOL - Result returned by RegisteredInterfaces.UnregisterInterface

Assumptions:
    - The interface and category identify a registered callback entry.

Limitations:
    - Only the specified callback category is used to locate the registration.

Dependencies:
    - CANNY.RegisteredInterfaces

Example:

    xUnregistered := g_CallbackFanout_fb.UnregisterCallback(
        itf := callbackInterface,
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
METHOD UnregisterCallback : BOOL
VAR_INPUT
	itf              : __SYSTEM.IQueryInterface;
	callbackFanout_e : CallbackFanout_te;
END_VAR

(* --- Implementation --- *)
UnregisterCallback := registeredInterfaces.UnregisterInterface(itf, TO_BYTE(callbackFanout_e));
