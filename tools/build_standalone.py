#!/usr/bin/env python3
"""Stage a native Max collective and package a separate Moiré macOS app.

No installed app or user data is changed. Run stage after build_moire.py;
open build/standalone/Compile Moire.maxpat in Max, then package the collective.
"""
from pathlib import Path
import argparse, hashlib, json, os, plistlib, re, shutil, struct, subprocess, tempfile

ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / 'build' / 'standalone'
VERSION = '1.6.1'
TEMPLATE = Path('/Applications/FX Patcher.app')

LAUNCHER = r'''#import <Foundation/Foundation.h>
#import <mach-o/dyld.h>
#include <unistd.h>
#include <stdio.h>
static BOOL mergeMissing(NSFileManager *fm, NSString *src, NSString *dst, NSError **error) {
    BOOL directory=NO;
    if (![fm fileExistsAtPath:src isDirectory:&directory]) return YES;
    if (!directory) {
        if ([fm fileExistsAtPath:dst]) return YES;
        return [fm copyItemAtPath:src toPath:dst error:error];
    }
    if (![fm createDirectoryAtPath:dst withIntermediateDirectories:YES attributes:nil error:error]) return NO;
    NSArray *items=[fm contentsOfDirectoryAtPath:src error:error];
    if (!items) return NO;
    for (NSString *item in items) if (!mergeMissing(fm,[src stringByAppendingPathComponent:item],[dst stringByAppendingPathComponent:item],error)) return NO;
    return YES;
}
int main(int argc, char **argv) { @autoreleasepool {
    uint32_t n=0;_NSGetExecutablePath(NULL,&n);char *path=malloc(n);_NSGetExecutablePath(path,&n);
    NSString *folder=[[NSString stringWithUTF8String:path] stringByDeletingLastPathComponent];free(path);
    NSString *resources=[[folder stringByDeletingLastPathComponent] stringByAppendingPathComponent:@"Resources"];
    NSString *target=[NSHomeDirectory() stringByAppendingPathComponent:@"Documents/Moire Data"];
    NSFileManager *fm=[NSFileManager defaultManager];NSError *error=nil;
    if (!mergeMissing(fm,[resources stringByAppendingPathComponent:@"Moire Data"],target,&error)) {
        fprintf(stderr,"Moiré could not prepare its data folder: %s\n",[[error localizedDescription] UTF8String]);return 1;
    }
    NSString *runtime=[folder stringByAppendingPathComponent:@"Moire Runtime"];
    execv([runtime fileSystemRepresentation],argv);perror("Moiré runtime");return 1;
}}
'''


def portable(value):
    if isinstance(value, str):
        match = re.search(r'(?:^|/)media/samples/', value)
        if match: return value[match.start():].lstrip('/')
        return value
    if isinstance(value, list): return [portable(x) for x in value]
    if isinstance(value, dict): return {k: portable(v) for k, v in value.items()}
    return value


def required_scripts(patch):
    names=set()
    def scan(value):
        if isinstance(value, dict):
            if value.get('filename','').endswith('.js'): names.add(value['filename'])
            text=value.get('text','')
            if text.startswith(('js ','jsui ')): names.add(text.split()[1])
            for v in value.values(): scan(v)
        elif isinstance(value, list):
            for v in value: scan(v)
    scan(patch)
    queue=list(names)
    while queue:
        source=ROOT/queue.pop()
        if not source.is_file(): continue
        for name in re.findall(r'include\([\"\']([^\"\']+)[\"\']\)',source.read_text()):
            if name not in names: names.add(name);queue.append(name)
    return names


