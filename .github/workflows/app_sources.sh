#!/usr/bin/env bash
set -e

mkdir -p app/src/main/res/drawable app/src/main/res/mipmap-anydpi-v26 app/src/main/res/mipmap-mdpi app/src/main/res/mipmap-hdpi app/src/main/res/mipmap-xhdpi app/src/main/res/mipmap-xxhdpi app/src/main/res/mipmap-xxxhdpi

cat << 'EOF' > app/src/main/res/drawable/ic_cccam_background.xml
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp" android:height="108dp"
    android:viewportWidth="108" android:viewportHeight="108">
    <path android:fillColor="#1B1F3B" android:pathData="M0,0h108v108h-108z" />
</vector>
EOF

cat << 'EOF' > app/src/main/res/drawable/ic_cccam_foreground.xml
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp" android:height="108dp"
    android:viewportWidth="108" android:viewportHeight="108">
    <path android:fillColor="#6C4CF1" android:pathData="M54,22 L80,37 L80,71 L54,86 L28,71 L28,37 Z" />
    <path android:fillColor="#FFFFFF" android:pathData="M54,33 L69,42.5 L69,65.5 L54,75 L39,65.5 L39,42.5 Z" />
    <path android:fillColor="#1B1F3B" android:pathData="M48,45.5 L61,54 L48,62.5 Z" />
</vector>
EOF

for d in mipmap-anydpi-v26 mipmap-mdpi mipmap-hdpi mipmap-xhdpi mipmap-xxhdpi mipmap-xxxhdpi; do
  printf '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android"><background android:drawable="@drawable/ic_cccam_background"/><foreground android:drawable="@drawable/ic_cccam_foreground"/></adaptive-icon>\n' > "app/src/main/res/$d/ic_launcher.xml"
  cp "app/src/main/res/$d/ic_launcher.xml" "app/src/main/res/$d/ic_launcher_round.xml"
done
