# Test Steps

The B003 bootloader is assumed to be already written to the device.

## 1. Install The Test Core

Release package index URL:

```text
https://github.com/lopple/board_manager_files_ch32/releases/download/b003boot-c003-reset-test.3-macos/package_b003boot-c003-reset-test.3_macos_index.json
```

Branch/raw package index URL for pre-release validation:

```text
https://raw.githubusercontent.com/lopple/board_manager_files_ch32/refs/heads/work/mac-b003boot-reset-test/package_b003boot-c003-reset-test.3_macos_raw_index.json
```

Arduino CLI example:

```sh
export TEST_INDEX_URL="https://raw.githubusercontent.com/lopple/board_manager_files_ch32/refs/heads/work/mac-b003boot-reset-test/package_b003boot-c003-reset-test.3_macos_raw_index.json"
arduino-cli version
arduino-cli core update-index --additional-urls "$TEST_INDEX_URL"
arduino-cli core install WCH:ch32v@1.0.43-hid-monitor-test.3 --additional-urls "$TEST_INDEX_URL"
arduino-cli core list
arduino-cli board list
```

Record the package index URL and confirm the installed core version is
`1.0.43-hid-monitor-test.3` before running hardware tests.

## 2. Compile HIDMonitorEcho

```sh
arduino-cli compile --fqbn WCH:ch32v:CH32V00x_EVT sketches/HIDMonitorEcho
```

## 3. Upload HIDMonitorEcho

Use the discovered HID monitor port. A placeholder `hid://macos/...` port is
also accepted by the upload recipe because minichlink performs discovery.

```sh
arduino-cli upload -p hid://macos/placeholder --fqbn WCH:ch32v:CH32V00x_EVT sketches/HIDMonitorEcho
```

Expected important lines:

```text
Writing image
Image written.
Booting
```

## 4. Confirm USER Firmware Discovery

```sh
arduino-cli board list
```

Expected important fields:

```text
Protocol hid-monitor
Board Name CH32V00x
FQBN WCH:ch32v:CH32V00x_EVT
```

## 5. Confirm Monitor PING/READ/WRITE

```sh
printf 'abc\n' | arduino-cli monitor -p hid://macos/placeholder --fqbn WCH:ch32v:CH32V00x_EVT
```

Expected important output:

```text
RV003USB HID monitor echo ready.
abc
```

## 6. Optional Non-USB Sketch

Upload `sketches/BlinkBuiltin2/BlinkBuiltin2.ino` to confirm that normal non-USB
sketch execution still works.

Note: `BlinkBuiltin2` has no USB HID reset path. After uploading it,
USER-to-BOOT reset through minichlink from `1209:C003` is no longer available.
Use a hardware programmer, another BOOT entry method, or re-upload
`HIDMonitorEcho` before repeating the USER-to-BOOT reset test.


