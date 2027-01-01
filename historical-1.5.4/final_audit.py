from pathlib import Path
import zipfile,hashlib
from loguru import logger
logger.remove()
from androguard.core.dex import DEX
from androguard.core.apk import APK
r=Path('/tmp/swipe174'); p=r/'SwipeKillLSP-v1.5.4-ColorOS17.apk'; old=Path('/tmp/swipe17/SwipeKillLSP-v1.5.3-ColorOS17.apk')
a,b=APK(str(p)),APK(str(old))
assert a.get_certificates_der_v2()==b.get_certificates_der_v2(),'Upgrade signer mismatch'
z=zipfile.ZipFile(p);d=DEX(z.read('classes2.dex'))
c=next(c for c in d.get_classes() if c.get_name()=='Ldev/whalekit/swipekill/HookEntry$1;')
for m in c.get_methods():
 if m.get_name()=='afterHookedMethod':
  ins=list(m.get_instructions());assert any('hasThrowable' in i.get_output() for i in ins[:4])
 if m.get_name()=='beforeHookedMethod':
  ins=list(m.get_instructions());q=next(j for j,i in enumerate(ins) if i.get_name()=='const-string' and 'anyTaskForId' in i.get_output());assert any(i.get_name()=='const/4' and i.get_output()=='v4, 1' for i in ins[q:q+5])
assert z.read('classes.dex')==zipfile.ZipFile(old).read('classes.dex')
assert z.read('resources.arsc')==zipfile.ZipFile(old).read('resources.arsc')
print('PASS same update signing certificate; exception guard; lookup-only task query; unchanged UI resources')
print('SHA256',hashlib.sha256(p.read_bytes()).hexdigest())
