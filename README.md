# Echo updates

Signed update files for the **Echo** browser for Windows.

Echo checks `echo-update.json` in this repository and downloads new versions by itself. Every update is signed, and Echo checks each file's signature and checksum before installing. Files that don't match are refused.

## Installing Echo on a new Windows PC

1. Download every `Echo-Setup-<version>.part0` … `.part5` file and `Install-Echo-<version>.bat` into one folder.
2. Double-click the `.bat` file. It joins the parts and starts the installer.

After that, Echo keeps itself up to date from here.
