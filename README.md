# RexrothController4X

RexrothController4X is a CODESYS library for applications running on Bosch
Rexroth RC40 and RC41 controllers. Here, `RC4X` is a placeholder for the RC4x
series, with `X` standing in for the model-specific digit (such as `0` in
`RC40` or `1` in `RC41`). The library registers receive callbacks for the
controller's four BDS CAN channels and fans each received frame out to one or
more callback objects.

The library source is stored as Structured Text beneath `st/`. The CODESYS
project data is stored beneath `project/`.

## Features

- Registers BDS CAN receive trampolines for CAN channels 1 through 4.
- Dispatches received frames to callback objects registered for the matching
  channel.
- Supports registering and unregistering callback objects independently.
- Provides a convenient `registerCanRxCallback` function for channel
  registration.
- Includes Python utilities for extracting and updating CODESYS project
  objects, formatting JSON objects, updating versions, and creating releases.

## Requirements

- A Bosch Rexroth CODESYS 4x controller environment.
- The BDS CAN APIs used by the library.
- CANNY IEC library support for `CANNY.RegisteredInterfaces`.
- CODESYS for opening and compiling the project.

The Python utilities require Python 3.9 or later. They use only the Python
standard library.

## Library structure

| Path | Purpose |
| --- | --- |
| `st/rexroth_controller_4x/` | Extracted library source |
| `st/rexroth_controller_4x/function_blocks/callbackfanout` | CAN callback fan-out implementation |
| `st/rexroth_controller_4x/interfaces/i_bdscanrxcallback` | Callback interface |
| `st/rexroth_controller_4x/functions` | Channel trampolines and registration helper |
| `project/` | CODESYS `.object` project data |

The library namespace is `RC4x`.

## Registering a CAN callback

Implement `I_BdsCanRxCallback` by defining `CanRxCallback`:

```iecst
METHOD CanRxCallback
VAR_INPUT
    chnl_e      : bds_can_Chnl_te;
    format_u8   : USINT;
    id_u32      : UDINT;
    numBytes_u8 : USINT;
    data_pau8   : POINTER TO USINT;
END_VAR
```

Register the callback object for a channel using
`registerCanRxCallback`:

```iecst
xRegistered := registerCanRxCallback(
    chnl_e := bds_can_Chnl_te.BDS_CAN_1_D,
    itf := callbackInterface
);
```

The callback is added to the fan-out category corresponding to the supplied
channel. CAN channels 1 through 4 map to `CAN1_RX_E` through `CAN4_RX_E`.

For direct control of the global fan-out instance, use
`g_CallbackFanout_fb.RegisterCallback` and
`g_CallbackFanout_fb.UnregisterCallback`:

```iecst
xRegistered := g_CallbackFanout_fb.RegisterCallback(
    itf := callbackInterface,
    callbackFanout_e := CallbackFanout_te.CAN1_RX_E
);

xUnregistered := g_CallbackFanout_fb.UnregisterCallback(
    itf := callbackInterface,
    callbackFanout_e := CallbackFanout_te.CAN1_RX_E
);
```

## Callback behaviour

When BDS receives a frame, the corresponding trampoline forwards the frame
fields to `g_CallbackFanout_fb.FanoutCanRx`. The fan-out iterates through the
registered interfaces and calls `CanRxCallback` on objects registered for that
CAN channel.

The callback receives:

- `chnl_e`: receiving BDS CAN channel.
- `format_u8`: frame format.
- `id_u32`: CAN identifier.
- `numBytes_u8`: number of bytes in the frame.
- `data_pau8`: pointer to the frame data.

Initialisation registers the four library trampolines with BDS. Applications
only need to register their callback objects after the library has
initialised.

## Licence

The entire repository is licensed under the MIT licence; see [LICENSE](LICENSE).
Structured Text sources include an SPDX licence identifier.