def stage():
    source = BUILD / 'source'
    source.mkdir(parents=True, exist_ok=True)
    for asset in list(ROOT.glob('moire.*.js')) + list(ROOT.glob('moire.voice*.maxpat')):
        shutil.copy2(asset, source / asset.name)
    # The compiler opens this folder as an ordinary source instrument before
    # taking its snapshot. Give that instance valid source-mode data too.
    for name in ['moire.kits.json', 'moire.patterns.json', 'moire.map.json']:
        shutil.copy2(ROOT / name, source / name)
    patch = json.loads((ROOT / 'Moire.maxpat').read_text())
    p = patch['patcher'];p.update(title='Moiré',toolbarvisible=0)
    p['boxes'].append({'box':{'id':'moire-standalone-settings','maxclass':'newobj',
        'text':'standalone @bundleidentifier audio.poeticstate.moire @preffilename Moire @usesearchpath 0 @searchformissingfiles 0 @statusvisible 0 @copysupport 0 @cefsupport 0 @gensupport 0',
        'patching_rect':[20,7000,900,22],'numinlets':1,'numoutlets':0}})
    # Include helpers used by js.include and every explicit voice abstraction.
    p['dependency_cache'] = [entry for entry in p.get('dependency_cache',[]) if not entry.get('name','').startswith('moire.')]
    dependencies=[source/name for name in required_scripts(patch)]+list(source.glob('moire.voice*.maxpat'))
    for asset in sorted(dependencies):
        p['dependency_cache'].append({'name':asset.name,'bootpath':str(source),'patcherrelativepath':'.',
                                     'type':'JSON' if asset.suffix=='.maxpat' else 'TEXT','implicit':1})
    entry = source / 'Moire.maxpat';entry.write_text(json.dumps(patch,indent=1)+'\n')
    # The compiler opens only this staged patch and closes both it and itself.
    report=BUILD/'compile-results.json';output=BUILD/'Moire.mxf'
    layouts=[b['box']['text'].split()[2:] for b in p['boxes'] if b['box'].get('text','').startswith('js moire.layout.js ')]
    if len(layouts)!=1 or not layouts[0] or len(layouts[0])%3:
        raise ValueError('Expected one folding layout with name/top/height triples')
    sections=layouts[0][::3]
    if len(set(sections))!=len(sections):raise ValueError('Duplicate folding section names')
    js='''autowatch=1;inlets=1;outlets=0;var task;var host=this.patcher;
function save(r){var f=new File(__REPORT__,"write","TEXT");if(f.isopen){f.eof=0;f.writestring(JSON.stringify(r,null,2));f.close();}}
function loadbang(){messnamed("max","openfile","moire_standalone_compile",__SOURCE__);task=new Task(build,this);task.schedule(1500);}
function build(){var names=__SECTIONS__;for(var i=0;i<names.length;i++)messnamed("moire_layout","show",names[i]);task=new Task(compileExpanded,this);task.schedule(150);}
function compileExpanded(){try{messnamed("max","buildcollective","moire_standalone_compile",__OUTPUT__);messnamed("max","closefile","moire_standalone_compile");var f=new File(__OUTPUT__,"read");var size=f.isopen?f.eof:0;if(f.isopen)f.close();save({complete:true,bytes:size,ok:size>100});}catch(e){save({complete:true,ok:false,error:String(e)});}task=new Task(function(){host.message("dispose");},this);task.schedule(500);}
function notifydeleted(){if(task)task.cancel();}
'''.replace('__REPORT__',json.dumps(str(report))).replace('__SOURCE__',json.dumps(str(entry))).replace('__OUTPUT__',json.dumps(str(output))).replace('__SECTIONS__',json.dumps(sections))
    (BUILD/'compile.js').write_text(js)
    compiler={'patcher':{'fileversion':1,'rect':[90,90,450,130],'boxes':[{'box':{'id':'compiler','maxclass':'newobj','text':'js compile.js','patching_rect':[25,50,200,22],'numinlets':1,'numoutlets':0}}],'lines':[]}}
    target=BUILD/'Compile Moire.maxpat';target.write_text(json.dumps(compiler,indent=2)+'\n')
    return {'compiler':str(target),'collective':str(output),'report':str(report)}


def collective_resources(data):
    if data[:4]!=b'mx@c':raise ValueError('Not a native Max collective')
    u32=lambda start:struct.unpack('>I',data[start:start+4])[0]
    directory=u32(12)
    if data[directory:directory+4]!=b'dlst':raise ValueError('Missing collective directory')
    end=directory+u32(directory+4);position=directory+8;resources={}
    while position<end:
        if data[position:position+4]!=b'dire':raise ValueError('Malformed collective entry')
        finish=position+u32(position+4);field=position+8;values={}
        while field<finish:
            length=u32(field+4)
            if length<8:raise ValueError('Malformed collective field')
            values[data[field:field+4]]=data[field+8:field+length];field+=length
        name=values[b'fnam'].rstrip(b'\0').decode('utf8');offset=struct.unpack('>I',values[b'of32'])[0];size=struct.unpack('>I',values[b'sz32'])[0]
        resources[name]=data[offset:offset+size];position=finish
    return resources


