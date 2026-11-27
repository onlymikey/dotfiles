#!/usr/bin/env bash
set -e
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DIR"

echo "Compiling WallpaperExtractor.java..."
javac -source 8 -target 8 WallpaperExtractor.java

if command -v d8 &>/dev/null; then
    d8 --output . WallpaperExtractor.class
elif [ -f /tmp/r8.jar ]; then
    java -cp /tmp/r8.jar com.android.tools.r8.D8 --output . WallpaperExtractor.class
else
    echo "Downloading r8.jar for compilation..."
    curl -sL https://dl.google.com/android/maven2/com/android/tools/r8/8.2.42/r8-8.2.42.jar -o /tmp/r8.jar
    java -cp /tmp/r8.jar com.android.tools.r8.D8 --output . WallpaperExtractor.class
fi

mv classes.dex wallpaper_extractor.dex
rm -f WallpaperExtractor.class
echo "Done! Generated wallpaper_extractor.dex ($(stat -c%s wallpaper_extractor.dex) bytes)"
