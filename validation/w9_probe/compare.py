import os
import subprocess, json, sys, re

def objdump(binary, sym):
    r = subprocess.run(['go','tool','objdump','-s',sym,binary], capture_output=True, text=True,
                       env={'GOROOT':'/root/.gvm/gos/go1.21.5','PATH':'/root/.gvm/gos/go1.21.5/bin:/usr/bin:/bin'})
    return r.stdout

def parse(text):
    rows=[]
    for line in text.splitlines():
        m = re.match(r'\s*[\d:]+\s+(0x[0-9a-f]+)\t([0-9a-f]+)\t(\S+)\s*(.*)', line)
        if m:
            rows.append({'va':m.group(1),'bytes':m.group(2),'mn':m.group(3),'op':m.group(4).strip()})
    return rows

ORIG = os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app')
PROBE = os.environ.get('TPG_PROBE', '/home/bas/Projects/tpg/validation/w9_probe/build/probe_test')

pairs = [
  ('type:.eq.go.opentelemetry.io/otel/attribute.Value', 'type:.eq.go.opentelemetry.io/otel/attribute.Value'),
  ('type:.eq.go.opentelemetry.io/otel/attribute.KeyValue', 'type:.eq.go.opentelemetry.io/otel/attribute.KeyValue'),
  ('type:.eq.[2]go.opentelemetry.io/otel/attribute.KeyValue', 'type:.eq.[2]go.opentelemetry.io/otel/attribute.KeyValue'),
]
for osym, psym in pairs:
    o = parse(objdump(ORIG, osym))
    p = parse(objdump(PROBE, psym))
    print(f'== {osym}: orig {len(o)} instr, regen {len(p)} instr')
    mismatch=0
    for i,(a,b) in enumerate(zip(o,p)):
        if a['bytes']!=b['bytes'] or a['mn']!=b['mn'] or a['op']!=b['op']:
            mismatch+=1
            print(f'  DIFF @{i}: orig {a} | regen {b}')
    if len(o)!=len(p):
        print(f'  COUNT DIFF: orig {len(o)} vs regen {len(p)}')
    if mismatch==0 and len(o)==len(p):
        print('  ALL EQUAL (bytes+mnemonic+operands)')
