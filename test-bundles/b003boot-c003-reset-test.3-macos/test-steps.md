# Test Steps

## 1. Generate And Install The Test Core

The B003 bootloader is assumed to be already written to the device.

Generate `boardmanager.json` first. By default the generated file uses `file://`
for this bundle directory. Arduino CLI accepts `file://` for the package index,
but local tool archive URLs must be served over HTTP(S). For local hardware
tests, start a local HTTP server and set `BUNDLE_ROOT_URI`.

Windows PowerShell:

```powershell
python3 -m http.server 8765 --bind 127.0.0.1
$env:BUNDLE_ROOT_URI = "http://127.0.0.1:8765"
powershell -ExecutionPolicy Bypass -File .\tools\make-local-boardmanager.ps1
```

macOS:

```sh
python3 -m http.server 8765 --bind 127.0.0.1
BUNDLE_ROOT_URI=http://127.0.0.1:8765 sh ./tools/make-local-boardmanager.sh
```

Install the Board Manager package/core version under test using the generated
local `boardmanager.json`.

Arduino CLI examples:

```sh
arduino-cli version
arduino-cli core update-index --additional-urls "file://$PWD/boardmanager.json"
arduino-cli core install WCH:ch32v@1.0.43-hid-monitor-test.3 --additional-urls "file://$PWD/boardmanager.json"
arduino-cli core list
arduino-cli board list
```

Record the package index URL and confirm the installed core version is
`1.0.43-hid-monitor-test.3` before running hardware tests.

## 2. Download minichlink

Windows, from this directory:

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\download-minichlink.ps1
```

This creates:

```text
.\tools\minichlink-b003boot-c003-reset-test.1-windows-x86_64\bin\minichlink.exe
```

macOS, from this directory:

```sh
sh ./tools/download-minichlink.sh
```

This creates:

```text
./tools/minichlink-b003boot-c003-reset-test.1-macos-bootstrap/bin/minichlink
```

On first execution the macOS bootstrapper builds and caches the native
`minichlink` from `https://github.com/lopple/ch32fun.git` at
`b003boot-c003-reset-test.1`.

## 3. Upload HIDMonitorEcho

Open `sketches/HIDMonitorEcho/HIDMonitorEcho.ino` in Arduino IDE, or compile and
upload it with Arduino CLI using the board/package under test.

After upload, unplug and replug the board USB if the OS keeps stale HID state.

## 4. Confirm USER-to-BOOT Reset

Windows:

```powershell
.\tools\minichlink-b003boot-c003-reset-test.1-windows-x86_64\bin\minichlink.exe -C b003boot -i
```

macOS:

```sh
./tools/minichlink-b003boot-c003-reset-test.1-macos-bootstrap/bin/minichlink -C b003boot -i
```

Expected important lines:

```text
minichlink version - b003boot-c003-reset-test.1
VID:0x1209, PID:0xb003
Trying to reboot 1209:c003 into bootloader
Sent magic packet
Detected CH32V003
HID buffer: 1152 bytes
Read protection: disabled
```

## 5. Boot Back To USER

Windows:

```powershell
.\tools\minichlink-b003boot-c003-reset-test.1-windows-x86_64\bin\minichlink.exe -C b003boot -b
```

macOS:

```sh
./tools/minichlink-b003boot-c003-reset-test.1-macos-bootstrap/bin/minichlink -C b003boot -b
```

Expected important lines:

```text
Booting
Detected CH32V003
```

After this, the HID monitor USER firmware should enumerate again as `1209:C003`.

## 6. Optional Non-USB Sketch

Upload `sketches/BlinkBuiltin2/BlinkBuiltin2.ino` to confirm that normal non-USB
sketch execution still works.

Note: `BlinkBuiltin2` has no USB HID reset path. After uploading it,
USER-to-BOOT reset through minichlink from `1209:C003` is no longer available.
Use a hardware programmer, another BOOT entry method, or re-upload
`HIDMonitorEcho` before repeating the USER-to-BOOT reset test.