def verify_presentation(source,compiled):
    boxes={entry['box']['id']:entry['box'] for entry in compiled['patcher']['boxes']};checked=0;errors=[];normalizations=0
    autosize={'number','flonum','umenu','comment'}
    outgoing={entry['patchline']['source'][0] for entry in source['patcher']['lines']}
    extent=max((b['box'].get('presentation_rect',[0,0,0,0])[0]+b['box'].get('presentation_rect',[0,0,0,0])[2]
                for b in source['patcher']['boxes'] if b['box'].get('presentation')),default=0)
    for entry in source['patcher']['boxes']:
        box=entry['box']
        if not box.get('presentation'):continue
        checked+=1;other=boxes.get(box['id'],{});expected=box.get('presentation_rect');actual=other.get('presentation_rect')
        if not other.get('presentation') or not actual or len(actual)!=4:
            errors.append(box.get('varname',box['id'])+': presentation membership lost');continue
        axes=[0,1];kind=box.get('maxclass');progress=str(box.get('varname','')).startswith('bar_')
        if any(abs(expected[i]-actual[i])>.01 for i in axes):errors.append(box.get('varname',box['id'])+': presentation position changed')
        # Max expands a read-only message box to fit its live status text.
        # Keep its position/height exact and require its width to stay onscreen.
        compiled_outgoing=any(e['patchline']['source'][0]==box['id'] for e in compiled['patcher']['lines'])
        status=(kind=='message' and other.get('maxclass')=='message' and box.get('ignoreclick')==1
                and other.get('ignoreclick')==1 and box['id'] not in outgoing and not compiled_outgoing and box.get('text')=='set')
        if status and not (0<actual[2] and actual[0]+actual[2]<=extent+.01):
            errors.append(box.get('varname',box['id'])+': live status exceeds the presentation width')
        sizes=[3] if progress or status else [2,3]
        if any(abs(expected[i]-actual[i])>.01 for i in [2,3]):normalizations+=1
        if kind not in autosize:
            for i in sizes:
                target=expected[i]
                if kind=='panel':target=max(4,target)
                if kind=='meter~':target=max(12,target)
                if abs(target-actual[i])>.01:errors.append(box.get('varname',box['id'])+': explicit presentation size changed');break
    if errors:raise ValueError('Collective captured folded or altered layout: '+', '.join(errors[:12]))
    return {'objects':checked,'nativeSizeNormalizations':normalizations}


def copy(source,destination):
    destination.parent.mkdir(parents=True,exist_ok=True)
    subprocess.run(['/usr/bin/ditto','--norsrc','--noextattr','--noqtn',str(source),str(destination)],check=True)


def preferences(resource):
    source=subprocess.check_output(['/usr/bin/DeRez','-useDF',str(resource)]).decode('mac_roman')
    name=b'Moire';payload=(b'\x00\x01'+bytes([len(name)])+name).hex().upper()
    replacement="data 'STR#' (4013) {\n    $\""+payload+"\"\n};"
    source,count=re.subn(r"data 'STR#' \(4013\) \{.*?\n\};",lambda _:replacement,source,flags=re.S)
    if count!=1: raise ValueError('Expected Max preference STR# 4013')
    with tempfile.TemporaryDirectory(prefix='moire-pref-',dir='/private/tmp') as d:
        d=Path(d);(d/'p.r').write_bytes(source.encode('mac_roman'))
        subprocess.run(['/usr/bin/Rez','-useDF',str(d/'p.r'),'-o',str(d/'p.rsrc')],check=True)
        resource.write_bytes((d/'p.rsrc').read_bytes())


