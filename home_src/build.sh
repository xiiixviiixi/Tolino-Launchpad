#!/bin/bash
# Compile home_src Java helpers to Smali and copy them into tolino_src/smali_classes2.
# Compile-time stubs in home_src/stubs are not packaged.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
JAVAC="tools/jdk17/jdk-17.0.21.1+2/bin/javac.exe"
JAVA="tools/jdk17/jdk-17.0.21.1+2/bin/java.exe"
ANDROID="$(cygpath -m "$ROOT/tools/reader-java/android-19.jar")"
OUT="$ROOT/home_src/build"
rm -rf "$OUT"
mkdir -p "$OUT/stubclasses" "$OUT/classes" "$OUT/dex" "$OUT/smali"

STUB_OUT="$(cygpath -m "$OUT/stubclasses")"
CLASS_OUT="$(cygpath -m "$OUT/classes")"

STUBS=()
while IFS= read -r -d '' f; do STUBS+=("$f"); done < <(find "$ROOT/home_src/stubs" -name '*.java' -print0)
"$JAVAC" -source 8 -target 8 -bootclasspath "$ANDROID" -d "$OUT/stubclasses" "${STUBS[@]}"

SRCS=()
while IFS= read -r -d '' f; do SRCS+=("$f"); done < <(find "$ROOT/home_src/src" -name '*.java' -print0)
"$JAVAC" -source 8 -target 8 -bootclasspath "$ANDROID" -classpath "$STUB_OUT" -d "$OUT/classes" "${SRCS[@]}"

CLASSES=()
while IFS= read -r -d '' f; do CLASSES+=("$(cygpath -m "$f")"); done < <(find "$OUT/classes" -name '*.class' -print0)
"$JAVA" -cp "$ROOT/tools/build-tools/android-14/lib/d8.jar" com.android.tools.r8.D8 \
  --min-api 19 --lib "$ANDROID" --output "$OUT/dex" "${CLASSES[@]}"
LIBS="$(cygpath -m "$ROOT/tools/reader-java/libs")/*"
"$JAVA" -cp "$LIBS" org.jf.baksmali.Main d -o "$OUT/smali" "$OUT/dex/classes.dex"
cp -r "$OUT/smali/"* "$ROOT/tolino_src/smali_classes2/"
echo "HOME_JAVA_OK"
