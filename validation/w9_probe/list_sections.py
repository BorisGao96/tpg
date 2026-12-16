import json
import os
d=json.load(open(os.environ.get('TPG_ROOT', '/home/bas/Projects/tpg') + '/analysis/elf/sections.json'))
for s in d['sections']:
    print(s['name'], s['addr_va'], s['offset'], s['size'])
