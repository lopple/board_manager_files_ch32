#!/usr/bin/env sh
set -eu

version="b003boot-c003-reset-test.1"
archive_name="minichlink-$version-macos-bootstrap-1.0.0.tar.gz"
expected_sha256="41f47305c18ec85a77ae4baa730a563a71a7370136dce3cea882f506ad8da82a"

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
archive_path="$script_dir/$archive_name"
extract_root="$script_dir/minichlink-$version-macos-bootstrap"

if [ ! -f "$archive_path" ]; then
  echo "Archive not found: $archive_path" >&2
  exit 1
fi

actual_sha256=$(shasum -a 256 "$archive_path" | awk '{print tolower($1)}')
echo "sha256=$actual_sha256"
if [ "$actual_sha256" != "$expected_sha256" ]; then
  echo "SHA256 mismatch. Expected $expected_sha256" >&2
  exit 1
fi

case "$extract_root" in
  "$script_dir"/*) ;;
  *) echo "Refusing to extract outside tools directory: $extract_root" >&2; exit 1 ;;
esac

rm -rf "$extract_root"
mkdir -p "$extract_root"
tar -xzf "$archive_path" -C "$extract_root"
chmod +x "$extract_root/bin/minichlink"

echo "minichlink: $extract_root/bin/minichlink"
echo "Download and extraction completed."
