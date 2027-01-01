from pathlib import Path
r=Path('/tmp/swipe174')
for name in ['build.sh','prepare_verify.py','verify_build.sh','audit.py']:
 s=(Path('/tmp/swipe17')/name).read_text().replace('/tmp/swipe17','/tmp/swipe174').replace('1.5.3','1.5.4')
 if name=='audit.py':s=s.replace("get_androidversion_code()=='7'","get_androidversion_code()=='8'")
 if name=='verify_build.sh':s=s.replace('chmod -R a+rX $R','chmod 600 $R/release.p12 $R/keypass')
 (r/name).write_text(s)
p=r/'patched/apktool.yml';s=p.read_text().replace('versionCode: 7','versionCode: 8').replace('versionName: 1.5.3','versionName: 1.5.4');p.write_text(s)
