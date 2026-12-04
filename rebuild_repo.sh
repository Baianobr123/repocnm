#!/bin/bash
set -e
ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"
# re-zip repository addon
rm -f repo/repository.cinemundo/repository.cinemundo-*.zip
VER=$(grep -oP 'version="\K[^"]+' repository.cinemundo/addon.xml | head -1)
zip -r -q "repo/repository.cinemundo/repository.cinemundo-${VER}.zip" repository.cinemundo
# rebuild addons.xml from zips
python3 - <<'PY'
import hashlib, zipfile
from pathlib import Path
from xml.etree import ElementTree as ET
repo = Path('repo')
addons = ET.Element('addons')
def indent(elem, level=0):
    i = "\n" + level*"  "
    if len(elem):
        if not elem.text or not elem.text.strip():
            elem.text = i + "  "
        for e in elem:
            indent(e, level+1)
        if not e.tail or not e.tail.strip():
            e.tail = i
    if level and (not elem.tail or not elem.tail.strip()):
        elem.tail = i
for zpath in sorted(repo.glob('*/*.zip')):
    with zipfile.ZipFile(zpath) as z:
        names = [n for n in z.namelist() if n.endswith('addon.xml') and n.count('/') <= 1]
        root = ET.fromstring(z.read(names[0]))
    addons.append(root)
indent(addons)
data = ET.tostring(addons, encoding='utf-8', xml_declaration=True)
(repo/'addons.xml').write_bytes(data)
(repo/'addons.xml.md5').write_text(hashlib.md5(data).hexdigest()+'\n')
print('OK', repo/'addons.xml')
PY
