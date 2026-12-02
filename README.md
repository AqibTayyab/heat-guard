<div align="center">

<img src="assets/banner.svg" alt="heat-guard: CPU heat alerts that name the culprit." width="100%">

**Know your laptop is overheating *before* it throttles, and see which program is to blame.**

![license: MIT](https://img.shields.io/badge/license-MIT-3fb950?style=flat-square) ![platform: Linux Mint 22](https://img.shields.io/badge/platform-Linux%20Mint%2022-87cf3e?style=flat-square&logo=linuxmint&logoColor=white) ![python: 3, no dependencies](https://img.shields.io/badge/python-3,%20no%20dependencies-3776ab?style=flat-square&logo=python&logoColor=white) ![access: read-only, no root](https://img.shields.io/badge/access-read--only,%20no%20root-orange?style=flat-square)

[Install](#quick-start) · [Usage](#commands) · [Troubleshooting](#troubleshooting) · [License](#license) · [Issues](https://github.com/AqibTayyab/heat-guard/issues)

</div>

---

## ✨ Highlights

- 🔥 **Desktop alerts** at a "warm" and a "hot" level (you choose the limits)
- 🕵️ **Names the busiest programs** in every alert
- 🔒 **Read-only:** never changes fan speed, CPU speed or any system setting
- ⚙️ **Runs as a systemd user service**, started at every login with one command

`heat-guard status` shows peak temperature, every sensor, fan speed (if your laptop reports it) and the top 3 CPU programs.

---

CPU heat alerts for Linux Mint. It watches the CPU temperature in the background and sends a desktop notification when the laptop gets warm or hot, naming the program that is using the CPU.

- **Tested on:** Linux Mint 22.3, kernel 7.0.0-43, Alienware M14x (Intel `coretemp` sensors)
- **Needs:** Python 3 and `notify-send` (both already on Linux Mint). No root, no extra packages.
- **Safety:** it only reads sensors. It never changes fan speed, CPU speed or any system setting.

## Files

| Path | Purpose |
|---|---|
| `~/.local/bin/heat-guard` | The installed command (the service points here) |
| `~/.config/systemd/user/heat-guard.service` | Background service, created by `heat-guard install` |

## Quick start

```bash
git clone https://github.com/AqibTayyab/heat-guard.git
cd heat-guard
./install.sh
```

Then:

```bash
heat-guard status      # show temperatures, fans and busiest programs
heat-guard test        # send a test notification
heat-guard install     # start now and at every login
```

## Commands

| Command | What it does |
|---|---|
| `heat-guard status` | One-time report: CPU peak temperature, every sensor, fan speed (if available), top 3 CPU programs |
| `heat-guard watch` | Runs in the foreground and sends alerts. Stop with Ctrl+C |
| `heat-guard install` | Creates and starts the background service |
| `heat-guard uninstall` | Stops and removes the background service |
| `heat-guard test` | Sends one test notification |

Options for `status`, `watch` and `install`:

| Option | Default | Meaning |
|---|---|---|
| `--warn` | 80 | Temperature (C) for the "getting warm" alert |
| `--hot` | 90 | Temperature (C) for the "hot" alert |
| `--interval` | 5 | Seconds between checks |

`--warn` must be lower than `--hot`.

## How alerts work

The tool uses the highest CPU sensor reading (the "peak").

| Peak temperature | Alert |
|---|---|
| At or above `--warn` | "CPU is getting warm" (normal priority), once |
| At or above `--hot` | "CPU is hot" (critical priority), repeated every 2 minutes at most while it stays hot |
| Cooled 5 C below the level it was in | "CPU temperature back to normal" |

The 5 C gap stops repeated alerts when the temperature hovers around a limit. Each alert names the busiest programs, for example `chrome 85%, cinnamon 12%`.

## Changing the limits

Reinstall with new values:

```bash
heat-guard uninstall
heat-guard install --warn 75 --hot 88
```

The defaults suit a laptop that idles around 60 to 65 C. If you get too many alerts during normal use, raise `--warn`. Do not set `--hot` close to your CPU's maximum rated temperature, because it will then warn too late to help.

## Testing the alerts

Your normal temperature is too low to trigger the alerts, so test with low limits. Stop the service first so you don't get double popups:

```bash
systemctl --user stop heat-guard.service
heat-guard watch --warn 40 --hot 50
```

A "getting warm" or "hot" popup should appear within a few seconds. Press Ctrl+C, then start the service again:

```bash
systemctl --user start heat-guard.service
```

## Checking and logs

```bash
systemctl --user status heat-guard.service        # is it running?
journalctl --user -u heat-guard.service -n 30     # recent state changes
```

The log has one line each time the level changes, for example `14:02:11 ok -> warn at 81 C`.

## Updating the script

```bash
git pull
./install.sh
systemctl --user restart heat-guard.service
```

## Uninstall

```bash
heat-guard uninstall   # stops and removes the background service
./uninstall.sh         # removes the command from ~/.local/bin
```

## Troubleshooting

**"No CPU temperature sensor found"**
Install the sensor tools and let them detect your hardware:
```bash
sudo apt install lm-sensors
sudo sensors-detect
```

**Test notification works, but no alerts from the background service**
Check the service for errors with `systemctl --user status heat-guard.service`. The service needs your desktop session, so it will not send popups from a plain text console login.

**Service is not running after a reboot**
Run `systemctl --user enable --now heat-guard.service`, then check the status.

**Fan line says "does not report fan speed"**
Known on some laptops (it was the case on the Alienware M14x this was written on). Linux has no fan sensor to read here, so the tool cannot show or alert on fan speed, and it also cannot detect a stopped fan. It still watches temperature, which is the more useful signal. Some Dell models expose the fan through the `dell-smm-hwmon` driver. You can try `sudo modprobe dell-smm-hwmon`, and if it reports an error, leave it alone.

## Limits

- It warns you but cannot cool the laptop. When you get an alert, close heavy programs, clear the vents of dust, and use the laptop on a hard surface.
- Linux already throttles the CPU and shuts the machine down at dangerous temperatures. Heat Guard is an early warning on top of that, not a replacement.
- Only CPU temperature is monitored. GPU, disk and battery temperatures are not included.
- Fan speed shows only if the laptop reports it to Linux.

## Verified on the author's laptop

- `status` reads all five `coretemp` sensors (package and four cores).
- `test` notification appears on the desktop.
- `install` starts the service.
- Not yet confirmed: a real "warm" or "hot" alert. Use "Testing the alerts" above to check it, and please open an issue if it misbehaves on your hardware.

## License

MIT. See [LICENSE](LICENSE).

---

---

---

<div align="center">

<sub>Made by [Muhammad Aqib Tayyab](https://github.com/AqibTayyab) · Something behave differently on your laptop? [Open an issue](https://github.com/AqibTayyab/heat-guard/issues) · ⭐ A star helps other Mint users find it</sub>

</div>
