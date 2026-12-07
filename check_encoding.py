from pathlib import Path
import re

for p in Path('lib').rglob('*.dart'):
    s = p.read_text(encoding='utf-8')
    # Find single-quoted strings that contain a question mark
    hits = re.findall(r"'([^'\\]|\\.)*\?([^'\\]|\\.)*'", s)
    for h in hits:
        print(f'{p}: {h}')
