#!/bin/sh
set -eu
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
export LD_LIBRARY_PATH=/usr/lib/jvm/java-17-openjdk/lib:/usr/lib/jvm/java-17-openjdk/lib/server
J=/usr/lib/jvm/java-17-openjdk/bin
R=/tmp/swipe174
"$J/javac" -cp /opt/android-sdk/platforms/android-35/android.jar:$R/testclasses -d $R/compatclasses $R/ColorOS17Compat.java
"$J/jar" cf $R/compat.jar -C $R/compatclasses .
mkdir -p $R/compatdex
"$J/java" -cp /opt/android-sdk/build-tools/35.0.1/lib/d8.jar com.android.tools.r8.D8 --min-api 26 --lib /opt/android-sdk/platforms/android-35/android.jar --classpath $R/testclasses --output $R/compatdex $R/compat.jar
"$J/javac" -cp /opt/apktools/apktool.jar -d $R $R/Disassemble.java
"$J/java" -cp /opt/apktools/apktool.jar:$R Disassemble $R/compatdex/classes.dex $R/compatsmali
