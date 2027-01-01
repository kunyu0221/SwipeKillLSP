#!/bin/sh
set -eu
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
export LD_LIBRARY_PATH=/usr/lib/jvm/java-17-openjdk/lib:/usr/lib/jvm/java-17-openjdk/lib/server
J=/usr/lib/jvm/java-17-openjdk/bin
R=/tmp/swipe174
"$J/javac" -cp /opt/android-sdk/platforms/android-35/android.jar -d $R/testclasses @$R/test-sources.txt
"$J/jar" cf $R/tests.jar -C $R/testclasses .
mkdir -p $R/testdex
"$J/java" -cp /opt/android-sdk/build-tools/35.0.1/lib/d8.jar com.android.tools.r8.D8 --min-api 26 --lib /opt/android-sdk/platforms/android-35/android.jar --output $R/testdex $R/tests.jar
test -f $R/release.p12 || "$J/keytool" -genkeypair -keystore $R/release.p12 -storetype PKCS12 -storepass:file $R/keypass -alias swipekill -keyalg RSA -keysize 2048 -validity 10000 -dname 'CN=SwipeKill ColorOS17 Compatibility'
"$J/java" -jar /opt/android-sdk/build-tools/35.0.1/lib/apksigner.jar sign --ks $R/release.p12 --ks-pass file:$R/keypass --out $R/SwipeKillLSP-v1.5.4-ColorOS17.apk $R/aligned.apk
"$J/java" -jar /opt/android-sdk/build-tools/35.0.1/lib/apksigner.jar verify --verbose --print-certs $R/SwipeKillLSP-v1.5.4-ColorOS17.apk
chmod 600 $R/release.p12 $R/keypass
