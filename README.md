# USB Loader

[Launch-Loader.cmd](./Launch-Loader.cmd) is a Windows script that copies the highest-numbered `Loader (number).exe` from a removable drive at `D:\` to your PC, starts the local copy, and immediately asks Windows to eject the drive.

> [!WARNING]
> Only use a trusted USB drive and executable. The script selects a file by name and runs it without checking its signature or asking you to confirm the selection.

## Quick start

1. [Download Launch-Loader.cmd](https://github.com/werdbrian/USB-Loader/raw/refs/heads/main/Launch-Loader.cmd) and save it on your PC. The executable is not included.
2. In File Explorer, confirm that Windows assigned the USB drive the letter `D:`. The drive label can be anything.
3. Put the executable at the top level of the drive, for example `D:\Loader (10).exe`.
4. Double-click `Launch-Loader.cmd` on your PC. Wait for Windows to confirm safe removal before unplugging the drive.

The script uses Windows PowerShell and File Explorer. No additional software is required on a standard Windows desktop.

## Which file runs?

If the drive contains both `Loader (7).exe` and `Loader (10).exe`, the script runs **Loader (10).exe**. It compares the numbers, regardless of when the files were modified. Capitalization and spaces before the opening parenthesis are optional, so `loader(12).exe` also matches. Subfolders are skipped.

## Where the copy goes

The executable stays in `%LOCALAPPDATA%\USB Loader` after it runs. Running the script again replaces any copy with the same name. Other versions remain there.

Only the executable is copied. Programs that need nearby configuration files, DLLs, or continued access to the USB drive may fail to start or work incorrectly after ejection.

## Troubleshooting

| Message | What to do |
| --- | --- |
| D: is not ready or is not a removable drive | Check the drive letter and how Windows identifies the device. The script only accepts removable drives at D:. |
| No numbered Loader executable found | Show file extensions in File Explorer and check the name, parentheses, and location. |
| Ejection is unconfirmed | The program has already launched. Close files and windows using the USB drive, then eject it manually in File Explorer. Wait for Windows to confirm before unplugging. |
