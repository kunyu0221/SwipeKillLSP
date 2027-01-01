import zipfile,hashlib
from pathlib import Path
from loguru import logger
logger.remove()
from androguard.core.apk import APK
from androguard.core.dex import DEX
p=Path('/tmp/swipe174/SwipeKillLSP-v1.5.4-ColorOS17.apk');a=APK(str(p));z=zipfile.ZipFile(p)
assert a.get_package()=='dev.whalekit.swipekill'
assert a.get_androidversion_name()=='1.5.4' and a.get_androidversion_code()=='8'
ns='{http://schemas.android.com/apk/res/android}'
meta={e.get(ns+'name'):e.get(ns+'value') for e in a.get_android_manifest_xml().iter('meta-data')}
assert meta['xposedminversion']=='93' and meta['xposedsharedprefs']=='true' and meta['xposedscope']=='android'
assert z.read('assets/xposed_init').strip()==b'dev.whalekit.swipekill.HookEntry'
classes={c.get_name():c for n in z.namelist() if n.endswith('.dex') for c in DEX(z.read(n)).get_classes()}
assert all(n.startswith('Ldev/whalekit/swipekill/') for n in classes),'Test stubs leaked into release'
h=classes['Ldev/whalekit/swipekill/HookEntry;']
for m in h.get_methods():
 if m.get_name()=='killProcesses':
  text='\n'.join(i.get_output() for i in m.get_instructions())
  assert 'ColorOS17Compat;->readConfig' in text
  assert 'Ljava/io/File;->' not in text
 if m.get_name()=='handleLoadPackage':assert any('ColorOS17Compat;->install' in i.get_output() for i in m.get_instructions())
assert any('config_ready' in i.get_output() for m in classes['Ldev/whalekit/swipekill/MainActivity;'].get_methods() if m.get_name()=='onCreate' for i in m.get_instructions())
for info in z.infolist():
 if info.filename=='resources.arsc':
  b=p.read_bytes();offset=info.header_offset;nl=int.from_bytes(b[offset+26:offset+28],'little');el=int.from_bytes(b[offset+28:offset+30],'little');assert (offset+30+nl+el)%4==0 and info.compress_type==0
print('PASS package/version, LSPosed metadata, entrypoint, config readiness, fail-closed loader, no test classes, resources alignment')
print('SHA256',hashlib.sha256(p.read_bytes()).hexdigest())
