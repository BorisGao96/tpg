import json
d=json.load(open('/home/bas/Projects/tpg/analysis/elf/sections.json'))
for s in d['sections']:
    print(s['name'], s['addr_va'], s['offset'], s['size'])
