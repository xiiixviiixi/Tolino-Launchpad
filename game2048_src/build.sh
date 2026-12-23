#!/bin/bash
# Compile game2048_src Java to Smali and copy it into tolino_src/smali_classes2.
# Tool jars are local (tools/ is gitignored): tools/reader-java/android-19.jar, libs/*
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
JAVAC="tools/jdk17/jdk-17.0.21.1+2/bin/javac.exe"
JAVA="tools/jdk17/jdk-17.0.21.1+2/bin/java.exe"
ANDROID="$(cygpath -m "$ROOT/tools/reader-java/android-19.jar")"
OUT="$ROOT/game2048_src/build"
rm -rf "$OUT"
mkdir -p "$OUT/classes" "$OUT/dex" "$OUT/smali"

SRCS=()
while IFS= read -r -d '' f; do SRCS+=("$f"); done < <(find "$ROOT/game2048_src/src" -name '*.java' -print0)
"$JAVAC" -encoding UTF-8 -source 8 -target 8 -bootclasspath "$ANDROID" -d "$OUT/classes" "${SRCS[@]}"

CLASSES=()
while IFS= read -r -d '' f; do CLASSES+=("$(cygpath -m "$f")"); done < <(find "$OUT/classes" -name '*.class' -print0)
"$JAVA" -cp "$ROOT/tools/build-tools/android-14/lib/d8.jar" com.android.tools.r8.D8 \
  --min-api 19 --lib "$ANDROID" --output "$OUT/dex" "${CLASSES[@]}"
LIBS="$(cygpath -m "$ROOT/tools/reader-java/libs")/*"
"$JAVA" -cp "$LIBS" org.jf.baksmali.Main d -o "$OUT/smali" "$OUT/dex/classes.dex"
rm -rf "$ROOT/tolino_src/smali_classes2/de/telekom/epub/ui/game2048"
cp -r "$OUT/smali/"* "$ROOT/tolino_src/smali_classes2/"
echo GAME2048_JAVA_OK
