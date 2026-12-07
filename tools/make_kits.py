# Builds more Moiré kits from a local vintage drum library: copies one file per voice into media/samples/<kit>/,
# adds them to media/samples/kits.json and as named slots in moire.kits.json.
import os, re, json, shutil, sys
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LIB=os.environ.get('MOIRE_SAMPLE_LIBRARY',os.path.join(ROOT,'..','Manual Library','AUDIO','Samples','VINTAGE DRUMS MASTER ALL'))
KITS=[('CR-78','Roland CR-78 CompuRhythm'),('TR-606','Roland TR-606 Drumatix'),('TR-707','Roland TR-707'),('DMX','Oberheim DMX'),
      ('LM-1','Linn LM-1'),('Drumulator','E-MU Drumulator'),('KPR-77','Korg KPR-77'),('RZ-1','Casio RZ-1 Rhythm Composer'),
      ('MPC-60','Akai MPC-60'),('Drumtraks','Sequential Circuits Drumtraks'),('Mini Pops','Korg Mini Pops 35'),('TR-626','Roland TR-626'),
      ('DDM-110','Korg DDM-110 Super Drums'),('RX-5','Yamaha RX-5')]
ROLES={'A':[r'cl.?hh|clhat|closed|chat|hhc|hh ?cl|hhclose|cl hh|\bch\b|hat ?closed|\bhh\d?\b|hat1a'],
 'B':[r'rim|sst|stick|stik|side|clave|click|clik'],
 'C':[r'conga|cnga|bongo|bngo|lo.?tom|low tom|tom ?l|ltom|\blt\b|mid ?tom|tom|timbal'],
 'E':[r'kick|kik|bass ?dr|bassdrum|bass[ _-]*d\d|\bbd|bdrum|bass\.wav|^bass|kirz|21kick|^bd|_bd|bd\d'],
 'F':[r'snare|snr|\bsd|^sd|snrz|_sd|sd\d'],
 'G':[r'clap|clp|clappy|hcp'],
 'H':[r'cowb|cow|tamb|shak|cabasa|maraca|agog|woodbl|block|guiro|op.?hh|ophat|open|ohh|hho']}
PAN={'A':0.45,'B':-0.5,'C':-0.3,'D':0.0,'E':0.0,'F':0.0,'G':0.25,'H':-0.6}
# RX-11's library has no bass drum. RX-15 has two, whose names the older
# matcher missed. Use its second bass drum for RX-11 and its first for RX-15.
# The final field identifies only our old factory mistake, never a user's edit.
KICK_FIXES={
    'RX-11':('Yamaha RX-15','RX15 BASS D2.wav','RX11 Kick (RX-15 fallback).wav','RX11ride.wav'),
    'RX-15':('Yamaha RX-15','RX15 BASS D1.wav','RX15 BASS D1.wav','RX15 RIDE.wav'),
}
def kick_source(kit):
    folder,source,dest,_=KICK_FIXES[kit]
    local=os.path.join(ROOT,'media','samples',kit,dest)
    return local if os.path.isfile(local) else os.path.join(LIB,folder,source)
PLAN='plan' in sys.argv; PL={}; CLOUD=[]
AUD=re.compile(r'\.(wav|aif|aiff)$',re.I)
kj=os.path.join(ROOT,'media','samples','kits.json'); KJ=json.load(open(kj))
if 'all' in sys.argv:
    def short(n):
        orig=n
        n=re.sub(r'^(Roland|Korg|Yamaha|Casio|Boss|Alesis|E-MU|Akai|Kawai|Oberheim|Sequential Circuits|Electro Harmonix|Simmons|Linn|Fricke|Hammond|Hohner|Ace Tone|Vermona|Univox|Maestro|Ensoniq|Novation|Quasimidi|Siel|Suzuki|Wersi|Farfisa|Cheetah|Coron|Daytone|Doepfer|Jomox|Kent|Ketron|Luxor|Mattel Electronics|MXR|Pearl|Realistic|Rhodes|Sakata|Solton|Sound Master|Visco|Watford Electronics|Wurlitzer|Melosonic|EKO|AJK|Lel\'|Buchla|EMS|Gulbransen|Rhythm Ace|Ruby|Virtual MPC|VOX|Böhm|Deep Sky 1|Nord|MultiMoog|ARP|Fairlight|Kurzweil)\s+','',n)
        n=re.sub(r'\s+(CompuRhythm|Rhythm Composer|Drumatix|Super Drums|Super Percussion|Dr\. Rhythm|Dr\. Groove|Percussion|Typhoon OS|Typhoon|Drumbox|Rhythm Arranger|Memory Rhythm|Digital Drummer|Keyboard Calculator)$','',n)
        n=re.sub(r"[^A-Za-z0-9 .+-]","",n).strip()
        if len(n)<4 or n.isdigit() or n in ('Rhythm','Automatic','Rack 2','DX','IIx','T3','UDS','350','9000'):
            n=re.sub(r"[^A-Za-z0-9 .+-]","",orig).strip()
        while len(n)>16 and ' ' in n: n=n.rsplit(' ',1)[0]
        return n[:16]
    used={k for k in KJ}|{f for _,f in KITS}
    KITS=[(short(d),d) for d in sorted(os.listdir(LIB)) if os.path.isdir(os.path.join(LIB,d)) and d not in used]
    if 'pick' in sys.argv: _pk=set(json.load(open('/tmp/pick.json'))); KITS=[t for t in KITS if t[0] in _pk]
