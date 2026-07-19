# Anti-Theft-Car-Alarm-Controller
This module implements a Finite State Machine (FSM) in System Verilog to control a basic automotive anti-theft system. It monitors door sensors and ignition states, manages a visual security indicator (LED), and triggers an alarm and fuel pump immobilization based on specific security conditions.
## State Machine Behavior
The controller operates using a 4-state Mealy/Moore hybrid FSM:

* **Armed (`armd`)**: The default active state. The security LED blinks continuously. If the driver's door (`driv_door`) is opened, the system transitions to the Triggered state.
* **Triggered (`trigg`)**: A warning state where the LED stays solidly lit. 
  * If the ignition (`ignit`) is turned on, the system checks the hidden security switch (`hidden_sw`) and brake pedal (`bre_badd`). If both are active, the fuel pump (`f_pump`) is enabled, and the system disarms.
  * If the ignition remains off, a delay timer starts. It waits for `T_DRIVER_DELAY` (or `T_PASSENGER_DELAY` if the passenger door is opened). If the timer expires before the correct ignition sequence, the system transitions to the Sound state.
* **Sound (`sound`)**: The active alarm state. Both the LED and the siren (`alrm`) are turned on. The system will only exit this state and disarm if the correct ignition, hidden switch, and brake sequence is applied.
* **Disarmed (`disarmd`)**: The system is disabled (LED off) while the car is operating. Turning the ignition off automatically re-arms the system.

## Module Interface

| Port | Direction | Description |
| :--- | :--- | :--- |
| `clk` | Input | System clock |
| `rst` | Input | Asynchronous active-high reset |
| `ignit` | Input | Ignition switch status |
| `hidden_sw` | Input | Concealed security switch |
| `bre_badd` | Input | Brake pedal sensor |
| `driv_door` | Input | Driver side door sensor |
| `pasngr_door` | Input | Passenger side door sensor |
| `led` | Output | Security status indicator LED |
| `f_pump` | Output | Fuel pump enable signal |
| `alrm` | Output | Siren/Alarm trigger |

## Configurable Parameters
The module includes several parameters that can be overridden during instantiation to tune the timing delays (currently scaled for simulation/testing):
* `T_ARM_DELAY`, `T_DRIVER_DELAY`, `T_PASSENGER_DELAY`: Delay thresholds for state transitions.
* `LED_PERIOD`: Controls the blink rate of the status LED in the armed state.
