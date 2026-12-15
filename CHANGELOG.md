# Changelog

Version numbers: last number = fixes, middle = new features, first = big changes.

## 1.1.2 - (not released yet)

- The EdiaHelper window follows the adapter choice while it is open: after an automatic switch (or a switch from the tray menu) the choice box showed the old adapter until the window was closed and opened again. The tray icon and the "Current setting" line were already right. Found on a laptop: plugged-in ENET cable chosen, then connected to the MHD K-line WiFi.
- The package shows only one **Install** and one **Uninstall**: the PowerShell scripts behind `Install.cmd` / `Uninstall.cmd` moved into a `scripts` subfolder (Windows hides file extensions, so `Install.cmd` and `Install.ps1` both looked like "Install", and only one of them installs). The same in `C:\Program Files\EdiaHelper`; the loose copies of earlier versions are removed when updating.
- **"ENET cable" is a normal choice now** (it was hidden until tested): tested on an F11 with ISTA 4.39, which found the car right away. It is chosen by hand; automatic switching still reacts only to the MHD WiFi and the K+DCAN cable. ICOM stays hidden (developer mode) until it has been tested.
- **The installer starts with "K+DCAN cable"** instead of "MHD WiFi - K-line / D-CAN": INPA and ISTA keep BMW's own DLLs as before the installation, and automatic switching moves to the MHD when its WiFi is connected. Plugging in the cable while "K+DCAN cable" is already chosen now also matches obd.ini to its COM port (before, that only happened when switching to the cable).

## 1.1.1 - 2026-12-06

- **Only the K+DCAN cable is treated as the cable.** Until now every FTDI USB device counted as a K+DCAN cable: plugging in a Haltech ECU (FTDI FT232H) switched EdiaHelper to "K+DCAN cable" and wrote the ECU's COM port into obd.ini. Now only FTDI's FT232R (FT232RL / FT232RQ, the chip of K+DCAN cables) is recognised automatically. Other FTDI devices are not switched to and not changed; the cable area shows them as "Other USB serial device ... not used". A cable with another chip can be confirmed once with "Use another device as the cable...", and is then remembered.
- The trace size counts the real size of trace files that ISTA still has open (Windows listed them as 0 KB during an ISTA session).

## 1.1.0 - 2026-11-25

- **Trace level** on the EDIABAS folders tab: a dropdown for `IfhTrace` 0-3 with a short description of each level. It sets INPA's and ISTA's EDIABAS.INI at once and applies to both the K+DCAN cable (BMW's EDIABAS) and the MHD (EdiabasLib). Level 3 asks for confirmation. "Open trace folders" opens the trace folders and shows their size. A level left on is set back to 0 whenever EdiaHelper starts. Check connection warns while a trace level is on.
- EdiaHelper's EdiabasLib.config files no longer set `IfhTrace` / `ApiTrace`, so EDIABAS.INI is the one place for the trace level (EdiabasLib reads EDIABAS.INI first and its config file second, which used to override it with 0).
- Traces keep every EDIABAS start: `AppendTrace = 1` in EdiaHelper's EdiabasLib configs (ISTA starts EDIABAS several times, and each start used to replace the file), and `TraceBuffering = 0` whenever a level above 0 is set (buffered lines were lost when ISTA ended EDIABAS abruptly). Found in the first in-car test of 1.1.0.
- "Delete trace files" button (asks first; files still in use are skipped).
- The trace folders include ISTA's session log folders (`ISTA\Logs\<session>`): ISTA redirects EDIABAS's trace there, for the MHD and the cable alike. Only EDIABAS's own trace files (`api*.trc`, `ifh*.trc`) are counted and deleted; ISTA's other logs ("Last seen" reads them) and other programs' files are never touched.
- `EdiaHelper.exe /trace:<0-3>` sets the trace level from the command line.

## 1.0.1 - 2026-11-21

- **ISTA works right after installing EdiaHelper, also with a fresh ISTA installation:** switching now also sets `Interface` in ISTA's own EDIABAS.INI (STD:OBD for the MHD K-line / D-CAN and the K+DCAN cable, ENET for the MHD's ENET mode). A fresh ISTA has `REMOTE` there, so ISTA's "EDIABAS standard settings" connection did not work until it was changed by hand. Check connection checks ISTA's interface too.
- The installer says clearly when it was started from the source code (GitHub's "Code → Download ZIP") instead of the installable package.
- Full VINs are no longer written to the log (the NCS backup "module not found" line keeps only the last 7 characters).

The ISTA problem was found on a second laptop with a freshly installed ISTA; 1.0.0 had been tested only on a computer whose ISTA was already set to STD:OBD.

## 1.0.0 - 2026-11-20

First public version.

- **Adapter switching** for INPA, NCS Expert and ISTA: MHD WiFi K-line / D-CAN, MHD WiFi ENET, K+DCAN cable. From the window or the tray menu.
- **MHD relay**: lets ISTA identify D-CAN cars through the MHD (forwards only well-formed BMW-FAST telegrams on MHD CAN networks). Connects only on MHD networks.
- **Tray icon** with the connection state (grey / K / D / E / C).
- **Automatic switching** when an MHD WiFi or the K+DCAN cable is connected (optional; only when exactly one adapter is connected, never while INPA / NCS Expert / ISTA are open).
- **K+DCAN cable setup**: finds the cable's COM port, writes it into obd.ini (INPA and ISTA), sets the latency timer to 1 ms.
- **Check connection**: checks folders, DLLs, runtimes, settings, WiFi, adapter / cable and says in plain words what is wrong.
- **Last seen**: when each adapter was last connected and which car was read then (from ISTA's session logs and the NCS Expert backups).
- **NCS Expert coding backups** (optional): every FSW_PSW.TRC / NETTODAT.TRC / FA.TRC NCS Expert writes is saved with the module name and time; the module is recognised from the trace itself. Whole-car files are named "All modules".
- **Check for updates** (About window): asks GitHub for the newest release only when pressed, and tells what is new and how to update. Never downloads or installs anything by itself.
- **BMW's original DLLs kept per EDIABAS folder** (`EdiaHelper-original`), so INPA and ISTA can have different EDIABAS versions; a newer original (e.g. after an ISTA update) is saved before it is switched away.
- **Installer and uninstaller** with backups of every changed EDIABAS file; installs to `C:\Program Files\EdiaHelper`. Gives your account rights only on the files it switches, and Uninstall takes them back. Uninstall puts BMW's own DLLs back (never an EdiabasLib one) plus the settings files from before the first installation. Takes over an older "Adapter Switch" installation and its settings.
- Includes EdiabasLib 8.0.0.407 (GPLv3, unmodified), checked by its SHA-256 fingerprint.
- Command line for support: `/check <file>`, `/lastseen <choice> <file>`, `/identify <trace> <file>`, `/screenshot <prefix>`.

Tested: see "Tested with" in README.md.
