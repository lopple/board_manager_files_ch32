# Expected Output Notes

## HIDMonitorEcho USER Firmware

The HID monitor sketch prints this line once after startup:

```text
RV003USB HID monitor echo ready.
```

When the host writes bytes to the HID monitor stream, the sketch echoes the same
bytes back.

## minichlink USER-to-BOOT Reset

The forked minichlink test build should be able to start from USER firmware
enumerated as `1209:C003` and move it into the B003 bootloader.

Key lines:

```text
minichlink version - b003boot-c003-reset-test.1
Trying to reboot 1209:c003 into bootloader
Sent magic packet
Detected CH32V003
HID buffer: 1152 bytes
Flash Storage: 16 kB
Read protection: disabled
```

If `Trying to reboot 1209:c003 into bootloader` does not appear, the tool did
not find the UIAPduino HID monitor USER interface.

If `Sent magic packet` appears but `Detected CH32V003` does not, the USER
firmware accepted or was sent the reset request, but BOOT re-enumeration was not
observed by minichlink.

## Boot Back To USER

Key lines:

```text
Booting
Detected CH32V003
```

After that, unplug/replug only if Windows keeps stale HID state.

