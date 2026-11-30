# FreezePods micro:bit setup

FreezePods is a browser-based game builder that uses **1–4 micro:bits as physical pods**. You only need to flash a compatible Bluetooth HEX once per device. Students can create new games in Blockly or JavaScript without reflashing the board.

## One-time setup (no programming required)

1. Open [FreezePods](https://aaron-ragsdale.github.io/freezepods/) in desktop Chrome or Edge.
2. Click **Download HEX** in the header, or [download microbit-bluetooth.hex directly](https://aaron-ragsdale.github.io/freezepods/firmware/microbit-bluetooth.hex). This file is already compiled and ready to flash.
3. Connect your micro:bit using a USB data cable.
4. Click **Flash micro:bit** in the FreezePods header or open the [official micro:bit WebUSB HEX Download Tool](https://microbit.org/tools/webusb-hex-download-tool/). Select the downloaded HEX and follow the flashing instructions.
5. Reset the board once if needed. Return to FreezePods, select **Physical micro:bits**, and click **Connect micro:bit**. Choose the device in the Bluetooth chooser.
6. Try a Reaction Game and check button A/B input and LED output. Repeat the setup for each additional micro:bit (up to four).

**You do not need MakeCode, the Bluetooth extension, or a firmware compiler to use the provided HEX.** Flash it once per board and reuse it for all games.

## Optional: customize firmware (developers only)

The MakeCode source is available in [main.ts](main.ts). If you want to rebuild it, use a MakeCode project with the Bluetooth extension and without Radio, and configure Bluetooth security for your deployment. No Pairing Required trades authentication for simpler connection; consider the classroom environment. The WebUSB tool installs compiled HEX files, not TypeScript source.

## What the firmware supports

- Button A/B presses as game inputs
- Onboard 5×5 monochrome LED patterns as game outputs
- Optional Bluetooth GPIO HIGH/LOW and simple sensor inputs
- Optional accelerometer, compass, and temperature data for small game variations

The sound effects in FreezePods come from the **browser**, not the micro:bit speaker. We deliberately do **not** include custom Bluetooth UART sound commands, NeoPixel strip drivers, or Radio in this basic firmware.

**Important:** The provided HEX is the recommended starting point. Optional GPIO and sensor capabilities depend on the services actually present in the flashed firmware; the site can report unavailable services. Only developers changing firmware source or services need to compile a new HEX.

## Hardware notes

- GPIO output on P0/P1/P2 uses 3.3V logic; never power high-current accessories directly from a micro:bit pin.
- External digital/analog sensors need suitable connections and power. Keep wiring simple for classroom games.
- Compass readings may require calibration. Some Bluetooth services and extension combinations may be limited by micro:bit V1 memory.
- This firmware and the advanced optional pin/sensor web controls still need verification on each board revision. The existing buttons and LED display should be checked first.

For full micro:bit hardware programming beyond interactive pods, use [MakeCode](https://makecode.microbit.org/).
