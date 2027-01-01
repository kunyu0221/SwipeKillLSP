#!/bin/sh
set -eu
export PATH=/usr/bin:/bin
export LD_LIBRARY_PATH=/usr/lib/jvm/java-17-openjdk/lib:/usr/lib/jvm/java-17-openjdk/lib/server
J=/usr/lib/jvm/java-17-openjdk/bin
R=/tmp/swipe174
find $R/testsrc -name '*.java' > $R/test-sources.txt
"$J/javac" -cp /opt/android-sdk/platforms/android-35/android.jar -d $R/testclasses @$R/test-sources.txt
"$J/jar" cf $R/tests.jar -C $R/testclasses .
mkdir -p $R/testdex
"$J/java" -cp /opt/android-sdk/build-tools/35.0.1/lib/d8.jar com.android.tools.r8.D8 --min-api 26 --lib /opt/android-sdk/platforms/android-35/android.jar --output $R/testdex $R/tests.jar
