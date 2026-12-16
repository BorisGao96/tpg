import subprocess, re, os

ENV = dict(os.environ)
ENV.update({'GOROOT':'/root/.gvm/gos/go1.21.5','GOTOOLCHAIN':'local',
            'PATH':'/root/.gvm/gos/go1.21.5/bin:'+ENV.get('PATH','')})

def objdump(binary, sym):
    r = subprocess.run(['go','tool','objdump','-s',sym,binary], capture_output=True, text=True, env=ENV)
    if r.returncode:
        raise RuntimeError(r.stderr)
    return r.stdout

def parse(text):
    rows=[]
    for line in text.splitlines():
        m = re.match(r'\s*[\w:<>]+\s+(0x[0-9a-f]+)\s+([0-9a-f]+)\s+(\S+)\s*(.*)', line)
        if m:
            rows.append({'va':m.group(1),'bytes':m.group(2),'mn':m.group(3),'op':m.group(4).strip()})
    return rows

ORIG = os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app')
PROBE = os.environ.get('TPG_PROBE', '/home/bas/Projects/tpg/validation/w9_probe/build/probe_test')

E = lambda s: re.escape(s)
pairs = [
  'type:.eq.go.opentelemetry.io/otel/attribute.Value',
  'type:.eq.go.opentelemetry.io/otel/attribute.KeyValue',
  'type:.eq.[2]go.opentelemetry.io/otel/attribute.KeyValue',
  'type:.eq.[1]go.opentelemetry.io/otel/attribute.KeyValue',
  'type:.eq.[3]go.opentelemetry.io/otel/attribute.KeyValue',
]
for sym in pairs:
    o = parse(objdump(ORIG, E(sym)))
    p = parse(objdump(PROBE, E(sym)))
    print(f'== {sym}: orig {len(o)} instr, regen {len(p)} instr')
    mismatch=0
    for i,(a,b) in enumerate(zip(o,p)):
        if a['bytes']!=b['bytes'] or a['mn']!=b['mn'] or a['op']!=b['op']:
            mismatch+=1
            print(f'  DIFF @{i}: orig {a} | regen {b}')
    if len(o)!=len(p):
        print('  COUNT DIFF')
    if mismatch==0 and len(o)==len(p) and o:
        print('  ALL EQUAL (bytes+mnemonic+operands), count', len(o))
