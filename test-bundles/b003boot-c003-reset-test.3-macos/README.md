# b003boot C003 Reset Test Bundle test.3 macOS local

This bundle checks the rv003usb B003 bootloader, UIAPduino HID monitor user
firmware, and minichlink USER-to-BOOT reset flow on Windows or macOS.

The B003 bootloader from the release below must already be written to the
device.

## What To Test

1. Generate and install the local test core with `boardmanager.json`.
2. Build and upload `sketches/HIDMonitorEcho/HIDMonitorEcho.ino`.
3. Confirm the board enumerates as HID monitor user firmware.
4. Use the forked minichlink test build to reset `1209:C003` USER firmware into
   the `1209:B003` bootloader.
5. Use minichlink to boot back to USER.
6. Optionally upload `sketches/BlinkBuiltin2/BlinkBuiltin2.ino` as a non-USB
   sanity check.

## macOS Notes

The macOS minichlink package is a bootstrapper. On first use it clones
`https://github.com/lopple/ch32fun.git` at `b003boot-c003-reset-test.1`, applies the bundled macOS B003 libusb patch, builds a
native `minichlink`, caches it in the Arduino tool directory, then forwards all
arguments to that native binary.

macOS prerequisites:

- Xcode Command Line Tools: `xcode-select --install`
- Homebrew packages: `brew install libusb pkg-config`
- Apple Silicon: the bundled WCH GCC archive is x86_64, so Rosetta may be needed

The `arduino-hid-monitor` tool package is a macOS placeholder because this core
version exposes HID monitor pluggable discovery/monitor recipes on Windows only.

For local Board Manager installs, Arduino CLI accepts a `file://` package index but does not accept `file://` tool archive URLs. Serve this bundle over local HTTP and set `BUNDLE_ROOT_URI`, for example:

```sh
python3 -m http.server 8765 --bind 127.0.0.1
BUNDLE_ROOT_URI=http://127.0.0.1:8765 sh ./tools/make-local-boardmanager.sh
```

## Releases

Bootloader artifact test release:

https://github.com/lopple/rv003usb/releases/tag/b003-gcc8-asm-stability-test.1

minichlink Windows test release:

https://github.com/lopple/ch32fun/releases/tag/b003boot-c003-reset-test.1

Windows minichlink archive:

```text
https://github.com/lopple/ch32fun/releases/download/b003boot-c003-reset-test.1/minichlink-b003boot-c003-reset-test.1-windows-x86_64.zip
sha256=23729cd80436242b5e7196a78b8191ed219155a9499ef1fb269987f8c544bebe
```

Local macOS minichlink bootstrap archive:

```text
tools/minichlink-b003boot-c003-reset-test.1-macos-bootstrap-1.0.0.tar.gz
sha256=41f47305c18ec85a77ae4baa730a563a71a7370136dce3cea882f506ad8da82a
```

Core package test tag:

https://github.com/lopple/arduino_core_ch32/releases/tag/1.0.43-hid-monitor-test.3

Core archive metadata used by `boardmanager.template.json`:

```text
version=1.0.43-hid-monitor-test.3
archiveFileName=arduino_core_ch32-1.0.43-hid-monitor-test.3.zip
size=1455285
sha256=bc34753842df4049c675164c5bf6d4c4648e70aa2b6e7c86199cbfb05e1006c4
```

## Files

- `sketches/HIDMonitorEcho/HIDMonitorEcho.ino`
- `sketches/BlinkBuiltin2/BlinkBuiltin2.ino`
- `boardmanager.template.json`
- `tools/make-local-boardmanager.ps1`
- `tools/make-local-boardmanager.sh`
- `tools/download-minichlink.ps1`
- `tools/download-minichlink.sh`
- `test-steps.md`
- `expected-output.md`
