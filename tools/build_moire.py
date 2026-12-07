"""Builds Moire.maxpat from legacy/Moire 0.0 legacy.maxpat (Bryan's 2020 engine).
Run from the Moire folder:  python3 tools/build_moire.py
Never edit Moire.maxpat in Max and save; change this script and rebuild."""
import json, os
HERE=os.path.dirname(os.path.abspath(__file__)); L=os.path.join(HERE,'..','legacy')
P=json.load(open(os.path.join(L,'Moire 0.0 legacy.maxpat'))); p=P['patcher']
B={b['box']['id']:b['box'] for b in p['boxes']}
front,back=[],[]
n=[0]
def nid(t='pz'): n[0]+=1; return f'{t}-{n[0]}'
def line(s,so,d,di): p['lines'].append({'patchline':{'source':[s,so],'destination':[d,di]}})
def obj(text,rect=None,ni=1,no=1,ot=None,cls='newobj',pres=None,**kw):
    i=nid(); px=[3000+(n[0]%40)*60,3000+(n[0]//40)*40,90,22] if rect is None else rect
    b={'id':i,'maxclass':cls,'numinlets':ni,'numoutlets':no,'patching_rect':px}
    if text is not None: b['text']=text
    if ot: b['outlettype']=ot
    if pres: b['presentation']=1; b['presentation_rect']=pres
    b.update(kw); front.append({'box':b}); return i
def panel(r,c):
    i=nid(); back.append({'box':{'id':i,'maxclass':'panel','numinlets':1,'numoutlets':0,'patching_rect':[2000+r[0],2000+r[1],r[2],r[3]],'presentation':1,'presentation_rect':r,'bgcolor':c,'rounded':6,'background':1}})
def lab(r,t,size=10,bold=0,muted=False):
    kw={'fontsize':size,'fontface':1 if bold else 0}
    if muted: kw['textcolor']=[0.4,0.4,0.4,1]
    return obj(t,[2000+r[0],2000+r[1],r[2],r[3]],1,0,cls='comment',pres=r,**kw)
def show(i,r): B[i]['presentation']=1; B[i]['presentation_rect']=r
find=lambda t:[i for i,b in B.items() if b.get('text','')==t]
bufs={b['text'].split()[1]:i for i,b in B.items() if b.get('text','').startswith('buffer~ sample')}
# ---------- 1. samples for every voice ----------
SAMPLES={'A':'Chord Wave 5.wav','B':'Chord Deeper 6.wav','C':'Chord Synthgaze 1.wav','D':'pad-hawkinlaff.wav','E':'Chord Apnea 2.wav','F':'Chord Synthgaze 1.wav','G':'Chord Deeper 6.wav','H':'Chord Wave 5.wav'}
# remove the earlier loader (fx_*) so this script owns sample loading
old=[i for i in B if str(i).startswith('fx_')]
p['boxes']=[b for b in p['boxes'] if b['box']['id'] not in old]
p['lines']=[l for l in p['lines'] if l['patchline']['source'][0] not in old and l['patchline']['destination'][0] not in old]
lb=obj('loadbang',no=1,ot=['bang']); dl=obj('delay 400',ni=2,ot=['bang'])
# ---------- 2. H lane (never wired in 2020) ----------
rc=obj('receive mCount',ni=0,ot=['']); hmod=obj('% 7',ni=2,ot=['int']); hsel=obj('sel 0',ni=2,no=2,ot=['bang','']); hgate=obj('gate',ni=2,ot=['']); hsend=obj('send H',no=0)
line(rc,0,hmod,0); line(hmod,0,hsel,0); line(hsel,0,hgate,1); line(hgate,0,hsend,0)
hnum=obj(None,ni=1,no=2,ot=['','bang'],cls='number'); line(hnum,0,hmod,1)
htog=obj(None,ni=1,no=1,ot=['int'],cls='toggle'); line(htog,0,hgate,0)
B[hnum]={'maxclass':'number'}; B[htog]={'maxclass':'toggle'}
# ---------- 3. defaults ----------
DEF=[('obj-141',111),('obj-47',9),('obj-46',7),('obj-45',4),('obj-378',1),('obj-379',1),('obj-381',1),
     ('obj-144',3),('obj-63',1),('obj-393',3),('obj-402',5),('obj-320',16),('obj-394',1),('obj-398',1),
     ('obj-319',38),('obj-291',4),('obj-349',6),('obj-589',1),('obj-241',32),('obj-143',1),('obj-391',32),('obj-389',1),
     ('obj-540',13),('obj-536',1),(hnum,7),(htog,1)]
for i,v in DEF:
    m=obj(str(v),ni=2,ot=[''],cls='message'); line(dl,0,m,0); line(m,0,i,0)
def steps(y): return sorted([i for i,b in B.items() if b.get('maxclass')=='toggle' and 'patching_rect' in b and abs(b['patching_rect'][1]-y)<2],key=lambda i:B[i]['patching_rect'][0])
E,F=steps(580),steps(833)
for s in [0,4,8,12,16,20,24,28]: m=obj('1',ni=2,ot=[''],cls='message'); line(dl,0,m,0); line(m,0,E[s],0)
for s in [6,11,14,22,27,30]: m=obj('1',ni=2,ot=[''],cls='message'); line(dl,0,m,0); line(m,0,F[s],0)
# ---------- layout (house style: 8 px grid, 22 px controls, labels 2 px above, three type sizes) ----------
T,BODY,LAB=28,13,11
def text_toggle(i,on,off,r,name,tip=''):
    fb=[x['box'] for x in front if x['box']['id']==i]; b=fb[0] if fb else B[i]
    for k in ('saved_attribute_attributes','activebgcolor','activebgoncolor','activetextcolor','activetextoncolor','textoffcolor','focusbordercolor'): b.pop(k,None)
    b.update({'maxclass':'textbutton','numinlets':1,'numoutlets':3,'outlettype':['','','int'],'mode':1,'outputmode':1,'parameter_enable':0,
              'text':off,'texton':on,'fontname':'Helvetica','fontsize':BODY,'presentation':1,'presentation_rect':r,
              'bgcolor':[1,1,1,1],'bgoncolor':[0,0,0,1],'textcolor':[0,0,0,1],'textoncolor':[1,1,1,1],'border':1.0,
              'bordercolor':[0,0,0,1],'borderoncolor':[0,0,0,1],'rounded':0.0,'usegradient':0,'usebgoncolor':1,'legacytextcolor':1})
    if tip: b['annotation']=tip
    b.setdefault('varname',name.replace(' ','_'))
def place(i,r):
    if i in B and 'patching_rect' in B[i]: B[i]['presentation']=1; B[i]['presentation_rect']=r
    else: [x['box'].update(presentation=1,presentation_rect=r) for x in front if x['box']['id']==i]
def modfor(num):
    for l in p['lines']:
        s_,d_=l['patchline']['source'],l['patchline']['destination']
        if s_[0]==num and d_[1]==1:
            t=(B.get(d_[0]) or {}).get('text','')
            if t.startswith('%'): return d_[0]
    return None
TRACK_ROW=26   # dedicated audio Mute/Solo, independent of the rhythm lanes
SH=136+TRACK_ROW   # sample controls, lock, throws, and the dedicated mixer row
W=1056; CW=128; PT=72; PBODY=PT+26; PH=68; MXT=PBODY+PH+8; top=MXT+26   # Patterns section sits under the header, above the mixer
# header
panel([8,8,W-16,56],[0.17,0.17,0.18,1])
lab([16,20,200,34],'Moiré',28,1)
lab([248,14,120,16],'Transport',LAB,0,True); text_toggle('obj-3','Playing','Play',[248,32,64,22],'Play','Start or stop the clock.')
lab([388,14,48,16],'BPM',LAB,0,True); place('obj-141',[388,32,48,22])
lab([444,14,48,16],'Count',LAB,0,True)
cnt=obj(None,ni=1,no=2,ot=['','bang'],cls='number',pres=[444,32,48,22],ignoreclick=1); rc2=obj('receive mCount',ni=0,ot=['']); line(rc2,0,cnt,0)
lab([500,14,230,16],'Kit',LAB,0,True)   # kit menu, Store and Save are built in the presets section
lab([900,14,80,16],'Output',LAB,0,True)
for k,y in enumerate([33,45]):
    m=obj(None,ni=1,no=1,ot=['float'],cls='meter~',pres=[900,y,72,8]); line('lim',k,m,0)
gain={b.get('varname'):i for i,b in B.items() if b.get('maxclass')=='live.gain~'}
R={'A':[('obj-378','obj-47','Cycle 1'),('obj-379','obj-46','Cycle 2'),('obj-381','obj-45','Cycle 3')],
   'B':[('obj-63','obj-144','Every')],
   'C':[('obj-394','obj-393','Lane 1'),('obj-398','obj-402','Lane 2'),(None,'obj-320','Length')],
   'D':[('obj-589','obj-319','Phrase'),(None,'obj-291','Every'),(None,'obj-349','Every')],
   'E':[('obj-143','obj-241','Grid')],'F':[('obj-389','obj-391','Grid')],
   'G':[('obj-536','obj-540','Every')],'H':[(htog,hnum,'Every')]}
DIALS={}; FT={}; LV={}; STARTS={}; EVERYS={}; OFFS={}
CHN={}   # voice -> the chance test in front of its player
# one hit per step: when two of a voice's lanes land on the same step (A's cycles 9 and 3 at step 9) the 2020 patch fired the voice twice,
# stacking two identical copies (+6 dB). onebang lets the first through and reopens 1 ms later.
for rid,mid in (('obj-43','obj-15'),('obj-236','obj-237'),('obj-253','obj-254'),('obj-341','obj-342'),('obj-363','obj-364'),('obj-553','obj-554'),('obj-29','obj-33'),('obj-68','obj-70')):
    p['lines'][:]=[l for l in p['lines'] if not (l['patchline']['source'][0]==rid and l['patchline']['destination'][0]==mid)]
    ob=obj('onebang 1',ni=2,no=2,ot=['bang','bang']); rd=obj('delay 1',ni=2,ot=['bang'])
    _rn=obj('random 1000',ni=2,ot=['int']); _ce=obj('expr $i1 < $f2*1000.',ni=2,ot=['']); _cs=obj('sel 1',ni=2,no=2,ot=['bang',''])
    _ci=obj('1.',ni=2,ot=[''],cls='message'); line(dl,0,_ci,0); line(_ci,0,_ce,1)
    CHN['ABCDEFGH'[len(CHN)]]=_ce
    line(rid,0,ob,0); line(ob,0,_rn,0); line(_rn,0,_ce,0); line(_ce,0,_cs,0); _hit=obj('hit '+list(CHN)[-1],ni=2,ot=[''],cls='message'); line(_cs,0,_hit,0); line(_hit,0,'TRIM',0); line(ob,0,rd,0); line(rd,0,ob,1)
# ---------- G played its file straight (play~), so Pitch never reached it: G gets the same 32-voice player as the others ----------
B['obj-533'].update(text='poly~ sample_vceG 32',numinlets=1,numoutlets=2,outlettype=['signal','signal'])
# ---------- G counts the clock itself (in 2020 it counted B's cycle, so G went silent whenever its Every was larger than B's) ----------
p['lines']=[l for l in p['lines'] if not (l['patchline']['source'][0]=='obj-53' and l['patchline']['destination'][0]=='obj-535')]
_gc=obj('receive mCount',ni=0,ot=['']); line(_gc,0,'obj-535',0)
# ---------- stereo: in 2020 voices B-H fed the LEFT channel of the sample into both sides of the fader ----------
for l in p['lines']:
    s_,d_=l['patchline']['source'],l['patchline']['destination']
    if B.get(d_[0],{}).get('maxclass')=='live.gain~' and d_[1]==1 and s_[1]==0 and B.get(s_[0],{}).get('text','').startswith(('poly~ sample_vce','play~ sample')):
        s_[1]=1
TB=dict(bgcolor=[1,1,1,1],bgoncolor=[0,0,0,1],textcolor=[0,0,0,1],textoncolor=[1,1,1,1],border=1.0,bordercolor=[0,0,0,1],
        borderoncolor=[0,0,0,1],rounded=0.0,usegradient=0,usebgoncolor=1,legacytextcolor=1,fontname='Helvetica')
MIXER=obj('js moire.mixer.js',ni=1,no=0,varname='mixer_control')
_mxr=obj('receive moire_mixer',ni=0,ot=['']); line(_mxr,0,MIXER,0)
def cycler(v,name,labels,pres,tip,default=0):
    # a button that steps through choices; a hidden number (varname) holds the choice so presets keep it
    b=obj(labels[default],None,1,3,['','','int'],cls='textbutton',pres=pres,mode=0,annotation=tip,fontsize=LAB,**TB)
    hold=obj('i',ni=2,ot=['int']); inc=obj('+ 1',ni=2,ot=['int']); md=obj(f'% {len(labels)}',ni=2,ot=['int'])
    num=obj(None,None,1,2,['','bang'],cls='number',varname=name,minimum=0,maximum=len(labels)-1)
    line(b,0,hold,0); line(hold,0,inc,0); line(inc,0,md,0); line(md,0,num,0); line(num,0,hold,1)
    sel=obj('sel '+' '.join(str(i) for i in range(len(labels))),ni=2,no=len(labels)+1,ot=['bang']*len(labels)+[''])
    line(num,0,sel,0)
    for i,t in enumerate(labels):
        m=obj(f'text {t}',ni=2,ot=[''],cls='message'); line(sel,i,m,0); line(m,0,b,0)
    d0=obj(str(default),ni=2,ot=[''],cls='message'); line(dl,0,d0,0); line(d0,0,num,0)
    return sel,hold
# ---------- voice strip: gain -> resonant filter (LP/BP/HP) -> pan -> master, plus post-pan sends to echo and spring ----------
for b in p['boxes']:
    if b['box']['id']=='obj-66': b['box'].update(numoutlets=2,outlettype=['signal','signal'])   # voice H was never wired in 2020
line('obj-66',0,'obj-71',0); line('obj-66',1,'obj-71',1)
def STRIP(v,g,d,typesel,chsrc,stsel):
    outs={}; keep=[]
    for l in p['lines']:
        s_,d_=l['patchline']['source'],l['patchline']['destination']
        if s_[0]==g and s_[1] in(0,1) and B.get(d_[0],{}).get('text')=='p to_master': outs[s_[1]]=d_
        else: keep.append(l)
    p['lines'][:]=keep
    srcs={}; keep=[]
    for l in p['lines']:
        s_,d_=l['patchline']['source'],l['patchline']['destination']
        if d_[0]==g and d_[1] in(0,1) and B.get(s_[0],{}).get('text','').startswith(('poly~ sample_vce','play~ sample')): srcs[d_[1]]=s_
        else: keep.append(l)
    p['lines'][:]=keep
    inL=obj('+~ 0.',ni=2,ot=['signal']); inR=obj('+~ 0.',ni=2,ot=['signal'])     # the sample player's two channels
    line(srcs[0][0],srcs[0][1],inL,0); line(srcs[1][0],srcs[1][1],inR,0)
    fc=obj('filtercoeff~ lowpass',ni=3,no=5,ot=['signal']*5)
    for i,mode in enumerate(['lowpass','bandpass','highpass']):
        m=obj(mode,ni=2,ot=[''],cls='message'); line(typesel,i,m,0); line(m,0,fc,0)
    cut=obj('expr 40.*pow(450.\\,$f1)'); line(d['Filter'],0,cut,0); line(cut,0,fc,0)          # 40 Hz .. 18 kHz
    res=obj('expr 0.6+$f1*$f1*11.4'); line(d['Res'],0,res,0); line(res,0,fc,2)                # Q 0.6 .. 12
    inits=[('Filter','1.'),('Res','0.'),('Echo','0.'),('Spring','0.'),('Pan','0.'),('Pitch','0.')]
    psd_=obj(f'send pitch_{v}',ni=1,no=0); line(d['Pitch'],0,psd_,0)
    for nm,val in inits:
        m=obj(val,ni=2,ot=[''],cls='message'); line(dl,0,m,0); line(m,0,d[nm],0)
    pl=obj('expr min(1.\\,1.-$f1)'); pr=obj('expr min(1.\\,1.+$f1)'); line(d['Pan'],0,pl,0); line(d['Pan'],0,pr,0)
    sm=[]
    throws=[]
    for fx in ('Echo','Spring'):
        tr=obj(f'receive throw_{fx.lower()}_{v}',ni=0,ot=['']); tp_=obj('pak 0. 0.',ni=2,ot=['']); tx=obj('expr max($f1\\,$f2)',ni=2,ot=[''])
        line(d[fx],0,tp_,0); line(tr,0,tp_,1); line(tp_,0,tx,0); throws.append(tx)
    for idx_,src in enumerate((pl,pr,*throws)):
        pk=obj('pack f '+('2' if idx_>=2 else '30'),ni=2,ot=['']); ln=obj('line~',ni=2,no=2,ot=['signal','bang']); line(src,0,pk,0); line(pk,0,ln,0); sm.append(ln)
    # ---- width: Mono = one point (mid only), Stereo = the file's own stereo, or a widened mono file ----
    sw=obj('selector~ 2 2',ni=3,ot=['signal']); line(chsrc,2,sw,0); line(inL,0,sw,1); line(inR,0,sw,2)   # right = file's right, or its left if mono
    gL,gR=inL,sw
    mid=obj('+~',ni=2,ot=['signal']); half=obj('*~ 0.5',ni=2,ot=['signal']); line(gL,0,mid,0); line(gR,0,mid,1); line(mid,0,half,0)
    mline=obj('line~',ni=2,no=2,ot=['signal','bang']); mpk=obj('pack f 30',ni=2,ot=[''])
    for i,val in enumerate(['0.','1.']):
        mm=obj(val,ni=2,ot=[''],cls='message'); line(stsel,i,mm,0); line(mm,0,mpk,0)
    line(mpk,0,mline,0)
    # widen a mono file: side = the sound 11 ms later, added left and taken away right (centred, mono-safe)
    isMono=obj('expr $i1==1',ni=1,ot=['']); wv=obj('pak 0. 1.',ni=2,ot=['']); wexp=obj('expr $f1*$f2*0.45',ni=2,ot=['']); wpk=obj('pack f 30',ni=2,ot=['']); wln=obj('line~',ni=2,no=2,ot=['signal','bang'])
    line(chsrc,2,isMono,0); line(isMono,0,wv,0)
    for i,val in enumerate(['0.','1.']):
        mm=obj(val,ni=2,ot=[''],cls='message'); line(stsel,i,mm,0); line(mm,0,wv,1)
    line(wv,0,wexp,0); line(wexp,0,wpk,0); line(wpk,0,wln,0)
    wtrx=obj('expr 1./(1.+$f1*$f2*0.45)',ni=2,ot=['']); wtp=obj('pack f 30',ni=2,ot=['']); wtr=obj('line~',ni=2,no=2,ot=['signal','bang'])
    line(wv,0,wtrx,0); line(wtrx,0,wtp,0); line(wtp,0,wtr,0)
    ti=obj('tapin~ 50',ni=2,ot=['tapconnect']); to=obj('tapout~ 11',ni=1,ot=['signal']); side=obj('*~',ni=2,ot=['signal'])
    line(gL,0,ti,0); line(ti,0,to,0); line(to,0,side,0); line(wln,0,side,1)
    SRC=[]
    for ch,src in ((0,gL),(1,gR)):
        dif=obj('-~',ni=2,ot=['signal']); md=obj('*~',ni=2,ot=['signal']); sm1=obj('+~',ni=2,ot=['signal']); out_=obj('+~' if ch==0 else '-~',ni=2,ot=['signal'])
        line(src,0,dif,0); line(half,0,dif,1); line(dif,0,md,0); line(mline,0,md,1); line(half,0,sm1,0); line(md,0,sm1,1)
        line(sm1,0,out_,0); line(side,0,out_,1)
        trim=obj('*~ 1.',ni=2,ot=['signal']); line(out_,0,trim,0); line(wtr,0,trim,1); SRC.append(trim)
    aud=obj(f'receive audibility_{v}',ni=0,ot=['']); apk=obj('pack f 10',ni=2,ot=['']); aln=obj('line~ 1.',ni=2,no=2,ot=['signal','bang'],varname=f'{v}_audibility_ramp')
    line(aud,0,apk,0); line(apk,0,aln,0)
    for ch in (0,1):
        a=obj('biquad~',ni=6,ot=['signal'])
        for o in range(5): line(fc,o,a,o+1)
        pan=obj('*~',ni=2,ot=['signal'])
        line(SRC[ch],0,a,0)
        gate=obj('*~',ni=2,ot=['signal'],varname=f'{v}_audibility_{"LR"[ch]}')
        line(a,0,pan,0); line(sm[ch],0,pan,1); line(pan,0,gate,0); line(aln,0,gate,1); line(gate,0,g,ch); line(g,ch,outs[ch][0],outs[ch][1])
        stm=obj(f'send~ stem_{v}{"LR"[ch]}',ni=1,no=0); line(g,ch,stm,0)   # for multitrack recording
        for k_,bus in ((2,'moire_fx'),(3,'moire_sp')):
            snd=obj('*~',ni=2,ot=['signal']); sd=obj(f'send~ {bus}{"LR"[ch]}',ni=1,no=0)
            line(g,ch,snd,0); line(sm[k_],0,snd,1); line(snd,0,sd,0)
# Global returns are neutral at 1. Both channels share a smoothed coefficient;
# feedback and tails keep processing upstream when their return is turned down.
RETURN_INPUTS={}; RETURN_SIGNALS={}
for fx in ('Echo','Spring'):
    rp=obj('pack f 10',ni=2,ot=['']); rl=obj('line~ 1.',ni=2,no=2,ot=['signal','bang'],varname=f'{fx}_return_ramp')
    line(rp,0,rl,0); RETURN_INPUTS[fx]=rp; RETURN_SIGNALS[fx]=rl
# ---------- echo: ping-pong, tempo synced (1/8, dotted 1/8, 1/4), darkens as it repeats ----------
pk_=obj('pak 111. 0.75',ni=2,ot=['']); dt=obj('expr 60000./$f1*$f2',ni=2); line('obj-141',0,pk_,0); line(pk_,0,dt,0)
ECHO=[]
for ch in (0,1):
    rv=obj(f'receive~ moire_fx{"LR"[ch]}',ni=1,ot=['signal']); ad=obj('+~',ni=2,ot=['signal'])
    ti=obj('tapin~ 3000',ni=2,ot=['tapconnect']); to=obj('tapout~ 405',ni=1,ot=['signal'])
    op=obj('onepole~ 2500',ni=2,ot=['signal']); fb=obj('*~ 0.45',ni=2,ot=['signal']); out=obj(f'send~ bryan_bus{"LR"[ch]}',ni=1,no=0)
    wet=obj('*~',ni=2,ot=['signal'],varname=f'Echo_return_{"LR"[ch]}'); line(to,0,wet,0); line(RETURN_SIGNALS['Echo'],0,wet,1)
    line(rv,0,ad,0); line(ad,0,ti,0); line(ti,0,to,0); line(dt,0,to,0); line(to,0,op,0); line(op,0,fb,0); line(wet,0,out,0)
    _se=obj(f'send~ stem_echo{"LR"[ch]}',ni=1,no=0); line(wet,0,_se,0)
    ECHO.append((ad,fb))
line(ECHO[0][1],0,ECHO[1][0],1); line(ECHO[1][1],0,ECHO[0][0],1)   # ping-pong: each side feeds the other
# ---------- spring: dispersive allpass "drip", then a short comb tank, band-limited like a real tank ----------
for ch in (0,1):
    rv=obj(f'receive~ moire_sp{"LR"[ch]}',ni=1,ot=['signal']); lo=obj('onepole~ 300',ni=2,ot=['signal']); hp=obj('-~',ni=2,ot=['signal'])
    line(rv,0,lo,0); line(rv,0,hp,0); line(lo,0,hp,1)                                         # high-pass: input minus its low end
    prev=hp
    for dly in ([1.3,1.7,2.3,2.9] if ch==0 else [1.4,1.9,2.2,3.1]):
        ap=obj(f'allpass~ 10 {dly} 0.65',ni=3,ot=['signal']); line(prev,0,ap,0); prev=ap
    mix=obj('+~',ni=2,ot=['signal']); acc=None
    combs=[29.7,37.1,41.1,43.7] if ch==0 else [30.9,35.3,40.3,44.9]
    for i,cd in enumerate(combs):
        cb=obj(f'comb~ 60 {cd} 0. 1. 0.84',ni=5,ot=['signal']); line(prev,0,cb,0)
        sm_=obj('*~ 0.25',ni=2,ot=['signal']); line(cb,0,sm_,0); line(sm_,0,mix,0)
    a2=obj('allpass~ 20 5.1 0.6',ni=3,ot=['signal']); tone=obj('onepole~ 3800',ni=2,ot=['signal']); out=obj(f'send~ bryan_bus{"LR"[ch]}',ni=1,no=0)
    wet=obj('*~',ni=2,ot=['signal'],varname=f'Spring_return_{"LR"[ch]}'); line(tone,0,wet,0); line(RETURN_SIGNALS['Spring'],0,wet,1)
    line(mix,0,a2,0); line(a2,0,tone,0); line(wet,0,out,0)
    _ss=obj(f'send~ stem_spring{"LR"[ch]}',ni=1,no=0); line(wet,0,_ss,0)
for k,v in enumerate('ABCDEFGH'):
    x=8+k*CW; px=x+8; inner=CW-16
    panel([x+2,top,CW-4,444+SH],[0.235,0.24,0.25,1] if k%2==0 else [0.215,0.22,0.235,1])
    lab([px,top+8,40,18],'Voice '+v,BODY,1)
    hit=obj(None,ni=1,no=1,ot=['bang'],cls='button',pres=[x+CW-30,top+8,16,16],ignoreclick=1)
    r=obj(f'receive played_{v}',ni=0,ot=['']); line(r,0,hit,0)
    _vd=obj('⚄',[px+60+k*200,4000,22,22],1,0,cls='comment',pres=[x+CW-55,top+3,24,26],fontsize=22,textjustification=1,varname=f'vdice{v}',ignoreclick=1)   # small die: new sound for this voice
    _vu=obj(None,ni=1,no=4,ot=['bang','bang','',''],cls='ubutton',pres=[x+CW-54,top+5,22,22],handoff='',annotation=f'Voice {v} die: a new sound for this voice only, from any kit (hats stay hats, kicks stay kicks). Nothing else changes.')
    _vm=obj(f'voice {v}',ni=2,ot=[''],cls='message'); line(_vu,0,_vm,0); line(_vm,0,'VDICE',0)
    # the dropfile sits on top for drags but ignores clicks, so a click reaches the sample button underneath
    dz=obj(None,ni=1,no=2,ot=['',''],cls='dropfile',pres=[px,top+32,inner-40,22],border=0,ignoreclick=1,types=['WAVE','AIFF'])
    name=obj('choose…',None,1,3,['','','int'],cls='textbutton',pres=[px,top+32,inner-40,22],mode=0,
             annotation=f'Voice {v} sample: click to choose a file, or drop one here.',
             bgcolor=[1,1,1,1],bgoncolor=[0,0,0,1],textcolor=[0,0,0,1],textoncolor=[1,1,1,1],border=1.0,
             bordercolor=[0,0,0,1],borderoncolor=[0,0,0,1],rounded=0.0,usegradient=0,usebgoncolor=1,legacytextcolor=1,fontsize=LAB)
    tb=obj('t b',ot=['bang']); od=obj('opendialog sound',ni=2,ot=['']); line(name,0,tb,0); line(tb,0,od,0)
    js=obj(f'js moire.name.js {v}',ni=1,no=3,ot=['','',''])
    bt_=obj('t b',ot=['bang']); ld=obj('loaded',ni=2,ot=[''],cls='message'); line(bufs['sample'+v],0,bt_,0); line(bufs['sample'+v],1,bt_,0); line(bt_,0,ld,0); line(ld,0,js,0)
    pt=obj(f'pattr sample{v}',ni=2,no=3,ot=['','',''])   # presets store which file is loaded
    clear_button=obj('Clear',None,1,3,['','','int'],cls='textbutton',pres=[px+inner-36,top+32,36,22],mode=0,
                     varname=f'{v}_ClearSample',annotation=f'Clear sample from voice {v}. The file on disk and this voice\'s rhythm, levels and effects stay.',fontsize=LAB,**TB)
    clear_value=obj('0',ni=2,ot=[''],cls='message'); line(clear_button,0,clear_value,0); line(clear_value,0,pt,0)
    line(find('autopattr')[0],1,clear_button,0)   # action buttons must never fire when a kit is recalled
    drs=obj(f'receive dice_sample_{v}',ni=0,ot=['']); line(drs,0,pt,0)   # the dice hands each voice a sample from any kit
    line(dz,0,pt,0); line(od,0,pt,0); line(pt,0,js,0); line(js,1,bufs['sample'+v],0); line(js,0,name,0)
    _rc=obj('receive moire_clear',ni=0,ot=['']); line(_rc,0,clear_value,0)   # Reset uses the same authoritative numeric-empty path
    g=gain[f'live.gain~[{k+1}]']; B[g]['showname']=0; B[g]['shownumber']=0; place(g,[px+24,top+64,64,112]); B[g]['presentation']=0   # the fader works hidden; wide meters + a level slider are shown instead
    B[g]['annotation']=f'Voice {v} level (BitStream slider {k+1}).'
    for ch,mx in ((0,px+22),(1,px+46)):    # wide post-fader meters
        mt=obj(None,ni=1,no=1,ot=['float'],cls='meter~',pres=[mx,top+64,20,112],annotation=f'Voice {v} level {"left" if ch==0 else "right"}, after pan and fader.'); line(g,ch,mt,0)
    lva={'parameter_longname':f'Moire {v} Level','parameter_shortname':'Level','parameter_type':0,'parameter_mmin':-70.,'parameter_mmax':6.,
         'parameter_unitstyle':4,'parameter_initial_enable':1,'parameter_initial':[-12.]}
    LV[v]=obj(None,None,1,2,['','float'],cls='live.slider',pres=[px+72,top+64,20,112],varname=f'{v}_Level',showname=0,shownumber=0,
              parameter_enable=1,annotation=f'Voice {v} level (BitStream slider {k+1}).',saved_attribute_attributes={'valueof':lva})
    line(LV[v],0,g,0)
    for suffix,label,xoff in (('AudioMute','Mute',0),('Solo','Solo',58)):
        button=obj(None,None,1,3,['','','int'],cls='textbutton')
        text_toggle(button,'MUTED' if suffix=='AudioMute' else 'SOLO ON',label,[px+xoff,top+180,54,22],f'{v}_{suffix}',
                    f'Voice {v} audio {label.lower()}: independent of its rhythm and level. Mute takes priority over Solo; multiple Solo voices combine.')
        [x_['box'].update(fontsize=LAB) for x_ in front if x_['box']['id']==button]
        changed=obj('changed',ni=2,ot=[''],cls='message'); line(button,0,changed,0); line(changed,0,MIXER,0)
        zero=obj('0',ni=2,ot=[''],cls='message'); line(dl,0,zero,0); line(zero,0,button,0)
    KN=[('Filter',0.,1.,1.,f'Voice {v} filter cutoff. BitStream knob row 1.'),
        ('Res',0.,1.,0.,f'Voice {v} filter resonance. BitStream knob row 2.'),
        ('Echo',0.,1.,0.,f'Voice {v} send to the tempo echo. BitStream knob row 3.'),
        ('Spring',0.,1.,0.,f'Voice {v} send to the spring reverb. BitStream knob row 4.'),
        ('Pan',-1.,1.,0.,f'Voice {v} pan, left to right.'),
        ('Pitch',-12.,12.,0.,f'Voice {v} pitch in semitones (-12 to +12). Slower and lower, or faster and higher.'),
        ('Start',0.,1.,0.,f'Voice {v} start: where in the sample it begins (0 = the beginning).'),
        ('Length',0.02,1.,1.,f'Voice {v} length: how much of the sample plays from Start (1 = all of it). Short = a chopped, clipped hit.'),
        ('Chance',0.,1.,1.,f'Voice {v} chance: how often a hit really plays. 1 = always, 0.5 = about half the time.')]
    dials={}
    for i,(nm,lo,hi,init,tip) in enumerate(KN):
        dx=px+(i%2)*56; yy=top+186+TRACK_ROW+(i//2)*40; r_=[dx+17,yy,22,22]   # rows under Mute/Solo: Filter Res / Echo Spring / Pan Pitch
        va={'parameter_longname':f'Moire {v} {nm}','parameter_shortname':nm,'parameter_type':0,'parameter_mmin':lo,'parameter_mmax':hi,
            'parameter_unitstyle':1,'parameter_initial_enable':1,'parameter_initial':[init]}
        if nm=='Pitch': va.update(parameter_steps=25)
        d=obj(None,None,1,2,['','float'],cls='live.dial',pres=r_,varname=f'{v}_{"Sample" if nm in ("Start","Length") else ""}{nm}',showname=0,shownumber=0,
              parameter_enable=1,annotation=tip,saved_attribute_attributes={'valueof':va})
        if True:
            ln_=lab([dx,yy+24,56,16],nm,LAB,0,True); [x_['box'].update(textjustification=1) for x_ in front if x_['box']['id']==ln_]
        dials[nm]=d
    DIALS[v]=dials
    line(dials['Chance'],0,CHN[v],1)
    for nm_,val_ in (('Start','0.'),('Length','1.'),('Chance','1.')):
        m_=obj(val_,ni=2,ot=[''],cls='message'); line(dl,0,m_,0); line(m_,0,dials[nm_],0)
    cycler(v,f'{v}_Reverse',['Fwd','Rev'],[px+62,top+346+TRACK_ROW,44,22],f'Voice {v} direction: Fwd plays the sample forward, Rev plays it backwards (from the end of the Start/Length part).')
    _lk=obj('Lock',None,1,3,['','','int'],cls='textbutton',pres=[px,top+386+TRACK_ROW,inner,22])
    text_toggle(_lk,'Locked','Lock',[px,top+386+TRACK_ROW,inner,22],f'{v} Lock',f'Voice {v} lock: the dice (big and small) leave this voice sound and settings alone.')
    [x_['box'].update(fontsize=LAB) for x_ in front if x_['box']['id']==_lk]
    for fx,tx_ in (('echo',px),('spring',px+58)):
        th=obj('Echo ↗' if fx=='echo' else 'Spring ↗',None,1,3,['','','int'],cls='textbutton',pres=[tx_,top+414+TRACK_ROW,54,22],mode=1,fontsize=LAB,ignoreclick=1,
               texton='Echo ↗' if fx=='echo' else 'Spring ↗',annotation=f'Voice {v}: hold to throw into {fx}; release restores the send knob. The effect tail keeps ringing.',**TB)
        ub=obj(None,ni=1,no=4,ot=['bang','bang','',''],cls='ubutton',pres=[tx_,top+414+TRACK_ROW,54,22],handoff='')
        for out_,down_ in ((0,0),(1,1)):
            tm=obj(f'hold {v} {fx} {down_}',ni=2,ot=[''],cls='message'); line(ub,out_,tm,0); line(tm,0,'PERF',0)
        tr_=obj(f'receive throw_{fx}_{v}',ni=0,ot=['']); set_=obj('prepend set',ot=['']); line(tr_,0,set_,0); line(set_,0,th,0)
    ts,FT[v]=cycler(v,f'{v}_FilterType',['LP','BP','HP'],[px,top+310+SH,44,22],f'Voice {v} filter type: click to step through low-pass, band-pass, high-pass.')
    st,_=cycler(v,f'{v}_Stereo',['Mono','Stereo'],[px+48,top+310+SH,64,22],f'Voice {v}: Mono places the sound at one point (use Pan). Stereo keeps a stereo file wide and widens a mono one.',default=1)
    STRIP(v,g,dials,ts,js,st)
    y=top+342+SH
    for tg,num,t in R[v]:
        if tg: text_toggle(tg,t,'× '+t,[px,y,66,22],f'mute {v} {t}',f'Voice {v} {t}: click to mute or unmute. × means muted.')
        else: lab([px,y+3,66,18],t,BODY)
        place(num,[px+70,y,42,22]); _nb=(B.get(num) if num in B and 'patching_rect' in B[num] else [x['box'] for x in front if x['box']['id']==num][0]); _nb.update(minimum=2 if t=='Phrase' else 1, maximum=64 if t=='Phrase' else 32, annotation=f'Voice {v} {t}: '+('length in steps (1–32)' if t in('Length','Grid') else 'phrase length in steps (2–64)' if t=='Phrase' else 'plays every N sixteenths (1–32)')); (B.get(num) if num in B and 'patching_rect' in B[num] else [x['box'] for x in front if x['box']['id']==num][0]).setdefault('varname',f'{v}_{t}_n'.replace(' ','_')+str(y))
        m=modfor(num) if num!=hnum else hmod
        if m:
            X,Y,Wd,H=[round(q*1.25) for q in (px,y+26,inner,8)]
            fill=obj(None,ni=1,no=0,cls='panel',pres=[px,y+26,1,8],bgcolor=[0,0,0,1],rounded=0,border=0,ignoreclick=1)
            obj(None,ni=1,no=0,cls='panel',pres=[px,y+26,inner,8],bgcolor=[1,1,1,0],rounded=0,border=1,bordercolor=[0,0,0,1],ignoreclick=1,keepcolor=1)
            ex=obj(f'expr max(1\\,min({Wd}\\,($i1+1.)/max(1\\,$i2)*{Wd}))',ni=2,ot=['']); line(m,0,ex,0); line(num,0,ex,1)
            _bn=f'bar_{fill}'; [x_['box'].update(varname=_bn) for x_ in front if x_['box']['id']==fill]
            mv=obj(f'prepend bar {_bn}',ot=['']); sl_=obj('send moire_layout',ni=1,no=0); line(ex,0,mv,0); line(mv,0,sl_,0)
            y+=36
        else: y+=30
    if v in 'BGH':   # offset: where in its cycle the voice hits (Every 4, Offset 2 = the offbeat)
        lab([px,y+3,66,18],'Offset',BODY)
        OFFS[v]=obj(None,None,1,2,['','bang'],cls='number',pres=[px+70,y,42,22],varname=f'{v}_Offset',minimum=0,maximum=31,
                    annotation=f'Voice {v} offset: shifts where in its cycle it hits. Every 4, Offset 2 lands between the beats (the dub offbeat).')
        _sel={'B':'obj-50','G':'obj-538','H':hsel}[v]; _num={'B':'obj-144','G':'obj-540','H':hnum}[v]
        _pk=obj('pak 0 1',ni=2,ot=['']); line(OFFS[v],0,_pk,0); line(_num,0,_pk,1)
        _ex=obj('expr $i1%max(1\\,$i2)',ni=2,ot=['']); line(_pk,0,_ex,0); line(_ex,0,_sel,1)
        _o0=obj('0',ni=2,ot=[''],cls='message'); line(dl,0,_o0,0); line(_o0,0,OFFS[v],0)
    if v in 'EF':   # start step: E and F loop from Start to their end (the Grid number)
        lab([px,y+3,66,18],'Start',BODY)
        STARTS[v]=obj(None,None,1,2,['','bang'],cls='number',pres=[px+70,y,42,22],varname=f'{v}_Start',minimum=1,maximum=32,
                      annotation=f'Voice {v} start step: the loop runs from here to the Grid number (its last step). In the step view, alt-click a step to make it the first.')
        y+=30
        lab([px,y+3,66,18],'Every',BODY)
        EVERYS[v]=obj(None,None,1,2,['','bang'],cls='number',pres=[px+70,y,42,22],varname=f'{v}_Fill',minimum=0,maximum=16,
                      annotation=f'Voice {v} every: play every Nth step from Start, like the other voices. 0 = leave the steps as you clicked them. After a fill you can still click single steps in the step view.')
# step grid: rows are voices E and F, columns are steps 1-32
LFOT=[]   # (scripting name, menu label, lo, hi, is int)
for v in 'ABCDEFGH':
    for nm,lo,hi in (('Filter',0.,1.),('Res',0.,1.),('Echo',0.,1.),('Spring',0.,1.),('Pan',-1.,1.),('Pitch',-12.,12.),('Start',0.,1.),('Length',0.02,1.),('Chance',0.,1.)):
        LFOT.append((f'{v}_{"Sample" if nm in ("Start","Length") else ""}{nm}',f'{v} {"Sample " if nm in ("Start","Length") else ""}{nm}',lo,hi,0))
    LFOT.append((f'{v}_Level',f'{v} Level',-40.,6.,0))
    seen={}
    for tg,num,t in R[v]:
        k=t.replace(' ',''); seen[k]=seen.get(k,0)+1; vn=f'{v}_{k}'+(str(seen[k]) if [x[2] for x in R[v]].count(t)>1 else '')
        bx=B.get(num) if (num in B and 'patching_rect' in B[num]) else [x['box'] for x in front if x['box']['id']==num][0]
        bx['varname']=vn; lo,hi=((2,64) if t=='Phrase' else (1,32))
        LFOT.append((vn,f'{v} {t}'+(' '+str(seen[k]) if [x[2] for x in R[v]].count(t)>1 else ''),lo,hi,1))
    if v in 'BGH': LFOT.append((f'{v}_Offset',f'{v} Offset',0,31,1))
    if v in 'EF': LFOT.append((f'{v}_Start',f'{v} Start',1,32,1)); LFOT.append((f'{v}_Fill',f'{v} Every',0,16,1))
    LFOT.append((f'{v}_Reverse',f'{v} Reverse',0,1,1)); LFOT.append((f'{v}_FilterType',f'{v} Filter type',0,2,1)); LFOT.append((f'{v}_Stereo',f'{v} Mono/Stereo',0,1,1))
    for tg,num,t in R[v]:
        if tg:
            fb=[x['box'] for x in front if x['box']['id']==tg]; bx=fb[0] if fb else B[tg]
            LFOT.append((bx['varname'],f'{v} {t} on',0,1,1))
# ---------- LFOs: a bar that is always there, and two rows of two LFOs that fold away ----------
B['obj-141']['varname']='BPM'; B['obj-141']['minimum']=20; B['obj-141']['maximum']=300; LFOT.append(('BPM','Tempo',60,180,1))
LFOT.append(('Echo_time','Echo time',0,2,1))
LFOT.append(('Swing','Swing',50,75,1))
NLFO=8
for i_ in range(NLFO): LFOT.append((f'lfo_depth{i_+1}',f'LFO {i_+1} Depth',0.,1.,0)); LFOT.append((f'lfo_rate{i_+1}',f'LFO {i_+1} Speed',0,7,1))
# Always append new targets after every legacy entry: saved target-menu indices stay valid.
LFOT.extend([('Echo_Return','Echo Return',0.,1.,0),('Spring_Return','Spring Return',0.,1.,0)])
# ---------- section geometry (unscaled; all folding bodies open) ----------
MIX_END=top+466+SH
SPY=MIX_END; SPBODY=SPY+26; SPH=280
FXY=SPBODY+SPH+8; FXBODY=FXY+26; FXH=280
LY=FXBODY+FXH+8; LBODY=LY+26; LH=4*26+4   # eight LFOs: two columns, four rows
gy=LY+26+LH+8
SY=gy+28+156+8; SBODY=SY+26; SETTINGS_H=56
# ---------- MIDI: all configuration lives in the bottom Settings fold ----------
MY=SBODY; MBODY=MY+26
panel([8,SY,W-16,26],[0.2,0.205,0.22,1])
mt_=obj('⚙ SETTINGS +',None,1,3,['','','int'],cls='textbutton',pres=[16,SY+2,160,22],mode=0,
        annotation='Expand Settings: MIDI input, controller button mode and MIDI mappings.',fontsize=LAB,**TB)
lab([16,MY+4,60,18],'MIDI',BODY,1)
lab([156,MY+5,40,16],'Input',LAB,0,True)
mim=obj(None,None,1,3,['int','',''],cls='umenu',pres=[196,MY+2,260,22],items=['Choose MIDI input…'],fontname='Helvetica',fontsize=LAB,
        bgcolor=[1,1,1,1],textcolor=[0,0,0,1],color=[0,0,0,1],annotation='MIDI input: pick your BitStream (or any controller). Moiré remembers it.')
mif=obj('midiinfo',ni=2,no=2,ot=['',''])
mrf=obj('delay 300',ni=2,ot=['bang']); line(lb,0,mrf,0); mneg=obj('-1',ni=2,ot=[''],cls='message'); line(mrf,0,mneg,0); line(mneg,0,mif,1); line(mif,0,mim,0)   # -1 in the right inlet = list INPUT devices
mj=obj('js moire.map.js',ni=1,no=4,ot=['','','',''])
mrd=obj('inputsready',ni=2,ot=[''],cls='message'); mdl2=obj('delay 120',ni=2,ot=['bang']); line(mrf,0,mdl2,0); line(mdl2,0,mrd,0); line(mrd,0,mj,0)
mpi=obj('prepend input',ot=['']); line(mim,1,mpi,0); line(mpi,0,mj,0); line(mj,2,mim,0)
PERF=obj('js moire.performance.js',ni=1,no=0)
for pl_ in p['lines']:
    if pl_['patchline']['destination'][0]=='PERF': pl_['patchline']['destination'][0]=PERF
lab([500,MY+5,56,16],'Buttons',LAB,0,True)
_pmode,_=cycler('X','Button_mode',['Mute','Echo throws','Spring throws','Lock'],[560,MY+2,116,22],
                 'BitStream voice buttons: mute, momentary echo throws, momentary spring throws, or voice locks. Hold encoder for filter type.',default=0)
for i_ in range(4):
    pm_=obj(f'mode {i_}',ni=2,ot=[''],cls='message'); line(_pmode,i_,pm_,0); line(pm_,0,PERF,0)
_pstop=obj('transport $1',ni=2,ot=[''],cls='message'); line('obj-3',0,_pstop,0); line(_pstop,0,PERF,0)
_pr=obj('receive moire_performance',ni=0,ot=['']); line(_pr,0,PERF,0)
_pinput=obj('alloff',ni=2,ot=[''],cls='message'); line(mim,1,_pinput,0); line(_pinput,0,PERF,0)
MAPJS=mj
lab([16,MBODY+3,40,16],'Map',LAB,0,True); lab([156,MBODY+3,40,16],'Control',LAB,0,True)
mon=obj(None,None,1,3,['','','int'],cls='textbutton'); text_toggle(mon,'On','Off',[88,MBODY,56,22],'midi_map','Map mode: pick a control on the right, then move a knob, fader or button on your controller.')
mpo=obj('prepend learn',ot=['']); line(mon,0,mpo,0); line(mpo,0,mj,0)
mtg=obj(None,None,1,3,['int','',''],cls='umenu',pres=[196,MBODY,260,22],items=['none']+[q for t in LFOT for q in (',',t[1])],fontname='Helvetica',fontsize=LAB,
        bgcolor=[1,1,1,1],textcolor=[0,0,0,1],color=[0,0,0,1],annotation='Map mode: the control to map.')
mnl=obj('zl.lookup',ni=2,ot=['','']); mnm=obj('none '+' '.join(t[0] for t in LFOT),ni=2,ot=[''],cls='message'); line(lb,0,mnm,0); line(mnm,0,mnl,1)
mpt=obj('prepend pick',ot=['']); line(mtg,0,mnl,0); line(mnl,0,mpt,0); line(mpt,0,mj,0); line(mj,3,mtg,0)
mst=obj('set',ni=2,ot=[''],cls='message',pres=[468,MBODY+2,360,18],ignoreclick=1,fontsize=LAB); line(mj,0,mst,0)
mcl=obj('Clear',None,1,3,['','','int'],cls='textbutton',pres=[W-208,MBODY,88,22],mode=0,annotation='Remove the mapping for the control picked on the left.',fontsize=LAB,**TB)
mca=obj('Clear all',None,1,3,['','','int'],cls='textbutton',pres=[W-112,MBODY,88,22],mode=0,annotation='Remove every mapping you added (the built-in BitStream map stays).',fontsize=LAB,**TB)
for b_,m_ in ((mcl,'clear'),(mca,'clearall')):
    mm_=obj(m_,ni=2,ot=[''],cls='message'); line(b_,0,mm_,0); line(mm_,0,mj,0)
mlc=obj('ctlin',ni=1,no=3,ot=['int','int','int']); mpk=obj('pack 0 0 0',ni=3,ot=['']); mpc=obj('prepend cc',ot=[''])
line(mlc,2,mpk,2); line(mlc,1,mpk,1); line(mlc,0,mpk,0); line(mpk,0,mpc,0); line(mpc,0,mj,0)
lab([16,LY+4,60,18],'LFOs',BODY,1)
lt=obj('Hide',None,1,3,['','','int'],cls='textbutton',pres=[88,LY+2,56,22],mode=0,annotation='Show or hide the eight LFOs.',fontsize=LAB,**TB)
LAYARGS=[('pat',PBODY,PH),('mix',top,MIX_END-8-top),('spatial',SPBODY,SPH),('fx',FXBODY,FXH),('lfo',LBODY,LH)]
lay=obj('js moire.layout.js LAYOUT_ARGS',ni=1,no=1,ot=['']); _rl=obj('receive moire_layout',ni=0,ot=['']); line(_rl,0,lay,0)
lrt=obj('route lfo steps settings pat mix spatial fx',ni=8,no=8,ot=['']*8); line(lay,0,lrt,0)
def fold_button(btn,name,outlet_idx,labels=('text Show','text Hide')):
    tb_=obj(f'toggle {name}',ni=2,ot=[''],cls='message'); line(btn,0,tb_,0); line(tb_,0,lay,0)
    sl_=obj('sel 0 1',ni=3,no=3,ot=['bang','bang','']); line(lrt,outlet_idx,sl_,0)
    for i_,t_ in enumerate(labels):
        m_=obj(t_,ni=2,ot=[''],cls='message'); line(sl_,i_,m_,0); line(m_,0,btn,0)
fold_button(lt,'lfo',0); fold_button(mt_,'settings',2,('text "⚙ SETTINGS +"','text "⚙ SETTINGS −"'))
# Spatial is a second view of the existing mixer, with no additional audio path.
panel([8,SPY,W-16,26],[0.2,0.205,0.22,1])
lab([16,SPY+4,70,18],'Spatial',BODY,1)
spb=obj('Hide',None,1,3,['','','int'],cls='textbutton',pres=[88,SPY+2,56,22],mode=0,
        varname='spatial_button',annotation='Show or hide the eight-source stereo pan and level field.',fontsize=LAB,**TB)
line(find('autopattr')[0],1,spb,0)
fold_button(spb,'spatial',5)
spview=obj(None,None,1,1,[''],cls='jsui',pres=[16,SPBODY+2,W-32,SPH-4],filename='moire.spatial.js',parameter_enable=0,border=0,
        varname='spatial_view',annotation='Drag A–H: left/right is stereo pan, up/down is level. Tabs select overlapping voices. Reads the existing mixer; LFO assignments stay active.')
spctl=obj('js moire.spatial.control.js',ni=1,no=2,ot=['',''],varname='spatial_control')
line(spview,0,spctl,0); line(spctl,0,spview,0)
spvis=obj('prepend visible',ot=['']); line(lrt,5,spvis,0); line(spvis,0,spctl,0)
# Global echo/spring returns, with the reused full-mix XY view below the native controls.
panel([8,FXY,W-16,26],[0.2,0.205,0.22,1])
lab([16,FXY+4,70,18],'FX',BODY,1)
fxbutton=obj('Hide',None,1,3,['','','int'],cls='textbutton',pres=[88,FXY+2,56,22],mode=0,
             varname='fxpad_button',annotation='Show or hide the whole-mix Echo and Spring return field.',fontsize=LAB,**TB)
line(find('autopattr')[0],1,fxbutton,0)
fold_button(fxbutton,'fx',6)
for fx,xoff in (('Echo',16),('Spring',200)):
    lab([xoff,FXBODY+5,100,16],fx+' Return',LAB,0,True)
    va={'parameter_longname':'Moire '+fx+' Return','parameter_shortname':fx+' Return','parameter_type':0,'parameter_mmin':0.,'parameter_mmax':1.,'parameter_unitstyle':1,'parameter_initial_enable':1,'parameter_initial':[1.]}
    dial=obj(None,None,1,2,['','float'],cls='live.dial',pres=[xoff+108,FXBODY+2,22,22],varname=fx+'_Return',showname=0,shownumber=0,
             parameter_enable=1,annotation='Whole-mix '+fx+' wet return level. 1 keeps the original effect level; 0 hides its return while the effect continues.',saved_attribute_attributes={'valueof':va})
    line(dial,0,RETURN_INPUTS[fx],0)
    one_=obj('1.',ni=2,ot=[''],cls='message'); line(dl,0,one_,0); line(one_,0,dial,0)
fxview=obj(None,None,1,1,[''],cls='jsui',pres=[16,FXBODY+32,W-32,244],filename='moire.fxpad.js',parameter_enable=0,border=0,
           varname='fxpad_view',annotation='Whole mix: X is Echo Return, Y is Spring Return. Drag edits the existing native controls; LFO routes stay active.')
fxctl=obj('js moire.fxpad.control.js',ni=1,no=2,ot=['',''],varname='fxpad_control')
line(fxview,0,fxctl,0); line(fxctl,0,fxview,0)
fxvis=obj('prepend visible',ot=['']); line(lrt,6,fxvis,0); line(fxvis,0,fxctl,0)
# ---------- Patterns: the rhythm (every voice's numbers and the E / F steps) saved apart from kits ----------
panel([8,PT,W-16,26],[0.2,0.205,0.22,1])
lab([16,PT+4,70,18],'Patterns',BODY,1)
pth=obj('Hide',None,1,3,['','','int'],cls='textbutton',pres=[88,PT+2,56,22],mode=0,annotation='Show or hide the pattern slots.',fontsize=LAB,**TB)
fold_button(pth,'pat',3)
lab([640,PT+5,44,16],'Chain',LAB,0,True)
CHT=obj(None,None,1,4,['','','',''],cls='textedit',pres=[684,PT+2,200,22],varname='chain_text',fontname='Helvetica',fontsize=LAB,
        bgcolor=[1,1,1,1],textcolor=[0,0,0,1],bordercolor=[0,0,0,1],border=1,rounded=0,keymode=1,lines=1,
        annotation='Chain: type pattern numbers in the order to play them, e.g. 1 1 4 2, then Return. With Chain on, Moiré moves to the next one every few bars and loops.')
lab([892,PT+5,32,16],'Bars',LAB,0,True)
CHB=obj(None,None,1,2,['','bang'],cls='number',pres=[924,PT+2,40,22],varname='chain_bars',minimum=1,maximum=64,annotation='Chain: how many bars each pattern plays before the next.')
CHO=obj('Chain',None,1,3,['','','int'],cls='textbutton',pres=[972,PT+2,68,22])
text_toggle(CHO,'Chain on','Chain',[972,PT+2,68,22],'chain_on','Chain on: step through the chain of patterns, every few bars. Off: patterns change only when you click them.')
[x_['box'].update(fontsize=LAB) for x_ in front if x_['box']['id']==CHO]
_cpt=obj('prepend chain',ot=['']); line(CHT,0,_cpt,0)
_cpb=obj('prepend bars',ot=['']); line(CHB,0,_cpb,0)
_cpo=obj('prepend chainon',ot=['']); line(CHO,0,_cpo,0)
_cpc=obj('prepend count',ot=[''])   # driven before broadcasting each swung step
CHAININ=[_cpt,_cpb,_cpo,_cpc]
panel([8,MXT,W-16,26],[0.2,0.205,0.22,1])
lab([16,MXT+4,70,18],'Mixer',BODY,1)
mxh=obj('Hide',None,1,3,['','','int'],cls='textbutton',pres=[88,MXT+2,56,22],mode=0,annotation='Show or hide the eight voices.',fontsize=LAB,**TB)
fold_button(mxh,'mix',4)
pjs=obj(None,None,1,1,[''],cls='jsui',pres=[16,PBODY+2,W-32,36],filename='moire.patterns.js',parameter_enable=0,border=0,
        annotation='Patterns: click to select and recall; Shift-click to store. The underlined square is the edit target; red is currently playing. Clear Pattern and Undo Clear affect saved slots only.')
for _c in CHAININ: line(_c,0,pjs,0)
_trim=obj('js moire.trim.js',ni=1,no=1,ot=[''])   # each voice's Start / Length / Reverse, turned into play position, time and direction
for pl_ in p['lines']:
    if pl_['patchline']['destination'][0]=='TRIM': pl_['patchline']['destination'][0]=_trim
_troute=obj('route '+' '.join('ABCDEFGH'),ni=9,no=9,ot=['']*9); line(_trim,0,_troute,0)
for i_,mid in enumerate(('obj-15','obj-237','obj-254','obj-342','obj-364','obj-554','obj-33','obj-70')): line(_troute,i_,mid,0)
PATSUB=obj('names',ni=2,ot=[''],cls='message'); psd=obj('delay 300',ni=2,ot=['bang']); line(lb,0,psd,0); line(psd,0,PATSUB,0); line(PATSUB,0,pjs,0)
lhd=obj('delay 600',ni=2,ot=['bang']); lhm=obj('hide lfo',ni=2,ot=[''],cls='message'); line(lb,0,lhd,0); line(lhd,0,lhm,0); line(lhm,0,lay,0); mhm=obj('hide settings',ni=2,ot=[''],cls='message'); line(lhd,0,mhm,0); line(mhm,0,lay,0)   # LFOs and Settings start folded
lfo=obj('js moire.lfo.js 8',ni=1,no=1,ot=[''])
_lfor=obj('receive moire_lfo',ni=0,ot=['']); line(_lfor,0,lfo,0)
line(spctl,1,lfo,0)   # explicit spatial gestures update captured centres, preserving LFO routes
line(fxctl,1,lfo,0)
spclosed=obj('hide spatial',ni=2,ot=[''],cls='message'); line(lhd,0,spclosed,0); line(spclosed,0,lay,0)
fxclosed=obj('hide fx',ni=2,ot=[''],cls='message'); line(lhd,0,fxclosed,0); line(fxclosed,0,lay,0)
LFOIND=[]; LFODEP=[]
lbp=obj('prepend bpm',ot=['']); line('obj-141',0,lbp,0); line(lbp,0,lfo,0)
lrg=obj('loadbang',no=1,ot=['bang'])
for vn,lbl,lo,hi,isint in LFOT:
    m_=obj(f'range {vn} {lo} {hi} {isint}',ni=2,ot=[''],cls='message'); line(lrg,0,m_,0); line(m_,0,lfo,0)
for i_ in range(NLFO):
    x0=16+(i_%2)*520; y0=LBODY+(i_//2)*26
    lab([x0,y0+3,44,16],f'LFO {i_+1}',LAB,0,True)
    on_=obj(None,None,1,3,['','','int'],cls='textbutton'); text_toggle(on_,'On','Off',[x0+46,y0,40,22],f'lfo_on{i_+1}',f'LFO {i_+1}: on or off. Off puts the control back where it was.')
    pon=obj(f'prepend on {i_}',ot=['']); line(on_,0,pon,0); line(pon,0,lfo,0)
    tm=obj(None,None,1,3,['int','',''],cls='umenu',pres=[x0+90,y0,140,22],items=['none']+[q for t in LFOT for q in (',',t[1])],
           fontname='Helvetica',fontsize=LAB,varname=f'lfo_target{i_+1}',annotation=f'LFO {i_+1}: what it moves.',bgcolor=[1,1,1,1],textcolor=[0,0,0,1],color=[0,0,0,1])
    ti=obj(f'prepend target {i_}',ot=['']);
    names=obj('zl.lookup',ni=2,ot=['','']); nl=obj('none '+' '.join(t[0] for t in LFOT),ni=2,ot=[''],cls='message'); line(lrg,0,nl,0); line(nl,0,names,1)
    line(tm,0,names,0); line(names,0,ti,0); line(ti,0,lfo,0)
    sh,_=cycler(f'L{i_}',f'lfo_shape{i_+1}',['Sine','Tri','Saw','Square','Random','Drift'],[x0+234,y0,60,22],f'LFO {i_+1} shape: click to step through sine, triangle, saw, square, random and drift.',default=0)
    for k_ in range(6):
        m_=obj(f'shape {i_} {k_}',ni=2,ot=[''],cls='message'); line(sh,k_,m_,0); line(m_,0,lfo,0)
    rt,_=cycler(f'L{i_}',f'lfo_rate{i_+1}',['8bar','4bar','2bar','1bar','1/2','1/4','1/8','1/16'],[x0+298,y0,52,22],f'LFO {i_+1} speed, locked to the tempo: one cycle per 8 bars down to one per 1/16.',default=3)
    for k_ in range(8):
        m_=obj(f'rate {i_} {k_}',ni=2,ot=[''],cls='message'); line(rt,k_,m_,0); line(m_,0,lfo,0)
    lab([x0+358,y0+3,40,16],'Depth',LAB,0,True)
    va={'parameter_longname':f'Moire LFO {i_+1} Depth','parameter_shortname':'Depth','parameter_type':0,'parameter_mmin':0.,'parameter_mmax':1.,'parameter_unitstyle':1,'parameter_initial_enable':1,'parameter_initial':[0.5]}
    dp=obj(None,None,1,2,['','float'],cls='live.dial',pres=[x0+398,y0,22,22],varname=f'lfo_depth{i_+1}',showname=0,shownumber=0,parameter_enable=1,annotation=f'LFO {i_+1} depth: how far it swings.',saved_attribute_attributes={'valueof':va})
    pd=obj(f'prepend depth {i_}',ot=['']); line(dp,0,pd,0); line(pd,0,lfo,0); LFODEP.append(dp)
    # live indicator: a black bar that follows the LFO, so you can see it move even when its target is off screen
    IX,IY,IW,IH=[round(q*1.25) for q in (x0+428,y0+7,72,8)]
    fill_=obj(None,ni=1,no=0,cls='panel',pres=[x0+428,y0+7,1,8],bgcolor=[0,0,0,1],rounded=0,border=0,ignoreclick=1)
    obj(None,ni=1,no=0,cls='panel',pres=[x0+428,y0+7,72,8],bgcolor=[1,1,1,0],rounded=0,border=1,bordercolor=[0,0,0,1],ignoreclick=1,keepcolor=1,annotation=f'LFO {i_+1}: where it is in its swing.')
    LFOIND.append((fill_,IX,IY,IW,IH))
lsr=obj('route show',ni=2,no=2,ot=['','']); line(lfo,0,lsr,0); lsp=obj('route '+' '.join(str(q) for q in range(NLFO)),ni=NLFO+1,no=NLFO+1,ot=['']*(NLFO+1)); line(lsr,0,lsp,0)
for i_,(fill_,IX,IY,IW,IH) in enumerate(LFOIND):
    _bn=f'bar_{fill_}'; [x_['box'].update(varname=_bn) for x_ in front if x_['box']['id']==fill_]
    ex_=obj(f'expr max(1\\,$f1*{IW})',ni=1,ot=['']); mv_=obj(f'prepend bar {_bn}',ot=['']); _sl=obj('send moire_layout',ni=1,no=0); line(mv_,0,_sl,0)
    line(lsp,i_,ex_,0); line(ex_,0,mv_,0)
P0=48; PITCH=31
panel([8,gy,W-16,26],[0.2,0.205,0.22,1])   # header only, so a folded step view lets the window shrink
lab([16,gy+4,60,18],'Steps',BODY,1)
st_=obj('Hide',None,1,3,['','','int'],cls='textbutton',pres=[88,gy+2,56,22],mode=0,annotation='Show or hide the step view.',fontsize=LAB,**TB)
fold_button(st_,'steps',1); LAYARGS.extend([('steps',gy+28,156),('settings',SBODY,SETTINGS_H)])
# one view for all eight voices (moire.grid.js): what each voice played in the last 32 steps; E and F are clickable
GH=150
_sp=lab([16,SBODY+SETTINGS_H+24,4,4],' ',LAB)   # breathing room under Settings when you scroll to the bottom
grid=obj(None,None,1,1,[''],cls='jsui',pres=[16,gy+30,W-32,GH],filename='moire.grid.js',parameter_enable=0,border=0,
         annotation='Every voice, last 32 steps. Red frame = now. A–D, G, H: black = played. E and F: black = will play; click a step to turn it on or off, shift-click = last step, alt-click = first step.')
rcg=obj('receive mCount',ni=0,ot=['']); pc=obj('prepend count',ot=['']); line(rcg,0,pc,0); line(pc,0,grid,0)
for src_,nm_ in (('obj-317','cpos'),('obj-259','dpos')):   # C's and D's own counters, for the forecast
    p_=obj(f'prepend {nm_}',ot=['']); line(src_,0,p_,0); line(p_,0,grid,0)
for v in 'ABCDEFGH':
    rv=obj(f'receive played_{v}',ni=0,ot=['']); dy=obj('delay 2',ni=2,ot=['bang']); hm=obj(f'hit {v}',ni=2,ot=[''],cls='message')
    line(rv,0,dy,0); line(dy,0,hm,0); line(hm,0,grid,0)
rt=obj('route E F len start',ni=5,no=5,ot=['','','','',''])
line(grid,0,rt,0)
rl=obj('route E F',ni=3,no=3,ot=['','','']); line(rt,2,rl,0); line(rl,0,'obj-241',0); line(rl,1,'obj-391',0)   # shift-click sets the step end
rs_=obj('route E F',ni=3,no=3,ot=['','','']); line(rt,3,rs_,0); line(rs_,0,STARTS['E'],0); line(rs_,1,STARTS['F'],0)   # alt-click sets the start
for v_ in 'EF':
    ps_=obj(f'prepend start {v_}',ot=['']); line(STARTS[v_],0,ps_,0); line(ps_,0,grid,0)
for v_,nb in (('E','obj-241'),('F','obj-391')):
    pl_=obj(f'prepend len {v_}',ot=['']); line(nb,0,pl_,0); line(pl_,0,grid,0)
for r,(v,st,ctr) in enumerate([('E',E,'obj-231'),('F',F,'obj-397')]):
    for s_i,i in enumerate(st):
        B[i]['presentation']=0; B[i].setdefault('varname',f'{v}{s_i+1:02d}')
        sm=obj(f'step {v} {s_i} $1',ni=2,ot=[''],cls='message'); line(i,0,sm,0); line(sm,0,grid,0)
    ps=obj('expr $i1-1',ni=1,ot=['']); pp=obj(f'prepend pos {v}',ot=['']); line(ctr,0,ps,0); line(ps,0,pp,0); line(pp,0,grid,0)
    sp=obj('spray 32',ni=1,no=32,ot=['']*32); line(rt,r,sp,0)
    for s_i,i in enumerate(st): line(sp,s_i,i,0)
# (no footer: every control explains itself on hover)
_pat=[f'{v}_{nm}' for v in 'ABCDEFGH' for nm in ('Filter','Res','Echo','Spring','Pan','Pitch','SampleStart','SampleLength','Chance','Reverse')]+[t[0] for t in LFOT if t[4] and t[0]!='BPM' and not t[0].endswith(('_FilterType','_Stereo','_Reverse')) and t[0]!='Swing' and not t[0].startswith(('lfo_','Echo_time'))]+[f'{v}{k:02d}' for v in 'EF' for k in range(1,33)]
[x['box'] for x in front if x['box']['id']==PATSUB][0]['text']='names '+' '.join(_pat)

# ======================= 0.3.0 additions =======================
# --- limiter: retain headroom, ceiling and hidden peak diagnostics; Output meters show level ---
B['lim']=[b['box'] for b in p['boxes'] if b['box']['id']=='lim'][0]
B['lim']['text']='limi~ 2 @preamp -9. @threshold -1.5 @release 150. @dcblock 1'
hi=None
pk=[]
for k in range(2):
    pa=obj('peakamp~ 50',ni=2,ot=['float']); ad=obj('atodb',ot=['']); line('lim',k,pa,0); line(pa,0,ad,0); pk.append(ad)
hm=obj('maximum -120.',ni=2,ot=['']); tff=obj('t f f',ni=1,no=2,ot=['float','float'])
mx=obj('maximum -120.',ni=2,ot=[''])   # the argument matters: an empty right inlet is 0 dB, which pinned Highest at 0.0; line(pk[0],0,mx,0); line(pk[1],0,mx,1); line(pk[1],0,mx,0)
hv=obj(None,ni=1,no=2,ot=['','bang'],cls='flonum',ignoreclick=1,format=6,numdecimalplaces=1); line(mx,0,hm,0); line(hm,0,tff,0); line(tff,1,hv,0); line(tff,0,hm,1)
init=obj('-120.',ni=2,ot=[''],cls='message'); line(lb,0,init,0); line(init,0,hm,1)
# voice levels start at -6 dB
for k in range(8):
    m=obj('-12.',ni=2,ot=[''],cls='message'); line(dl,0,m,0); line(m,0,LV['ABCDEFGH'[k]],0)
# --- one light at a time: blink time follows tempo (60% of a 16th) ---
bt=obj('expr 60000./$f1/4.*0.6',ni=1,ot=['']); pbt=obj('prepend blinktime',ot=['']); line('obj-141',0,bt,0); line(bt,0,pbt,0)
for b in list(p['boxes'])+front:
    bb=b['box']
    if bb.get('maxclass')=='button' and bb.get('presentation'): line(pbt,0,bb['id'],0)
# --- presets: pattrstorage brain keeps its file next to the patch ---
brain=[b['box'] for b in p['boxes'] if b['box'].get('text','').startswith('pattrstorage brain')][0]
brain['text']='pattrstorage brain @autorestore brain.json'
# kits live in brain.json slots 1-3 (808 Dub, Linn, SP-1200); slot 1 loads when Moiré opens
# Moiré opens empty: no kit is recalled at load. The Kit menu (moire.kits.js) lists the kits in moire.kits.json.
km=obj(None,None,1,3,['int','',''],cls='umenu',pres=[500,32,132,22],items=['Choose a kit…'],fontname='Helvetica',fontsize=BODY,
       bgfillcolor_type='color',bgfillcolor_color=[1,1,1,1],bgcolor=[1,1,1,1],textcolor=[0,0,0,1],color=[0,0,0,1],elementcolor=[0,0,0,1],
       annotation='Kit: choose one to load its sounds and settings. Moiré opens empty.')
kj=obj('js moire.kits.js',ni=1,no=2,ot=['',''])
kpc=obj('prepend choose',ot=['']); line(km,0,kpc,0); line(kpc,0,kj,0)
line(kj,0,brain['id'],0); line(kj,1,km,0); line(brain['id'],0,kj,0)
krf=obj('refresh',ni=2,ot=[''],cls='message'); line(dl,0,krf,0); line(krf,0,kj,0)
# dice: a random kit, then new settings for every voice (moire.dice.js)
dzt_=obj('⚄',[2846,16,44,42],1,0,cls='comment',pres=[846,14,44,44],fontsize=34,textjustification=1,varname='dice',ignoreclick=1)   # just the die, no box
dz_=obj(None,ni=1,no=4,ot=['bang','bang','',''],cls='ubutton',pres=[846,16,44,42],handoff='',annotation='Dice: each voice gets a sound from any kit (same role: hats stay hats, kicks stay kicks), a new tempo (70–130 BPM), new settings (filter, resonance, echo, spring, pan, pitch, rhythm) and a few voices muted. Levels stay.')
dtb=obj('t b b',ni=1,no=2,ot=['bang','bang']); line(dz_,0,dtb,0)
drm=obj('clear',ni=2,ot=[''],cls='message'); line(dtb,1,drm,0); line(drm,0,kj,0)   # a dice mix is no one kit
ddl=obj('delay 10',ni=2,ot=['bang']); djs=obj('js moire.dice.js',ni=1,no=0); line(dtb,0,ddl,0); line(ddl,0,djs,0)
for _l in p['lines']:
    if _l['patchline']['destination'][0]=='VDICE': _l['patchline']['destination'][0]=djs   # the voice dice talk to the same dice script
kst=obj('Store',None,1,3,['','','int'],cls='textbutton',pres=[636,32,48,22],mode=0,annotation='Store: keep the current sounds and settings as a new kit (My kit N). Then Save to write it to disk.',fontsize=BODY,**TB)
kss=obj('store',ni=2,ot=[''],cls='message'); line(kst,0,kss,0); line(kss,0,kj,0)
B['obj-549']['presentation']=0
sv=obj('Save',ni=1,no=3,ot=['','','int'],cls='textbutton',pres=[688,32,44,22],mode=0,texton='Save',outputmode=1,fontname='Helvetica',fontsize=BODY,bgcolor=[1,1,1,1],bgoncolor=[0,0,0,1],textcolor=[0,0,0,1],textoncolor=[1,1,1,1],border=1.0,bordercolor=[0,0,0,1],borderoncolor=[0,0,0,1],rounded=0.0,usegradient=0,usebgoncolor=1,legacytextcolor=1,annotation='Save all kits to moire.kits.json next to the patch.')
wa=obj('writeagain',ni=2,ot=[''],cls='message'); line(sv,0,wa,0); line(wa,0,brain['id'],0)
# --- record the output: dated WAV in Moire/recordings ---
rec=obj('Rec',None,1,3,['','','int'],cls='textbutton',pres=[316,32,64,22],mode=0,varname='rec_button',fontsize=BODY,
        annotation='Record: choose the mix alone, or the mix plus every voice, the echo and the spring as separate files (stems). Click again to stop. Files go to Moire/recordings.',**TB)
rst=obj('Reset',None,1,3,['','','int'],cls='textbutton',pres=[980,32,60,22],mode=0,fontsize=BODY,
        annotation='Reset: clear everything back to how Moiré opens. Samples out, every knob, mute, rhythm and LFO back to the start, tempo 111. Kits and patterns on disk stay.',**TB)
rsj=obj('js moire.reset.js',ni=1,no=1,ot=['']); line(rst,0,rsj,0)
rkc=obj('route kitclear',ni=2,no=2,ot=['','']); line(rsj,0,rkc,0)
rkm=obj('clear',ni=2,ot=[''],cls='message'); line(rkc,0,rkm,0); line(rkm,0,kj,0)
STEMS=['mix']+list('ABCDEFGH')+['echo','spring']
rjs=obj('js moire.rec.js',ni=1,no=len(STEMS)+2,ot=['']*(len(STEMS)+2))
rcl=obj('click',ni=2,ot=[''],cls='message'); line(rec,0,rcl,0); line(rcl,0,rjs,0)
for i_,nm in enumerate(STEMS):
    r_=obj('sfrecord~ 2',ni=2,no=1,ot=['signal']); line(rjs,i_,r_,0)
    if nm=='mix': line('lim',0,r_,0); line('lim',1,r_,1)
    else:
        for ch in (0,1):
            rv_=obj(f'receive~ stem_{nm}{"LR"[ch]}',ni=1,ot=['signal']); line(rv_,0,r_,ch)
# the choice row: a small drawing in the Patterns header, empty until Rec is clicked (moire.recdlg.js)
rdl=obj(None,None,1,1,[''],cls='jsui',pres=[248,PT+1,380,24],filename='moire.recdlg.js',parameter_enable=0,border=0,varname='recdlg_view')
line(rdl,0,rjs,0)
line(rjs,len(STEMS),rec,0)   # Rec button label
line(rjs,len(STEMS)+1,rdl,0)   # show / hide the choice row

# --- brick wall: nothing leaves above -1 dBFS (0.891), even for one sample ---
clips=[obj('clip~ -0.891 0.891',ni=3,ot=['signal']) for _ in range(2)]
for l in p['lines']:
    sp_=l['patchline']['source']
    if sp_[0]=='lim': sp_[0]=clips[sp_[1]]; sp_[1]=0
line('lim',0,clips[0],0); line('lim',1,clips[1],0)

# ======================= BitStream 3X control (default group: CC = control number, channel 1) =======================
LANES={'A':[('obj-47',1,32),('obj-46',1,32),('obj-45',1,32)],'B':[('obj-144',1,32)],'C':[('obj-393',1,32),('obj-402',1,32),('obj-320',1,32)],
       'D':[('obj-319',2,64),('obj-291',1,32),('obj-349',1,32)],'E':[('obj-241',1,32)],'F':[('obj-391',1,32)],'G':[('obj-540',1,32)],'H':[(hnum,1,32)]}
MUTE={'A':'obj-378','B':'obj-63','C':'obj-394','D':'obj-589','E':'obj-143','F':'obj-389','G':'obj-536','H':htog}
BANK=8   # Bryan's BitStream 3X sends one bank above the manual (CC +8): knobs 16–47, faders 48–55, crossfader 56, buttons 66–73
# shift: hold the encoder switch (CC 57) and press button N to step voice N's filter type instead of muting
shc=obj(f'ctlin {57+BANK} 1',ni=0,no=2,ot=['int','int']); shg=obj('> 0',ni=2,ot=['int']); shp=obj('+ 1',ni=2,ot=['int']); line(shc,0,shg,0); line(shg,0,shp,0); _pshift=obj('prepend shift',ot=['']); line(shg,0,_pshift,0); line(_pshift,0,PERF,0)
sh1=obj('1',ni=2,ot=[''],cls='message'); line(lb,0,sh1,0)
def flip_on_press(cc,target,alt=None):
    # momentary button: each press flips the target; [i] holds the opposite of the target's current state
    c=obj(f'ctlin {cc} 1',ni=0,no=2,ot=['int','int']); sl=obj('sel 127',ni=2,no=2,ot=['bang','']); iv=obj('i',ni=2,ot=['int']); nt=obj('!- 1',ni=2,ot=['int'])
    line(c,0,sl,0)
    if alt:
        gt=obj('gate 2',ni=2,no=2,ot=['','']); line(shp,0,gt,0); line(sh1,0,gt,0); line(sl,0,gt,1); line(gt,0,iv,0); line(gt,1,alt,0)
    else: line(sl,0,iv,0)
    line(iv,0,target,0); line(target,2 if target_is_tb(target) else 0,nt,0); line(nt,0,iv,1)
def target_is_tb(i):
    fb=[x['box'] for x in front if x['box']['id']==i]; b=fb[0] if fb else B.get(i,{})
    return b.get('maxclass')=='textbutton'
BANK=BANK   # Bryan's BitStream sends one bank higher than the manual: knobs 16–47, faders 48–55, crossfader 56
for k,v in enumerate('ABCDEFGH'):
    c=obj(f'ctlin {40+BANK+k} 1',ni=0,no=2,ot=['int','int']); sc=obj('scale 0 127 -70. 6.',ni=6,ot=['']); line(c,0,sc,0); line(sc,0,LV[v],0)
    for row,nm in enumerate(['Filter','Res','Echo','Spring']):
        lo,hi='0.','1.'
        c=obj(f'ctlin {8+BANK+row*8+k} 1',ni=0,no=2,ot=['int','int']); sc=obj(f'scale 0 127 {lo} {hi}',ni=6,ot=['']); line(c,0,sc,0); line(sc,0,DIALS[v][nm],0)
    c=obj(f'ctlin {58+BANK+k} 1',ni=0,no=2,ot=['int','int']); bm=obj(f'prepend button {v}',ot=['']); line(c,0,bm,0); line(bm,0,PERF,0)
# transport: Play = start, Stop = stop, Record = toggle recording; crossfader = BPM 60-180
c=obj(f'ctlin {1+BANK} 1',ni=0,no=2,ot=['int','int']); s1=obj('sel 127',ni=2,no=2,ot=['bang','']); m1=obj('1',ni=2,ot=[''],cls='message'); line(c,0,s1,0); line(s1,0,m1,0); line(m1,0,'obj-3',0)
c=obj(f'ctlin {3+BANK} 1',ni=0,no=2,ot=['int','int']); s0=obj('sel 127',ni=2,no=2,ot=['bang','']); m0=obj('0',ni=2,ot=[''],cls='message'); line(c,0,s0,0); line(s0,0,m0,0); line(m0,0,'obj-3',0)
c=obj(f'ctlin {0+BANK} 1',ni=0,no=2,ot=['int','int']); _s=obj('sel 127',ni=2,no=2,ot=['bang','']); _m=obj('click',ni=2,ot=[''],cls='message'); line(c,0,_s,0); line(_s,0,_m,0); line(_m,0,rjs,0)   # BitStream Rec = the Rec button
c=obj(f'ctlin {48+BANK} 1',ni=0,no=2,ot=['int','int']); sc=obj('scale 0 127 60 180',ni=6,ot=['']); line(c,0,sc,0); line(sc,0,'obj-141',0)
# activity light: flashes on any BitStream message
anyc=obj('ctlin',ni=0,no=3,ot=['int','int','int']); act=obj(None,ni=1,no=1,ot=['bang'],cls='button',pres=[464,MY+5,16,16],ignoreclick=1,annotation='MIDI light: flashes when Moiré hears your controller. BitStream 3X (channel 1): sliders = level · knob rows 1–4 = Filter, Res, Echo, Spring · buttons = mute (hold encoder switch: filter type) · Play / Stop / Rec · Back / Forward = kit · joystick X / Y = LFO 1 / 2 depth · footswitch = back to step 1 · crossfader = BPM. Flashes on MIDI.'); line(anyc,0,act,0)
# echo time: 1/8, dotted 1/8, 1/4 of a beat
lab([W-300,gy+7,72,16],'Echo time',LAB,0,True)
ets,_=cycler('X','Echo_time',['1/8','1/8.','1/4'],[W-228,gy+4,72,22],'Echo time: click to step through 1/8, dotted 1/8 (1/8.) and 1/4 of a beat.',default=1)
for i,fct in enumerate(['0.5','0.75','1.']):
    m=obj(fct,ni=2,ot=[''],cls='message'); line(ets,i,m,0); line(m,0,pk_,1)
# reset: Free runs forever; 4 / 8 / 16 bars pull every voice back to step 1 together (16 steps = 1 bar)
lab([W-576,gy+7,40,16],'Swing',LAB,0,True)
SWN=obj(None,None,1,2,['','bang'],cls='number',pres=[W-532,gy+4,48,22],varname='Swing',minimum=50,maximum=75,
        annotation='Swing: 50 = straight. Higher pushes every second sixteenth later (66 is a triplet shuffle, 75 is very lazy).')
_sw0=obj('50',ni=2,ot=[''],cls='message'); line(dl,0,_sw0,0); line(_sw0,0,SWN,0)
p['lines']=[l for l in p['lines'] if not (l['patchline']['source'][0]=='obj-139' and l['patchline']['destination'][0]=='obj-275')]
_swt=obj('t i i',ni=1,no=2,ot=['int','int']); _swx=obj('expr (($i1%2)==1)*($f2-50.)/50.*15000./max(1.\\,$f3)',ni=3,ot=['']); _swp=obj('pipe 0 0',ni=2,ot=[''])
line('obj-139',0,_swt,0); line(_swt,1,_swx,0); line(SWN,0,_swx,1); line('obj-141',0,_swx,2); line(_swx,0,_swp,1); line(_swt,0,_swp,0); _swdefer=obj('defer',ni=1,no=1,ot=['']); _swgate=obj('gate 1 0',ni=2,ot=['']); line(_swp,0,_swdefer,0); line(_swdefer,0,_swgate,1); line('obj-3',0,_swgate,0); _swo=obj('t i i',ni=1,no=2,ot=['int','int']); line(_swgate,0,_swo,0); line(_swo,1,_cpc,0); line(_swo,0,'obj-275',0)
_swstop=obj('sel 0',ni=2,no=2,ot=['bang','']); _swclear=obj('clear',ni=2,ot=[''],cls='message'); line('obj-3',0,_swstop,0); line(_swstop,0,_swclear,0); line(_swclear,0,_swp,0)
_swb=obj('111.',ni=2,ot=[''],cls='message'); line(dl,0,_swb,0); line(_swb,0,_swx,2)
lab([W-472,gy+7,80,16],'Reset (bars)',LAB,0,True)
rsel,_=cycler('X','Reset_bars',['Free','4','8','16'],[W-388,gy+4,56,22],'Reset: Free runs forever. 4, 8 or 16 bars brings every voice back to step 1 together, so a section repeats.',default=0)
rmc=obj('receive mCount',ni=0,ot=['']); rad=obj('+ 1',ni=2,ot=['int']); rgt=obj('gate',ni=2,ot=['']); rmd=obj('% 64',ni=2,ot=['int']); rs0=obj('sel 0',ni=2,no=2,ot=['bang',''])
line(rmc,0,rad,0); line(rad,0,rgt,1); line(rgt,0,rmd,0); line(rmd,0,rs0,0)
for i,(on,per) in enumerate([(0,None),(1,64),(1,128),(1,256)]):
    m=obj(str(on),ni=2,ot=[''],cls='message'); line(rsel,i,m,0); line(m,0,rgt,0)
    if per: mp=obj(str(per),ni=2,ot=[''],cls='message'); line(rsel,i,mp,0); line(mp,0,rmd,1)
z=obj('0',ni=2,ot=[''],cls='message'); one=obj('1',ni=2,ot=[''],cls='message'); line(rs0,0,z,0); line(rs0,0,one,0)
_resetclear=obj('clear',ni=2,ot=[''],cls='message'); line(z,0,_resetclear,0); line(_resetclear,0,_swp,0)
for c in ('obj-139','obj-258','obj-316'): line(z,0,c,2)     # next count starts from 0
FILLJS=obj('js moire.fill.js',ni=1,no=0)
for v_,ctr,end_ in (('E','obj-231','obj-241'),('F','obj-397','obj-391')):   # E and F loop from Start to end; a reset goes to Start
    pk_=obj('pak 1 32',ni=2,ot=['']); line(STARTS[v_],0,pk_,0); line(end_,0,pk_,1)
    mn_=obj('expr min($i1\\,$i2)',ni=2,ot=['']); line(pk_,0,mn_,0)
    mm_=obj('min $1',ni=2,ot=[''],cls='message'); line(mn_,0,mm_,0); line(mm_,0,ctr,0)
    hd_=obj('i 1',ni=2,ot=['int']); line(mn_,0,hd_,1); line(one,0,hd_,0); line(hd_,0,ctr,2)
    d1_=obj('1',ni=2,ot=[''],cls='message'); line(dl,0,d1_,0); line(d1_,0,STARTS[v_],0)
    for nm_,src_ in (('start',STARTS[v_]),('every',EVERYS[v_])):
        pf_=obj(f'prepend {nm_} {v_}',ot=['']); line(src_,0,pf_,0); line(pf_,0,FILLJS,0)
# ---- BitStream extras: Back / Forward = previous / next kit, joystick X / Y = LFO 1 / 2 depth, footswitch = everyone back to step 1 ----
for cc,msg in ((2+BANK,'prev'),(4+BANK,'next')):
    c=obj(f'ctlin {cc} 1',ni=0,no=2,ot=['int','int']); s_=obj('sel 127',ni=2,no=2,ot=['bang','']); m_=obj(msg,ni=2,ot=[''],cls='message')
    line(c,0,s_,0); line(s_,0,m_,0); line(m_,0,kj,0)
for cc,dp in ((6+BANK,LFODEP[0]),(7+BANK,LFODEP[1])):
    c=obj(f'ctlin {cc} 1',ni=0,no=2,ot=['int','int']); sc=obj('scale 0 127 0. 1.',ni=6,ot=['']); line(c,0,sc,0); line(sc,0,dp,0)
c=obj(f'ctlin {56+BANK} 1',ni=0,no=2,ot=['int','int']); s_=obj('sel 127',ni=2,no=2,ot=['bang','']); line(c,0,s_,0); line(s_,0,z,0); line(s_,0,one,0)
# full screen
fs=obj(None,ni=1,no=3,ot=['','','int'],cls='textbutton',pres=[W-136,gy+4,120,22]); text_toggle(fs,'Exit full screen','Full screen',[W-136,gy+4,120,22],'Full screen','Fill the screen with Moiré.')
pf=obj('prepend fullscreen',ot=['']); tp=obj('thispatcher',ni=1,no=2,ot=['','']); line(fs,0,pf,0); line(pf,0,tp,0)

# ======================= Tidal theme: white, black Helvetica, square, filled black = on =======================
BARFILL={x['box']['id'] for x in front if x['box'].get('maxclass')=='panel' and x['box'].get('bgcolor')==[0,0,0,1]}
# GREY 0.55 = 3.4:1 on white, the lightest grey allowed for any mark (WCAG 1.4.11). Muted text is 0.4 (5.7:1).
INK=[0,0,0,1]; PAPER=[1,1,1,1]; GREY=[0.55,0.55,0.55,1]; CLEAR=[1,1,1,0]; FONT='Helvetica'
for coll in (front,p['boxes'],back):
    for w in coll:
        b=w['box']; c=b.get('maxclass')
        if not b.get('presentation'): continue
        if c in('comment','live.text','number','flonum','message','textbutton'): b['fontname']=FONT
        if c=='comment': b.setdefault('textcolor',INK)
        elif c=='live.text': b.update(rounded=0,bgcolor=PAPER,bgoncolor=INK,activebgcolor=PAPER,activebgoncolor=INK,textcolor=INK,textoffcolor=INK,activetextcolor=INK,activetextoncolor=PAPER,bordercolor=INK,focusbordercolor=INK)
        elif c in('number','flonum'): b.update(bgcolor=PAPER,textcolor=INK,activetextcolor=INK,tricolor=INK,hbgcolor=INK,htextcolor=PAPER,htricolor=PAPER,bordercolor=INK)
        elif c=='message': b.update(bgfillcolor={'type':'color','color':PAPER},bgcolor=PAPER,textcolor=INK)
        elif c=='toggle': b.update(bgcolor=PAPER,checkedcolor=INK,uncheckedcolor=GREY,bordercolor=INK)
        elif c=='button': b.update(bgcolor=PAPER,outlinecolor=INK,blinkcolor=INK,fgcolor=PAPER)
        elif c=='slider': b.update(bgcolor=GREY,knobcolor=INK,elementcolor=INK,bordercolor=CLEAR,drawoffcolor=GREY)
        elif c=='meter~': b.update(bgcolor=PAPER,offcolor=GREY,coldcolor=[0.1, 0.6, 0.25, 1],tepidcolor=[0.1, 0.6, 0.25, 1],warmcolor=[0.95, 0.75, 0.0, 1],hotcolor=[1.0, 0.45, 0.0, 1],overloadcolor=[0.85,0.1,0.1,1],bordercolor=INK)
        elif c=='live.gain~': b.update(slidercolor=INK,coldcolor=[0.1, 0.6, 0.25, 1],warmcolor=[0.95, 0.75, 0.0, 1],hotcolor=[1.0, 0.45, 0.0, 1],overloadcolor=[0.85,0.1,0.1,1],textcolor=INK,activetextcolor=INK,tricolor=INK,trioncolor=INK,tribordercolor=INK,inactivecoldcolor=GREY,inactivewarmcolor=GREY)
        elif c=='live.slider': b.update(slidercolor=INK,tricolor=INK,trioncolor=INK,tribordercolor=INK,textcolor=INK)
        elif c=='live.dial': b.update(activedialcolor=INK,dialcolor=GREY,activeneedlecolor=INK,needlecolor=INK,textcolor=INK,activefgdialcolor=INK,fgdialcolor=INK)
        elif c=='dropfile': b.update(bordercolor=INK,rounded=0)
        elif c=='preset': b.update(bgcolor=PAPER,bordercolor=INK,emptycolor=GREY,stored1=INK,active1=[0.85,0.1,0.1,1],circlecolor=INK,textcolor=INK)
        elif c=='panel' and not b.get('keepcolor') and b['id'] not in BARFILL: b.update(bgcolor=CLEAR)
for w in front: w['box'].pop('keepcolor',None)
# every button gets a 1 px black outline so it reads as a control even when off (WCAG 1.4.11); drawn on top, clicks pass through
OUT=[]
for w in front+p['boxes']:
    b=w['box']
    if b.get('maxclass')=='textbutton' and b.get('presentation'):
        r=b['presentation_rect']; i=nid()
        OUT.append({'box':{'id':i,'maxclass':'panel','numinlets':1,'numoutlets':0,'patching_rect':[2000+r[0],2000+r[1],r[2],r[3]],'presentation':1,
                           'presentation_rect':list(r),'bgcolor':[1,1,1,0],'border':1,'bordercolor':[0,0,0,1],'rounded':0,'ignoreclick':1}})
front[:0]=OUT
p['bgcolor']=PAPER; p['editing_bgcolor']=PAPER; p['locked_bgcolor']=PAPER; p['presentation_bgcolor']=PAPER
p['default_fontname']=FONT; p['default_fontsize']=12.0; p['bglocked']=1
def rule(r):
    i=nid(); back.insert(0,{'box':{'id':i,'maxclass':'panel','numinlets':1,'numoutlets':0,'patching_rect':[2000+r[0],2000+r[1],r[2],r[3]],'presentation':1,'presentation_rect':r,'bgcolor':INK,'border':0,'rounded':0,'background':1}})
rule([8,66,W-16,2])
for k in range(1,8): rule([8+k*CW,top+4,1,446+SH])
rule([8,MXT-6,W-16,2]); rule([8,SPY-6,W-16,2]); rule([8,FXY-6,W-16,2]); rule([8,gy-6,W-16,2]); rule([8,LY-6,W-16,2]); rule([8,SY-6,W-16,2])

if os.environ.get('MOIRE_DEBUG'):
    dbr=obj('delay 1500',ni=2,ot=['bang']); dbm=obj('recall 1',ni=2,ot=[''],cls='message'); line(lb,0,dbr,0); line(dbr,0,dbm,0); line(dbm,0,brain['id'],0)
    for v_,src in (('E',gain['live.gain~[5]']),('B',gain['live.gain~[2]'])):
        pa=obj('peakamp~ 2000',ni=2,ot=['float']); ad=obj('atodb',ot=['']); pr=obj(f'print DBG_{v_}_postfader_dB',no=0); line(src,0,pa,0); line(pa,0,ad,0); line(ad,0,pr,0)
    for v_,pid in (('E','obj-366'),('B','obj-239')):
        pa=obj('peakamp~ 2000',ni=2,ot=['float']); ad=obj('atodb',ot=['']); pr=obj(f'print DBG_{v_}_player_dB',no=0); line(pid,0,pa,0); line(pa,0,ad,0); line(ad,0,pr,0)
    for v_ in 'EB':
        lvp=obj(f'print DBG_{v_}_level',no=0); line(LV[v_],0,lvp,0)
# Max can discard this startup clock while the full patch is still loading.
# Queue its scheduling at low priority, after initialization. Create the helper
# last so every established object ID, scripting name and layout stays stable.
startup_defer=obj('deferlow',ni=1,ot=['']); line(lb,0,startup_defer,0); line(startup_defer,0,dl,0)
# Explicit pattern editing is independent of automatic chain playback.
lab([16,PBODY+45,28,16],'Slot',LAB,0,True)
pat_slot=obj(None,None,1,2,['','bang'],cls='number',pres=[48,PBODY+42,44,22],varname='pattern_slot',minimum=0,maximum=99,
             annotation='Pattern edit target: 1–99; 0 means none. Selecting a Slot does not recall it or change the sound.')
pat_sel=obj('prepend select',ot=['']);line(pat_slot,0,pat_sel,0);line(pat_sel,0,pjs,0)
pat_status=lab([104,PBODY+45,532,18],'Select a pattern square or Slot 1–99',LAB,0,True)
[x_['box'].update(varname='pattern_status') for x_ in front if x_['box']['id']==pat_status]
PAT_ACTIONS=[]
for _name,_label,_message,_x,_width in [('pattern_clear','Clear Pattern','erase',652,196),('pattern_undo','Undo Clear','undoclear',856,184)]:
    _button=obj(_label,None,1,3,['','','int'],cls='textbutton',pres=[_x,PBODY+42,_width,22],varname=_name,mode=0,ignoreclick=1,
                annotation='Clear/Undo affects the saved pattern only. The current live rhythm, samples, chain and transport continue unchanged.',fontsize=LAB,**TB)
    _command=obj(_message,ni=2,ot=[''],cls='message');line(_button,0,_command,0);line(_command,0,pjs,0)
    line(find('autopattr')[0],1,_button,0);PAT_ACTIONS.append(_button)
line(find('autopattr')[0],1,pat_slot,0)
# Existing monochrome textbutton outlines were generated earlier; match them
# explicitly for these appended actions without renumbering established boxes.
for _id in PAT_ACTIONS:
    _r=next(x['box']['presentation_rect'] for x in front if x['box']['id']==_id)
    _outline={'id':nid(),'maxclass':'panel','numinlets':1,'numoutlets':0,'patching_rect':[2000+_r[0],2000+_r[1],_r[2],_r[3]],'presentation':1,
              'presentation_rect':list(_r),'bgcolor':[1,1,1,0],'border':1,'bordercolor':[0,0,0,1],'rounded':0,'ignoreclick':1}
    front.insert(0,{'box':_outline})

for w_ in front:
    if w_['box'].get('text')=='js moire.layout.js LAYOUT_ARGS':
        w_['box']['text']='js moire.layout.js '+' '.join(f'{n} {round(t*1.25)} {round(h*1.25)}' for n,t,h in LAYARGS)
# z-order: in Max the first box in the file is drawn on top
p['boxes']=front+[b for b in p['boxes']]+back
_dl=[b for b in p['boxes'] if str(b['box'].get('varname','')).startswith('recdlg')]   # the Rec choice box sits on top of everything
p['boxes']=sorted(_dl,key=lambda b:0 if b['box']['maxclass']!='panel' else 1)+[b for b in p['boxes'] if b not in _dl]

K=1.25
def S(r): return [round(v*K) for v in r]
for coll in (p['boxes'],):   # front and back are already merged into p['boxes'] here: scale each box once
    for w in coll:
        b=w['box']
        if b.get('presentation') and b.get('presentation_rect'): b['presentation_rect']=S(b['presentation_rect'])
        if b.get('presentation') and b.get('fontsize'): b['fontsize']=round(b['fontsize']*K)
        elif b.get('presentation') and b.get('maxclass') in('comment','number','flonum','message','textbutton','live.gain~','preset') and not str(b.get('varname','')).startswith(('dice','vdice')): b['fontsize']=round(12*K)
p['openinpresentation']=1; p['rect']=[0,0,round((W+16)*K),round((SBODY+SETTINGS_H+40)*K)]
# voice players: the 2020 patch sent a bare "1" to poly~, which goes to ALL 32 voices at once, so every hit played 32 copies (+30 dB).
# Now each hit is "note 1" (one free voice), and each voice marks itself busy while playing and free when done.
for mid in ('obj-15','obj-237','obj-254','obj-342','obj-364','obj-554','obj-33','obj-70'):
    for b in p['boxes']:
        if b['box']['id']==mid: b['box']['text']='note 1'
for v_ in 'ABCDEFGH':
    # Each hit latches position, rate and duration. Fade completes at the selected end.
    vq=json.load(open(os.path.join(L,f'sample_vce{v_}.maxpat'))); vp=vq['patcher']; vp['boxes']=[]; vp['lines']=[]
    def vb(i,text,ni,no,ot,cls='newobj',r=(400,300)):
        vp['boxes'].append({'box':{'id':i,'maxclass':cls,'text':text,'numinlets':ni,'numoutlets':no,'outlettype':ot,'patching_rect':[r[0],r[1],170,22]}})
    def vl(a,ao,b,bi): vp['lines'].append({'patchline':{'source':[a,ao],'destination':[b,bi]}})
    vb('in','in 1',0,1,['']); vb('hit','t b b b b',1,4,['bang']*4); vl('in',0,'hit',0)
    vb('poly','thispoly~',1,2,['int','int']); vb('busy','1',2,1,[''],'message'); vb('wake','mute 0',2,1,[''],'message')
    vl('hit',3,'busy',0); vl('busy',0,'poly',0); vl('hit',3,'wake',0); vl('wake',0,'poly',0)
    for nm,init,out_ in (('pos','0.',1),('rate','1.',2),('time','1000.',0)):
        vb('r-'+nm,f'receive v{nm}_{v_}',0,1,['']); vb(nm,'f '+init,2,1,['float']); vl('r-'+nm,0,nm,1); vl('hit',out_,nm,0)
    vb('rate-sig','sig~ 0.',1,1,['signal']); vl('rate',0,'rate-sig',0)
    vb('player',f'groove~ sample{v_} 2 @loop 0',3,3,['signal']*3); vl('pos',0,'player',0); vl('rate-sig',0,'player',0)
    vb('timing','t f f',1,2,['float','float']); vl('time',0,'timing',0)
    vb('fade','expr min(5.\\,$f1/4.)',1,1,['float']); vb('fadeat','expr max(0.\\,$f1-2.*min(5.\\,$f1/4.))',1,1,['float'])
    vb('envpack','pack f f',2,1,['']); vl('timing',1,'fadeat',0); vl('fadeat',0,'envpack',1); vl('timing',0,'fade',0); vl('fade',0,'envpack',0)
    vb('envmsg','0, 1 $1 1 $2 0 $1',2,1,[''],'message'); vb('env','line~',2,2,['signal','bang']); vl('envpack',0,'envmsg',0); vl('envmsg',0,'env',0)
    vb('clear-receive',f'receive vclear_{v_}',0,1,['']); vb('clear-release','0 5',2,1,[''],'message'); vl('clear-receive',0,'clear-release',0); vl('clear-release',0,'env',0)
    vb('free','0',2,1,[''],'message'); vb('sleep','mute 1',2,1,[''],'message'); vl('env',1,'free',0); vl('env',1,'sleep',0); vl('free',0,'poly',0); vl('sleep',0,'poly',0)
    for ch in (0,1):
        vb(f'amp{ch}','*~',2,1,['signal']); vb(f'out{ch}',f'out~ {ch+1}',1,0,[])
        vl('player',ch,f'amp{ch}',0); vl('env',0,f'amp{ch}',1); vl(f'amp{ch}',0,f'out{ch}',0)
    vb('lb','loadbang',1,1,['bang']); vl('lb',0,'sleep',0)
    json.dump(vq,open(os.path.join(HERE,'..',f'moire.voice{v_}.maxpat'),'w'),indent=1)
# LFO target ranges live in a file the LFO script includes, so they survive the script reloading
for w_ in front:
    if w_['box'].get('text','').startswith('ctlin'):
        w_['box']['numinlets']=1; line(MAPJS,1,w_['box']['id'],0)
with open(os.path.join(HERE,'..','moire.map.labels.js'),'w') as tf:
    tf.write('// generated by tools/build_moire.py: readable names for map mode\n')
    for vn,lbl,lo,hi,isint in LFOT: tf.write(f'label("{vn}", "{lbl}");\n')
_mutes=[]
for v_ in 'ABCDEFGH':
    for tg,num,t in R[v_]:
        if tg:
            fb=[x['box'] for x in front if x['box']['id']==tg]; bx=fb[0] if fb else B[tg]; _mutes.append(bx['varname'])
with open(os.path.join(HERE,'..','moire.dice.mutes.js'),'w') as tf:
    tf.write('// generated by tools/build_moire.py: the mute buttons the dice may flip (1 = playing)\nvar MUTES = '+json.dumps(_mutes)+';\n')
with open(os.path.join(HERE,'..','moire.lfo.targets.js'),'w') as tf:
    tf.write('// generated by tools/build_moire.py: every control an LFO can move (scripting name, low, high, whole numbers)\n')
    for vn,lbl,lo,hi,isint in LFOT: tf.write(f'range("{vn}", {lo}, {hi}, {isint});\n')
# the patch sits at the top of the Moire folder with its parts beside it (Max looks for parts next to the patch)
for b in p['boxes']:
    bb=b['box']
    if bb.get('text','').startswith('poly~ sample_vce'): bb['text']=bb['text'].replace('poly~ sample_vce','poly~ moire.voice')
    if bb.get('text','').startswith('pattrstorage brain'): bb['text']='pattrstorage brain @autorestore 0'
json.dump(P,open(os.path.join(HERE,'..','Moire.maxpat'),'w'),indent=1)
print('built Moire.maxpat')
