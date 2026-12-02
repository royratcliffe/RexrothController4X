(* --- Interface --- *)
(*
================================================================================
Function Block : CallbackFanout

Purpose:
    Registers CAN receive callback objects and dispatches received frames to
    the objects registered for the corresponding channel.

Application:
    A single global instance receives the BDS CAN callbacks through channel
    trampolines and fans them out to registered I_BdsCanRxCallback objects.

Operation:
    1. Register or unregister callback objects with a channel category.
    2. Register BDS CAN receive trampolines for all four channels during
       initialisation.
    3. Invoke each registered callback object matching the channel's callback
       category.

Inputs:
    None

Outputs:
    None

InOut:
    None

Alarms/Faults:
    None exposed by this function block.

Assumptions:
    - Registered callback objects implement I_BdsCanRxCallback.
    - The BDS CAN callback registration API is available during
      initialisation.

Limitations:
    - Initialisation does not propagate BDS callback registration results.
    - The application must register an object for each channel category it
      wants to receive.

Dependencies:
    - CANNY.RegisteredInterfaces
    - I_BdsCanRxCallback
    - E_CallbackFanout
    - BDS CAN channel callback API
    - FUN_Trampoline_bdsCan1RxCallback through FUN_Trampoline_bdsCan4RxCallback

Example:

    xRegistered := g_CallbackFanout_fb.RegisterCallback(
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
FUNCTION_BLOCK CallbackFanout
VAR_INPUT
END_VAR
VAR_OUTPUT
END_VAR
VAR
	registeredInterfaces : CANNY.RegisteredInterfaces;
END_VAR
