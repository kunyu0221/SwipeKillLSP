from pathlib import Path
r=Path('/tmp/swipe174/testsrc/de/robv/android/xposed')
(r/'IXposedHookLoadPackage.java').write_text('package de.robv.android.xposed; public interface IXposedHookLoadPackage { void handleLoadPackage(de.robv.android.xposed.callbacks.XC_LoadPackage.LoadPackageParam p)throws Throwable; }')
(r/'callbacks').mkdir(exist_ok=True)
(r/'callbacks/XC_LoadPackage.java').write_text('package de.robv.android.xposed.callbacks; public class XC_LoadPackage { public static class LoadPackageParam { public String packageName; public ClassLoader classLoader; } }')
Path('/tmp/swipe174/test-sources.txt').write_text('\n'.join(str(p) for p in Path('/tmp/swipe174/testsrc').rglob('*.java')))
import zipfile,struct,os
with zipfile.ZipFile('/tmp/swipe174/unsigned.apk') as src,zipfile.ZipFile('/tmp/swipe174/aligned.apk','w') as out:
 for info in src.infolist():
  if info.compress_type==zipfile.ZIP_STORED:
   base=out.fp.tell()+30+len(info.filename.encode())+len(info.extra)
   pad=(-base)%4
   if pad: info.extra+=struct.pack('<HH',0xd935,pad)+b'\0'*pad
  out.writestr(info,src.read(info.filename))
if not Path('/tmp/swipe174/keypass').exists(): Path('/tmp/swipe174/keypass').write_text(__import__('secrets').token_urlsafe(28))
os.chmod('/tmp/swipe174/keypass',0o600)
