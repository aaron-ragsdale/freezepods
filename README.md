# FreezePods Game Lab (Blockly + JavaScript)

A free, static GitHub Pages website for students to invent physical reaction and memory games with either Google Blockly or a JavaScript editor. No React build, npm install, server, firmware compiler, or account is needed for **simulation**.

## Get started

[**Open FreezePods**](https://aaron-ragsdale.github.io/freezepods/) · [**Download preprogrammed HEX**](https://aaron-ragsdale.github.io/freezepods/firmware/microbit-bluetooth.hex) · [**Flash micro:bit**](https://microbit.org/tools/webusb-hex-download-tool/)

Virtual pods need no firmware. For physical pods, install the ready-to-use Bluetooth HEX once on each micro:bit. No MakeCode project, manual programming, or firmware compilation is needed for normal setup.

## Build physical FreezePods

[3D-printable enclosure, CAD files, and illustrated assembly guide](enclosure/README.md). The housing uses a simple press-fit lid and interchangeable 58 mm or 80 mm free-sliding ring pushers without extra fasteners.

## Choose how to program

Use the **Blocks / JavaScript** tabs in the editor. They are separate authoring modes, not automatic two-way translation. Switching modes preserves the Blockly workspace and the JavaScript draft independently.

- **Blocks:** supported Blockly commands, variables, loops, lists, math, colors, and memory-game features. Extra blocks include **set all pods to color** and **wait for specific pod press**.
- **JavaScript:** edit real JavaScript in the browser using the limited `pods` game API. Starter examples are provided for a reaction game and memory game. Save/load `.js` files separately from Blockly JSON.
- Both modes operate the same four virtual pods and use the same score display.

JavaScript mode accepts normal JavaScript syntax such as variables, arrays, functions, `for` loops, and `if` statements. Calls to the FreezePods API are asynchronous and must be `await`ed.

Example:

```js
for (let round = 0; round < 5; round++) {
  await pods.nextRound();
  const target = await pods.randomPod();
  await pods.light(target, 'blue');
  const press = await pods.waitPress(3000);
  await pods.addScore(press && press.pod === target ? 10 : -5);
  await pods.off();
  await pods.wait(500);
}
```

Supported methods: `pods.digitalWrite(podNumber, pin, isHigh)`, `pods.sensor(podNumber, sensorName)`, `pods.pinRead(podNumber, pin, analog)`, `pods.sound(effectName)`, `pods.light(podNumber, color)`, `pods.all(color)`, `pods.off()`, `pods.wait(milliseconds)`, `pods.waitPress(timeoutMs)`, `pods.randomPod()`, `pods.addScore(points)`, `pods.nextRound()`, `pods.message(text)`, `pods.getState()`.

`pods.waitPress()` returns `null` on timeout or an object like `{pod:2,ms:450,correct:true}`. Pod numbers are **1 to 4**. The simulated pods support red, green, blue, yellow, purple, orange, white, and off.

### Safety limitations of JavaScript mode

Student scripts execute inside a `sandbox="allow-scripts"` iframe without same-origin permission and with a restrictive Content Security Policy. Only selected commands are forwarded to the parent through a validated message channel; scripts do not receive device objects or direct hardware APIs. The iframe is discarded when the game stops and a two-minute game limit is enforced for **cooperative/asynchronous programs**.

**This is an educational sandbox, not a hardened untrusted-code service.** A synchronous infinite loop can still freeze the browser tab, and the text mode is best used for student-written or reviewed code rather than arbitrary downloaded scripts. Use Blockly for less experienced users.

## More game templates

Use the starter buttons above the Blockly editor:

| Game | What students can change |
|---|---|
| **Reaction Game** | Number of rounds, scoring, timeout, target selection |
| **Memory Game** | Sequence length, replay speed, scoring |
| **Speed Challenge** | Total duration, points for hits and misses; score as many as possible before time runs out |
| **Simon Says** | A growing sequence with configurable levels and starting difficulty |
| **Two-Player Duel** | Compete with Pod 1 versus Pod 2. Customize the round count and awarded points |

A duel needs **at least two connected micro:bits** for physical gameplay. It works with the four virtual pods in Simulation. Player scores are shown separately.

These starter games use high-level Blockly game blocks that students can inspect, change, and combine with other statements. They are not yet fully decomposed into basic control-flow blocks.

## Pod inputs and outputs

FreezePods focuses on creating games that use 1–4 micro:bits as **pods**. Students can program button reactions, patterns on the built-in 5×5 LED display, timing, scoring, and memory challenges.

The main Blockly categories are **Games**, **Pod Inputs**, **Pod Outputs**, **Timing & Sounds**, **Scoring**, **Memory & Lists**, **Logic**, **Loops**, **Math**, **Text**, and **Variables**.

**Pod Inputs:** Wait for a press, check whether the response matched the target, optionally sample a simple digital/analog pin input or a built-in motion/temperature sensor into a variable. The extra inputs are for small game variations and are not a complete micro:bit programming environment.

**Pod Outputs:** Light a random or chosen pod, flash a pod, clear displays, and optionally set a GPIO pin HIGH/LOW. The micro:bit's 5×5 LEDs are monochrome; the simulation has colors for clarity.

**Sound:** Game sound effects play through the browser. The current simple micro:bit firmware does not play sounds through the V2 speaker.

**Physical pins:** GPIO requires the Bluetooth I/O Pin Service in the compiled HEX. GPIO and sensor features are experimental until verified on hardware. The website intentionally does not offer NeoPixel, PWM, UART, or micro:bit speaker programming blocks. For full hardware programming, use [Microsoft MakeCode](https://makecode.microbit.org/).

### Simple firmware setup

1. Open [FreezePods](https://aaron-ragsdale.github.io/freezepods/) in desktop Chrome or Edge and click **Download HEX** at the top of the page (or [download the preprogrammed firmware directly](https://aaron-ragsdale.github.io/freezepods/firmware/microbit-bluetooth.hex)).
2. Connect a micro:bit to your computer with a USB data cable.
3. Click **Flash micro:bit** to open the [official WebUSB HEX Download Tool](https://microbit.org/tools/webusb-hex-download-tool/), select the downloaded `microbit-bluetooth.hex`, and follow its instructions.
4. Reset the board once if needed, return to FreezePods, choose **Physical micro:bits**, and click **Connect micro:bit**. Repeat for each board (1–4).
5. Try a Reaction Game to check button A/B input and LED output.

The same firmware is reused for every game; students do not need to reflash when changing Blockly or JavaScript programs. See the [firmware setup guide](firmware/README.md) for details. [Firmware source](firmware/main.ts) is available for developers who want to customize and rebuild it.

## Sounds, countdowns, and game effects

FreezePods now includes more game-design blocks under **Sounds & Effects**, **Pods & Colors**, and **Inputs & Timing**:

- **Play sound:** beep, start, success, miss, level up, tick, or time up.
- **Countdown:** display a 3–2–1 style countdown and play ticks before the game begins. Choose 1–10 seconds.
- **Celebrate if correct:** play success or miss feedback based on the last response.
- **Flash pod:** light an individual pod for a chosen duration, then turn it off.
- **Random wait:** pause for a random interval between two millisecond values, useful for unpredictable reaction games.

**Game sounds play through the student’s computer or phone browser, not through the micro:bit.** They use the browser Web Audio API and do not require audio files, additional hardware, or firmware changes. The player can toggle **Game sounds** off in the play settings. Audio may require a click on Play to activate, and a muted device will remain silent.

In the **JavaScript** editor, use `await pods.sound('success')` to play an effect. Other sound names are `beep`, `start`, `miss`, `level`, `tick`, and `timeup`. For example:

```js
await pods.sound('start');
const target = await pods.randomPod();
await pods.light(target, 'green');
const press = await pods.waitPress(3000);
await pods.sound(press && press.pod === target ? 'success' : 'miss');
await pods.off();
```

## Features

- **Starter games:** Reaction Game, Memory Game, Speed Challenge, Simon Says, and Two-Player Duel.
- **Programming concepts:** variables, basic math, comparisons, Boolean logic, if/else, repeat and while/until loops.
- **Lists & memory:** create lists, read list items, generate random sequences, show them on pods, and check players' presses.
- **Pod controls:** random or specific target, change pod color, clear pods.
- **Inputs:** wait for a press with timeout; check most recent button and whether it was correct.
- **Scoring:** assign points for correct/wrong presses or adjust score directly.
- **Test:** four virtual pods, clickable or controlled by number keys 1–4.
- **Sharing:** download and reload your Blockly workspace as a JSON project.

Note: this release supports a *defined subset* of Blockly blocks. It does not run arbitrary generated JavaScript and does not yet support Blockly functions/procedures, nested custom event handlers, or every built-in list/math block. Unsupported blocks stop the game with an explanatory error. Long-running loops are bounded.

## Play online with GitHub Pages

Open **Settings → Pages** in this GitHub repository, choose **Deploy from a branch**, set **main** / **/(root)**, and save. The resulting public URL is generally `https://aaron-ragsdale.github.io/freezepods/`.

No GitHub Actions or build step is required. Blockly is loaded from the public CDN and requires internet access.

## Student quick start

1. Open the site in Chrome or Edge. Select **Simulation**.
2. Press **Reaction game** or **Memory game** to load a starting Blockly project.
3. Press **Play game** and click the pods (or use keyboard numbers 1–4).
4. Change settings or add blocks. To make a variable, open **Variables → Create variable**.
5. Press Play again. To share your program, use **Save game**; use **Load game** to reopen the JSON.

### Reaction game

The example uses eight rounds with a random illuminated pod, a three-second button timeout, and +10 or -5 points. Adjust blocks for new rules. Reaction times are measured by the browser, not a sensor hardware clock.

### Memory game

The example repeats five rounds. Each round generates a list of three pod numbers and flashes them blue in order. The student repeats the sequence by clicking the matching pods. Correct sequences earn +20; incorrect responses or timeouts score -5. Change the sequence-length math block to make it easier/harder; variables are used to store the sequence.

### Color control

Use **Pods & Colors → set pod [number] color to [color]**. Insert a Math number block into the pod input. This can control all four simulated pods. Standard micro:bit LED matrices do not produce red/green/blue light. In experimental Bluetooth mode, the browser sends monochrome on/off LED matrix patterns regardless of chosen simulated color.

## Files

| File | Role |
|---|---|
| `index.html` | Layout and Google Blockly loading |
| `style.css` | Responsive visual styles |
| `app.js` | Custom Blockly blocks, interpreter, simulation, Bluetooth and restricted parent bridge |
| `editor.js` | JavaScript editor, starter programs and sandboxed game runner |
| `README.md` | This guide |
| `firmware/microbit-bluetooth.hex` | Preprogrammed Bluetooth firmware, ready to flash |
| `firmware/main.ts` | Minimal MakeCode source for Bluetooth input and LED matrix output |
| `firmware/README.md` | Setup and troubleshooting guide for physical micro:bits |

## One-micro:bit setup and troubleshooting

Follow the simple firmware setup above. You only need one board to test a Reaction Game. If Chrome shows your device but FreezePods reports **0 ready**, confirm you flashed the [provided HEX](https://aaron-ragsdale.github.io/freezepods/firmware/microbit-bluetooth.hex), reset the board once, and reconnect in **Physical micro:bits** mode. Chrome device selection alone does not mean the required Bluetooth services are ready.

The connection diagnostics report device selection, GATT connection, Button Service, and LED matrix support. Press A/B to check input. If setup fails, copy the **Setup stopped** diagnostic and **See game events** log for troubleshooting.

## LED troubleshooting and one-time firmware

Physical micro:bit LEDs use the built-in monochrome 5×5 display, not the simulation's RGB colors.

1. Connect at least one micro:bit in **Physical micro:bits** mode.
2. Choose the reaction game and press **Play game** to verify the LEDs illuminate when selected.
3. Press button A or B to respond. Open **See game events** if any errors appear.

The website serializes writes per device to avoid overlapping Bluetooth LED commands.

The repository includes the [preprogrammed HEX](https://aaron-ragsdale.github.io/freezepods/firmware/microbit-bluetooth.hex) and [one-time flashing instructions](firmware/README.md). No compilation is needed. Flash the same file onto each additional micro:bit using the official [WebUSB HEX Download Tool](https://microbit.org/tools/webusb-hex-download-tool/). Developers can optionally customize the MakeCode source at [firmware/main.ts](firmware/main.ts).

If a browser reports that Bluetooth LED writes succeeded but the lights do not change, first flash the minimal firmware, reset once, reconnect, and try the LED test. Browser command success alone does not establish that physical LEDs illuminated.

## Bluetooth hardware (experimental, not validated)

The site supports Web Bluetooth in compatible desktop Chrome/Edge browsers over HTTPS. Connect **one to four** BBC micro:bits, each running compatible Bluetooth firmware. Press **Connect micro:bit** once per device. In hardware mode, random targets only select connected devices. The button service is required for input; the LED service is required for the onboard display to illuminate.

**Not yet verified on real micro:bits.** Chrome choosing a micro:bit is not sufficient: FreezePods must connect to the GATT button service and start notifications. The app now reports button readiness separately from LED support, and you can press A/B outside a running game to test input. If LED output is unavailable, check the firmware's BLE services. BLE timing, reconnection and firmware configuration still require testing. The site does not install firmware onto devices. For accurate reactions, a future hardware adapter should timestamp presses locally.

## Safety and limitations

Blockly blocks are interpreted through a whitelist of supported instructions: **no eval for Blockly**. The optional JavaScript editor runs student JavaScript using a sandboxed iframe with a restricted command bridge. Loops and execution time are capped. Variables reset at each Play. Imported games are Blockly JSON; only supported blocks execute. The app does not store personal data on a server.

## Attribution

Inspired by [nicoletart/freezepods](https://github.com/nicoletart/freezepods), and built with [Google Blockly](https://developers.google.com/blockly).