def package(destination,template=TEMPLATE,collective=None,archive=False):
    destination=destination.resolve();collective=(collective or BUILD/'Moire.mxf').resolve()
    if destination.exists() or destination.suffix!='.app': raise ValueError('Choose a new .app destination')
    data=collective.read_bytes()
    if not data.startswith(b'mx@c'): raise ValueError('A native Max collective is required')
    native=collective_resources(data)
    main=native.get('Moire.maxpat') or native.get('Moire QA.maxpat')
    if not main:raise ValueError('Missing Moiré main patch in collective')
    geometry_count=verify_presentation(json.loads((BUILD/'source/Moire.maxpat').read_text()),json.loads(main.rstrip(b'\0')))
    required = required_scripts(json.loads((BUILD/'source/Moire.maxpat').read_text()))
    for name in required:
        asset = BUILD/'source'/name
        if asset.name.encode() not in data or asset.read_bytes() not in data: raise ValueError('Recompile current script: '+asset.name)
    with tempfile.TemporaryDirectory(prefix='moire-package-',dir='/private/tmp') as temp:
        app=Path(temp)/'Moire.app';contents=app/'Contents';resources=contents/'Resources';macos=contents/'MacOS'
        macos.mkdir(parents=True);resources.mkdir()
        info=plistlib.loads((template/'Contents/Info.plist').read_bytes());old=info['CFBundleExecutable']
        copy(template/'Contents/MacOS'/old,macos/'Moire Runtime')
        copy(template/'Contents/Frameworks',contents/'Frameworks')
        for name in ['Max.icns','Collective.icns','Patcher.icns','AIFF.icns','Text.icns','Extern.icns']:
            if (template/'Contents/Resources'/name).exists():copy(template/'Contents/Resources'/name,resources/name)
        copy(template/'Contents/Resources'/(old+'.rsrc'),resources/'Moire.rsrc');preferences(resources/'Moire.rsrc')
        # Runtime UI/JavaScript and audio/MIDI support; no Node, RNBO, CEF or sample media from the template.
        base=template/'Contents/Resources/C74'
        for directory in ['init','interfaces','fonts','jsextensions','jsui','styles','externals/ad','externals/mididrivers','externals/max','externals/msp','externals/m4l']:
            copy(base/directory,resources/'C74'/directory)
        for kind in ['max','msp','m4l']:
            for ext in (base/'extensions'/kind).iterdir():
                if ext.name not in ['maxclang.mxo','maxxslt.mxo','v8.mxo','cefaudio.mxo']:
                    copy(ext,resources/'C74/extensions'/kind/ext.name)
        for name in sorted(required):copy(BUILD/'source'/name,resources/name)
        shutil.copy2(collective,resources/'Moire.mxf')
        seed=resources/'Moire Data';seed.mkdir()
        for name in ['moire.kits.json','moire.patterns.json','moire.map.json']:
            (seed/name).write_text(json.dumps(portable(json.loads((ROOT/name).read_text())),indent=1)+'\n')
        copy(ROOT/'media',seed/'media');(seed/'recordings').mkdir()
        src=Path(temp)/'launcher.m';src.write_text(LAUNCHER)
        subprocess.run(['xcrun','clang','-arch','arm64','-arch','x86_64','-mmacosx-version-min=11.0','-fobjc-arc','-framework','Foundation',str(src),'-o',str(macos/'Moire')],check=True)
        info.update(CFBundleName='Moire',CFBundleDisplayName='Moiré',CFBundleExecutable='Moire',CFBundleIdentifier='audio.poeticstate.moire',CFBundleSignature='Moir',
                    CFBundleVersion=VERSION,CFBundleShortVersionString=VERSION,NSMicrophoneUsageDescription='Moiré plays and records audio.')
        for key in ['CFBundleDocumentTypes','CFBundleURLTypes','NSCameraUsageDescription','SUPublicDSAKeyFile']:
            info.pop(key,None)
        (contents/'Info.plist').write_bytes(plistlib.dumps(info));(contents/'PkgInfo').write_bytes(b'APPLMoir')
        subprocess.run(['/usr/bin/xattr','-cr',str(app)],check=True)
        subprocess.run(['/usr/bin/codesign','--force','--deep','--sign','-','--timestamp=none',str(app)],check=True)
        subprocess.run(['/usr/bin/codesign','--verify','--deep','--strict',str(app)],check=True)
        destination.parent.mkdir(parents=True,exist_ok=True)
        if archive:
            zipfile=Path(temp)/'Moire-macOS.zip'
            subprocess.run(['/usr/bin/ditto','-c','-k','--norsrc','--noextattr','--keepParent',str(app),str(zipfile)],check=True)
            shutil.move(str(zipfile),destination.parent/'Moire-macOS.zip')
        shutil.move(str(app),destination)
        # File Provider may decorate newly moved bundles; clear only this new app.
        subprocess.run(['/usr/bin/xattr','-cr',str(destination)],check=True)
        destination_check=subprocess.run(['/usr/bin/codesign','--verify','--deep','--strict',str(destination)],capture_output=True,text=True)
    report={'version':VERSION,'app':str(destination),'collectiveSha256':hashlib.sha256(data).hexdigest(),
            'dataFolder':'~/Documents/Moire Data','seedsOnlyMissingFiles':True,'adHocSigned':True,'runtimeTemplate':str(template),
            'presentationObjectsVerified':geometry_count['objects'],'nativeSizeNormalizations':geometry_count['nativeSizeNormalizations'],'signedBeforeFileProviderMove':True,'destinationSignatureVerified':destination_check.returncode==0,
            'destinationSignatureNote':destination_check.stderr.strip()}
    destination.with_suffix('.build.json').write_text(json.dumps(report,indent=2)+'\n');return report

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('action',choices=['stage','package']);parser.add_argument('--destination',type=Path);parser.add_argument('--template',type=Path,default=TEMPLATE);parser.add_argument('--collective',type=Path);parser.add_argument('--zip',action='store_true',help='Also write a portable Moire-macOS.zip')
    args=parser.parse_args()
    if args.action=='stage':print(json.dumps(stage(),indent=2))
    else:
        if not args.destination:parser.error('package requires --destination')
        print(json.dumps(package(args.destination,args.template,args.collective,args.zip),indent=2))