if 'repair-kicks' in sys.argv: KITS=[]   # repair only; do not add or regenerate any kit
chords=sorted({v['D'] for v in KJ.values() if re.search('dub|chord|keys',v['D'],re.I)})
chord_src={}
for k,v in KJ.items():
    p=os.path.join(ROOT,'media','samples',k,v['D'])
    if os.path.exists(p): chord_src.setdefault(v['D'],p)
chords=[c for c in chords if c in chord_src]
MK=os.path.join(ROOT,'moire.kits.json'); M=json.load(open(MK)); S=M['pattrstorage']['slots']
names={s['name'] for s in S.values()}; nxt=max(int(k) for k in S)+1
if not PLAN:
    # Repair existing factory slots without rebuilding or replacing custom kits.
    for kit,(_,_,dest,old) in KICK_FIXES.items():
        if kit not in KJ or KJ[kit].get('E')!=old: continue
        source=kick_source(kit)
        if not os.path.isfile(source):
            print('kick repair source unavailable:',source); continue
        target=os.path.join(ROOT,'media','samples',kit,dest)
        if os.path.abspath(source)!=os.path.abspath(target): shutil.copy2(source,target)
        KJ[kit]['E']=dest
        for slot in S.values():
            data=slot.get('data',{}); sample=data.get('sampleE',[])
            if isinstance(sample,list): sample=sample[0] if sample else ''
            if slot.get('name')==kit and os.path.basename(sample)==old:
                data['sampleE']=['media/samples/%s/%s'%(kit,dest)]
        print('repaired kick:',kit,'→',dest)
for i,(kit,folder) in enumerate(KITS):
    if kit in names or kit in KJ: print('skip',kit); continue
    files=[]
    for dp,_,fs in os.walk(os.path.join(LIB,folder)):
        for f in fs:
            p=os.path.join(dp,f)
            if AUD.search(f) and not f.startswith('._') and os.path.getsize(p)>2000: files.append(p)
    files.sort(key=lambda p:(not p.lower().endswith('.wav'),len(os.path.basename(p)),p))
    pick={}; used=set()
    for r,pats in ROLES.items():
        for pat in pats:
            for p in files:
                b=os.path.basename(p).lower()
                if p in used: continue
                if r=='A' and re.search(r'op|open|ohh|pedal',b): continue
                if r=='C' and re.search(r'h(igh|i)? ?tom|tom ?h|htom|hi.?tom',b) and any(re.search(r'lo|low|mid|tom ?[lm]',os.path.basename(q).lower()) for q in files if 'tom' in os.path.basename(q).lower()): continue
                if re.search(pat,b): pick[r]=p; used.add(p); break
            if r in pick: break
    if kit in KICK_FIXES and os.path.isfile(kick_source(kit)):
        pick['E']=kick_source(kit); used.add(pick['E'])
    miss=[r for r in 'ABCEFGH' if r not in pick]
    if len(miss)>3 or ('E' in miss and 'F' in miss) or len(files)<6: print('not enough',kit,miss); continue
    rest=[p for p in files if p not in used] or files
    for i_,r in enumerate(miss): pick[r]=rest[i_%len(rest)]
    if PLAN: PL[kit]={r:pick[r] for r in 'ABCEFGH'}; continue
    dst=os.path.join(ROOT,'media','samples',kit); os.makedirs(dst,exist_ok=True)
    entry={}
    def ok(p):
        try:
            with open(p,'rb') as fh: fh.read(64); return True
        except OSError: return False
    cloud=[pick[r] for r in 'ABCEFGH' if not ok(pick[r])]
    if cloud: CLOUD.extend(cloud); print('in iCloud, later:',kit); continue
    for r in 'ABCEFGH':
        n=os.path.basename(pick[r]); n=kit.replace('/','-')+' '+re.sub(r'^(maxv - )','',n,flags=re.I) if not n.lower().startswith(kit.lower()[:2]) else n
        if r=='E' and kit in KICK_FIXES: n=KICK_FIXES[kit][2]
        target=os.path.join(dst,n)
        if os.path.abspath(pick[r])!=os.path.abspath(target): shutil.copy2(pick[r],target)
        entry[r]=n
    c=chords[i%len(chords)]; shutil.copy2(chord_src[c],os.path.join(dst,c)); entry['D']=c
    entry={k:entry[k] for k in 'ABCDEFGH'}; KJ[kit]=entry
    data={}
    for r in 'ABCDEFGH':
        data['sample'+r]=['media/samples/%s/%s'%(kit,entry[r])]
        data[r+'_Pan']=[PAN[r]]
    S[str(nxt)]={'id':nxt,'name':kit,'data':data}; nxt+=1
    print(kit, {r:entry[r] for r in 'ABCDEFGH'})
if PLAN: json.dump(PL,open('/tmp/moire_plan.json','w'),indent=1); print(json.dumps(PL,indent=1)); sys.exit()
json.dump(sorted(set(CLOUD)),open('/tmp/moire_cloud.json','w'))
json.dump(KJ,open(kj,'w'),indent=1); json.dump(M,open(MK,'w'),indent=1)
print('slots',len(S))
