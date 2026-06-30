#!/usr/bin/env sh
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
bundle_dir=$(CDPATH= cd -- "$script_dir/.." && pwd)
template_path="$bundle_dir/boardmanager.template.json"
output_path="$bundle_dir/boardmanager.json"

if [ -n "${BUNDLE_ROOT_URI:-}" ]; then
  bundle_uri=${BUNDLE_ROOT_URI%/}
else
  if ! command -v python3 >/dev/null 2>&1; then
    echo "python3 is required to create a file:// boardmanager URL" >&2
    exit 1
  fi

  bundle_uri=$(python3 - "$bundle_dir" <<'PY'
from pathlib import Path
import sys
print(Path(sys.argv[1]).resolve().as_uri())
PY
)
fi

python3 - "$template_path" "$output_path" "$bundle_uri" <<'PY'
from pathlib import Path
import sys

template_path = Path(sys.argv[1])
output_path = Path(sys.argv[2])
bundle_uri = sys.argv[3].rstrip("/")

output_path.write_text(
    template_path.read_text(encoding="utf-8").replace("__BUNDLE_ROOT_URI__", bundle_uri),
    encoding="utf-8",
)
PY

echo "boardmanager: $output_path"
echo "bundleUri: $bundle_uri"
