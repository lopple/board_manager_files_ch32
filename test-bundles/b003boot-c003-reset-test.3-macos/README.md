# b003boot C003 Reset Test Bundle test.3 macOS

This bundle checks the rv003usb B003 bootloader, UIAPduino HID monitor user
firmware, the macOS minichlink USER-to-BOOT reset flow, and the macOS Arduino
HID monitor tools.

The stable `package_uiap.jp_index.json` is intentionally unchanged. Use the
separate test index for this bundle:

```text
https://github.com/lopple/board_manager_files_ch32/releases/download/b003boot-c003-reset-test.3-macos/package_b003boot-c003-reset-test.3_macos_index.json
```

For branch/raw testing before the release is created, use:

```text
https://raw.githubusercontent.com/lopple/board_manager_files_ch32/refs/heads/work/mac-b003boot-reset-test/package_b003boot-c003-reset-test.3_macos_raw_index.json
```

## What To Test

1. Install `WCH:ch32v@1.0.43-hid-monitor-test.3` from the test package index.
2. Build and upload `sketches/HIDMonitorEcho/HIDMonitorEcho.ino`.
3. Confirm the board enumerates as HID monitor user firmware.
4. Confirm `hid-discovery` reports the `1209:C003` HID monitor port.
5. Use `arduino-cli monitor` and confirm PING/READ/WRITE echo behavior.
6. Use minichlink to reset `1209:C003` USER firmware into `1209:B003`, write,
   and boot back to USER.

## Release Assets Referenced By The Index

macOS minichlink Arduino tool:

```text
https://github.com/lopple/ch32fun/releases/download/b003boot-c003-reset-test.2/minichlink-b003boot-c003-reset-test.2-macos-universal-arduino-tool.tar.gz
size=516366
sha256=e7527ff9834772ebfb0875a70bf421029d588052fe8f9110a7be720956657539
```

macOS arduino-hid-monitor Arduino tool:

```text
https://github.com/lopple/arduino-hid-monitor/releases/download/v0.1.0-macos.1/arduino-hid-monitor-0.1.0-macos.1-macos-universal.zip
size=26559
sha256=44ce8366e0f9794fc7417be58ec9d354ea0f79df0d626707cfbf4f1b77704a43
```

Patched CH32 core archive carried by this board manager release:

```text
https://github.com/lopple/board_manager_files_ch32/releases/download/b003boot-c003-reset-test.3-macos/arduino_core_ch32-1.0.43-hid-monitor-test.3-macos.zip
size=1484692
sha256=92eab9bf5c2dd63ce02c9610da44d97800d5b2dbdf84f24925f764f2da08bc40
```

## Files

- `package_b003boot-c003-reset-test.3_macos_index.json`
- `package_b003boot-c003-reset-test.3_macos_raw_index.json`
- `test-bundles/b003boot-c003-reset-test.3-macos/boardmanager.template.json`
- `test-bundles/b003boot-c003-reset-test.3-macos/sketches/HIDMonitorEcho/HIDMonitorEcho.ino`
- `test-bundles/b003boot-c003-reset-test.3-macos/sketches/BlinkBuiltin2/BlinkBuiltin2.ino`
- `test-bundles/b003boot-c003-reset-test.3-macos/test-steps.md`
- `test-bundles/b003boot-c003-reset-test.3-macos/expected-output.md`


