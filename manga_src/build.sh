#!/bin/bash
# Compile manga_src Java to Smali and copy it into tolino_src/smali_classes2.
# Tool jars are local (tools/ is gitignored): tools/reader-java/android-19.jar, libs/*
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
JAVAC="tools/jdk17/jdk-17.0.21.1+2/bin/javac.exe"
JAVA="tools/jdk17/jdk-17.0.21.1+2/bin/java.exe"
JAR="tools/jdk17/jdk-17.0.21.1+2/bin/jar.exe"
ANDROID="$(cygpath -m "$ROOT/tools/reader-java/android-19.jar")"
OUT="$ROOT/manga_src/build"
rm -rf "$OUT"
mkdir -p "$OUT/classes" "$OUT/dex" "$OUT/smali"

SRCS=()
while IFS= read -r -d '' f; do SRCS+=("$f"); done < <(find "$ROOT/manga_src/src" -name '*.java' -print0)
"$JAVAC" -encoding UTF-8 -source 8 -target 8 -bootclasspath "$ANDROID" -d "$OUT/classes" "${SRCS[@]}"

# Pack classes into one jar so Windows does not hit the command-line length limit.
"$JAR" cf "$OUT/classes.jar" -C "$OUT/classes" .
"$JAVA" -cp "$ROOT/tools/build-tools/android-14/lib/d8.jar" com.android.tools.r8.D8 \
  --min-api 19 --lib "$ANDROID" --output "$OUT/dex" "$(cygpath -m "$OUT/classes.jar")"
LIBS="$(cygpath -m "$ROOT/tools/reader-java/libs")/*"
"$JAVA" -cp "$LIBS" org.jf.baksmali.Main d -o "$OUT/smali" "$OUT/dex/classes.dex"
rm -rf "$ROOT/tolino_src/smali_classes2/de/telekom/epub/ui/manga"
cp -r "$OUT/smali/"* "$ROOT/tolino_src/smali_classes2/"
echo MANGA_JAVA_OK
