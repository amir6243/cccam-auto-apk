#!/usr/bin/env bash
set -e

PKG_DIR="app/src/main/java/com/example/cccamautoupdater"
RES_DIR="app/src/main/res"

mkdir -p "$PKG_DIR" \
  "$RES_DIR/drawable" \
  "$RES_DIR/mipmap-anydpi-v26" \
  "$RES_DIR/mipmap-mdpi" \
  "$RES_DIR/mipmap-hdpi" \
  "$RES_DIR/mipmap-xhdpi" \
  "$RES_DIR/mipmap-xxhdpi" \
  "$RES_DIR/mipmap-xxxhdpi"

rm -f "$RES_DIR"/mipmap-*/ic_launcher*.xml

cat << 'EOF' > "$RES_DIR/drawable/ic_cccam_background.xml"
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">
    <path
        android:fillColor="#1B1F3B"
        android:pathData="M0,0h108v108h-108z" />
</vector>
EOF

cat << 'EOF' > "$RES_DIR/drawable/ic_cccam_foreground.xml"
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">
    <path
        android:fillColor="#6C4CF1"
        android:pathData="M54,22 L80,37 L80,71 L54,86 L28,71 L28,37 Z" />
    <path
        android:fillColor="#FFFFFF"
        android:pathData="M54,33 L69,42.5 L69,65.5 L54,75 L39,65.5 L39,42.5 Z" />
    <path
        android:fillColor="#1B1F3B"
        android:pathData="M48,45.5 L61,54 L48,62.5 Z" />
</vector>
EOF

cat << 'EOF' > "$RES_DIR/drawable/ic_cccam_logo.xml"
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">
    <path
        android:fillColor="#1B1F3B"
        android:pathData="M0,0h108v108h-108z" />
    <path
        android:fillColor="#6C4CF1"
        android:pathData="M54,22 L80,37 L80,71 L54,86 L28,71 L28,37 Z" />
    <path
        android:fillColor="#FFFFFF"
        android:pathData="M54,33 L69,42.5 L69,65.5 L54,75 L39,65.5 L39,42.5 Z" />
    <path
        android:fillColor="#1B1F3B"
        android:pathData="M48,45.5 L61,54 L48,62.5 Z" />
</vector>
EOF

for d in mipmap-mdpi mipmap-hdpi mipmap-xhdpi mipmap-xxhdpi mipmap-xxxhdpi; do
  printf '<bitmap xmlns:android="http://schemas.android.com/apk/res/android" android:src="@drawable/ic_cccam_logo"/>\n' > "$RES_DIR/$d/ic_launcher.xml"
  cp "$RES_DIR/$d/ic_launcher.xml" "$RES_DIR/$d/ic_launcher_round.xml"
done

cat << 'EOF' > "$RES_DIR/mipmap-anydpi-v26/ic_launcher.xml"
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@drawable/ic_cccam_background" />
    <foreground android:drawable="@drawable/ic_cccam_foreground" />
</adaptive-icon>
EOF
cp "$RES_DIR/mipmap-anydpi-v26/ic_launcher.xml" "$RES_DIR/mipmap-anydpi-v26/ic_launcher_round.xml"

if [ -f "app/src/main/AndroidManifest.xml" ]; then
  sed -i 's|android:icon="[^"]*"|android:icon="@mipmap/ic_launcher"|g; s|android:roundIcon="[^"]*"|android:roundIcon="@mipmap/ic_launcher_round"|g' app/src/main/AndroidManifest.xml
fi

cat << 'EOF' > "$PKG_DIR/MainActivity.kt"
package com.example.cccamautoupdater

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.Image
import androidx.compose.foundation.layout.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.launch

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent {
            Surface(modifier = Modifier.fillMaxSize(), color = MaterialTheme.colorScheme.background) {
                var isRunning by remember { mutableStateOf(false) }
                var statusText by remember { mutableStateOf("آماده به کار") }
                val scope = rememberCoroutineScope()

                Column(
                    modifier = Modifier.fillMaxSize().padding(24.dp),
                    verticalArrangement = Arrangement.Center,
                    horizontalAlignment = Alignment.CenterHorizontally
                ) {
                    Image(
                        painter = painterResource(id = R.drawable.ic_cccam_logo),
                        contentDescription = null,
                        modifier = Modifier.size(84.dp)
                    )
                    Spacer(modifier = Modifier.height(12.dp))
                    Text("آپدیت خودکار CCcam", style = MaterialTheme.typography.headlineSmall)
                    Spacer(modifier = Modifier.height(8.dp))
                    Text("ریسیور: ${AppConfig.OSCAM_BASE_URL}", style = MaterialTheme.typography.bodyMedium)
                    Spacer(modifier = Modifier.height(24.dp))

                    Button(
                        onClick = {
                            if (!isRunning) {
                                isRunning = true
                                statusText = "در حال اجرا..."
                                scope.launch {
                                    val res = try {
                                        CccamAndOscamService(applicationContext).runFullUpdate { statusText = it }
                                    } catch (e: Throwable) {
                                        Result.failure(e)
                                    }
                                    statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                    isRunning = false
                                }
                            }
                        },
                        enabled = !isRunning,
                        modifier = Modifier.fillMaxWidth().height(56.dp)
                    ) {
                        Text(if (isRunning) "در حال انجام..." else "استارت")
                    }

                    Spacer(modifier = Modifier.height(20.dp))
                    if (isRunning) {
                        CircularProgressIndicator()
                        Spacer(modifier = Modifier.height(12.dp))
                    }
                    Text(statusText, style = MaterialTheme.typography.bodyLarge)
                }
            }
        }
    }
}
EOF
