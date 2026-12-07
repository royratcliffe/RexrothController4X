# RexrothController4X

RexrothController4X is a CODESYS library for applications running on Bosch
Rexroth RC40 and RC41 controllers. Here, `RC4X` is a placeholder for the RC4x
series, with `X` standing in for the model-specific digit (such as `0` in
`RC40` or `1` in `RC41`). The library uses CANNY registered interfaces to
fan BDS CAN frames and UDS RoutineControl F000 requests out to callback
objects.

The library source is stored as Structured Text beneath `st/`. The CODESYS
project data is stored beneath `project/`.

## Features

- Registers BDS CAN receive trampolines for CAN channels 1 through 4.
- Dispatches received CAN frames to objects implementing `I_CanRx`.
- Supports optional callback filtering with channel or subservice flags.
- Provides UDS RoutineControl F000 callback fan-out through
  `I_UdsRoutineF000`.
- Includes Python and PowerShell utilities for extracting and updating
  CODESYS project objects, formatting JSON objects, updating versions,
  dumping SDO writes, and creating releases.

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
| `st/rexroth_controller_4x/interfaces/i_canrx` | CAN receive callback interface |
| `st/rexroth_controller_4x/interfaces/i_udsroutinef000` | UDS RoutineControl F000 callback interface |
| `st/rexroth_controller_4x/functions` | CAN/UDS trampolines and callback registration |
| `st/rexroth_controller_4x/function_blocks/canrxlogger` | Example CAN receive callback implementation |
| `project/` | CODESYS `.object` project data |
| `.vscode/` | CODESYS helper scripts and VS Code tasks |

The library namespace is `RC4x`.

## Registering a CAN callback

Implement `I_CanRx` by defining `CanRxCallback`:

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

Register the callback object using `registerCallback`:

```iecst
xRegistered := registerCallback(
    itf := callbackInterface,
    flags := 0
);
```

A zero `flags` value registers the callback for every CAN channel and every
UDS RoutineControl subservice. Use the same non-zero mask when registering and
unregistering a callback:

```iecst
xRegistered := registerCallback(
    itf := callbackInterface,
    flags := callbackMask
);

xUnregistered := unregisterCallback(
    itf := callbackInterface,
    flags := callbackMask
);
```

Both registration functions use the shared `g_callbackFanout`
`CANNY.RegisteredInterfaces` instance. `unregisterCallback` takes the same
interface and filter flags as `registerCallback`.

## Callback behaviour

When BDS receives a frame, the corresponding CAN trampoline forwards the frame
fields to `can_fanOutRx`. The fan-out iterates through the registered
interfaces and calls `CanRxCallback` on matching objects.

The callback receives:

- `chnl_e`: receiving BDS CAN channel.
- `format_u8`: frame format.
- `id_u32`: CAN identifier.
- `numBytes_u8`: number of bytes in the frame.
- `data_pau8`: pointer to the frame data.

Initialisation registers the four library trampolines with BDS. Applications
only need to register their callback objects after the library has
initialised.

## UDS RoutineControl F000 callbacks

Implement `I_UdsRoutineF000` and define `UdsRoutineF000Callback`:

```iecst
METHOD UdsRoutineF000Callback : BOOL
VAR_INPUT
    dataIn1       : BYTE;
    status        : BYTE;
    dataOut1      : POINTER TO BYTE;
    Error_Code    : POINTER TO BYTE;
    subservice_u8 : BYTE;
END_VAR
```

Register the object with `registerCallback`. The library fans out start,
stop, and request-results subservices for routine identifier F000. Set the
BDS response status with `bds_uds_setCallbackStatus` before returning.

The callback return value controls fan-out only: return TRUE after processing
to stop subsequent callbacks, or FALSE to allow the fan-out to continue.

## CODESYS development utilities

Run the repository utilities from the repository root:

```powershell
# Extract Structured Text into st/
python .vscode\extract_st.py

# Preview or apply extracted source updates to project objects
python .vscode\update_st.py --dry-run
python .vscode\update_st.py

# Run the Python unit tests
python -m unittest discover -v -s .vscode -t .
```

The VS Code tasks beneath `.vscode/tasks.json` also provide extraction,
watching, formatting, version, release, and test commands. See
[.vscode/README.md](.vscode/README.md) for utility usage and prerequisites.

## Licence

The entire repository is licensed under the MIT licence; see [LICENSE](LICENSE).
Structured Text sources include an SPDX licence identifier.
