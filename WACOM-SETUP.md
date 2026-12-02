# WACOM-SETUP.md — Wacom Tablet Driver (Agent-Executable)

For Claude Code / Junie: read this file top to bottom. Run the **Verify** commands yourself (read-only).
Run **Install** only after the user confirms. For **Manual steps**, stop and tell the user exactly what to click.
The Wacom driver is intentionally **not in the `Brewfile`**.

## Baseline (audited on the previous Mac, read-only)

| Item | Finding |
|---|---|
| Driver version | **6.4.15-1** (Wacom Center, Wacom Tablet Utility, Wacom Display Settings) |
| Install location | `/Applications/Wacom Tablet.localized/` (vendor `.pkg`; no pkgutil receipt; not Homebrew-managed) |
| Background services | `com.wacom.UpdateHelper`, `com.wacom.DataStoreMgr`, `com.wacom.IOManager`, `com.wacom.wacomtablet` (LaunchDaemons/Agents) |
| Custom configuration | **None found**: no `com.wacom.*` plists in `~/Library/Preferences`, empty `~/Library/Group Containers/EG27766DY7.com.wacom.WacomTabletDriver`, no tablet attached at audit time |
| System extension | None from Wacom |
| Not verified | Privacy & Security grants (protected macOS database) |

Nothing was customized, so **defaults are the target state**. There is no profile to restore.

## Verify (agent runs, read-only)

```sh
ls "/Applications/Wacom Tablet.localized/"                      # expect Wacom Center, Wacom Display Settings, Wacom Tablet Utility
defaults read "/Applications/Wacom Tablet.localized/Wacom Center.app/Contents/Info" CFBundleShortVersionString   # expect 6.4.15-1 (or newer)
ls /Library/LaunchDaemons /Library/LaunchAgents | rg -i wacom   # expect the 4 com.wacom.* plists
ioreg -p IOUSB -w0 | rg -i "wacom|intuos|cintiq|one by"         # a hit means a tablet is attached
```

## Install (agent: ask the user first)

1. Option A — Homebrew cask (version not checked against 6.4.15-1):
   ```sh
   brew install --cask wacom-tablet
   ```
2. Option B — vendor installer: <https://www.wacom.com/support/product-support/drivers>
3. Do **not** add it to `Brewfile` unless the user asks.

## Manual steps (tell the user; the agent cannot do these)

1. Approve any prompts in **System Settings → Privacy & Security**; grant **Input Monitoring / Accessibility** if Wacom Center asks.
2. Plug in the tablet and open **Wacom Center** to set pen buttons, mapping and pressure (defaults are the baseline).
3. Reboot if the installer requests it.
