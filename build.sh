#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

python3 - <<'PY'
import json
import zipfile
from pathlib import Path

root = Path('.')
json.loads((root / 'BinaryHypeDark.theme.json').read_text())

required_files = [
    root / 'META-INF' / 'plugin.xml',
    root / 'BinaryHypeDark.theme.json',
    root / 'BinaryHypeDark.xml',
]
missing = [str(path) for path in required_files if not path.exists()]
if missing:
    raise SystemExit(f"Missing required files: {', '.join(missing)}")

dist = root / 'dist'
dist.mkdir(exist_ok=True)

jar_path = dist / 'Binary-Hype-Dark.jar'
zip_path = dist / 'Binary-Hype-Dark.zip'

jar_entries = [
    (root / 'META-INF' / 'plugin.xml', 'META-INF/plugin.xml'),
    (root / 'BinaryHypeDark.theme.json', 'BinaryHypeDark.theme.json'),
    (root / 'BinaryHypeDark.xml', 'BinaryHypeDark.xml'),
    (root / 'META-INF' / 'pluginIcon.png', 'META-INF/pluginIcon.png'),
]

with zipfile.ZipFile(jar_path, 'w', compression=zipfile.ZIP_DEFLATED) as jar:
    for source, archive_name in jar_entries:
        jar.write(source, archive_name)

with zipfile.ZipFile(zip_path, 'w', compression=zipfile.ZIP_DEFLATED) as plugin_zip:
    plugin_zip.write(jar_path, 'Binary-Hype-Dark/lib/Binary-Hype-Dark.jar')

with zipfile.ZipFile(jar_path) as jar:
    actual = set(jar.namelist())
    expected = {archive_name for _, archive_name in jar_entries}
    if actual != expected:
        raise SystemExit(f"Unexpected JAR contents: {sorted(actual)}")

with zipfile.ZipFile(zip_path) as plugin_zip:
    actual = plugin_zip.namelist()
    expected = ['Binary-Hype-Dark/lib/Binary-Hype-Dark.jar']
    if actual != expected:
        raise SystemExit(f"Unexpected ZIP contents: {actual}")

print(f"Created {jar_path}")
print(f"Created {zip_path}")
PY
