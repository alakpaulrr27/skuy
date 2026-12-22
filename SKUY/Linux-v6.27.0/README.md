# SKUY for Linux

Linux-native companion to the existing SKUY Windows setup. It reuses the existing
`../config.json` pool and wallet configuration. The launcher calculates 75% of the
online logical CPUs (rounded down, minimum one) and passes that thread count to XMRig.

## Requirements

- Linux x86_64 / amd64 (the selected upstream archive is static Linux x64)
- `bash`, `tar`, and either `curl` or `wget`
- `python3` for validating the shared JSON configuration during installation
- A supported graphical desktop session for global XDG autostart

On Debian/Ubuntu, install the basic tools if needed:

```bash
sudo apt update
sudo apt install -y curl tar python3
```

## Install

From this directory:

```bash
sudo ./install.sh
```

The installer downloads the official XMRig **v6.27.0 static Linux x64** release from:

`https://github.com/xmrig/xmrig/releases/download/v6.27.0/xmrig-6.27.0-linux-static-x64.tar.gz`

It extracts the `xmrig` executable into `/opt/skuy/xmrig`, installs the shared
configuration into `/opt/skuy/config.json`, and installs the launcher. The download
script is also retained at `/opt/skuy/get-xmrig.sh`; if the binary is later removed,
`start.sh` attempts to download it again.

## Global GUI autostart

The installer creates:

`/etc/xdg/autostart/skuy-xmrig.desktop`

This is a GUI-session autostart entry, not a boot-time system service. On supported
desktop environments it starts a visible terminal for each user's GUI login. Multiple
simultaneous desktop sessions may therefore start multiple miner instances.

Test manually:

```bash
/opt/skuy/start.sh
```

Stop with `Ctrl+C` in the terminal.

## Uninstall

```bash
sudo ./uninstall.sh
```

The uninstaller removes the installed files and global autostart entry. It does not
terminate an already-running process.

## Notes

- `config.json` is shared with the Windows setup; keep pool and wallet settings there.
- Linux uses the native static `xmrig` executable. `XMR.exe`, Windows DLLs, and the
  Windows kernel driver are not used on Linux.
- The launcher uses 75% of online logical CPUs, rounded down, with a minimum of one thread.
- The selected archive is specifically for x86_64/amd64; ARM Linux needs a different build.
- Global XDG autostart applies to supported graphical desktop sessions; it does not
  automatically start mining on a headless server.
- Review local laws, electricity costs, thermal limits, and hardware-owner permission
  before mining. Keep the miner visible and under the machine owner's control.
