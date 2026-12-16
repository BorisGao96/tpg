import subprocess, re, os
ENV = dict(os.environ)
ENV.update({'GOROOT':'/root/.gvm/gos/go1.21.5','GOTOOLCHAIN':'local','PATH':'/root/.gvm/gos/go1.21.5/bin:'+ENV.get('PATH','')})
def objdump(binary, sym):
    r = subprocess.run(['go','tool','objdump','-s',sym,binary], capture_output=True, text=True, env=ENV)
    return r.stdout
def parse(text):
    rows=[]
    for line in text.splitlines():
        m = re.match(r'\s*[\w:<>]+\s+(0x[0-9a-f]+)\s+([0-9a-f]+)\s+(\S+)\s*(.*)', line)
        if m: rows.append({'va':int(m.group(1),16),'bytes':m.group(2),'mn':m.group(3),'op':m.group(4).strip()})
    return rows
E=lambda s: re.escape(s)
ORIG=os.environ.get('TPG_ORIG', '/home/bas/Projects/tpg/original/app'); PROBE=os.environ.get('TPG_PROBE', '/home/bas/Projects/tpg/validation/w9_probe/build/probe_test')
syms=['type:.eq.go.opentelemetry.io/otel/attribute.Value','type:.eq.go.opentelemetry.io/otel/attribute.KeyValue','type:.eq.[2]go.opentelemetry.io/otel/attribute.KeyValue']
for s in syms:
    o=parse(objdump(ORIG,E(s))); p=parse(objdump(PROBE,E(s)))
    ok=True
    assert len(o)==len(p), (len(o),len(p))
    for a,b in zip(o,p):
        if a['bytes']!=b['bytes']:
            # only CALL/JMP rel32 may differ; check operand symbolic names match
            if a['mn'] in ('CALL',) and a['op']==b['op']:
                continue
            ok=False
            print('REAL DIFF', s, a, b)
        # jumps: bytes equal -> rel displacement equal
    print(s, '=>', 'PASS: bytes identical except CALL rel32 (same resolved target); all jump rel displacements identical' if ok else 'FAIL')
