#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

python3 - <<'PY'
import json
import zipfile
from pathlib import Path

root = Path('.')
json.loads((root / 'BinaryHypeTheme.theme.json').read_text())

required_files = [
    root / 'META-INF' / 'plugin.xml',
    root / 'BinaryHypeTheme.theme.json',
    root / 'BinaryHypeTheme.xml',
]
missing = [str(path) for path in required_files if not path.exists()]
if missing:
    raise SystemExit(f"Missing required files: {', '.join(missing)}")

dist = root / 'dist'
dist.mkdir(exist_ok=True)

jar_path = dist / 'Binary-Hype-Theme.jar'
zip_path = dist / 'Binary-Hype-Theme.zip'

for artifact_path in (jar_path, zip_path):
    artifact_path.unlink(missing_ok=True)

jar_entries = [
    (root / 'META-INF' / 'plugin.xml', 'META-INF/plugin.xml'),
    (root / 'BinaryHypeTheme.theme.json', 'BinaryHypeTheme.theme.json'),
    (root / 'BinaryHypeTheme.xml', 'BinaryHypeTheme.xml'),
    (root / 'META-INF' / 'pluginIcon.svg', 'META-INF/pluginIcon.svg'),
    (root / 'META-INF' / 'pluginIcon_dark.svg', 'META-INF/pluginIcon_dark.svg'),
    (root / 'icons' / 'treeCollapsedSelected.svg', 'icons/treeCollapsedSelected.svg'),
    (root / 'icons' / 'treeExpandedSelected.svg', 'icons/treeExpandedSelected.svg'),
]

with zipfile.ZipFile(jar_path, 'w', compression=zipfile.ZIP_DEFLATED) as jar:
    for source, archive_name in jar_entries:
        jar.write(source, archive_name)

with zipfile.ZipFile(zip_path, 'w', compression=zipfile.ZIP_DEFLATED) as plugin_zip:
    plugin_zip.write(jar_path, 'Binary-Hype-Theme/lib/Binary-Hype-Theme.jar')

with zipfile.ZipFile(jar_path) as jar:
    actual = set(jar.namelist())
    expected = {archive_name for _, archive_name in jar_entries}
    if actual != expected:
        raise SystemExit(f"Unexpected JAR contents: {sorted(actual)}")

with zipfile.ZipFile(zip_path) as plugin_zip:
    actual = plugin_zip.namelist()
    expected = ['Binary-Hype-Theme/lib/Binary-Hype-Theme.jar']
    if actual != expected:
        raise SystemExit(f"Unexpected ZIP contents: {actual}")

print(f"Created {jar_path}")
print(f"Created {zip_path}")
PY
