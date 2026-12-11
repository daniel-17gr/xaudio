<p align="center">
  <img src="assets/xaudio.svg" width="84" height="84" alt="Xaudio icon" />
</p>

<h1 align="center">Xaudio</h1>

<p align="center">
  Fix thin/tinny laptop speakers and low-quality Bluetooth Handsfree drops on Linux (PipeWire + EasyEffects).
</p>

---

## Why Xaudio?

When switching from Windows to Linux Mint / Ubuntu on laptops with Bang & Olufsen, Dolby, or Realtek DSP (such as HP EliteBook models), two audio issues show up immediately:

1. **Tinny, shrill, distorted laptop speakers:** Linux sends raw audio straight to tiny speakers without Windows' EQ, high-pass filter, or limiter — causing harsh 2.8–5 kHz peaks, no perceived bass, and cone distortion on deep sub-bass.
2. **Bluetooth earbuds sounding like a phone call:** PipeWire/WirePlumber automatically downgrades Bluetooth earbuds from 48 kHz stereo (A2DP) into 16 kHz mono Handsfree (HSP/HFP) whenever Sound Settings or a browser checks the microphone.

**Xaudio** fixes both in one command — with automatic per-device profile switching and zero hardcoded device IDs.

## What It Includes

- **3 ready-to-use EasyEffects presets** (uses standard `lsp-plugins-lv2` — no missing Calf plugins):
  - `Laptop-Speakers-Balanced` — 105 Hz high-pass filter (stops speaker distortion), warm upper-bass lift (`155–260 Hz`), tamed harsh upper-mids (`2.8–8 kHz`), and clean ALR limiter.
  - `Laptop-Speakers-Warm-Bass` — fuller bass warmth and softer treble.
  - `Flat-Headphones` — transparent zero-effect profile for wired and Bluetooth headphones.
- **Automatic device switching** — Detects your local ALSA speaker/headphone ports and Bluetooth outputs dynamically so speaker EQ turns on automatically for laptop speakers and turns off for headphones.
- **WirePlumber A2DP Stereo lock** — Stops Linux from auto-switching Bluetooth earbuds to 16 kHz mono Handsfree mode (`51-bluetooth-keep-a2dp.lua`).
- **Simple CLI (`xaudio`)** — Check status, switch presets, or force Bluetooth earbuds back to A2DP High-Fidelity Stereo (`LDAC` / `aptX` / `AAC` / `SBC-XQ` / `SBC`).

## Requirements

- Linux desktop running **PipeWire + WirePlumber** (default on Linux Mint 22+, Ubuntu 24.04+, Fedora, Pop!_OS)
- **EasyEffects** + **LSP Plugins**:
  ```bash
  sudo apt update && sudo apt install -y easyeffects lsp-plugins-lv2
  ```
  *(Flatpak EasyEffects is also supported automatically.)*

## Install

```bash
git clone https://github.com/daniel-17gr/xaudio.git
cd xaudio
chmod +x install.sh
./install.sh
```

## CLI Usage

```bash
xaudio status                     # Show active sinks, Bluetooth codec/profile, and presets
xaudio apply                      # Re-apply presets, autoloading rules, and WirePlumber fix
xaudio bt-fix                     # Switch connected Bluetooth headphones to A2DP stereo
xaudio preset balanced            # Balanced laptop speaker tuning
xaudio preset warm                # Warmer, punchier bass tuning
xaudio preset flat                # Clean flat profile for headphones
```

## Uninstall

```bash
./uninstall.sh
```

## License

[MIT](LICENSE)
