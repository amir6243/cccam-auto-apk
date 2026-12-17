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

cp "$RES_DIR/drawable/ic_cccam_foreground.xml" "$RES_DIR/drawable/ic_cccam_logo.xml"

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

cat << 'EOF' > "$PKG_DIR/CccamAndOscamService.kt"
package com.example.cccamautoupdater

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.FormBody
import okhttp3.OkHttpClient
import okhttp3.Request
import org.jsoup.Jsoup
import kotlin.coroutines.resume

object AppConfig {
    const val OSCAM_BASE_URL = "http://192.168.137.4:8888"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/"
    const val GALAXY_LABEL = "cccamgalaxy"
    const val HUB_URL = "https://cccamhub.com/cccamfree/"
    const val HUB_LABEL = "cccamhub_free"
}

private data class ScrapeOutcome(val username: String?, val debugInfo: String)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient()

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            onLog("دریافت یوزرنیم از CCCamGalaxy...")
            val g = fetchUserFromSite(AppConfig.GALAXY_URL, onLog)
            val gUser = g.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Galaxy پیدا نشد\n---\n${g.debugInfo}")
            )

            onLog("دریافت یوزرنیم از CCCamHub...")
            val h = fetchUserFromSite(AppConfig.HUB_URL, onLog)
            val hUser = h.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Hub پیدا نشد\n---\n${h.debugInfo}")
            )

            onLog("ثبت ${AppConfig.GALAXY_LABEL}: $gUser")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, gUser)

            onLog("ثبت ${AppConfig.HUB_LABEL}: $hUser")
            updateOscamReaderUser(AppConfig.HUB_LABEL, hUser)

            Result.success("انجام شد! Galaxy: $gUser | Hub: $hUser")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private suspend fun fetchUserFromSite(url: String, onLog: (String) -> Unit): ScrapeOutcome =
        suspendCancellableCoroutine { cont ->
            val handler = Handler(Looper.getMainLooper())
            handler.post {
                val webView = WebView(context)
                webView.settings.javaScriptEnabled = true
                webView.settings.domStorageEnabled = true
                webView.settings.userAgentString =
                    "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

                var lastSample = ""
                var clickStatus = "none"
                var pageLoadedOnce = false
                var finished = false

                fun finishOnce(outcome: ScrapeOutcome) {
                    if (!finished) {
                        finished = true
                        handler.removeCallbacksAndMessages(null)
                        webView.stopLoading()
                        webView.destroy()
                        if (cont.isActive) cont.resume(outcome)
                    }
                }

                val dumpJs = """
                    (function() {
                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code'))
                            .map(el => (el.value || el.innerText || el.textContent || '').trim())
                            .filter(v => v.length > 0);
                        return (document.body ? document.body.innerText : '') + '\n' + vals.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const els = Array.from(document.querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"], div, span'));
                        const cands = els.filter(el => {
                            const t = (el.innerText || el.value || '').trim().toLowerCase();
                            return t.includes('generate free cline') || t.includes('generate');
                        }).sort((a, b) => ((a.innerText || a.value || '').trim().length) - ((b.innerText || b.value || '').trim().length));
                        const target = cands.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate free cline')) || cands[0];
                        if (!target) return 'NOT_FOUND';
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {
                            target.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window}));
                        });
                        try { target.click(); } catch (e) {}
                        return 'CLICKED:' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 40));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?: ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            val idx = lines.indexOfFirst { l ->
                                Regex("""(?i)\b(c:|host|port|user|pass)\b""").containsMatchIn(l) ||
                                    l.contains("39000") || l.contains("successfully", true)
                            }
                            lastSample = if (idx >= 0) {
                                lines.subList(idx, minOf(lines.size, idx + 5)).joinToString(" | ").take(260)
                            } else {
                                lines.filter { it.length in 3..80 }.takeLast(5).joinToString(" | ").take(260)
                            }
                        }
                        val user = parseUserFromText(clean)
                        if (user != null) finishOnce(ScrapeOutcome(user, "OK"))
                        else if (attempt < 10) {
                            onLog("در انتظار تولید کد... ($attempt/10)")
                            handler.postDelayed({ pollText(attempt + 1) }, 2500)
                        } else {
                            finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                        }
                    }
                }

                webView.webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, loadedUrl: String?) {
                        if (pageLoadedOnce) return
                        pageLoadedOnce = true
                        handler.postDelayed({
                            if (!finished) view?.evaluateJavascript(clickJs) { r -> clickStatus = r?.removeSurrounding("\"") ?: "null" }
                        }, 1500)
                        handler.postDelayed({ pollText(1) }, 4000)
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 32_000)
                webView.loadUrl(url)
            }
        }

    private fun parseUserFromText(text: String): String? {
        Regex("""(?im)^\s*(?:user|username)\s*[:=]\s*([A-Za-z0-9._-]+)\s*$""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        val lines = text.lines().map { it.trim() }.filter { it.isNotEmpty() }
        for (i in lines.indices) {
            if (Regex("""(?i)^c:\s*\S+""").containsMatchIn(lines[i])) {
                val combined = if (i + 1 < lines.size) "${lines[i]} ${lines[i + 1]}" else lines[i]
                val m = Regex("""(?i)\bC:\s+\S+\s+\d+\s+([A-Za-z0-9._-]+)\s+\S+""").find(combined)
                if (m != null) return m.groupValues[1]
            }
        }
        return null
    }

    private fun updateOscamReaderUser(label: String, newUser: String) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در خواندن $label: ${resp.code}")
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
            ?: throw IllegalStateException("فرم $label پیدا نشد")
        val formBuilder = FormBody.Builder()
        var foundUser = false
        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank()) continue
            val type = input.attr("type").lowercase()
            when {
                name == "user" -> { formBuilder.add(name, newUser.trim()); foundUser = true }
                type == "checkbox" -> if (input.hasAttr("checked")) formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                else -> formBuilder.add(name, input.attr("value"))
            }
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank()) continue
            val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (opt != null) formBuilder.add(name, opt.attr("value"))
        }
        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
        if (form.select("input[name=action]").isEmpty()) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در ذخیره $label: ${resp.code}")
        }
    }
}
EOF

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
                                        CccamAndOscamService(applicationContext).runFullUpdate { msg ->
                                            statusText = msg
                                        }
                                    } catch (e: Throwable) {
                                        Result.failure<String>(e)
                                    }
                                    statusText = res.fold(
                                        onSuccess = { okMsg -> okMsg },
                                        onFailure = { err -> "خطا: ${err.message}" }
                                    )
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
cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/CccamAndOscamService.kt
package com.example.cccamautoupdater

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.FormBody
import okhttp3.OkHttpClient
import okhttp3.Request
import org.jsoup.Jsoup
import kotlin.coroutines.resume

object AppConfig {
    const val OSCAM_BASE_URL = "http://192.168.137.4:8888"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/"
    const val GALAXY_LABEL = "cccamgalaxy"
    const val HUB_URL = "https://cccamhub.com/cccamfree/"
    const val HUB_LABEL = "cccamhub_free"
}

private data class ScrapeOutcome(val username: String?, val debugInfo: String)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient()

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            onLog("دریافت یوزرنیم از CCCamGalaxy...")
            val g = fetchUserFromSite(AppConfig.GALAXY_URL, onLog)
            val gUser = g.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Galaxy پیدا نشد\n---\n${g.debugInfo}")
            )

            onLog("دریافت یوزرنیم از CCCamHub...")
            val h = fetchUserFromSite(AppConfig.HUB_URL, onLog)
            val hUser = h.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Hub پیدا نشد\n---\n${h.debugInfo}")
            )

            onLog("ثبت ${AppConfig.GALAXY_LABEL}: $gUser")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, gUser)

            onLog("ثبت ${AppConfig.HUB_LABEL}: $hUser")
            updateOscamReaderUser(AppConfig.HUB_LABEL, hUser)

            Result.success("انجام شد! Galaxy: $gUser | Hub: $hUser")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private suspend fun fetchUserFromSite(url: String, onLog: (String) -> Unit): ScrapeOutcome =
        suspendCancellableCoroutine { cont ->
            val handler = Handler(Looper.getMainLooper())
            handler.post {
                val webView = WebView(context)
                webView.settings.javaScriptEnabled = true
                webView.settings.domStorageEnabled = true
                webView.settings.userAgentString =
                    "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

                var lastSample = ""
                var clickStatus = "none"
                var finished = false

                fun finishOnce(outcome: ScrapeOutcome) {
                    if (!finished) {
                        finished = true
                        handler.removeCallbacksAndMessages(null)
                        webView.stopLoading()
                        webView.destroy()
                        if (cont.isActive) cont.resume(outcome)
                    }
                }

                val dumpJs = """
                    (function() {
                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code, [contenteditable]'))
                            .map(el => (el.value || el.innerText || el.textContent || '').trim())
                            .filter(v => v.length > 0);
                        return (document.body ? document.body.innerText : '') + '\n' + vals.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const els = Array.from(document.querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"], div, span'));
                        const cands = els.filter(el => {
                            const t = (el.innerText || el.value || '').trim().toLowerCase();
                            return t.includes('generate free cline') || t.includes('generate');
                        }).sort((a, b) => ((a.innerText || a.value || '').trim().length) - ((b.innerText || b.value || '').trim().length));
                        const target = cands.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate free cline')) || cands[0];
                        if (!target) return 'NOT_FOUND';
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {
                            target.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window}));
                        });
                        try { target.click(); } catch (e) {}
                        return 'CLICKED:' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 40));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?: ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            lastSample = lines.takeLast(8).joinToString(" | ").take(280)
                        }
                        val user = parseUserFromText(clean)
                        if (user != null) finishOnce(ScrapeOutcome(user, "OK"))
                        else if (attempt < 10) {
                            onLog("در انتظار تولید کد... ($attempt/10)")
                            handler.postDelayed({ pollText(attempt + 1) }, 2500)
                        } else {
                            finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                        }
                    }
                }

                webView.webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, loadedUrl: String?) {
                        handler.postDelayed({
                            if (!finished) view?.evaluateJavascript(clickJs) { r -> clickStatus = r?.removeSurrounding("\"") ?: "null" }
                        }, 1500)
                        handler.postDelayed({ pollText(1) }, 4000)
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 35_000)
                webView.loadUrl(url)
            }
        }

    private fun parseUserFromText(text: String): String? {
        Regex("""(?im)\b(?:user|username)\b\s*[:=]\s*([A-Za-z0-9._-]+)""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        Regex("""(?i)\bC:\s+\S+\s+\d+\s+([A-Za-z0-9._-]+)\s+\S+""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        return null
    }

    private fun updateOscamReaderUser(label: String, newUser: String) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در خواندن $label: ${resp.code}")
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
            ?: throw IllegalStateException("فرم $label پیدا نشد")
        val formBuilder = FormBody.Builder()
        var foundUser = false
        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank()) continue
            val type = input.attr("type").lowercase()
            when {
                name == "user" -> { formBuilder.add(name, newUser.trim()); foundUser = true }
                type == "checkbox" -> if (input.hasAttr("checked")) formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                else -> formBuilder.add(name, input.attr("value"))
            }
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank()) continue
            val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (opt != null) formBuilder.add(name, opt.attr("value"))
        }
        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
        if (form.select("input[name=action]").isEmpty()) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در ذخیره $label: ${resp.code}")
        }
    }
}
EOF
cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/CccamAndOscamService.kt
package com.example.cccamautoupdater

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.Message
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.FormBody
import okhttp3.OkHttpClient
import okhttp3.Request
import org.jsoup.Jsoup
import kotlin.coroutines.resume

object AppConfig {
    const val OSCAM_BASE_URL = "http://192.168.137.4:8888"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/"
    const val GALAXY_LABEL = "cccamgalaxy"
    const val HUB_URL = "https://cccamhub.com/cccamfree/"
    const val HUB_LABEL = "cccamhub_free"
}

private data class ScrapeOutcome(val username: String?, val debugInfo: String)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient()

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            onLog("دریافت یوزرنیم از CCCamGalaxy...")
            val g = fetchUserFromSite(AppConfig.GALAXY_URL, onLog)
            val gUser = g.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Galaxy پیدا نشد\n---\n${g.debugInfo}")
            )

            onLog("دریافت یوزرنیم از CCCamHub...")
            val h = fetchUserFromSite(AppConfig.HUB_URL, onLog)
            val hUser = h.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Hub پیدا نشد\n---\n${h.debugInfo}")
            )

            onLog("ثبت ${AppConfig.GALAXY_LABEL}: $gUser")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, gUser)

            onLog("ثبت ${AppConfig.HUB_LABEL}: $hUser")
            updateOscamReaderUser(AppConfig.HUB_LABEL, hUser)

            Result.success("انجام شد! Galaxy: $gUser | Hub: $hUser")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private suspend fun fetchUserFromSite(url: String, onLog: (String) -> Unit): ScrapeOutcome =
        suspendCancellableCoroutine { cont ->
            val handler = Handler(Looper.getMainLooper())
            handler.post {
                val webView = WebView(context)
                webView.settings.javaScriptEnabled = true
                webView.settings.domStorageEnabled = true
                webView.settings.setSupportMultipleWindows(true)
                webView.settings.userAgentString =
                    "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

                var lastSample = ""
                var clickStatus = "none"
                var clickedOnce = false
                var finished = false

                fun finishOnce(outcome: ScrapeOutcome) {
                    if (!finished) {
                        finished = true
                        handler.removeCallbacksAndMessages(null)
                        webView.stopLoading()
                        webView.destroy()
                        if (cont.isActive) cont.resume(outcome)
                    }
                }

                val dumpJs = """
                    (function() {
                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code, [contenteditable], iframe'))
                            .map(el => {
                                if (el.tagName === 'IFRAME') {
                                    try { return el.contentDocument && el.contentDocument.body ? el.contentDocument.body.innerText : ''; }
                                    catch (e) { return 'IFRAME:' + (el.src || ''); }
                                }
                                return (el.value || el.innerText || el.textContent || '').trim();
                            })
                            .filter(v => v && v.length > 0);
                        return 'URL:' + location.href + '\n' + (document.body ? document.body.innerText : '') + '\n' + vals.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const els = Array.from(document.querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"], div, span'));
                        const cands = els.filter(el => {
                            const t = (el.innerText || el.value || '').trim().toLowerCase();
                            return t.includes('generate free cline') || t.includes('generate');
                        }).sort((a, b) => ((a.innerText || a.value || '').trim().length) - ((b.innerText || b.value || '').trim().length));
                        const target = cands.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate free cline')) || cands[0];
                        if (!target) return 'NOT_FOUND';
                        if (target.tagName === 'A' && target.getAttribute('target') === '_blank') {
                            target.setAttribute('target', '_self');
                        }
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {
                            target.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window}));
                        });
                        try { target.click(); } catch (e) {}
                        return 'CLICKED:' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 40));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?: ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            val curUrl = lines.firstOrNull { it.startsWith("URL:") }?.removePrefix("URL:") ?: ""
                            val interesting = lines.filter { l ->
                                l.contains("generate", true) || l.contains("cline", true) ||
                                    l.contains("host", true) || l.contains("user", true) ||
                                    l.contains("pass", true) || l.startsWith("c:", true) ||
                                    l.startsWith("IFRAME:")
                            }
                            val bodyLines = interesting.ifEmpty {
                                lines.filterNot { it.startsWith("URL:") }.filter { it.length in 3..90 }.takeLast(6)
                            }
                            lastSample = ("$curUrl | " + bodyLines.take(6).joinToString(" | ")).take(280)
                        }
                        val user = parseUserFromText(clean)
                        if (user != null) finishOnce(ScrapeOutcome(user, "OK"))
                        else if (attempt < 10) {
                            onLog("در انتظار تولید کد... ($attempt/10)")
                            handler.postDelayed({ pollText(attempt + 1) }, 2500)
                        } else {
                            finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                        }
                    }
                }

                webView.webChromeClient = object : WebChromeClient() {
                    override fun onCreateWindow(view: WebView?, isDialog: Boolean, isUserGesture: Boolean, resultMsg: Message?): Boolean {
                        val transport = resultMsg?.obj as? WebView.WebViewTransport ?: return false
                        transport.webView = view
                        resultMsg.sendToTarget()
                        return true
                    }
                }

                webView.webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, loadedUrl: String?) {
                        if (!clickedOnce) {
                            clickedOnce = true
                            handler.postDelayed({
                                if (!finished) view?.evaluateJavascript(clickJs) { r -> clickStatus = r?.removeSurrounding("\"") ?: "null" }
                            }, 1500)
                            handler.postDelayed({ pollText(1) }, 4000)
                        }
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 35_000)
                webView.loadUrl(url)
            }
        }

    private fun parseUserFromText(text: String): String? {
        Regex("""(?im)\b(?:user|username)\b\s*[:=]\s*([A-Za-z0-9._-]+)""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        Regex("""(?i)\bC:\s+\S+\s+\d+\s+([A-Za-z0-9._-]+)\s+\S+""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        return null
    }

    private fun updateOscamReaderUser(label: String, newUser: String) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در خواندن $label: ${resp.code}")
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
            ?: throw IllegalStateException("فرم $label پیدا نشد")
        val formBuilder = FormBody.Builder()
        var foundUser = false
        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank()) continue
            val type = input.attr("type").lowercase()
            when {
                name == "user" -> { formBuilder.add(name, newUser.trim()); foundUser = true }
                type == "checkbox" -> if (input.hasAttr("checked")) formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                else -> formBuilder.add(name, input.attr("value"))
            }
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank()) continue
            val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (opt != null) formBuilder.add(name, opt.attr("value"))
        }
        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
        if (form.select("input[name=action]").isEmpty()) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در ذخیره $label: ${resp.code}")
        }
    }
}cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/CccamAndOscamService.kt
package com.example.cccamautoupdater

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.Message
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.FormBody
import okhttp3.OkHttpClient
import okhttp3.Request
import org.jsoup.Jsoup
import kotlin.coroutines.resume

object AppConfig {
    const val OSCAM_BASE_URL = "http://192.168.137.4:8888"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/"
    const val GALAXY_LABEL = "cccamgalaxy"
    const val HUB_URL = "https://cccamhub.com/cccamfree/"
    const val HUB_LABEL = "cccamhub_free"
}

private data class ScrapeOutcome(val username: String?, val debugInfo: String)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient()

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            onLog("دریافت یوزرنیم از CCCamGalaxy...")
            val g = fetchUserFromSite(AppConfig.GALAXY_URL, onLog)
            val gUser = g.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Galaxy پیدا نشد\n---\n${g.debugInfo}")
            )

            onLog("دریافت یوزرنیم از CCCamHub...")
            val h = fetchUserFromSite(AppConfig.HUB_URL, onLog)
            val hUser = h.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Hub پیدا نشد\n---\n${h.debugInfo}")
            )

            onLog("ثبت ${AppConfig.GALAXY_LABEL}: $gUser")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, gUser)

            onLog("ثبت ${AppConfig.HUB_LABEL}: $hUser")
            updateOscamReaderUser(AppConfig.HUB_LABEL, hUser)

            Result.success("انجام شد! Galaxy: $gUser | Hub: $hUser")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private suspend fun fetchUserFromSite(url: String, onLog: (String) -> Unit): ScrapeOutcome =
        suspendCancellableCoroutine { cont ->
            val handler = Handler(Looper.getMainLooper())
            handler.post {
                val webView = WebView(context)
                webView.settings.javaScriptEnabled = true
                webView.settings.domStorageEnabled = true
                webView.settings.setSupportMultipleWindows(true)
                webView.settings.userAgentString =
                    "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

                var lastSample = ""
                var clickStatus = "none"
                var finished = false

                fun finishOnce(outcome: ScrapeOutcome) {
                    if (!finished) {
                        finished = true
                        handler.removeCallbacksAndMessages(null)
                        webView.stopLoading()
                        webView.destroy()
                        if (cont.isActive) cont.resume(outcome)
                    }
                }

                val dumpJs = """
                    (function() {
                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code, [contenteditable], iframe'))
                            .map(el => {
                                if (el.tagName === 'IFRAME') {
                                    try { return el.contentDocument && el.contentDocument.body ? el.contentDocument.body.innerText : ''; }
                                    catch (e) { return 'IFRAME:' + (el.src || ''); }
                                }
                                return (el.value || el.innerText || el.textContent || '').trim();
                            })
                            .filter(v => v && v.length > 0);
                        return 'URL:' + location.href + '\n' + (document.body ? document.body.innerText : '') + '\n' + vals.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const els = Array.from(document.querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"]'));
                        const cands = els.filter(el => {
                            const t = (el.innerText || el.value || el.getAttribute('aria-label') || '').trim().toLowerCase();
                            return t.includes('generate') || t.includes('cline') || t.includes('free');
                        }).sort((a, b) => {
                            const ta = (a.innerText || a.value || '').trim().toLowerCase();
                            const tb = (b.innerText || b.value || '').trim().toLowerCase();
                            const sa = ta.includes('generate free cline') ? 0 : (ta.includes('generate') ? 1 : 2);
                            const sb = tb.includes('generate free cline') ? 0 : (tb.includes('generate') ? 1 : 2);
                            return sa - sb;
                        });
                        const target = cands[0];
                        if (!target) return 'NOT_FOUND';
                        if (target.tagName === 'A' && target.getAttribute('target') === '_blank') {
                            target.setAttribute('target', '_self');
                        }
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        const rect = target.getBoundingClientRect();
                        const cx = rect.left + rect.width / 2;
                        const cy = rect.top + rect.height / 2;
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {
                            target.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window, clientX: cx, clientY: cy}));
                        });
                        try { target.click(); } catch (e) {}
                        return 'CLICKED:' + target.tagName + ':' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 35));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    if (attempt == 3 || attempt == 6) {
                        webView.evaluateJavascript(clickJs) { r ->
                            val st = r?.removeSurrounding("\"")
                            if (!st.isNullOrBlank() && st != "NOT_FOUND") clickStatus = st
                        }
                    }
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?: ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            val afterIdx = lines.indexOfFirst { it.contains("Generate Free Cline Now", true) }
                            val slice = if (afterIdx >= 0 && afterIdx + 1 < lines.size) {
                                lines.subList(afterIdx + 1, minOf(lines.size, afterIdx + 9))
                            } else {
                                lines.filterNot { it.startsWith("URL:") }.takeLast(7)
                            }
                            lastSample = slice.joinToString(" | ").take(280)
                        }
                        val user = parseUserFromText(clean)
                        if (user != null) finishOnce(ScrapeOutcome(user, "OK"))
                        else if (attempt < 12) {
                            onLog("در انتظار تولید کد... ($attempt/12)")
                            handler.postDelayed({ pollText(attempt + 1) }, 2500)
                        } else {
                            finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                        }
                    }
                }

                webView.webChromeClient = object : WebChromeClient() {
                    override fun onCreateWindow(view: WebView?, isDialog: Boolean, isUserGesture: Boolean, resultMsg: Message?): Boolean {
                        val transport = resultMsg?.obj as? WebView.WebViewTransport ?: return false
                        transport.webView = view
                        resultMsg.sendToTarget()
                        return true
                    }
                }

                webView.webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, loadedUrl: String?) {
                        handler.postDelayed({
                            if (!finished) {
                                view?.evaluateJavascript(clickJs) { r ->
                                    clickStatus = r?.removeSurrounding("\"") ?: "null"
                                }
                            }
                        }, 1500)
                        handler.postDelayed({ pollText(1) }, 3500)
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 40_000)
                webView.loadUrl(url)
            }
        }

    private fun parseUserFromText(text: String): String? {
        Regex("""(?im)\b(?:user|username)\b\s*[:=]\s*([A-Za-z0-9._-]+)""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        Regex("""(?i)\bC:\s+\S+\s+\d+\s+([A-Za-z0-9._-]+)\s+\S+""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        return null
    }

    private fun updateOscamReaderUser(label: String, newUser: String) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در خواندن $label: ${resp.code}")
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
            ?: throw IllegalStateException("فرم $label پیدا نشد")
        val formBuilder = FormBody.Builder()
        var foundUser = false
        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank()) continue
            val type = input.attr("type").lowercase()
            when {
                name == "user" -> { formBuilder.add(name, newUser.trim()); foundUser = true }
                type == "checkbox" -> if (input.hasAttr("checked")) formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                else -> formBuilder.add(name, input.attr("value"))
            }
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank()) continue
            val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (opt != null) formBuilder.add(name, opt.attr("value"))
        }
        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
        if (form.select("input[name=action]").isEmpty()) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در ذخیره $label: ${resp.code}")
        }
    }
}
EOF
cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/CccamAndOscamService.kt
package com.example.cccamautoupdater

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.Message
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.FormBody
import okhttp3.OkHttpClient
import okhttp3.Request
import org.jsoup.Jsoup
import kotlin.coroutines.resume

object AppConfig {
    const val OSCAM_BASE_URL = "http://192.168.137.4:8888"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/"
    const val GALAXY_LABEL = "cccamgalaxy"
    const val HUB_URL = "https://cccamhub.com/cccamfree/"
    const val HUB_LABEL = "cccamhub_free"
}

private data class ScrapeOutcome(val username: String?, val debugInfo: String)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient()

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            onLog("دریافت یوزرنیم از CCCamGalaxy...")
            val g = fetchUserFromSite(AppConfig.GALAXY_URL, onLog)
            val gUser = g.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Galaxy پیدا نشد\n---\n${g.debugInfo}")
            )

            onLog("دریافت یوزرنیم از CCCamHub...")
            val h = fetchUserFromSite(AppConfig.HUB_URL, onLog)
            val hUser = h.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Hub پیدا نشد\n---\n${h.debugInfo}")
            )

            onLog("ثبت ${AppConfig.GALAXY_LABEL}: $gUser")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, gUser)

            onLog("ثبت ${AppConfig.HUB_LABEL}: $hUser")
            updateOscamReaderUser(AppConfig.HUB_LABEL, hUser)

            Result.success("انجام شد! Galaxy: $gUser | Hub: $hUser")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private suspend fun fetchUserFromSite(url: String, onLog: (String) -> Unit): ScrapeOutcome =
        suspendCancellableCoroutine { cont ->
            val handler = Handler(Looper.getMainLooper())
            handler.post {
                val webView = WebView(context)
                webView.settings.javaScriptEnabled = true
                webView.settings.domStorageEnabled = true
                webView.settings.setSupportMultipleWindows(true)
                webView.settings.userAgentString =
                    "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

                var lastSample = ""
                var clickStatus = "none"
                var finished = false

                fun finishOnce(outcome: ScrapeOutcome) {
                    if (!finished) {
                        finished = true
                        handler.removeCallbacksAndMessages(null)
                        webView.stopLoading()
                        webView.destroy()
                        if (cont.isActive) cont.resume(outcome)
                    }
                }

                val dumpJs = """
                    (function() {
                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code, [contenteditable], iframe'))
                            .map(el => {
                                if (el.tagName === 'IFRAME') {
                                    try { return el.contentDocument && el.contentDocument.body ? el.contentDocument.body.innerText : ''; }
                                    catch (e) { return 'IFRAME:' + (el.src || ''); }
                                }
                                return (el.value || el.innerText || el.textContent || '').trim();
                            })
                            .filter(v => v && v.length > 0);
                        return 'URL:' + location.href + '\n' + (document.body ? document.body.innerText : '') + '\n' + vals.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const els = Array.from(document.querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"]'));
                        const cands = els.filter(el => {
                            const t = (el.innerText || el.value || el.getAttribute('aria-label') || '').trim().toLowerCase();
                            return t.includes('generate') || t.includes('cline') || t.includes('free');
                        }).sort((a, b) => {
                            const ta = (a.innerText || a.value || '').trim().toLowerCase();
                            const tb = (b.innerText || b.value || '').trim().toLowerCase();
                            const sa = ta.includes('generate free cline') ? 0 : (ta.includes('generate') ? 1 : 2);
                            const sb = tb.includes('generate free cline') ? 0 : (tb.includes('generate') ? 1 : 2);
                            return sa - sb;
                        });
                        const target = cands[0];
                        if (!target) return 'NOT_FOUND';
                        if (target.tagName === 'A' && target.getAttribute('target') === '_blank') {
                            target.setAttribute('target', '_self');
                        }
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        const rect = target.getBoundingClientRect();
                        const cx = rect.left + rect.width / 2;
                        const cy = rect.top + rect.height / 2;
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {
                            target.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window, clientX: cx, clientY: cy}));
                        });
                        try { target.click(); } catch (e) {}
                        return 'CLICKED:' + target.tagName + ':' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 35));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    if (attempt == 3 || attempt == 6) {
                        webView.evaluateJavascript(clickJs) { r ->
                            val st = r?.removeSurrounding("\"")
                            if (!st.isNullOrBlank() && st != "NOT_FOUND") clickStatus = st
                        }
                    }
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?: ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            val afterIdx = lines.indexOfFirst { it.contains("Generate Free Cline Now", true) }
                            val slice = if (afterIdx >= 0 && afterIdx + 1 < lines.size) {
                                lines.subList(afterIdx + 1, minOf(lines.size, afterIdx + 9))
                            } else {
                                lines.filterNot { it.startsWith("URL:") }.takeLast(7)
                            }
                            lastSample = slice.joinToString(" | ").take(280)
                        }
                        val user = parseUserFromText(clean)
                        if (user != null) finishOnce(ScrapeOutcome(user, "OK"))
                        else if (attempt < 12) {
                            onLog("در انتظار تولید کد... ($attempt/12)")
                            handler.postDelayed({ pollText(attempt + 1) }, 2500)
                        } else {
                            finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                        }
                    }
                }

                webView.webChromeClient = object : WebChromeClient() {
                    override fun onCreateWindow(view: WebView?, isDialog: Boolean, isUserGesture: Boolean, resultMsg: Message?): Boolean {
                        val transport = resultMsg?.obj as? WebView.WebViewTransport ?: return false
                        transport.webView = view
                        resultMsg.sendToTarget()
                        return true
                    }
                }

                webView.webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, loadedUrl: String?) {
                        handler.postDelayed({
                            if (!finished) {
                                view?.evaluateJavascript(clickJs) { r ->
                                    clickStatus = r?.removeSurrounding("\"") ?: "null"
                                }
                            }
                        }, 1500)
                        handler.postDelayed({ pollText(1) }, 3500)
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 40_000)
                webView.loadUrl(url)
            }
        }

    private fun parseUserFromText(text: String): String? {
        Regex("""(?im)\b(?:user|username)\b\s*[:=]\s*([A-Za-z0-9._-]+)""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        Regex("""(?i)\bC:\s+\S+\s+\d+\s+([A-Za-z0-9._-]+)\s+\S+""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        return null
    }

    private fun updateOscamReaderUser(label: String, newUser: String) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در خواندن $label: ${resp.code}")
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
            ?: throw IllegalStateException("فرم $label پیدا نشد")
        val formBuilder = FormBody.Builder()
        var foundUser = false
        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank()) continue
            val type = input.attr("type").lowercase()
            when {
                name == "user" -> { formBuilder.add(name, newUser.trim()); foundUser = true }
                type == "checkbox" -> if (input.hasAttr("checked")) formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                else -> formBuilder.add(name, input.attr("value"))
            }
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank()) continue
            val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (opt != null) formBuilder.add(name, opt.attr("value"))
        }
        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
        if (form.select("input[name=action]").isEmpty()) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در ذخیره $label: ${resp.code}")
        }
    }
}
EOF
cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/CccamAndOscamService.kt
package com.example.cccamautoupdater

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.Message
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.FormBody
import okhttp3.OkHttpClient
import okhttp3.Request
import org.jsoup.Jsoup
import kotlin.coroutines.resume

object AppConfig {
    const val OSCAM_BASE_URL = "http://192.168.137.4:8888"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/#generator"
    const val GALAXY_LABEL = "cccamgalaxy"
    const val HUB_URL = "https://cccamhub.com/cccamfree/#generator"
    const val HUB_LABEL = "cccamhub_free"
}

private data class ScrapeOutcome(val username: String?, val debugInfo: String)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient()

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            onLog("دریافت یوزرنیم از CCCamGalaxy...")
            val g = fetchUserFromSite(AppConfig.GALAXY_URL, onLog)
            val gUser = g.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Galaxy پیدا نشد\n---\n${g.debugInfo}")
            )

            onLog("دریافت یوزرنیم از CCCamHub...")
            val h = fetchUserFromSite(AppConfig.HUB_URL, onLog)
            val hUser = h.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Hub پیدا نشد\n---\n${h.debugInfo}")
            )

            onLog("ثبت ${AppConfig.GALAXY_LABEL}: $gUser")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, gUser)

            onLog("ثبت ${AppConfig.HUB_LABEL}: $hUser")
            updateOscamReaderUser(AppConfig.HUB_LABEL, hUser)

            Result.success("انجام شد! Galaxy: $gUser | Hub: $hUser")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private suspend fun fetchUserFromSite(url: String, onLog: (String) -> Unit): ScrapeOutcome =
        suspendCancellableCoroutine { cont ->
            val handler = Handler(Looper.getMainLooper())
            handler.post {
                val webView = WebView(context)
                webView.settings.javaScriptEnabled = true
                webView.settings.domStorageEnabled = true
                webView.settings.setSupportMultipleWindows(true)
                webView.settings.userAgentString =
                    "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

                var lastSample = ""
                var clickStatus = "none"
                var finished = false

                fun finishOnce(outcome: ScrapeOutcome) {
                    if (!finished) {
                        finished = true
                        handler.removeCallbacksAndMessages(null)
                        webView.stopLoading()
                        webView.destroy()
                        if (cont.isActive) cont.resume(outcome)
                    }
                }

                val dumpJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code, [contenteditable]'))
                            .map(el => (el.value || el.innerText || el.textContent || '').trim())
                            .filter(v => v.length > 0);
                        return (document.body ? document.body.innerText : '') + '\n' + vals.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const els = Array.from((gen || document).querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"]'));
                        const target = els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate free cline'))
                            || els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate'));
                        if (!target) return 'NOT_FOUND';
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        const r = target.getBoundingClientRect();
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {
                            target.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window, clientX: r.left + r.width / 2, clientY: r.top + r.height / 2}));
                        });
                        try { target.click(); } catch (e) {}
                        return 'CLICKED:' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 35));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?: ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            val idx = lines.indexOfFirst { it.contains("generated successfully", true) || it.startsWith("C:", true) }
                            lastSample = if (idx >= 0) {
                                lines.subList(idx, minOf(lines.size, idx + 5)).joinToString(" | ").take(260)
                            } else {
                                lines.takeLast(6).joinToString(" | ").take(260)
                            }
                        }
                        val user = parseUserFromText(clean)
                        if (user != null) finishOnce(ScrapeOutcome(user, "OK"))
                        else if (attempt < 10) {
                            onLog("در انتظار تولید کد... ($attempt/10)")
                            handler.postDelayed({ pollText(attempt + 1) }, 2000)
                        } else {
                            finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                        }
                    }
                }

                webView.webChromeClient = object : WebChromeClient() {
                    override fun onCreateWindow(view: WebView?, isDialog: Boolean, isUserGesture: Boolean, resultMsg: Message?): Boolean {
                        val transport = resultMsg?.obj as? WebView.WebViewTransport ?: return false
                        transport.webView = view
                        resultMsg.sendToTarget()
                        return true
                    }
                }

                webView.webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, loadedUrl: String?) {
                        handler.postDelayed({
                            if (!finished) view?.evaluateJavascript(clickJs) { r -> clickStatus = r?.removeSurrounding("\"") ?: "null" }
                        }, 1500)
                        handler.postDelayed({ pollText(1) }, 2500)
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 35_000)
                webView.loadUrl(url)
            }
        }

    private fun parseUserFromText(text: String): String? {
        Regex("""(?im)\b(?:user|username)\b\s*[:=]\s*([A-Za-z0-9._-]+)""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        Regex("""(?i)\bC:\s+\S+\s+\d+\s+([A-Za-z0-9._-]+)(?:\s+\S+)?""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        return null
    }

    private fun updateOscamReaderUser(label: String, newUser: String) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در خواندن $label: ${resp.code}")
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
            ?: throw IllegalStateException("فرم $label پیدا نشد")
        val formBuilder = FormBody.Builder()
        var foundUser = false
        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank()) continue
            val type = input.attr("type").lowercase()
            when {
                name == "user" -> { formBuilder.add(name, newUser.trim()); foundUser = true }
                type == "checkbox" -> if (input.hasAttr("checked")) formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                else -> formBuilder.add(name, input.attr("value"))
            }
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank()) continue
            val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (opt != null) formBuilder.add(name, opt.attr("value"))
        }
        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
        if (form.select("input[name=action]").isEmpty()) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در ذخیره $label: ${resp.code}")
        }
    }
}
EOF
cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/CccamAndOscamService.kt
package com.example.cccamautoupdater

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.Message
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.FormBody
import okhttp3.OkHttpClient
import okhttp3.Request
import org.jsoup.Jsoup
import kotlin.coroutines.resume

object AppConfig {
    const val OSCAM_BASE_URL = "http://192.168.137.4:8888"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/#generator"
    const val GALAXY_LABEL = "cccamgalaxy"
    const val HUB_URL = "https://cccamhub.com/cccamfree/#generator"
    const val HUB_LABEL = "cccamhub_free"
}

private data class ScrapeOutcome(val username: String?, val debugInfo: String)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient()

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            onLog("دریافت یوزرنیم از CCCamGalaxy...")
            val g = fetchUserFromSite(AppConfig.GALAXY_URL, onLog)
            val gUser = g.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Galaxy پیدا نشد\n---\n${g.debugInfo}")
            )

            onLog("دریافت یوزرنیم از CCCamHub...")
            val h = fetchUserFromSite(AppConfig.HUB_URL, onLog)
            val hUser = h.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Hub پیدا نشد\n---\n${h.debugInfo}")
            )

            onLog("ثبت ${AppConfig.GALAXY_LABEL}: $gUser")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, gUser)

            onLog("ثبت ${AppConfig.HUB_LABEL}: $hUser")
            updateOscamReaderUser(AppConfig.HUB_LABEL, hUser)

            Result.success("انجام شد! Galaxy: $gUser | Hub: $hUser")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private suspend fun fetchUserFromSite(url: String, onLog: (String) -> Unit): ScrapeOutcome =
        suspendCancellableCoroutine { cont ->
            val handler = Handler(Looper.getMainLooper())
            handler.post {
                val webView = WebView(context)
                webView.settings.javaScriptEnabled = true
                webView.settings.domStorageEnabled = true
                webView.settings.setSupportMultipleWindows(true)
                webView.settings.userAgentString =
                    "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

                var lastSample = ""
                var clickStatus = "none"
                var finished = false

                fun finishOnce(outcome: ScrapeOutcome) {
                    if (!finished) {
                        finished = true
                        handler.removeCallbacksAndMessages(null)
                        webView.stopLoading()
                        webView.destroy()
                        if (cont.isActive) cont.resume(outcome)
                    }
                }

                val dumpJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code, [contenteditable]'))
                            .map(el => (el.value || el.innerText || el.textContent || '').trim())
                            .filter(v => v.length > 0);
                        return (document.body ? document.body.innerText : '') + '\n' + vals.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const els = Array.from((gen || document).querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"]'));
                        const target = els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate free cline'))
                            || els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate'));
                        if (!target) return 'NOT_FOUND';
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        const r = target.getBoundingClientRect();
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {
                            target.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window, clientX: r.left + r.width / 2, clientY: r.top + r.height / 2}));
                        });
                        try { target.click(); } catch (e) {}
                        return 'CLICKED:' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 35));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?: ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            val idx = lines.indexOfFirst { it.contains("generated", true) || it.startsWith("C:", true) }
                            lastSample = if (idx >= 0) {
                                lines.subList(idx, minOf(lines.size, idx + 6)).joinToString(" | ").take(260)
                            } else {
                                lines.takeLast(6).joinToString(" | ").take(260)
                            }
                        }
                        val user = parseUserFromText(clean)
                        if (user != null) finishOnce(ScrapeOutcome(user, "OK"))
                        else if (attempt < 12) {
                            onLog("در انتظار تولید کد... ($attempt/12)")
                            handler.postDelayed({ pollText(attempt + 1) }, 2200)
                        } else {
                            finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                        }
                    }
                }

                webView.webChromeClient = object : WebChromeClient() {
                    override fun onCreateWindow(view: WebView?, isDialog: Boolean, isUserGesture: Boolean, resultMsg: Message?): Boolean {
                        val transport = resultMsg?.obj as? WebView.WebViewTransport ?: return false
                        transport.webView = view
                        resultMsg.sendToTarget()
                        return true
                    }
                }

                webView.webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, loadedUrl: String?) {
                        handler.postDelayed({
                            if (!finished) view?.evaluateJavascript(clickJs) { r -> clickStatus = r?.removeSurrounding("\"") ?: "null" }
                        }, 1500)
                        handler.postDelayed({ pollText(1) }, 2500)
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 38_000)
                webView.loadUrl(url)
            }
        }

    private fun parseUserFromText(text: String): String? {
        Regex("""(?im)^\s*(?:user|username)\s*[:=]\s*([A-Za-z0-9._-]+)\s*$""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        Regex("""(?i)\bC:\s+\S+\s+\d+\s+([A-Za-z0-9._-]+)(?:\s+\S+)?""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        return null
    }

    private fun updateOscamReaderUser(label: String, newUser: String) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در خواندن $label: ${resp.code}")
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
            ?: throw IllegalStateException("فرم $label پیدا نشد")
        val formBuilder = FormBody.Builder()
        var foundUser = false
        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank()) continue
            val type = input.attr("type").lowercase()
            when {
                name == "user" -> { formBuilder.add(name, newUser.trim()); foundUser = true }
                type == "checkbox" -> if (input.hasAttr("checked")) formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                else -> formBuilder.add(name, input.attr("value"))
            }
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank()) continue
            val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (opt != null) formBuilder.add(name, opt.attr("value"))
        }
        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
        if (form.select("input[name=action]").isEmpty()) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در ذخیره $label: ${resp.code}")
        }
    }
}
EOF
cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/CccamAndOscamService.kt
package com.example.cccamautoupdater

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.Message
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.FormBody
import okhttp3.OkHttpClient
import okhttp3.Request
import org.jsoup.Jsoup
import java.util.concurrent.TimeUnit
import kotlin.coroutines.resume

object AppConfig {
    const val OSCAM_BASE_URL = "http://192.168.137.4:8888"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/#generator"
    const val GALAXY_LABEL = "cccamgalaxy"
    const val HUB_URL = "https://cccamhub.com/cccamfree/#generator"
    const val HUB_LABEL = "cccamhub_free"
}

private data class ScrapeOutcome(val username: String?, val debugInfo: String)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient.Builder()
        .connectTimeout(30, TimeUnit.SECONDS)
        .readTimeout(30, TimeUnit.SECONDS)
        .writeTimeout(30, TimeUnit.SECONDS)
        .build()

    private val prefs = context.getSharedPreferences("cccam_cache", Context.MODE_PRIVATE)

    fun hasCachedUsers(): Boolean =
        !prefs.getString("galaxy_user", null).isNullOrBlank() &&
            !prefs.getString("hub_user", null).isNullOrBlank()

    fun cachedSummary(): String {
        val g = prefs.getString("galaxy_user", "-") ?: "-"
        val h = prefs.getString("hub_user", "-") ?: "-"
        return "Galaxy: $g | Hub: $h"
    }

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            var gUser = prefs.getString("galaxy_user", null)
            if (gUser.isNullOrBlank()) {
                onLog("دریافت یوزرنیم از CCCamGalaxy...")
                val g = fetchUserFromSite(AppConfig.GALAXY_URL, onLog)
                gUser = g.username ?: return@withContext Result.failure(
                    IllegalStateException("یوزرنیم Galaxy پیدا نشد\n---\n${g.debugInfo}")
                )
                prefs.edit().putString("galaxy_user", gUser).apply()
            } else {
                onLog("استفاده از یوزرنیم ذخیره‌شده Galaxy: $gUser")
            }

            var hUser = prefs.getString("hub_user", null)
            if (hUser.isNullOrBlank()) {
                onLog("دریافت یوزرنیم از CCCamHub...")
                val h = fetchUserFromSite(AppConfig.HUB_URL, onLog)
                hUser = h.username ?: return@withContext Result.failure(
                    IllegalStateException("یوزرنیم Hub پیدا نشد\n---\n${h.debugInfo}")
                )
                prefs.edit().putString("hub_user", hUser).apply()
            } else {
                onLog("استفاده از یوزرنیم ذخیره‌شده Hub: $hUser")
            }

            pushCachedToOscam(onLog)
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    suspend fun pushCachedToOscam(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            val gUser = prefs.getString("galaxy_user", null)
                ?: return@withContext Result.failure(IllegalStateException("یوزرنیم Galaxy ذخیره نشده است"))
            val hUser = prefs.getString("hub_user", null)
                ?: return@withContext Result.failure(IllegalStateException("یوزرنیم Hub ذخیره نشده است"))

            onLog("ثبت ${AppConfig.GALAXY_LABEL}: $gUser")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, gUser)

            onLog("ثبت ${AppConfig.HUB_LABEL}: $hUser")
            updateOscamReaderUser(AppConfig.HUB_LABEL, hUser)

            prefs.edit().clear().apply()
            Result.success("انجام شد! Galaxy: $gUser | Hub: $hUser")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private suspend fun fetchUserFromSite(url: String, onLog: (String) -> Unit): ScrapeOutcome =
        suspendCancellableCoroutine { cont ->
            val handler = Handler(Looper.getMainLooper())
            handler.post {
                val webView = WebView(context)
                webView.settings.javaScriptEnabled = true
                webView.settings.domStorageEnabled = true
                webView.settings.setSupportMultipleWindows(true)
                webView.settings.userAgentString =
                    "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

                var lastSample = ""
                var clickStatus = "none"
                var finished = false

                fun finishOnce(outcome: ScrapeOutcome) {
                    if (!finished) {
                        finished = true
                        handler.removeCallbacksAndMessages(null)
                        webView.stopLoading()
                        webView.destroy()
                        if (cont.isActive) cont.resume(outcome)
                    }
                }

                val dumpJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code, [contenteditable]'))
                            .map(el => (el.value || el.innerText || el.textContent || '').trim())
                            .filter(v => v.length > 0);
                        return (document.body ? document.body.innerText : '') + '\n' + vals.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const els = Array.from((gen || document).querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"]'));
                        const target = els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate free cline'))
                            || els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate'));
                        if (!target) return 'NOT_FOUND';
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        const r = target.getBoundingClientRect();
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {
                            target.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window, clientX: r.left + r.width / 2, clientY: r.top + r.height / 2}));
                        });
                        try { target.click(); } catch (e) {}
                        return 'CLICKED:' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 35));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?: ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            val idx = lines.indexOfFirst { it.contains("generated", true) || it.startsWith("C:", true) }
                            lastSample = if (idx >= 0) {
                                lines.subList(idx, minOf(lines.size, idx + 6)).joinToString(" | ").take(260)
                            } else {
                                lines.takeLast(6).joinToString(" | ").take(260)
                            }
                        }
                        val user = parseUserFromText(clean)
                        if (user != null) finishOnce(ScrapeOutcome(user, "OK"))
                        else if (attempt < 12) {
                            onLog("در انتظار تولید کد... ($attempt/12)")
                            handler.postDelayed({ pollText(attempt + 1) }, 2200)
                        } else {
                            finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                        }
                    }
                }

                webView.webChromeClient = object : WebChromeClient() {
                    override fun onCreateWindow(view: WebView?, isDialog: Boolean, isUserGesture: Boolean, resultMsg: Message?): Boolean {
                        val transport = resultMsg?.obj as? WebView.WebViewTransport ?: return false
                        transport.webView = view
                        resultMsg.sendToTarget()
                        return true
                    }
                }

                webView.webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, loadedUrl: String?) {
                        handler.postDelayed({
                            if (!finished) view?.evaluateJavascript(clickJs) { r -> clickStatus = r?.removeSurrounding("\"") ?: "null" }
                        }, 1500)
                        handler.postDelayed({ pollText(1) }, 2500)
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 38_000)
                webView.loadUrl(url)
            }
        }

    private fun parseUserFromText(text: String): String? {
        Regex("""(?im)^\s*(?:user|username)\s*[:=]\s*([A-Za-z0-9._-]+)\s*$""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        Regex("""(?i)\bC:\s+\S+\s+\d+\s+([A-Za-z0-9._-]+)(?:\s+\S+)?""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        return null
    }

    private fun updateOscamReaderUser(label: String, newUser: String) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در خواندن $label: ${resp.code}")
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
            ?: throw IllegalStateException("فرم $label پیدا نشد")
        val formBuilder = FormBody.Builder()
        var foundUser = false
        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank()) continue
            val type = input.attr("type").lowercase()
            when {
                name == "user" -> { formBuilder.add(name, newUser.trim()); foundUser = true }
                type == "checkbox" -> if (input.hasAttr("checked")) formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                else -> formBuilder.add(name, input.attr("value"))
            }
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank()) continue
            val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (opt != null) formBuilder.add(name, opt.attr("value"))
        }
        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
        if (form.select("input[name=action]").isEmpty()) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در ذخیره $label: ${resp.code}")
        }
    }
}
EOF

cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/MainActivity.kt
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
                var hasCached by remember { mutableStateOf(false) }
                var cachedText by remember { mutableStateOf("") }
                val scope = rememberCoroutineScope()
                val service = remember { CccamAndOscamService(applicationContext) }

                fun refreshCacheState() {
                    hasCached = service.hasCachedUsers()
                    cachedText = if (hasCached) service.cachedSummary() else ""
                }

                LaunchedEffect(Unit) { refreshCacheState() }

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
                    if (hasCached) {
                        Spacer(modifier = Modifier.height(6.dp))
                        Text("ذخیره‌شده: $cachedText", style = MaterialTheme.typography.bodySmall)
                    }
                    Spacer(modifier = Modifier.height(24.dp))

                    Button(
                        onClick = {
                            if (!isRunning) {
                                isRunning = true
                                statusText = "در حال اجرا..."
                                scope.launch {
                                    val res = try {
                                        service.runFullUpdate { statusText = it }
                                    } catch (e: Throwable) {
                                        Result.failure(e)
                                    }
                                    statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                    refreshCacheState()
                                    isRunning = false
                                }
                            }
                        },
                        enabled = !isRunning,
                        modifier = Modifier.fillMaxWidth().height(56.dp)
                    ) {
                        Text(if (isRunning) "در حال انجام..." else "استارت")
                    }

                    if (hasCached) {
                        Spacer(modifier = Modifier.height(12.dp))
                        OutlinedButton(
                            onClick = {
                                if (!isRunning) {
                                    isRunning = true
                                    statusText = "در حال ارسال به ریسیور..."
                                    scope.launch {
                                        val res = try {
                                            service.pushCachedToOscam { statusText = it }
                                        } catch (e: Throwable) {
                                            Result.failure(e)
                                        }
                                        statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                        refreshCacheState()
                                        isRunning = false
                                    }
                                }
                            },
                            enabled = !isRunning,
                            modifier = Modifier.fillMaxWidth().height(50.dp)
                        ) {
                            Text("ادامه ارسال به ریسیور")
                        }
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
cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/CccamAndOscamService.kt
package com.example.cccamautoupdater

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.Message
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.FormBody
import okhttp3.OkHttpClient
import okhttp3.Request
import org.jsoup.Jsoup
import java.util.concurrent.TimeUnit
import kotlin.coroutines.resume

object AppConfig {
    const val OSCAM_BASE_URL = "http://192.168.137.4:8888"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/#generator"
    const val GALAXY_LABEL = "cccamgalaxy"
    const val HUB_URL = "https://cccamhub.com/cccamfree/#generator"
    const val HUB_LABEL = "cccamhub_free"
}

private data class ScrapeOutcome(val username: String?, val debugInfo: String)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient.Builder()
        .connectTimeout(30, TimeUnit.SECONDS)
        .readTimeout(30, TimeUnit.SECONDS)
        .writeTimeout(30, TimeUnit.SECONDS)
        .build()

    private val prefs = context.getSharedPreferences("cccam_cache", Context.MODE_PRIVATE)

    fun hasCachedUsers(): Boolean =
        !prefs.getString("galaxy_user", null).isNullOrBlank() &&
            !prefs.getString("hub_user", null).isNullOrBlank()

    fun cachedSummary(): String {
        val g = prefs.getString("galaxy_user", "-") ?: "-"
        val h = prefs.getString("hub_user", "-") ?: "-"
        return "Galaxy: $g | Hub: $h"
    }

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            var gUser = prefs.getString("galaxy_user", null)
            if (gUser.isNullOrBlank()) {
                onLog("دریافت یوزرنیم از CCCamGalaxy...")
                val g = fetchUserFromSite(AppConfig.GALAXY_URL, onLog)
                gUser = g.username ?: return@withContext Result.failure(
                    IllegalStateException("یوزرنیم Galaxy پیدا نشد\n---\n${g.debugInfo}")
                )
                prefs.edit().putString("galaxy_user", gUser).apply()
            } else {
                onLog("استفاده از یوزرنیم ذخیره‌شده Galaxy: $gUser")
            }

            var hUser = prefs.getString("hub_user", null)
            if (hUser.isNullOrBlank()) {
                onLog("دریافت یوزرنیم از CCCamHub...")
                val h = fetchUserFromSite(AppConfig.HUB_URL, onLog)
                hUser = h.username ?: return@withContext Result.failure(
                    IllegalStateException("یوزرنیم Hub پیدا نشد\n---\n${h.debugInfo}")
                )
                prefs.edit().putString("hub_user", hUser).apply()
            } else {
                onLog("استفاده از یوزرنیم ذخیره‌شده Hub: $hUser")
            }

            pushCachedToOscam(onLog)
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    suspend fun pushCachedToOscam(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            val gUser = prefs.getString("galaxy_user", null)
                ?: return@withContext Result.failure(IllegalStateException("یوزرنیم Galaxy ذخیره نشده است"))
            val hUser = prefs.getString("hub_user", null)
                ?: return@withContext Result.failure(IllegalStateException("یوزرنیم Hub ذخیره نشده است"))

            onLog("ثبت ${AppConfig.GALAXY_LABEL}: $gUser")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, gUser)

            onLog("ثبت ${AppConfig.HUB_LABEL}: $hUser")
            updateOscamReaderUser(AppConfig.HUB_LABEL, hUser)

            prefs.edit().clear().apply()
            Result.success("انجام شد! Galaxy: $gUser | Hub: $hUser")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private suspend fun fetchUserFromSite(url: String, onLog: (String) -> Unit): ScrapeOutcome =
        suspendCancellableCoroutine { cont ->
            val handler = Handler(Looper.getMainLooper())
            handler.post {
                val webView = WebView(context)
                webView.settings.javaScriptEnabled = true
                webView.settings.domStorageEnabled = true
                webView.settings.setSupportMultipleWindows(true)
                webView.settings.userAgentString =
                    "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

                var lastSample = ""
                var clickStatus = "none"
                var finished = false

                fun finishOnce(outcome: ScrapeOutcome) {
                    if (!finished) {
                        finished = true
                        handler.removeCallbacksAndMessages(null)
                        webView.stopLoading()
                        webView.destroy()
                        if (cont.isActive) cont.resume(outcome)
                    }
                }

                val dumpJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code, [contenteditable]'))
                            .map(el => (el.value || el.innerText || el.textContent || '').trim())
                            .filter(v => v.length > 0);
                        return (document.body ? document.body.innerText : '') + '\n' + vals.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const els = Array.from((gen || document).querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"]'));
                        const target = els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate free cline'))
                            || els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate'));
                        if (!target) return 'NOT_FOUND';
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        const r = target.getBoundingClientRect();
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {
                            target.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window, clientX: r.left + r.width / 2, clientY: r.top + r.height / 2}));
                        });
                        try { target.click(); } catch (e) {}
                        return 'CLICKED:' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 35));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?: ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            val idx = lines.indexOfFirst { it.contains("generated", true) || it.startsWith("C:", true) }
                            lastSample = if (idx >= 0) {
                                lines.subList(idx, minOf(lines.size, idx + 6)).joinToString(" | ").take(260)
                            } else {
                                lines.takeLast(6).joinToString(" | ").take(260)
                            }
                        }
                        val user = parseUserFromText(clean)
                        if (user != null) finishOnce(ScrapeOutcome(user, "OK"))
                        else if (attempt < 12) {
                            onLog("در انتظار تولید کد... ($attempt/12)")
                            handler.postDelayed({ pollText(attempt + 1) }, 2200)
                        } else {
                            finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                        }
                    }
                }

                webView.webChromeClient = object : WebChromeClient() {
                    override fun onCreateWindow(view: WebView?, isDialog: Boolean, isUserGesture: Boolean, resultMsg: Message?): Boolean {
                        val transport = resultMsg?.obj as? WebView.WebViewTransport ?: return false
                        transport.webView = view
                        resultMsg.sendToTarget()
                        return true
                    }
                }

                webView.webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, loadedUrl: String?) {
                        handler.postDelayed({
                            if (!finished) view?.evaluateJavascript(clickJs) { r -> clickStatus = r?.removeSurrounding("\"") ?: "null" }
                        }, 1500)
                        handler.postDelayed({ pollText(1) }, 2500)
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 38_000)
                webView.loadUrl(url)
            }
        }

    private fun parseUserFromText(text: String): String? {
        Regex("""(?im)^\s*(?:user|username)\s*[:=]\s*([A-Za-z0-9._-]+)\s*$""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        Regex("""(?i)\bC:\s+\S+\s+\d+\s+([A-Za-z0-9._-]+)(?:\s+\S+)?""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        return null
    }

    private fun updateOscamReaderUser(label: String, newUser: String) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val respObj = client.newCall(Request.Builder().url(configUrl).get().build()).execute()
        respObj.use { resp ->
            if (resp.code == 500) {
                updateUserViaOscamServerFile(label, newUser)
                return
            }
            if (!resp.isSuccessful) {
                throw IllegalStateException("خطا در خواندن $label: ${resp.code}")
            }
            val html = resp.body?.string().orEmpty()
            val doc = Jsoup.parse(html)
            val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
                ?: throw IllegalStateException("فرم $label پیدا نشد")
            val formBuilder = FormBody.Builder()
            val addedNames = mutableSetOf<String>()
            var foundUser = false
            for (input in form.select("input[name]")) {
                val name = input.attr("name")
                if (name.isBlank() || name in addedNames) continue
                val type = input.attr("type").lowercase()
                when {
                    name == "user" -> {
                        formBuilder.add(name, newUser.trim())
                        addedNames.add(name)
                        foundUser = true
                    }
                    type == "checkbox" -> if (input.hasAttr("checked")) {
                        formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                        addedNames.add(name)
                    }
                    type == "radio" -> if (input.hasAttr("checked")) {
                        formBuilder.add(name, input.attr("value"))
                        addedNames.add(name)
                    }
                    type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") {
                        formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                        addedNames.add(name)
                    }
                    else -> {
                        formBuilder.add(name, input.attr("value"))
                        addedNames.add(name)
                    }
                }
            }
            for (select in form.select("select[name]")) {
                val name = select.attr("name")
                if (name.isBlank() || name in addedNames) continue
                val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
                if (opt != null) {
                    formBuilder.add(name, opt.attr("value"))
                    addedNames.add(name)
                }
            }
            if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
            if ("action" !in addedNames) formBuilder.add("action", "Save")
            val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
                if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
            }
            client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { postResp ->
                if (!postResp.isSuccessful) {
                    throw IllegalStateException("خطا در ذخیره $label: ${postResp.code}")
                }
            }
        }
    }

    private fun updateUserViaOscamServerFile(label: String, newUser: String) {
        val fileUrl = "${AppConfig.OSCAM_BASE_URL}/files.html?file=oscam.server"
        val html = client.newCall(Request.Builder().url(fileUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در باز کردن oscam.server: ${resp.code}")
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val textarea = doc.select("textarea").firstOrNull()
            ?: throw IllegalStateException("متن oscam.server پیدا نشد")
        val content = textarea.text()
        val lines = content.lines().toMutableList()
        var inTargetBlock = false
        var updated = false
        for (i in lines.indices) {
            val trimmed = lines[i].trim()
            if (trimmed.startsWith("[") && trimmed.endsWith("]")) {
                if (inTargetBlock && !updated) {
                    lines.add(i, "user = ${newUser.trim()}")
                    updated = true
                    break
                }
                inTargetBlock = false
                continue
            }
            if (trimmed.matches(Regex("""(?i)^label\s*=\s*${Regex.escape(label)}\s*$"""))) {
                inTargetBlock = true
                continue
            }
            if (inTargetBlock && trimmed.matches(Regex("""(?i)^user\s*=.*$"""))) {
                lines[i] = "user = ${newUser.trim()}"
                updated = true
                break
            }
        }
        if (inTargetBlock && !updated) {
            lines.add("user = ${newUser.trim()}")
            updated = true
        }
        if (!updated) throw IllegalStateException("بخش $label در oscam.server پیدا نشد")

        val form = textarea.parents().select("form").firstOrNull()
        val postUrl = form?.attr("action")?.ifBlank { "files.html" }?.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        } ?: "${AppConfig.OSCAM_BASE_URL}/files.html"

        val bodyBuilder = FormBody.Builder()
        val fieldName = textarea.attr("name").ifBlank { "oscam.server" }
        bodyBuilder.add(fieldName, lines.joinToString("\n"))
        if (form != null) {
            for (inp in form.select("input[name]")) {
                val n = inp.attr("name")
                if (n.isNotBlank() && n != fieldName) {
                    bodyBuilder.add(n, inp.attr("value"))
                }
            }
        }
        if (form?.select("input[name=file]")?.isEmpty() != false) {
            bodyBuilder.add("file", "oscam.server")
        }
        client.newCall(Request.Builder().url(postUrl).post(bodyBuilder.build()).build()).execute().use { saveResp ->
            if (!saveResp.isSuccessful) {
                throw IllegalStateException("خطا در ذخیره oscam.server: ${saveResp.code}")
            }
        }
    }
}
EOF
cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/CccamAndOscamService.kt
package com.example.cccamautoupdater

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.Message
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.FormBody
import okhttp3.OkHttpClient
import okhttp3.Request
import org.jsoup.Jsoup
import java.util.concurrent.TimeUnit
import kotlin.coroutines.resume

object AppConfig {
    const val OSCAM_BASE_URL = "http://192.168.137.4:8888"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/#generator"
    const val GALAXY_LABEL = "cccamgalaxy"
    const val HUB_URL = "https://cccamhub.com/cccamfree/#generator"
    const val HUB_LABEL = "cccamhub_free"
}

private data class ScrapeOutcome(val username: String?, val debugInfo: String)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient.Builder()
        .connectTimeout(30, TimeUnit.SECONDS)
        .readTimeout(30, TimeUnit.SECONDS)
        .writeTimeout(30, TimeUnit.SECONDS)
        .build()

    private val prefs = context.getSharedPreferences("cccam_cache", Context.MODE_PRIVATE)

    fun hasCachedUsers(): Boolean =
        !prefs.getString("galaxy_user", null).isNullOrBlank() &&
            !prefs.getString("hub_user", null).isNullOrBlank()

    fun cachedSummary(): String {
        val g = prefs.getString("galaxy_user", "-") ?: "-"
        val h = prefs.getString("hub_user", "-") ?: "-"
        return "Galaxy: $g | Hub: $h"
    }

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            var gUser = prefs.getString("galaxy_user", null)
            if (gUser.isNullOrBlank()) {
                onLog("دریافت یوزرنیم از CCCamGalaxy...")
                val g = fetchUserFromSite(AppConfig.GALAXY_URL, onLog)
                gUser = g.username ?: return@withContext Result.failure(
                    IllegalStateException("یوزرنیم Galaxy پیدا نشد\n---\n${g.debugInfo}")
                )
                prefs.edit().putString("galaxy_user", gUser).apply()
            } else {
                onLog("استفاده از یوزرنیم ذخیره‌شده Galaxy: $gUser")
            }

            var hUser = prefs.getString("hub_user", null)
            if (hUser.isNullOrBlank()) {
                onLog("دریافت یوزرنیم از CCCamHub...")
                val h = fetchUserFromSite(AppConfig.HUB_URL, onLog)
                hUser = h.username ?: return@withContext Result.failure(
                    IllegalStateException("یوزرنیم Hub پیدا نشد\n---\n${h.debugInfo}")
                )
                prefs.edit().putString("hub_user", hUser).apply()
            } else {
                onLog("استفاده از یوزرنیم ذخیره‌شده Hub: $hUser")
            }

            pushCachedToOscam(onLog)
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    suspend fun pushCachedToOscam(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            val gUser = prefs.getString("galaxy_user", null)
                ?: return@withContext Result.failure(IllegalStateException("یوزرنیم Galaxy ذخیره نشده است"))
            val hUser = prefs.getString("hub_user", null)
                ?: return@withContext Result.failure(IllegalStateException("یوزرنیم Hub ذخیره نشده است"))

            onLog("ثبت و فعال‌سازی ${AppConfig.GALAXY_LABEL}: $gUser")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, gUser)

            onLog("بررسی ${AppConfig.HUB_LABEL}: $hUser")
            val hubStatus = try {
                updateOscamReaderUser(AppConfig.HUB_LABEL, hUser)
                "ثبت شد"
            } catch (e: Exception) {
                if (e.message?.contains("500") == true) {
                    "خطای ۵۰۰ِ صفحه‌ی OSCam (یوزر Hub: $hUser را دستی وارد کنید)"
                } else {
                    throw e
                }
            }

            prefs.edit().clear().apply()
            Result.success("Galaxy ثبت شد ($gUser) | Hub: $hubStatus")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private suspend fun fetchUserFromSite(url: String, onLog: (String) -> Unit): ScrapeOutcome =
        suspendCancellableCoroutine { cont ->
            val handler = Handler(Looper.getMainLooper())
            handler.post {
                val webView = WebView(context)
                webView.settings.javaScriptEnabled = true
                webView.settings.domStorageEnabled = true
                webView.settings.setSupportMultipleWindows(true)
                webView.settings.userAgentString =
                    "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

                var lastSample = ""
                var clickStatus = "none"
                var finished = false

                fun finishOnce(outcome: ScrapeOutcome) {
                    if (!finished) {
                        finished = true
                        handler.removeCallbacksAndMessages(null)
                        webView.stopLoading()
                        webView.destroy()
                        if (cont.isActive) cont.resume(outcome)
                    }
                }

                val dumpJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code, [contenteditable]'))
                            .map(el => (el.value || el.innerText || el.textContent || '').trim())
                            .filter(v => v.length > 0);
                        return (document.body ? document.body.innerText : '') + '\n' + vals.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const els = Array.from((gen || document).querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"]'));
                        const target = els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate free cline'))
                            || els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate'));
                        if (!target) return 'NOT_FOUND';
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        const r = target.getBoundingClientRect();
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {
                            target.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window, clientX: r.left + r.width / 2, clientY: r.top + r.height / 2}));
                        });
                        try { target.click(); } catch (e) {}
                        return 'CLICKED:' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 35));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?: ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            val idx = lines.indexOfFirst { it.contains("generated", true) || it.startsWith("C:", true) }
                            lastSample = if (idx >= 0) {
                                lines.subList(idx, minOf(lines.size, idx + 6)).joinToString(" | ").take(260)
                            } else {
                                lines.takeLast(6).joinToString(" | ").take(260)
                            }
                        }
                        val user = parseUserFromText(clean)
                        if (user != null) finishOnce(ScrapeOutcome(user, "OK"))
                        else if (attempt < 12) {
                            onLog("در انتظار تولید کد... ($attempt/12)")
                            handler.postDelayed({ pollText(attempt + 1) }, 2200)
                        } else {
                            finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                        }
                    }
                }

                webView.webChromeClient = object : WebChromeClient() {
                    override fun onCreateWindow(view: WebView?, isDialog: Boolean, isUserGesture: Boolean, resultMsg: Message?): Boolean {
                        val transport = resultMsg?.obj as? WebView.WebViewTransport ?: return false
                        transport.webView = view
                        resultMsg.sendToTarget()
                        return true
                    }
                }

                webView.webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, loadedUrl: String?) {
                        handler.postDelayed({
                            if (!finished) view?.evaluateJavascript(clickJs) { r -> clickStatus = r?.removeSurrounding("\"") ?: "null" }
                        }, 1500)
                        handler.postDelayed({ pollText(1) }, 2500)
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 38_000)
                webView.loadUrl(url)
            }
        }

    private fun parseUserFromText(text: String): String? {
        Regex("""(?im)^\s*(?:user|username)\s*[:=]\s*([A-Za-z0-9._-]+)\s*$""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        Regex("""(?i)\bC:\s+\S+\s+\d+\s+([A-Za-z0-9._-]+)(?:\s+\S+)?""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        return null
    }

    private fun updateOscamReaderUser(label: String, newUser: String) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) {
                throw IllegalStateException("خطا در خواندن $label: ${resp.code}")
            }
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
            ?: throw IllegalStateException("فرم $label پیدا نشد")
        val formBuilder = FormBody.Builder()
        val addedNames = mutableSetOf<String>()
        var foundUser = false
        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank() || name in addedNames) continue
            val type = input.attr("type").lowercase()
            when {
                name == "user" -> {
                    formBuilder.add(name, newUser.trim())
                    addedNames.add(name)
                    foundUser = true
                }
                name == "enable" && type == "checkbox" -> {
                    formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                    addedNames.add(name)
                }
                type == "checkbox" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                    addedNames.add(name)
                }
                type == "radio" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value"))
                    addedNames.add(name)
                }
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") {
                    formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                    addedNames.add(name)
                }
                else -> {
                    formBuilder.add(name, input.attr("value"))
                    addedNames.add(name)
                }
            }
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank() || name in addedNames) continue
            val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (opt != null) {
                formBuilder.add(name, opt.attr("value"))
                addedNames.add(name)
            }
        }
        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
        if ("action" !in addedNames) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { postResp ->
            if (!postResp.isSuccessful) {
                throw IllegalStateException("خطا در ذخیره $label: ${postResp.code}")
            }
        }
    }
}
EOF
cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/CccamAndOscamService.kt
package com.example.cccamautoupdater

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.Message
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.FormBody
import okhttp3.OkHttpClient
import okhttp3.Request
import org.jsoup.Jsoup
import java.util.concurrent.TimeUnit
import kotlin.coroutines.resume

object AppConfig {
    const val OSCAM_BASE_URL = "http://192.168.137.4:8888"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/#generator"
    const val GALAXY_LABEL = "cccamgalaxy"
    const val HUB_URL = "https://cccamhub.com/cccamfree/#generator"
    const val HUB_LABEL = "cccamhub_free"
}

private data class ScrapeOutcome(val username: String?, val debugInfo: String)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient.Builder()
        .connectTimeout(30, TimeUnit.SECONDS)
        .readTimeout(30, TimeUnit.SECONDS)
        .writeTimeout(30, TimeUnit.SECONDS)
        .build()

    private val prefs = context.getSharedPreferences("cccam_cache", Context.MODE_PRIVATE)

    fun hasCachedUsers(): Boolean =
        !prefs.getString("galaxy_user", null).isNullOrBlank() &&
            !prefs.getString("hub_user", null).isNullOrBlank()

    fun cachedSummary(): String {
        val g = prefs.getString("galaxy_user", "-") ?: "-"
        val h = prefs.getString("hub_user", "-") ?: "-"
        return "Galaxy: $g | Hub: $h"
    }

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            prefs.edit().clear().apply()

            onLog("دریافت یوزرنیم از CCCamGalaxy (مودم)...")
            val g = fetchUserFromSite(AppConfig.GALAXY_URL, onLog)
            val gUser = g.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Galaxy پیدا نشد\n---\n${g.debugInfo}")
            )
            prefs.edit().putString("galaxy_user", gUser).apply()

            onLog("دریافت یوزرنیم از CCCamHub (مودم)...")
            val h = fetchUserFromSite(AppConfig.HUB_URL, onLog)
            val hUser = h.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Hub پیدا نشد\n---\n${h.debugInfo}")
            )
            prefs.edit().putString("hub_user", hUser).apply()

            pushCachedToOscam(onLog)
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    suspend fun pushCachedToOscam(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            val gUser = prefs.getString("galaxy_user", null)
                ?: return@withContext Result.failure(IllegalStateException("یوزرنیم Galaxy ذخیره نشده است"))
            val hUser = prefs.getString("hub_user", null)
                ?: return@withContext Result.failure(IllegalStateException("یوزرنیم Hub ذخیره نشده است"))

            onLog("ثبت و فعال‌سازی ${AppConfig.GALAXY_LABEL}: $gUser")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, gUser)

            onLog("بررسی ${AppConfig.HUB_LABEL}: $hUser")
            val hubStatus = try {
                updateOscamReaderUser(AppConfig.HUB_LABEL, hUser)
                "ثبت شد"
            } catch (e: Exception) {
                if (e.message?.contains("500") == true) {
                    "خطای ۵۰۰ِ صفحه‌ی OSCam (یوزر Hub: $hUser را دستی وارد کنید)"
                } else {
                    throw e
                }
            }

            prefs.edit().clear().apply()
            Result.success("Galaxy ثبت شد ($gUser) | Hub: $hubStatus")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private suspend fun fetchUserFromSite(url: String, onLog: (String) -> Unit): ScrapeOutcome =
        suspendCancellableCoroutine { cont ->
            val handler = Handler(Looper.getMainLooper())
            handler.post {
                val webView = WebView(context)
                webView.settings.javaScriptEnabled = true
                webView.settings.domStorageEnabled = true
                webView.settings.setSupportMultipleWindows(true)
                webView.settings.userAgentString =
                    "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

                var lastSample = ""
                var clickStatus = "none"
                var finished = false

                fun finishOnce(outcome: ScrapeOutcome) {
                    if (!finished) {
                        finished = true
                        handler.removeCallbacksAndMessages(null)
                        webView.stopLoading()
                        webView.destroy()
                        if (cont.isActive) cont.resume(outcome)
                    }
                }

                val dumpJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code, [contenteditable]'))
                            .map(el => (el.value || el.innerText || el.textContent || '').trim())
                            .filter(v => v.length > 0);
                        return (document.body ? document.body.innerText : '') + '\n' + vals.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const els = Array.from((gen || document).querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"]'));
                        const target = els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate free cline'))
                            || els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate'));
                        if (!target) return 'NOT_FOUND';
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        const r = target.getBoundingClientRect();
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {
                            target.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window, clientX: r.left + r.width / 2, clientY: r.top + r.height / 2}));
                        });
                        try { target.click(); } catch (e) {}
                        return 'CLICKED:' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 35));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    if (attempt == 5 || attempt == 9) {
                        webView.evaluateJavascript(clickJs) { r ->
                            clickStatus = r?.removeSurrounding("\"") ?: clickStatus
                        }
                    }
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?: ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            val idx = lines.indexOfFirst { it.contains("generated", true) || it.startsWith("C:", true) }
                            lastSample = if (idx >= 0) {
                                lines.subList(idx, minOf(lines.size, idx + 6)).joinToString(" | ").take(260)
                            } else {
                                lines.takeLast(6).joinToString(" | ").take(260)
                            }
                        }
                        val user = parseUserFromText(clean)
                        if (user != null) finishOnce(ScrapeOutcome(user, "OK"))
                        else if (attempt < 15) {
                            onLog("در انتظار تولید کد... ($attempt/15)")
                            handler.postDelayed({ pollText(attempt + 1) }, 2500)
                        } else {
                            finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                        }
                    }
                }

                webView.webChromeClient = object : WebChromeClient() {
                    override fun onCreateWindow(view: WebView?, isDialog: Boolean, isUserGesture: Boolean, resultMsg: Message?): Boolean {
                        val transport = resultMsg?.obj as? WebView.WebViewTransport ?: return false
                        transport.webView = view
                        resultMsg.sendToTarget()
                        return true
                    }
                }

                webView.webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, loadedUrl: String?) {
                        handler.postDelayed({
                            if (!finished) view?.evaluateJavascript(clickJs) { r -> clickStatus = r?.removeSurrounding("\"") ?: "null" }
                        }, 2000)
                        handler.postDelayed({ pollText(1) }, 3000)
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 50_000)
                webView.loadUrl(url)
            }
        }

    private fun parseUserFromText(text: String): String? {
        Regex("""(?im)^\s*(?:user|username)\s*[:=]\s*([A-Za-z0-9._-]+)\s*$""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        Regex("""(?i)\bC:\s+\S+\s+\d+\s+([A-Za-z0-9._-]+)(?:\s+\S+)?""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        return null
    }

    private fun updateOscamReaderUser(label: String, newUser: String) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) {
                throw IllegalStateException("خطا در خواندن $label: ${resp.code}")
            }
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
            ?: throw IllegalStateException("فرم $label پیدا نشد")
        val formBuilder = FormBody.Builder()
        val addedNames = mutableSetOf<String>()
        var foundUser = false
        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank() || name in addedNames) continue
            val type = input.attr("type").lowercase()
            when {
                name == "user" -> {
                    formBuilder.add(name, newUser.trim())
                    addedNames.add(name)
                    foundUser = true
                }
                name == "enable" && type == "checkbox" -> {
                    formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                    addedNames.add(name)
                }
                type == "checkbox" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                    addedNames.add(name)
                }
                type == "radio" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value"))
                    addedNames.add(name)
                }
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") {
                    formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                    addedNames.add(name)
                }
                else -> {
                    formBuilder.add(name, input.attr("value"))
                    addedNames.add(name)
                }
            }
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank() || name in addedNames) continue
            val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (opt != null) {
                formBuilder.add(name, opt.attr("value"))
                addedNames.add(name)
            }
        }
        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
        if ("action" !in addedNames) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { postResp ->
            if (!postResp.isSuccessful) {
                throw IllegalStateException("خطا در ذخیره $label: ${postResp.code}")
            }
        }
    }
}
EOF
cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/CccamAndOscamService.kt
package com.example.cccamautoupdater

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.Message
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.FormBody
import okhttp3.OkHttpClient
import okhttp3.Request
import org.jsoup.Jsoup
import java.util.concurrent.TimeUnit
import kotlin.coroutines.resume

object AppConfig {
    const val OSCAM_BASE_URL = "http://192.168.137.4:8888"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/#generator"
    const val GALAXY_LABEL = "cccamgalaxy"
    const val HUB_URL = "https://cccamhub.com/cccamfree/#generator"
    const val HUB_LABEL = "ccamhub_free"
}

private data class ScrapeOutcome(val username: String?, val debugInfo: String)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient.Builder()
        .connectTimeout(12, TimeUnit.SECONDS)
        .readTimeout(12, TimeUnit.SECONDS)
        .writeTimeout(12, TimeUnit.SECONDS)
        .build()

    private val prefs = context.getSharedPreferences("cccam_cache", Context.MODE_PRIVATE)

    fun hasCachedUsers(): Boolean =
        !prefs.getString("galaxy_user", null).isNullOrBlank() &&
            !prefs.getString("hub_user", null).isNullOrBlank()

    fun cachedSummary(): String {
        val g = prefs.getString("galaxy_user", "-") ?: "-"
        val h = prefs.getString("hub_user", "-") ?: "-"
        return "Galaxy: $g \vert{} Hub:$h"
    }

    fun getGalaxyUserForCopy(): String? =
        prefs.getString("galaxy_user", null)?.takeIf { it.isNotBlank() }
            ?: prefs.getString("last_galaxy_user", null)?.takeIf { it.isNotBlank() }

    fun getHubUserForCopy(): String? =
        prefs.getString("hub_user", null)?.takeIf { it.isNotBlank() }
            ?: prefs.getString("last_hub_user", null)?.takeIf { it.isNotBlank() }

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            prefs.edit().clear().apply()

            onLog("دریافت یوزرنیم از CCCamGalaxy...")
            val g = fetchUserFromSite(AppConfig.GALAXY_URL, onLog)
            val gUser = g.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Galaxy پیدا نشد\n---\n${g.debugInfo}")
            )
            prefs.edit()
                .putString("galaxy_user", gUser)
                .putString("last_galaxy_user", gUser)
                .apply()

            onLog("دریافت یوزرنیم از CCCamHub...")
            val h = fetchUserFromSite(AppConfig.HUB_URL, onLog)
            val hUser = h.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Hub پیدا نشد\n---\n${h.debugInfo}")
            )
            prefs.edit()
                .putString("hub_user", hUser)
                .putString("last_hub_user", hUser)
                .apply()

            pushCachedToOscam(onLog)
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    suspend fun pushCachedToOscam(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            val gUser = prefs.getString("galaxy_user", null)
                ?: return@withContext Result.failure(IllegalStateException("یوزرنیم Galaxy ذخیره نشده است"))
            val hUser = prefs.getString("hub_user", null)
                ?: return@withContext Result.failure(IllegalStateException("یوزرنیم Hub ذخیره نشده است"))

            onLog("ثبت و فعال‌سازی ${AppConfig.GALAXY_LABEL}:$gUser")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, gUser)

            onLog("ثبت و فعال‌سازی ${AppConfig.HUB_LABEL}:$hUser")
            val hubStatus = try {
                updateOscamReaderUser(AppConfig.HUB_LABEL, hUser)
                "ثبت شد ($hUser)"
            } catch (e: Exception) {
                if (e.message?.contains("500") == true) {
                    "خطای ۵۰۰ِ صفحه‌ی OSCam — کد Hub ($hUser) برای کپی آماده است"
                } else {
                    throw e
                }
            }

            prefs.edit().remove("galaxy_user").remove("hub_user").apply()
            Result.success("Galaxy ثبت شد ($gUser) \vert{} Hub:$hubStatus")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private suspend fun fetchUserFromSite(url: String, onLog: (String) -> Unit): ScrapeOutcome =
        suspendCancellableCoroutine { cont ->
            val handler = Handler(Looper.getMainLooper())
            handler.post {
                val webView = WebView(context)
                webView.settings.javaScriptEnabled = true
                webView.settings.domStorageEnabled = true
                webView.settings.setSupportMultipleWindows(true)
                webView.settings.userAgentString =
                    "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

                var lastSample = ""
                var clickStatus = "none"
                var finished = false

                fun finishOnce(outcome: ScrapeOutcome) {
                    if (!finished) {
                        finished = true
                        handler.removeCallbacksAndMessages(null)
                        webView.stopLoading()
                        webView.destroy()
                        if (cont.isActive) cont.resume(outcome)
                    }
                }

                val dumpJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code, [contenteditable]'))
                            .map(el => (el.value || el.innerText || el.textContent || '').trim())
                            .filter(v => v.length > 0);
                        return (document.body ? document.body.innerText : '') + '\n' + vals.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const els = Array.from((gen || document).querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"]'));
                        const target = els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate free cline'))
                            || els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate'));
                        if (!target) return 'NOT_FOUND';
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        const r = target.getBoundingClientRect();
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {
                            target.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window, clientX: r.left + r.width / 2, clientY: r.top + r.height / 2}));
                        });
                        try { target.click(); } catch (e) {}
                        return 'CLICKED:' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 35));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?:
                        cat << 'EOF' >> app/src/main/java/com/example/cccamautoupdater/CccamAndOscamService.kt
 ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            val idx = lines.indexOfFirst { it.contains("generated", true) || it.startsWith("C:", true) }
                            lastSample = if (idx >= 0) {
                                lines.subList(idx, minOf(lines.size, idx + 6)).joinToString(" | ").take(260)
                            } else {
                                lines.takeLast(6).joinToString(" | ").take(260)
                            }
                        }
                        val user = parseUserFromText(clean)
                        if (user != null) finishOnce(ScrapeOutcome(user, "OK"))
                        else if (attempt < 8) {
                            onLog("در انتظار تولید کد... ($attempt/8)")
                            handler.postDelayed({ pollText(attempt + 1) }, 1400)
                        } else {
                            finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                        }
                    }
                }

                webView.webChromeClient = object : WebChromeClient() {
                    override fun onCreateWindow(view: WebView?, isDialog: Boolean, isUserGesture: Boolean, resultMsg: Message?): Boolean {
                        val transport = resultMsg?.obj as? WebView.WebViewTransport ?: return false
                        transport.webView = view
                        resultMsg.sendToTarget()
                        return true
                    }
                }

                webView.webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, loadedUrl: String?) {
                        handler.postDelayed({
                            if (!finished) view?.evaluateJavascript(clickJs) { r -> clickStatus = r?.removeSurrounding("\"") ?: "null" }
                        }, 800)
                        handler.postDelayed({ pollText(1) }, 1200)
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 20_000)
                webView.loadUrl(url)
            }
        }

    private fun parseUserFromText(text: String): String? {
        Regex("""(?im)^\s*(?:user|username)\s*[:=]\s*([A-Za-z0-9._-]+)\s*$""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        Regex("""(?i)\bC:\s+\S+\s+\d+\s+([A-Za-z0-9._-]+)(?:\s+\S+)?""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        return null
    }

    private fun updateOscamReaderUser(label: String, newUser: String) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) {
                throw IllegalStateException("خطا در خواندن $label: ${resp.code}")
            }
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
            ?: throw IllegalStateException("فرم $label پیدا نشد")
        val formBuilder = FormBody.Builder()
        val addedNames = mutableSetOf<String>()
        var foundUser = false
        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank() || name in addedNames) continue
            val type = input.attr("type").lowercase()
            when {
                name == "user" -> {
                    formBuilder.add(name, newUser.trim())
                    addedNames.add(name)
                    foundUser = true
                }
                name == "enable" -> {
                    formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                    addedNames.add(name)
                }
                type == "checkbox" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                    addedNames.add(name)
                }
                type == "radio" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value"))
                    addedNames.add(name)
                }
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") {
                    formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                    addedNames.add(name)
                }
                else -> {
                    formBuilder.add(name, input.attr("value"))
                    addedNames.add(name)
                }
            }
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank() || name in addedNames) continue
            val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (opt != null) {
                formBuilder.add(name, opt.attr("value"))
                addedNames.add(name)
            }
        }
        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
        if ("action" !in addedNames) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { postResp ->
            if (!postResp.isSuccessful) {
                throw IllegalStateException("خطا در ذخیره $label: ${postResp.code}")
            }
        }
    }
}
EOF

cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/MainActivity.kt
package com.example.cccamautoupdater

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.Image
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.text.selection.SelectionContainer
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
                var hasCached by remember { mutableStateOf(false) }
                var cachedText by remember { mutableStateOf("") }
                var galaxyCode by remember { mutableStateOf<String?>(null) }
                var hubCode by remember { mutableStateOf<String?>(null) }
                var copiedMessage by remember { mutableStateOf<String?>(null) }
                val scope = rememberCoroutineScope()
                val service = remember { CccamAndOscamService(applicationContext) }

                fun copyText(label: String, value: String) {
                    val clipboard = getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
                    clipboard.setPrimaryClip(ClipData.newPlainText(label, value))
                    copiedMessage = "کد $value کپی شد"
                }

                fun refreshState() {
                    hasCached = service.hasCachedUsers()
                    cachedText = if (hasCached) service.cachedSummary() else ""
                    galaxyCode = service.getGalaxyUserForCopy()
                    hubCode = service.getHubUserForCopy()
                }

                LaunchedEffect(Unit) { refreshState() }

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
                    if (hasCached) {
                        Spacer(modifier = Modifier.height(6.dp))
                        Text("ذخیره‌شده: $cachedText", style = MaterialTheme.typography.bodySmall)
                    }
                    Spacer(modifier = Modifier.height(24.dp))

                    Button(
                        onClick = {
                            if (!isRunning) {
                                isRunning = true
                                copiedMessage = null
                                statusText = "در حال اجرا..."
                                scope.launch {
                                    val res = try {
                                        service.runFullUpdate { statusText = it }
                                    } catch (e: Throwable) {
                                        Result.failure(e)
                                    }
                                    statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                    refreshState()
                                    isRunning = false
                                }
                            }
                        },
                        enabled = !isRunning,
                        modifier = Modifier.fillMaxWidth().height(56.dp)
                    ) {
                        Text(if (isRunning) "در حال انجام..." else "استارت")
                    }

                    if (hasCached) {
                        Spacer(modifier = Modifier.height(12.dp))
                        OutlinedButton(
                            onClick = {
                                if (!isRunning) {
                                    isRunning = true
                                    copiedMessage = null
                                    statusText = "در حال ارسال به ریسیور..."
                                    scope.launch {
                                        val res = try {
                                            service.pushCachedToOscam { statusText = it }
                                        } catch (e: Throwable) {
                                            Result.failure(e)
                                        }
                                        statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                        refreshState()
                                        isRunning = false
                                    }
                                }
                            },
                            enabled = !isRunning,
                            modifier = Modifier.fillMaxWidth().height(50.dp)
                        ) {
                            Text("ادامه ارسال به ریسیور")
                        }
                    }

                    if (galaxyCode != null || hubCode != null) {
                        Spacer(modifier = Modifier.height(16.dp))
                        SelectionContainer {
                            Column(horizontalAlignment = Alignment.CenterHorizontally) {
                                galaxyCode?.let { g ->
                                    Text("کد Galaxy: $g", style = MaterialTheme.typography.bodyLarge)
                                }
                                hubCode?.let { h ->
                                    Text("کد Hub: $h", style = MaterialTheme.typography.bodyLarge)
                                }
                            }
                        }
                        Spacer(modifier = Modifier.height(8.dp))
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            galaxyCode?.let { g ->
                                OutlinedButton(onClick = { copyText("galaxy_user", g) }) {
                                    Text("کپی Galaxy")
                                }
                            }
                            hubCode?.let { h ->
                                OutlinedButton(onClick = { copyText("hub_user", h) }) {
                                    Text("کپی Hub")
                                }
                            }
                        }
                        copiedMessage?.let { msg ->
                            Spacer(modifier = Modifier.height(4.dp))
                            Text(msg, style = MaterialTheme.typography.bodySmall)
                        }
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
cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/CccamAndOscamService.kt
package com.example.cccamautoupdater

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.Message
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.FormBody
import okhttp3.OkHttpClient
import okhttp3.Request
import org.jsoup.Jsoup
import java.util.concurrent.TimeUnit
import kotlin.coroutines.resume

object AppConfig {
    const val OSCAM_BASE_URL = "http://192.168.137.4:8888"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/#generator"
    const val GALAXY_LABEL = "cccamgalaxy"
    const val HUB_URL = "https://cccamhub.com/cccamfree/#generator"
    const val HUB_LABEL = "ccamhub_free"
}

private data class ScrapeOutcome(val username: String?, val debugInfo: String)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient.Builder()
        .connectTimeout(12, TimeUnit.SECONDS)
        .readTimeout(12, TimeUnit.SECONDS)
        .writeTimeout(12, TimeUnit.SECONDS)
        .build()

    private val prefs = context.getSharedPreferences("cccam_cache", Context.MODE_PRIVATE)

    fun hasCachedUsers(): Boolean =
        !prefs.getString("galaxy_user", null).isNullOrBlank() &&
            !prefs.getString("hub_user", null).isNullOrBlank()

    fun cachedSummary(): String {
        val g = prefs.getString("galaxy_user", "-") ?: "-"
        val h = prefs.getString("hub_user", "-") ?: "-"
        return "Galaxy: $g | Hub: $h"
    }

    fun getGalaxyUserForCopy(): String? =
        prefs.getString("galaxy_user", null)?.takeIf { it.isNotBlank() }
            ?: prefs.getString("last_galaxy_user", null)?.takeIf { it.isNotBlank() }

    fun getHubUserForCopy(): String? =
        prefs.getString("hub_user", null)?.takeIf { it.isNotBlank() }
            ?: prefs.getString("last_hub_user", null)?.takeIf { it.isNotBlank() }

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            prefs.edit().clear().apply()

            onLog("دریافت یوزرنیم از CCCamGalaxy...")
            val g = fetchUserFromSite(AppConfig.GALAXY_URL, onLog)
            val gUser = g.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Galaxy پیدا نشد\n---\n${g.debugInfo}")
            )
            prefs.edit()
                .putString("galaxy_user", gUser)
                .putString("last_galaxy_user", gUser)
                .apply()

            onLog("دریافت یوزرنیم از CCCamHub...")
            val h = fetchUserFromSite(AppConfig.HUB_URL, onLog)
            val hUser = h.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Hub پیدا نشد\n---\n${h.debugInfo}")
            )
            prefs.edit()
                .putString("hub_user", hUser)
                .putString("last_hub_user", hUser)
                .apply()

            pushCachedToOscam(onLog)
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    suspend fun pushCachedToOscam(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            val gUser = prefs.getString("galaxy_user", null)
                ?: return@withContext Result.failure(IllegalStateException("یوزرنیم Galaxy ذخیره نشده است"))
            val hUser = prefs.getString("hub_user", null)
                ?: return@withContext Result.failure(IllegalStateException("یوزرنیم Hub ذخیره نشده است"))

            onLog("ثبت و فعال‌سازی ${AppConfig.GALAXY_LABEL}: $gUser")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, gUser)

            onLog("ثبت و فعال‌سازی ${AppConfig.HUB_LABEL}: $hUser")
            val hubStatus = try {
                updateOscamReaderUser(AppConfig.HUB_LABEL, hUser)
                "ثبت شد ($hUser)"
            } catch (e: Exception) {
                if (e.message?.contains("500") == true) {
                    "خطای ۵۰۰ِ صفحه‌ی OSCam — کد Hub ($hUser) برای کپی آماده است"
                } else {
                    throw e
                }
            }

            prefs.edit().remove("galaxy_user").remove("hub_user").apply()
            Result.success("Galaxy ثبت شد ($gUser) | Hub: $hubStatus")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private suspend fun fetchUserFromSite(url: String, onLog: (String) -> Unit): ScrapeOutcome =
        suspendCancellableCoroutine { cont ->
            val handler = Handler(Looper.getMainLooper())
            handler.post {
                val webView = WebView(context)
                webView.settings.javaScriptEnabled = true
                webView.settings.domStorageEnabled = true
                webView.settings.setSupportMultipleWindows(true)
                webView.settings.userAgentString =
                    "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

                var lastSample = ""
                var clickStatus = "none"
                var finished = false

                fun finishOnce(outcome: ScrapeOutcome) {
                    if (!finished) {
                        finished = true
                        handler.removeCallbacksAndMessages(null)
                        webView.stopLoading()
                        webView.destroy()
                        if (cont.isActive) cont.resume(outcome)
                    }
                }

                val dumpJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code, [contenteditable]'))
                            .map(el => (el.value || el.innerText || el.textContent || '').trim())
                            .filter(v => v.length > 0);
                        return (document.body ? document.body.innerText : '') + '\n' + vals.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const els = Array.from((gen || document).querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"]'));
                        const target = els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate free cline'))
                            || els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate'));
                        if (!target) return 'NOT_FOUND';
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        const r = target.getBoundingClientRect();
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {
                            target.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window, clientX: r.left + r.width / 2, clientY: r.top + r.height / 2}));
                        });
                        try { target.click(); } catch (e) {}
                        return 'CLICKED:' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 35));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?: ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            val idx = lines.indexOfFirst { it.contains("generated", true) || it.startsWith("C:", true) }
                            lastSample = if (idx >= 0) {
                                lines.subList(idx, minOf(lines.size, idx + 6)).joinToString(" | ").take(260)
                            } else {
                                lines.takeLast(6).joinToString(" | ").take(260)
                            }
                        }
                        val user = parseUserFromText(clean)
                        if (user != null) finishOnce(ScrapeOutcome(user, "OK"))
                        else if (attempt < 8) {
                            onLog("در انتظار تولید کد... ($attempt/8)")
                            handler.postDelayed({ pollText(attempt + 1) }, 1400)
                        } else {
                            finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                        }
                    }
                }

                webView.webChromeClient = object : WebChromeClient() {
                    override fun onCreateWindow(view: WebView?, isDialog: Boolean, isUserGesture: Boolean, resultMsg: Message?): Boolean {
                        val transport = resultMsg?.obj as? WebView.WebViewTransport ?: return false
                        transport.webView = view
                        resultMsg.sendToTarget()
                        return true
                    }
                }

                webView.webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, loadedUrl: String?) {
                        handler.postDelayed({
                            if (!finished) view?.evaluateJavascript(clickJs) { r -> clickStatus = r?.removeSurrounding("\"") ?: "null" }
                        }, 800)
                        handler.postDelayed({ pollText(1) }, 1200)
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 20_000)
                webView.loadUrl(url)
            }
        }

    private fun parseUserFromText(text: String): String? {
        Regex("""(?im)^\s*(?:user|username)\s*[:=]\s*([A-Za-z0-9._-]+)\s*$""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        Regex("""(?i)\bC:\s+\S+\s+\d+\s+([A-Za-z0-9._-]+)(?:\s+\S+)?""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        return null
    }

    private fun updateOscamReaderUser(label: String, newUser: String) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) {
                throw IllegalStateException("خطا در خواندن $label: ${resp.code}")
            }
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
            ?: throw IllegalStateException("فرم $label پیدا نشد")
        val formBuilder = FormBody.Builder()
        val addedNames = mutableSetOf<String>()
        var foundUser = false
        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank() || name in addedNames) continue
            val type = input.attr("type").lowercase()
            when {
                name == "user" -> {
                    formBuilder.add(name, newUser.trim())
                    addedNames.add(name)
                    foundUser = true
                }
                name == "enable" -> {
                    formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                    addedNames.add(name)
                }
                type == "checkbox" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                    addedNames.add(name)
                }
                type == "radio" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value"))
                    addedNames.add(name)
                }
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") {
                    formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                    addedNames.add(name)
                }
                else -> {
                    formBuilder.add(name, input.attr("value"))
                    addedNames.add(name)
                }
            }
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank() || name in addedNames) continue
            val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (opt != null) {
                formBuilder.add(name, opt.attr("value"))
                addedNames.add(name)
            }
        }
        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
        if ("action" !in addedNames) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { postResp ->
            if (!postResp.isSuccessful) {
                throw IllegalStateException("خطا در ذخیره $label: ${postResp.code}")
            }
        }
    }
}
EOF

cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/MainActivity.kt
package com.example.cccamautoupdater

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.Image
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.text.selection.SelectionContainer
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
                var hasCached by remember { mutableStateOf(false) }
                var cachedText by remember { mutableStateOf("") }
                var galaxyCode by remember { mutableStateOf<String?>(null) }
                var hubCode by remember { mutableStateOf<String?>(null) }
                var copiedMessage by remember { mutableStateOf<String?>(null) }
                val scope = rememberCoroutineScope()
                val service = remember { CccamAndOscamService(applicationContext) }

                fun copyText(label: String, value: String) {
                    val clipboard = getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
                    clipboard.setPrimaryClip(ClipData.newPlainText(label, value))
                    copiedMessage = "کد $value کپی شد"
                }

                fun refreshState() {
                    hasCached = service.hasCachedUsers()
                    cachedText = if (hasCached) service.cachedSummary() else ""
                    galaxyCode = service.getGalaxyUserForCopy()
                    hubCode = service.getHubUserForCopy()
                }

                LaunchedEffect(Unit) { refreshState() }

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
                    if (hasCached) {
                        Spacer(modifier = Modifier.height(6.dp))
                        Text("ذخیره‌شده: $cachedText", style = MaterialTheme.typography.bodySmall)
                    }
                    Spacer(modifier = Modifier.height(24.dp))

                    Button(
                        onClick = {
                            if (!isRunning) {
                                isRunning = true
                                copiedMessage = null
                                statusText = "در حال اجرا..."
                                scope.launch {
                                    val res = try {
                                        service.runFullUpdate { statusText = it }
                                    } catch (e: Throwable) {
                                        Result.failure(e)
                                    }
                                    statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                    refreshState()
                                    isRunning = false
                                }
                            }
                        },
                        enabled = !isRunning,
                        modifier = Modifier.fillMaxWidth().height(56.dp)
                    ) {
                        Text(if (isRunning) "در حال انجام..." else "استارت")
                    }

                    if (hasCached) {
                        Spacer(modifier = Modifier.height(12.dp))
                        OutlinedButton(
                            onClick = {
                                if (!isRunning) {
                                    isRunning = true
                                    copiedMessage = null
                                    statusText = "در حال ارسال به ریسیور..."
                                    scope.launch {
                                        val res = try {
                                            service.pushCachedToOscam { statusText = it }
                                        } catch (e: Throwable) {
                                            Result.failure(e)
                                        }
                                        statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                        refreshState()
                                        isRunning = false
                                    }
                                }
                            },
                            enabled = !isRunning,
                            modifier = Modifier.fillMaxWidth().height(50.dp)
                        ) {
                Text("ادامه ارسال به ریسیور")
                        }
                    }

                    if (galaxyCode != null || hubCode != null) {
                        Spacer(modifier = Modifier.height(16.dp))
                        SelectionContainer {
                            Column(horizontalAlignment = Alignment.CenterHorizontally) {
                                galaxyCode?.let { g ->
                                    Text("کد Galaxy: $g", style = MaterialTheme.typography.bodyLarge)
                                }
                                hubCode?.let { h ->
                                    Text("کد Hub: $h", style = MaterialTheme.typography.bodyLarge)
                                }
                            }
                        }
                        Spacer(modifier = Modifier.height(8.dp))
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            galaxyCode?.let { g ->
                                OutlinedButton(onClick = { copyText("galaxy_user", g) }) {
                                    Text("کپی Galaxy")
                                }
                            }
                            hubCode?.let { h ->
                                OutlinedButton(onClick = { copyText("hub_user", h) }) {
                                    Text("کپی Hub")
                                }
                            }
                        }
                        copiedMessage?.let { msg ->
                            Spacer(modifier = Modifier.height(4.dp))
                            Text(msg, style = MaterialTheme.typography.bodySmall)
                        }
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
cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/CccamAndOscamService.kt
package com.example.cccamautoupdater

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.Message
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.FormBody
import okhttp3.OkHttpClient
import okhttp3.Request
import org.jsoup.Jsoup
import java.util.concurrent.TimeUnit
import kotlin.coroutines.resume

object AppConfig {
    const val OSCAM_BASE_URL = "http://192.168.137.4:8888"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/#generator"
    const val GALAXY_LABEL = "cccamgalaxy"
    const val HUB_URL = "https://cccamhub.com/cccamfree/#generator"
    const val HUB_LABEL = "ccamhub_free"
}

private data class ScrapeOutcome(val username: String?, val debugInfo: String)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient.Builder()
        .connectTimeout(12, TimeUnit.SECONDS)
        .readTimeout(12, TimeUnit.SECONDS)
        .writeTimeout(12, TimeUnit.SECONDS)
        .build()

    private val prefs = context.getSharedPreferences("cccam_cache", Context.MODE_PRIVATE)

    fun hasCachedUsers(): Boolean =
        !prefs.getString("galaxy_user", null).isNullOrBlank() &&
            !prefs.getString("hub_user", null).isNullOrBlank()

    fun cachedSummary(): String {
        val g = prefs.getString("galaxy_user", "-") ?: "-"
        val h = prefs.getString("hub_user", "-") ?: "-"
        return "Galaxy: $g | Hub: $h"
    }

    fun getGalaxyUserForCopy(): String? =
        prefs.getString("galaxy_user", null)?.takeIf { it.isNotBlank() }
            ?: prefs.getString("last_galaxy_user", null)?.takeIf { it.isNotBlank() }

    fun getHubUserForCopy(): String? =
        prefs.getString("hub_user", null)?.takeIf { it.isNotBlank() }
            ?: prefs.getString("last_hub_user", null)?.takeIf { it.isNotBlank() }

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            prefs.edit().clear().apply()

            onLog("دریافت یوزرنیم از CCCamGalaxy...")
            val g = fetchUserFromSite(AppConfig.GALAXY_URL, onLog)
            val gUser = g.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Galaxy پیدا نشد\n---\n${g.debugInfo}")
            )
            prefs.edit()
                .putString("galaxy_user", gUser)
                .putString("last_galaxy_user", gUser)
                .apply()

            onLog("دریافت یوزرنیم از CCCamHub...")
            val h = fetchUserFromSite(AppConfig.HUB_URL, onLog)
            val hUser = h.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Hub پیدا نشد\n---\n${h.debugInfo}")
            )
            prefs.edit()
                .putString("hub_user", hUser)
                .putString("last_hub_user", hUser)
                .apply()

            pushCachedToOscam(onLog)
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    suspend fun pushCachedToOscam(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            val gUser = prefs.getString("galaxy_user", null)
                ?: return@withContext Result.failure(IllegalStateException("یوزرنیم Galaxy ذخیره نشده است"))
            val hUser = prefs.getString("hub_user", null)
                ?: return@withContext Result.failure(IllegalStateException("یوزرنیم Hub ذخیره نشده است"))

            onLog("ثبت و فعال‌سازی ${AppConfig.GALAXY_LABEL}: $gUser")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, gUser)

            onLog("ثبت و فعال‌سازی ${AppConfig.HUB_LABEL}: $hUser")
            val hubStatus = try {
                updateOscamReaderUser(AppConfig.HUB_LABEL, hUser)
                "ثبت شد ($hUser)"
            } catch (e: Exception) {
                if (e.message?.contains("500") == true) {
                    "خطای ۵۰۰ِ صفحه‌ی OSCam — کد Hub ($hUser) برای کپی آماده است"
                } else {
                    throw e
                }
            }

            prefs.edit().remove("galaxy_user").remove("hub_user").apply()
            Result.success("Galaxy ثبت شد ($gUser) | Hub: $hubStatus")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private suspend fun fetchUserFromSite(url: String, onLog: (String) -> Unit): ScrapeOutcome =
        suspendCancellableCoroutine { cont ->
            val handler = Handler(Looper.getMainLooper())
            handler.post {
                val webView = WebView(context)
                webView.settings.javaScriptEnabled = true
                webView.settings.domStorageEnabled = true
                webView.settings.setSupportMultipleWindows(true)
                webView.settings.userAgentString =
                    "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

                var lastSample = ""
                var clickStatus = "none"
                var finished = false

                fun finishOnce(outcome: ScrapeOutcome) {
                    if (!finished) {
                        finished = true
                        handler.removeCallbacksAndMessages(null)
                        webView.stopLoading()
                        webView.destroy()
                        if (cont.isActive) cont.resume(outcome)
                    }
                }

                val dumpJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code, [contenteditable]'))
                            .map(el => (el.value || el.innerText || el.textContent || '').trim())
                            .filter(v => v.length > 0);
                        return (document.body ? document.body.innerText : '') + '\n' + vals.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const els = Array.from((gen || document).querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"]'));
                        const target = els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate free cline'))
                            || els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate'));
                        if (!target) return 'NOT_FOUND';
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        const r = target.getBoundingClientRect();
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {
                            target.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window, clientX: r.left + r.width / 2, clientY: r.top + r.height / 2}));
                        });
                        try { target.click(); } catch (e) {}
                        return 'CLICKED:' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 35));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?: ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            val idx = lines.indexOfFirst { it.contains("generated", true) || it.startsWith("C:", true) }
                            lastSample = if (idx >= 0) {
                                lines.subList(idx, minOf(lines.size, idx + 6)).joinToString(" | ").take(260)
                            } else {
                                lines.takeLast(6).joinToString(" | ").take(260)
                            }
                        }
                        val user = parseUserFromText(clean)
                        if (user != null) finishOnce(ScrapeOutcome(user, "OK"))
                        else if (attempt < 8) {
                            onLog("در انتظار تولید کد... ($attempt/8)")
                            handler.postDelayed({ pollText(attempt + 1) }, 1400)
                        } else {
                            finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                        }
                    }
                }

                webView.webChromeClient = object : WebChromeClient() {
                    override fun onCreateWindow(view: WebView?, isDialog: Boolean, isUserGesture: Boolean, resultMsg: Message?): Boolean {
                        val transport = resultMsg?.obj as? WebView.WebViewTransport ?: return false
                        transport.webView = view
                        resultMsg.sendToTarget()
                        return true
                    }
                }

                webView.webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, loadedUrl: String?) {
                        handler.postDelayed({
                            if (!finished) view?.evaluateJavascript(clickJs) { r -> clickStatus = r?.removeSurrounding("\"") ?: "null" }
                        }, 800)
                        handler.postDelayed({ pollText(1) }, 1200)
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 20_000)
                webView.loadUrl(url)
            }
        }

    private fun parseUserFromText(text: String): String? {
        Regex("""(?im)^\s*(?:user|username)\s*[:=]\s*([A-Za-z0-9._-]+)\s*$""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        Regex("""(?i)\bC:\s+\S+\s+\d+\s+([A-Za-z0-9._-]+)(?:\s+\S+)?""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        return null
    }

    private fun updateOscamReaderUser(label: String, newUser: String) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) {
                throw IllegalStateException("خطا در خواندن $label: ${resp.code}")
            }
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
            ?: throw IllegalStateException("فرم $label پیدا نشد")
        val formBuilder = FormBody.Builder()
        val addedNames = mutableSetOf<String>()
        var foundUser = false
        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank() || name in addedNames) continue
            val type = input.attr("type").lowercase()
            when {
                name == "user" -> {
                    formBuilder.add(name, newUser.trim())
                    addedNames.add(name)
                    foundUser = true
                }
                name == "enable" -> {
                    formBuilder.add(name, "1")
                    addedNames.add(name)
                }
                type == "checkbox" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                    addedNames.add(name)
                }
                type == "radio" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value"))
                    addedNames.add(name)
                }
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") {
                    formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                    addedNames.add(name)
                }
                else -> {
                    formBuilder.add(name, input.attr("value"))
                    addedNames.add(name)
                }
            }
        }
        if ("enable" !in addedNames) {
            formBuilder.add("enable", "1")
            addedNames.add("enable")
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank() || name in addedNames) continue
            val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (opt != null) {
                formBuilder.add(name, opt.attr("value"))
                addedNames.add(name)
            }
        }
        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
        if ("action" !in addedNames) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { postResp ->
            if (!postResp.isSuccessful) {
                throw IllegalStateException("خطا در ذخیره $label: ${postResp.code}")
            }
        }

        // اطمینان از فعال ماندن ریدر در نسخه‌های قدیمی OSCam
        val enableUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label&action=Enable"
        runCatching {
            client.newCall(Request.Builder().url(enableUrl).get().build()).execute().close()
        }
    }
}
EOF
cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/CccamAndOscamService.kt
package com.example.cccamautoupdater

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.Message
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.FormBody
import okhttp3.OkHttpClient
import okhttp3.Request
import org.jsoup.Jsoup
import java.util.concurrent.TimeUnit
import kotlin.coroutines.resume

object AppConfig {
    const val OSCAM_BASE_URL = "http://192.168.137.4:8888"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/#generator"
    const val GALAXY_LABEL = "cccamgalaxy"
    const val HUB_URL = "https://cccamhub.com/cccamfree/#generator"
    const val HUB_LABEL = "ccamhub_free"
}

private data class ScrapeOutcome(val username: String?, val debugInfo: String)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient.Builder()
        .connectTimeout(12, TimeUnit.SECONDS)
        .readTimeout(12, TimeUnit.SECONDS)
        .writeTimeout(12, TimeUnit.SECONDS)
        .build()

    private val prefs = context.getSharedPreferences("cccam_cache", Context.MODE_PRIVATE)

    fun hasCachedUsers(): Boolean =
        !prefs.getString("galaxy_user", null).isNullOrBlank() &&
            !prefs.getString("hub_user", null).isNullOrBlank()

    fun cachedSummary(): String {
        val g = prefs.getString("galaxy_user", "-") ?: "-"
        val h = prefs.getString("hub_user", "-") ?: "-"
        return "Galaxy: $g | Hub: $h"
    }

    fun getGalaxyUserForCopy(): String? =
        prefs.getString("galaxy_user", null)?.takeIf { it.isNotBlank() }
            ?: prefs.getString("last_galaxy_user", null)?.takeIf { it.isNotBlank() }

    fun getHubUserForCopy(): String? =
        prefs.getString("hub_user", null)?.takeIf { it.isNotBlank() }
            ?: prefs.getString("last_hub_user", null)?.takeIf { it.isNotBlank() }

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            prefs.edit().clear().apply()

            onLog("دریافت یوزرنیم از CCCamGalaxy...")
            val g = fetchUserFromSite(AppConfig.GALAXY_URL, onLog)
            val gUser = g.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Galaxy پیدا نشد\n---\n${g.debugInfo}")
            )
            prefs.edit()
                .putString("galaxy_user", gUser)
                .putString("last_galaxy_user", gUser)
                .apply()

            onLog("دریافت یوزرنیم از CCCamHub...")
            val h = fetchUserFromSite(AppConfig.HUB_URL, onLog)
            val hUser = h.username ?: return@withContext Result.failure(
                IllegalStateException("یوزرنیم Hub پیدا نشد\n---\n${h.debugInfo}")
            )
            prefs.edit()
                .putString("hub_user", hUser)
                .putString("last_hub_user", hUser)
                .apply()

            pushCachedToOscam(onLog)
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    suspend fun pushCachedToOscam(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            val gUser = prefs.getString("galaxy_user", null)
                ?: return@withContext Result.failure(IllegalStateException("یوزرنیم Galaxy ذخیره نشده است"))
            val hUser = prefs.getString("hub_user", null)
                ?: return@withContext Result.failure(IllegalStateException("یوزرنیم Hub ذخیره نشده است"))

            onLog("ثبت و فعال‌سازی ${AppConfig.GALAXY_LABEL}: $gUser")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, gUser)

            onLog("ثبت و فعال‌سازی ${AppConfig.HUB_LABEL}: $hUser")
            val hubStatus = try {
                updateOscamReaderUser(AppConfig.HUB_LABEL, hUser)
                "ثبت شد ($hUser)"
            } catch (e: Exception) {
                if (e.message?.contains("500") == true) {
                    "خطای ۵۰۰ِ صفحه‌ی OSCam — کد Hub ($hUser) برای کپی آماده است"
                } else {
                    throw e
                }
            }

            prefs.edit().remove("galaxy_user").remove("hub_user").apply()
            Result.success("Galaxy ثبت شد ($gUser) | Hub: $hubStatus")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    suspend fun clearOscamUsers(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            onLog("پاک کردن یوزر ${AppConfig.GALAXY_LABEL}...")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, "")

            onLog("پاک کردن یوزر ${AppConfig.HUB_LABEL}...")
            updateOscamReaderUser(AppConfig.HUB_LABEL, "")

            Result.success("یوزرهای هر دو ریدر پاک و ارتباط قطع شد")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private suspend fun fetchUserFromSite(url: String, onLog: (String) -> Unit): ScrapeOutcome =
        suspendCancellableCoroutine { cont ->
            val handler = Handler(Looper.getMainLooper())
            handler.post {
                val webView = WebView(context)
                webView.settings.javaScriptEnabled = true
                webView.settings.domStorageEnabled = true
                webView.settings.setSupportMultipleWindows(true)
                webView.settings.userAgentString =
                    "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

                var lastSample = ""
                var clickStatus = "none"
                var finished = false

                fun finishOnce(outcome: ScrapeOutcome) {
                    if (!finished) {
                        finished = true
                        handler.removeCallbacksAndMessages(null)
                        webView.stopLoading()
                        webView.destroy()
                        if (cont.isActive) cont.resume(outcome)
                    }
                }

                val dumpJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code, [contenteditable]'))
                            .map(el => (el.value || el.innerText || el.textContent || '').trim())
                            .filter(v => v.length > 0);
                        return (document.body ? document.body.innerText : '') + '\n' + vals.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const els = Array.from((gen || document).querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"]'));
                        const target = els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate free cline'))
                            || els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes('generate'));
                        if (!target) return 'NOT_FOUND';
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        const r = target.getBoundingClientRect();
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {
                            target.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window, clientX: r.left + r.width / 2, clientY: r.top + r.height / 2}));
                        });
                        try { target.click(); } catch (e) {}
                        return 'CLICKED:' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 35));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?: ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            val idx = lines.indexOfFirst { it.contains("generated", true) || it.startsWith("C:", true) }
                            lastSample = if (idx >= 0) {
                                lines.subList(idx, minOf(lines.size, idx + 6)).joinToString(" | ").take(260)
                            } else {
                                lines.takeLast(6).joinToString(" | ").take(260)
                            }
                        }
                        val user = parseUserFromText(clean)
                        if (user != null) finishOnce(ScrapeOutcome(user, "OK"))
                        else if (attempt < 8) {
                            onLog("در انتظار تولید کد... ($attempt/8)")
                            handler.postDelayed({ pollText(attempt + 1) }, 1400)
                        } else {
                            finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                        }
                    }
                }

                webView.webChromeClient = object : WebChromeClient() {
                    override fun onCreateWindow(view: WebView?, isDialog: Boolean, isUserGesture: Boolean, resultMsg: Message?): Boolean {
                        val transport = resultMsg?.obj as? WebView.WebViewTransport ?: return false
                        transport.webView = view
                        resultMsg.sendToTarget()
                        return true
                    }
                }

                webView.webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, loadedUrl: String?) {
                        handler.postDelayed({
                            if (!finished) view?.evaluateJavascript(clickJs) { r -> clickStatus = r?.removeSurrounding("\"") ?: "null" }
                        }, 800)
                        handler.postDelayed({ pollText(1) }, 1200)
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 20_000)
                webView.loadUrl(url)
            }
        }

    private fun parseUserFromText(text: String): String? {
        Regex("""(?im)^\s*(?:user|username)\s*[:=]\s*([A-Za-z0-9._-]+)\s*$""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        Regex("""(?i)\bC:\s+\S+\s+\d+\s+([A-Za-z0-9._-]+)(?:\s+\S+)?""").find(text)?.groupValues?.getOrNull(1)?.let { return it }
        return null
    }

    private fun updateOscamReaderUser(label: String, newUser: String) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) {
                throw IllegalStateException("خطا در خواندن $label: ${resp.code}")
            }
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
            ?: throw IllegalStateException("فرم $label پیدا نشد")
        val formBuilder = FormBody.Builder()
        val addedNames = mutableSetOf<String>()
        var foundUser = false
        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank() || name in addedNames) continue
            val type = input.attr("type").lowercase()
            when {
                name == "user" -> {
                    formBuilder.add(name, newUser.trim())
                    addedNames.add(name)
                    foundUser = true
                }
                name == "enable" -> {
                    formBuilder.add(name, "1")
                    addedNames.add(name)
                }
                type == "checkbox" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                    addedNames.add(name)
                }
                type == "radio" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value"))
                    addedNames.add(name)
                }
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") {
                    formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                    addedNames.add(name)
                }
                else -> {
                    formBuilder.add(name, input.attr("value"))
                    addedNames.add(name)
                }
            }
        }
        if ("enable" !in addedNames) {
            formBuilder.add("enable", "1")
            addedNames.add("enable")
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank() || name in addedNames) continue
            val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (opt != null) {
                formBuilder.add(name, opt.attr("value"))
                addedNames.add(name)
            }
        }
        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
        if ("action" !in addedNames) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { postResp ->
            if (!postResp.isSuccessful) {
                throw IllegalStateException("خطا در ذخیره $label: ${postResp.code}")
            }
        }

        if (newUser.isNotBlank()) {
            val enableUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label&action=Enable"
            runCatching {
                client.newCall(Request.Builder().url(enableUrl).get().build()).execute().close()
            }
        }
    }
}
EOF

cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/MainActivity.kt
package com.example.cccamautoupdater

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.Image
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.text.selection.SelectionContainer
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
                var hasCached by remember { mutableStateOf(false) }
                var cachedText by remember { mutableStateOf("") }
                var galaxyCode by remember { mutableStateOf<String?>(null) }
                var hubCode by remember { mutableStateOf<String?>(null) }
                var copiedMessage by remember { mutableStateOf<String?>(null) }
                val scope = rememberCoroutineScope()
                val service = remember { CccamAndOscamService(applicationContext) }

                fun copyText(label: String, value: String) {
                    val clipboard = getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
                    clipboard.setPrimaryClip(ClipData.newPlainText(label, value))
                    copiedMessage = "کد $value کپی شد"
                }

                fun refreshState() {
                    hasCached = service.hasCachedUsers()
                    cachedText = if (hasCached) service.cachedSummary() else ""
                    galaxyCode = service.getGalaxyUserForCopy()
                    hubCode = service.getHubUserForCopy()
                }

                LaunchedEffect(Unit) { refreshState() }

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
                    if (hasCached) {
                        Spacer(modifier = Modifier.height(6.dp))
                        Text("ذخیره‌شده: $cachedText", style = MaterialTheme.typography.bodySmall)
                    }
                    Spacer(modifier = Modifier.height(24.dp))

                    Button(
                        onClick = {
                            if (!isRunning) {
                                isRunning = true
                                copiedMessage = null
                                statusText = "در حال اجرا..."
                                scope.launch {
                                    val res = try {
                                        service.runFullUpdate { statusText = it }
                                    } catch (e: Throwable) {
                                        Result.failure(e)
                                    }
                                    statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                    refreshState()
                                    isRunning = false
                                }
                            }
                        },
                        enabled = !isRunning,
                        modifier = Modifier.fillMaxWidth().height(56.dp)
                    ) {
                        Text(if (isRunning) "در حال انجام..." else "استارت")
                    }

                    Spacer(modifier = Modifier.height(12.dp))
                    OutlinedButton(
                        onClick = {
                            if (!isRunning) {
                                isRunning = true
                                copiedMessage = null
                                statusText = "در حال پاک کردن یوزرها..."
                                scope.launch {
                                    val res = try {
                                        service.clearOscamUsers { statusText = it }
                                    } catch (e: Throwable) {
                                        Result.failure(e)
                                    }
                                    statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                    refreshState()
                                    isRunning = false
                                }
                            }
                        },
                        enabled = !isRunning,
                        modifier = Modifier.fillMaxWidth().height(50.dp)
                    ) {
                        Text("پاک کردن یوزرها")
                    }

                    if (hasCached) {
                        Spacer(modifier = Modifier.height(12.dp))
                        OutlinedButton(
                            onClick = {
                                if (!isRunning) {
                                    isRunning = true
                                    copiedMessage = null
                                    statusText = "در حال ارسال به ریسیور..."
                                    scope.launch {
                                        val res = try {
                                            service.pushCachedToOscam { statusText = it }
                                        } catch (e: Throwable) {
                                            Result.failure(e)
                                        }
                                        statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                        refreshState()
                                        isRunning = false
                                    }
                                }
                            },
                            enabled = !isRunning,
                            modifier = Modifier.fillMaxWidth().height(50.dp)
                        ) {
                            Text("ادامه ارسال به ریسیور")
                        }
                    }

                    if (galaxyCode != null || hubCode != null) {
                        Spacer(modifier = Modifier.height(16.dp))
                        SelectionContainer {
                            Column(horizontalAlignment = Alignment.CenterHorizontally) {
                                galaxyCode?.let { g ->
                                    Text("کد Galaxy: $g", style = MaterialTheme.typography.bodyLarge)
                                }
                                hubCode?.let { h ->
                                    Text("کد Hub: $h", style = MaterialTheme.typography.bodyLarge)
                                }
                            }
                        }
                        Spacer(modifier = Modifier.height(8.dp))
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            galaxyCode?.let { g ->
                                OutlinedButton(onClick = { copyText("galaxy_user", g) }) {
                                    Text("کپی Galaxy")
                                }
                            }
                            hubCode?.let { h ->
                                OutlinedButton(onClick = { copyText("hub_user", h) }) {
                                    Text("کپی Hub")
                                }
                            }
                        }
                        copiedMessage?.let { msg ->
                            Spacer(modifier = Modifier.height(4.dp))
                            Text(msg, style = MaterialTheme.typography.bodySmall)
                        }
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
cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/CccamAndOscamService.kt
package com.example.cccamautoupdater

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.Message
import android.webkit.WebChromeClient
import android.webkit.WebView
import android.webkit.WebViewClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.FormBody
import okhttp3.OkHttpClient
import okhttp3.Request
import org.json.JSONArray
import org.json.JSONObject
import org.jsoup.Jsoup
import java.net.URI
import java.util.concurrent.TimeUnit
import kotlin.coroutines.resume

object AppConfig {
    const val OSCAM_BASE_URL = "http://192.168.137.4:8888"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/#generator"
    const val GALAXY_LABEL = "cccamgalaxy"
    const val HUB_URL = "https://cccamhub.com/cccamfree/#generator"
    const val HUB_LABEL = "ccamhub_free"
    const val IPTV_URL = "https://cccamiptv.tv/cccamfree-24h/"
    const val IPTV_LABEL = "cccamiptv"
    const val NET_URL = "https://cccam.net/freecccam"
    const val NET_LABEL = "cccamnet"
    const val PREMIUM_URL = "https://cccam-premium.pro/free-cccam/"
    const val PREMIUM_LABEL = "cccampremium"
}

data class ServerSource(
    val id: String,
    val label: String,
    val url: String
)

data class OscamLineData(
    val device: String?,
    val user: String?,
    val password: String?,
    val group: String = "1",
    val cccVersion: String = "2.3.0",
    val cccMaxHops: String = "2",
    val cccKeepAlive: String = "1"
)

private data class ScrapeOutcome(val data: OscamLineData?, val debugInfo: String)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient.Builder()
        .connectTimeout(12, TimeUnit.SECONDS)
        .readTimeout(12, TimeUnit.SECONDS)
        .writeTimeout(12, TimeUnit.SECONDS)
        .build()

    private val prefs = context.getSharedPreferences("cccam_cache", Context.MODE_PRIVATE)

    fun getServers(): List<ServerSource> {
        val raw = prefs.getString("servers_json", null)
        if (!raw.isNullOrBlank()) {
            runCatching {
                val arr = JSONArray(raw)
                val list = mutableListOf<ServerSource>()
                for (i in 0 until arr.length()) {
                    val obj = arr.getJSONObject(i)
                    val id = obj.optString("id")
                    val label = obj.optString("label")
                    val url = obj.optString("url")
                    if (id.isNotBlank() && label.isNotBlank() && url.isNotBlank()) {
                        list.add(ServerSource(id, label, url))
                    }
                }
                if (list.isNotEmpty()) return list
            }
        }
        val defaults = defaultServers()
        saveServers(defaults)
        return defaults
    }

    private fun defaultServers(): List<ServerSource> = listOf(
        ServerSource("galaxy", AppConfig.GALAXY_LABEL, AppConfig.GALAXY_URL),
        ServerSource("hub", AppConfig.HUB_LABEL, AppConfig.HUB_URL),
        ServerSource("iptv", AppConfig.IPTV_LABEL, AppConfig.IPTV_URL),
        ServerSource("net", AppConfig.NET_LABEL, AppConfig.NET_URL),
        ServerSource("premium", AppConfig.PREMIUM_LABEL, AppConfig.PREMIUM_URL)
    )

    private fun saveServers(list: List<ServerSource>) {
        val arr = JSONArray()
        list.forEach { s ->
            arr.put(JSONObject().apply {
                put("id", s.id)
                put("label", s.label)
                put("url", s.url)
            })
        }
        prefs.edit().putString("servers_json", arr.toString()).apply()
    }

    private fun getScrapedMap(): JSONObject {
        val raw = prefs.getString("scraped_map_json", null) ?: return JSONObject()
        return runCatching { JSONObject(raw) }.getOrDefault(JSONObject())
    }

    private fun saveScrapedData(serverId: String, data: OscamLineData) {
        val map = getScrapedMap()
        map.put(serverId, JSONObject().apply {
            put("device", data.device ?: JSONObject.NULL)
            put("user", data.user ?: JSONObject.NULL)
            put("password", data.password ?: JSONObject.NULL)
            put("group", data.group)
            put("cccVersion", data.cccVersion)
            put("cccMaxHops", data.cccMaxHops)
            put("cccKeepAlive", data.cccKeepAlive)
        })
        prefs.edit().putString("scraped_map_json", map.toString()).apply()
    }

    private fun getScrapedData(serverId: String): OscamLineData? {
        val map = getScrapedMap()
        val obj = map.optJSONObject(serverId) ?: return null
        val device = obj.optString("device", "").takeIf { it.isNotBlank() && it != "null" }
        val user = obj.optString("user", "").takeIf { it.isNotBlank() && it != "null" }
        val password = obj.optString("password", "").takeIf { it.isNotBlank() && it != "null" }
        if (device == null && user == null && password == null) return null
        return OscamLineData(
            device = device,
            user = user,
            password = password,
            group = obj.optString("group", "1").ifBlank { "1" },
            cccVersion = obj.optString("cccVersion", "2.3.0").ifBlank { "2.3.0" },
            cccMaxHops = obj.optString("cccMaxHops", "2").ifBlank { "2" },
            cccKeepAlive = obj.optString("cccKeepAlive", "1").ifBlank { "1" }
        )
    }

    fun hasPendingOrCached(): Boolean {
        val servers = getServers()
        if (servers.isEmpty()) return false
        return servers.any { getScrapedData(it.id) != null }
    }

    fun cachedSummary(): String {
        val servers = getServers()
        val doneCount = servers.count { getScrapedData(it.id) != null }
        return "$doneCount از ${servers.size} سرور آماده ارسال"
    }

    fun getGalaxyUserForCopy(): String? = getScrapedData("galaxy")?.user
        ?: prefs.getString("last_galaxy_user", null)?.takeIf { it.isNotBlank() }

    fun getHubUserForCopy(): String? = getScrapedData("hub")?.user
        ?: prefs.getString("last_hub_user", null)?.takeIf { it.isNotBlank() }

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        prefs.edit().remove("scraped_map_json").apply()
        continueUpdate(onLog)
    }

    suspend fun continueUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            val servers = getServers()
            if (servers.isEmpty()) {
                return@withContext Result.failure(IllegalStateException("لیست سرورها خالی است"))
            }

            val failedList = mutableListOf<String>()
            for (srv in servers) {
                val existing = getScrapedData(srv.id)
                if (existing != null) {
                    onLog("${srv.label} قبلاً دریافت شده است.")
                    continue
                }
                onLog("دریافت اطلاعات OSCam از ${srv.label}...")
                val outcome = fetchFromSite(srv.url, onLog)
                if (outcome.data != null) {
                    saveScrapedData(srv.id, outcome.data)
                    if (srv.id == "galaxy" && !outcome.data.user.isNullOrBlank()) {
                        prefs.edit().putString("last_galaxy_user", outcome.data.user).apply()
                    }
                    if (srv.id == "hub" && !outcome.data.user.isNullOrBlank()) {
                        prefs.edit().putString("last_hub_user", outcome.data.user).apply()
                    }
                    onLog("${srv.label} دریافت شد (${outcome.data.user ?: outcome.data.device ?: "OK"})")
                } else {
                    failedList.add("${srv.label}: ${outcome.debugInfo}")
                    onLog("ناموفق در ${srv.label} — می‌توانید نت را عوض کرده و ادامه دهید")
                }
            }

            pushCachedToOscam(onLog, partialFailures = failedList)
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    suspend fun pushCachedToOscam(
        onLog: (String) -> Unit,
        partialFailures: List<String> = emptyList()
    ): Result<String> = withContext(Dispatchers.IO) {
        try {
            val servers = getServers()
            val okLabels = mutableListOf<String>()
            val errLabels = mutableListOf<String>()

            for (srv in servers) {
                val data = getScrapedData(srv.id) ?: continue
                onLog("اعمال تنظیمات در ریدر ${srv.label}...")
                try {
                    ensureReaderExists(srv.label)
                    updateOscamReaderFields(srv.label, data)
                    okLabels.add("${srv.label}(${data.user ?: "-"})")
                } catch (e: Exception) {
                    errLabels.add("${srv.label}: ${e.message}")
                }
            }

            if (okLabels.isEmpty() && (partialFailures.isNotEmpty() || errLabels.isNotEmpty())) {
                val detail = (partialFailures + errLabels).joinToString("\n")
                return@withContext Result.failure(IllegalStateException(detail))
            }

            // پاک کردن آیتم‌های موفق‌شده تا در ادامه فقط ناقص‌ها بمانند
            val map = getScrapedMap()
            okLabels.forEach { entry ->
                val lbl = entry.substringBefore("(")
                servers.firstOrNull { it.label == lbl }?.let { map.remove(it.id) }
            }
            prefs.edit().putString("scraped_map_json", map.toString()).apply()

            val summary = buildString {
                if (okLabels.isNotEmpty()) append("ثبت شد: ${okLabels.joinToString(" | ")}")
                if (partialFailures.isNotEmpty() || errLabels.isNotEmpty()) {
                    if (isNotEmpty()) append("\n")
                    append("باقی‌مانده/خطا: ${(partialFailures + errLabels).size} مورد")
                }
            }
            Result.success(summary.ifBlank { "عملیات انجام شد" })
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    suspend fun clearOscamUsers(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            val labels = getServers().map { it.label }
            for (lbl in labels) {
                onLog("پاک کردن یوزر $lbl...")
                clearSingleReaderUser(lbl)
            }
            Result.success("یوزرهای ریدرها پاک و ارتباط قطع شد")
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    suspend fun addServerAndReader(urlInput: String, customLabelInput: String, onLog: (String) -> Unit): Result<String> =
        withContext(Dispatchers.IO) {
            try {
                val cleanUrl = urlInput.trim()
                if (!cleanUrl.startsWith("http")) {
                    return@withContext Result.failure(IllegalArgumentException("آدرس سایت باید با http یا https شروع شود"))
                }
                val label = customLabelInput.trim().ifBlank { deriveLabelFromUrl(cleanUrl) }
                    .replace(Regex("[^A-Za-z0-9_-]"), "_")
                    .trim('_')
                    .ifBlank { "custom_reader" }

                onLog("دریافت اطلاعات از سایت جدید...")
                val outcome = fetchFromSite(cleanUrl, onLog)
                val data = outcome.data ?: return@withContext Result.failure(
                    IllegalStateException("اطلاعاتی از سایت پیدا نشد (${outcome.debugInfo})")
                )

                onLog("ساخت و فعال‌سازی ریدر $label...")
                ensureReaderExists(label)
                updateOscamReaderFields(label, data)

                val servers = getServers().toMutableList()
                val id = label.lowercase()
                servers.removeAll { it.id == id || it.label.equals(label, true) }
                servers.add(ServerSource(id, label, cleanUrl))
                saveServers(servers)

                Result.success("سایت اضافه و ریدر $label فعال شد")
            } catch (e: Exception) {
                Result.failure(e)
            }
        }

    suspend fun removeServerAndReader(queryInput: String, onLog: (String) -> Unit): Result<String> =
        withContext(Dispatchers.IO) {
            try {
                val q = queryInput.trim().lowercase()
                if (q.isBlank()) {
                    return@withContext Result.failure(IllegalArgumentException("آدرس یا نام سایت را وارد کنید"))
                }
                val servers = getServers().toMutableList()
                val matched = servers.filter {
                    it.url.lowercase().contains(q) ||
                        it.label.lowercase().contains(q) ||
                        it.id.lowercase().contains(q)
                }
                val targetLabel = matched.firstOrNull()?.label ?: q.replace(Regex("[^A-Za-z0-9_-]"), "_")
                onLog("حذف ریدر $targetLabel از OSCam...")
                deleteOscamReader(targetLabel)

                servers.removeAll { it in matched || it.label.equals(targetLabel, true) }
                saveServers(servers)

                val map = getScrapedMap()
                matched.forEach { map.remove(it.id) }
                prefs.edit().putString("scraped_map_json", map.toString()).apply()

                Result.success("ریدر $targetLabel و سایت مربوطه حذف شدند")
            } catch (e: Exception) {
                Result.failure(e)
            }
        }

    suspend fun fetchPluginStatus(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            onLog("بررسی وضعیت ریدرها در OSCam...")
            val labels = getServers().map { it.label }
            val statuses = mutableListOf<String>()
            for (lbl in labels) {
                val state = runCatching {
                    val html = client.newCall(
                        Request.Builder().url("${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$lbl").get().build()
                    ).execute().use { resp ->
                        if (!resp.isSuccessful) "خطا ${resp.code}" else resp.body?.string().orEmpty()
                    }
                    if (html.startsWith("خطا")) {
                        html
                    } else {
                        val doc = Jsoup.parse(html)
                        val enabled = doc.select("input[name=enable]").firstOrNull()?.hasAttr("checked") == true
                        val userVal = doc.select("input[name=user]").firstOrNull()?.attr("value").orEmpty()
                        val activeStr = if (enabled) "ON" else "OFF"
                        val userStr = if (userVal.isBlank()) "خالی" else userVal
                        "$activeStr ($userStr)"
                    }
                }.getOrElse { "نامشخص" }
                statuses.add("$lbl: $state")
            }
            Result.success(statuses.joinToString(" | "))
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    private fun deriveLabelFromUrl(url: String): String {
        val host = runCatching { URI(url).host.orEmpty() }.getOrDefault("")
        return host.removePrefix("www.")
            .substringBefore(".")
            .ifBlank { "reader" }
    }

    @SuppressLint("SetJavaScriptEnabled")
    private suspend fun fetchFromSite(url: String, onLog: (String) -> Unit): ScrapeOutcome =
        suspendCancellableCoroutine { cont ->
            val handler = Handler(Looper.getMainLooper())
            handler.post {
                val webView = WebView(context)
                webView.settings.javaScriptEnabled = true
                webView.settings.domStorageEnabled = true
                webView.settings.setSupportMultipleWindows(true)
                webView.settings.userAgentString =
                    "Mozilla/5.0 (Linux; Android 13) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

                var lastSample = ""
                var clickStatus = "none"
                var finished = false

                fun finishOnce(outcome: ScrapeOutcome) {
                    if (!finished) {
                        finished = true
                        handler.removeCallbacksAndMessages(null)
                        webView.stopLoading()
                        webView.destroy()
                        if (cont.isActive) cont.resume(outcome)
                    }
                }

                val dumpJs = """
                    (function() {
                        const tabs = Array.from(document.querySelectorAll('button, a, [role="tab"], [role="button"]'));
                        const oscamTab = tabs.find(el => (el.innerText || '').trim().toUpperCase() === 'OSCAM');
                        if (oscamTab) {
                            try { oscamTab.click(); } catch (e) {}
                        }
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code, [contenteditable]'))
                            .map(el => (el.value || el.innerText || el.textContent || '').trim())
                            .filter(v => v.length > 0);
                        return (document.body ? document.body.innerText : '') + '\n' + vals.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const gen = document.getElementById('generator');
                        if (gen) gen.scrollIntoView({behavior: 'instant', block: 'center'});
                        const els = Array.from((gen || document).querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"]'));
                        const matchers = ['generate free cline', 'show my active cccam line', 'get my free c-line', 'generate'];
                        let target = null;
                        for (const m of matchers) {
                            target = els.find(el => (el.innerText || el.value || '').trim().toLowerCase().includes(m));
                            if (target) break;
                        }
                        if (!target) return 'NOT_FOUND';
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        const r = target.getBoundingClientRect();
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {
                            target.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window, clientX: r.left + r.width / 2, clientY: r.top + r.height / 2}));
                        });
                        try { target.click(); } catch (e) {}
                        return 'CLICKED:' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 35));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?: ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            val idx = lines.indexOfFirst {
                                it.contains("device", true) || it.contains("generated", true) || it.startsWith("C:", true)
                            }
                            lastSample = if (idx >= 0) {
                                lines.subList(idx, minOf(lines.size, idx + 6)).joinToString(" | ").take(260) } else {
                                lines.takeLast(6).joinToString(" | ").take(260)
                            }
                        }
                        val parsed = parseOscamData(clean)
                        if (parsed != null && (parsed.user != null || parsed.device != null)) {
                            finishOnce(ScrapeOutcome(parsed, "OK"))
                        } else if (attempt < 9) {
                            onLog("در انتظار دریافت اطلاعات... ($attempt/9)")
                            handler.postDelayed({ pollText(attempt + 1) }, 1400)
                        } else {
                            finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                        }
                    }
                }

                webView.webChromeClient = object : WebChromeClient() {
                    override fun onCreateWindow(view: WebView?, isDialog: Boolean, isUserGesture: Boolean, resultMsg: Message?): Boolean {
                        val transport = resultMsg?.obj as? WebView.WebViewTransport ?: return false
                        transport.webView = view
                        resultMsg.sendToTarget()
                        return true
                    }
                }

                webView.webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, loadedUrl: String?) {
                        handler.postDelayed({
                            if (!finished) view?.evaluateJavascript(clickJs) { r -> clickStatus = r?.removeSurrounding("\"") ?: "null" }
                        }, 800)
                        handler.postDelayed({ pollText(1) }, 1300)
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 22_000)
                webView.loadUrl(url)
            }
        }

    private fun parseOscamData(text: String): OscamLineData? {
        val deviceMatch = Regex("""(?im)^\s*device\s*=\s*([^\s#;]+(?:\s*,\s*\d+|\s*:\s*\d+)?)\s*$""").find(text)
        val userMatch = Regex("""(?im)^\s*user\s*=\s*([A-Za-z0-9._-]+)\s*$""").find(text)
            ?: Regex("""(?im)^\s*(?:user|username)\s*[:=]\s*([A-Za-z0-9._-]+)\s*$""").find(text)
        val passMatch = Regex("""(?im)^\s*password\s*=\s*([A-Za-z0-9._-]+)\s*$""").find(text)

        var device = deviceMatch?.groupValues?.getOrNull(1)?.replace(Regex("\\s*,\\s*"), ",")?.trim()
        var user = userMatch?.groupValues?.getOrNull(1)?.trim()
        var password = passMatch?.groupValues?.getOrNull(1)?.trim()

        if (device == null || user == null || password == null) {
            val cLine = Regex("""(?i)\bC:\s+(\S+)\s+(\d+)\s+([A-Za-z0-9._-]+)(?:\s+([A-Za-z0-9._-]+))?""").find(text)
            if (cLine != null) {
                val host = cLine.groupValues[1]
                val port = cLine.groupValues[2]
                val cUser = cLine.groupValues[3]
                val cPass = cLine.groupValues.getOrNull(4)?.takeIf { it.isNotBlank() }
                if (device == null) device = "$host,$port"
                if (user == null) user = cUser
                if (password == null && cPass != null) password = cPass
            }
        }

        if (device == null && user == null && password == null) return null

        val group = Regex("""(?im)^\s*group\s*=\s*([0-9]+)\s*$""").find(text)?.groupValues?.getOrNull(1) ?: "1"
        val ver = Regex("""(?im)^\s*cccversion\s*=\s*([0-9.]+)\s*$""").find(text)?.groupValues?.getOrNull(1) ?: "2.3.0"
        val hops = Regex("""(?im)^\s*cccmaxhops\s*=\s*([0-9]+)\s*$""").find(text)?.groupValues?.getOrNull(1) ?: "2"
        val keepAlive = Regex("""(?im)^\s*ccckeepalive\s*=\s*([01])\s*$""").find(text)?.groupValues?.getOrNull(1) ?: "1"

        return OscamLineData(
            device = device,
            user = user,
            password = password,
            group = group,
            cccVersion = ver,
            cccMaxHops = hops,
            cccKeepAlive = keepAlive
        )
    }

    private fun ensureReaderExists(label: String) {
        val checkUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val exists = runCatching {
            client.newCall(Request.Builder().url(checkUrl).get().build()).execute().use { resp ->
                if (!resp.isSuccessful) return@use false
                val html = resp.body?.string().orEmpty()
                Jsoup.parse(html).select("form").any { it.select("input[name=user]").isNotEmpty() }
            }
        }.getOrDefault(false)

        if (exists) return

        val readersHtml = client.newCall(
            Request.Builder().url("${AppConfig.OSCAM_BASE_URL}/readers.html").get().build()
        ).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در باز کردن تب Readers: ${resp.code}")
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(readersHtml)
        val addForm = doc.select("form").firstOrNull { form ->
            form.select("input[name=label], input[name*=label], select[name*=protocol], select[name=protocol]").isNotEmpty()
        } ?: doc.select("form").firstOrNull()

        if (addForm != null) {
            val builder = FormBody.Builder()
            var addedLabel = false
            for (input in addForm.select("input[name]")) {
                val n = input.attr("name")
                if (n.isBlank()) continue
                if (n.equals("label", true) || n.contains("label", true)) {
                    builder.add(n, label)
                    addedLabel = true
                } else if (input.attr("type").equals("hidden", true) || input.hasAttr("checked")) {
                    builder.add(n, input.attr("value"))
                }
            }
            for (sel in addForm.select("select[name]")) {
                val n = sel.attr("name")
                if (n.isBlank()) continue
                val ccOpt = sel.select("option").firstOrNull {
                    it.attr("value").equals("cccam", true) || it.text().contains("cccam", true)
                } ?: sel.select("option[selected]").firstOrNull() ?: sel.select("option").firstOrNull()
                if (ccOpt != null) builder.add(n, ccOpt.attr("value"))
            }
            if (!addedLabel) builder.add("label", label)
            builder.add("protocol", "cccam")
            builder.add("action", "Add")

            val actionAttr = addForm.attr("action").ifBlank { "readers.html" }
            val postUrl = if (actionAttr.startsWith("http")) actionAttr else "${AppConfig.OSCAM_BASE_URL}/${actionAttr.removePrefix("/")}"
            client.newCall(Request.Builder().url(postUrl).post(builder.build()).build()).execute().close()
        } else {
            val fallbackUrl = "${AppConfig.OSCAM_BASE_URL}/readers.html?label=$label&protocol=cccam&action=Add"
            client.newCall(Request.Builder().url(fallbackUrl).get().build()).execute().close()
        }
    }

    private fun deleteOscamReader(label: String) {
        val delUrl = "${AppConfig.OSCAM_BASE_URL}/readers.html?label=$label&action=Delete"
        client.newCall(Request.Builder().url(delUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful && resp.code != 404) {
                throw IllegalStateException("خطا در حذف ریدر $label: ${resp.code}")
            }
        }
    }

    private fun clearSingleReaderUser(label: String) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) return
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() } ?: return
        val formBuilder = FormBody.Builder()
        val addedNames = mutableSetOf<String>()

        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank() || name in addedNames) continue
            val type = input.attr("type").lowercase()
            when {
                name == "user" -> {
                    formBuilder.add(name, "")
                    addedNames.add(name)
                }
                type == "checkbox" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                    addedNames.add(name)
                }
                type == "radio" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value"))
                    addedNames.add(name)
                }
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") {
                    formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                    addedNames.add(name)
                }
                else -> {
                    formBuilder.add(name, input.attr("value"))
                    addedNames.add(name)
                }
            }
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank() || name in addedNames) continue
            val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (opt != null) {
                formBuilder.add(name, opt.attr("value"))
                addedNames.add(name)
            }
        }
        if ("action" !in addedNames) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().close()
    }

    private fun updateOscamReaderFields(label: String, data: OscamLineData) {
        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) {
                throw IllegalStateException("خطا در خواندن $label: ${resp.code}")
            }
            resp.body?.string().orEmpty()
        }
        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
            ?: throw IllegalStateException("فرم $label پیدا نشد")
        val formBuilder = FormBody.Builder()
        val addedNames = mutableSetOf<String>()
        var foundUser = false

        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank() || name in addedNames) continue
            val type = input.attr("type").lowercase()
            when {
                name == "user" -> {
                    formBuilder.add(name, data.user?.trim().orEmpty())
                    addedNames.add(name)
                    foundUser = true
                }
                name == "password" && data.password != null -> {
                    formBuilder.add(name, data.password.trim())
                    addedNames.add(name)
                }
                name == "device" && data.device != null -> {
                    formBuilder.add(name, data.device.trim())
                    addedNames.add(name)
                }
                name == "group" -> {
                    formBuilder.add(name, input.attr("value").ifBlank { data.group })
                    addedNames.add(name)
                }
                name == "cccmaxhops" -> {
                    formBuilder.add(name, input.attr("value").ifBlank { data.cccMaxHops })
                    addedNames.add(name)
                }
                name == "ccckeepalive" || name == "enable" -> {
                    formBuilder.add(name, "1")
                    addedNames.add(name)
                }
                type == "checkbox" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                    addedNames.add(name)
                }
                type == "radio" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value"))
                    addedNames.add(name)
                }
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") {
                    formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                    addedNames.add(name)
                }
                else -> {
                    formBuilder.add(name, input.attr("value"))
                    addedNames.add(name)
                }
            }
        }
        if ("enable" !in addedNames) {
            formBuilder.add("enable", "1")
            addedNames.add("enable")
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank() || name in addedNames) continue
            if (name == "cccversion") {
                val targetOpt = select.select("option").firstOrNull {
                    it.attr("value").contains(data.cccVersion) || it.text().contains(data.cccVersion)
                } ?: select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
                if (targetOpt != null) {
                    formBuilder.add(name, targetOpt.attr("value"))
                    addedNames.add(name)
                }
            } else {
                val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
                if (opt != null) {
                    formBuilder.add(name, opt.attr("value"))
                    addedNames.add(name)
                }
            }
        }
        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
        if ("action" !in addedNames) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { postResp ->
            if (!postResp.isSuccessful) {
                throw IllegalStateException("خطا در ذخیره $label: ${postResp.code}")
            }
        }

        if (!data.user.isNullOrBlank()) {
            val enableUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label&action=Enable"
            runCatching {
                client.newCall(Request.Builder().url(enableUrl).get().build()).execute().close()
            }
        }
    }
}
EOF
 cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/MainActivity.kt
package com.example.cccamautoupdater

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.Image
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.text.selection.SelectionContainer
import androidx.compose.foundation.verticalScroll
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
                var pluginStatusText by remember { mutableStateOf("وضعیت بررسی نشده است") }
                var hasPending by remember { mutableStateOf(false) }
                var cachedText by remember { mutableStateOf("") }
                var galaxyCode by remember { mutableStateOf<String?>(null) }
                var hubCode by remember { mutableStateOf<String?>(null) }
                var copiedMessage by remember { mutableStateOf<String?>(null) }
                var newSiteUrl by remember { mutableStateOf("") }
                var newSiteLabel by remember { mutableStateOf("") }
                var removeQuery by remember { mutableStateOf("") }

                val scope = rememberCoroutineScope()
                val service = remember { CccamAndOscamService(applicationContext) }
                val scrollState = rememberScrollState()

                fun copyText(label: String, value: String) {
                    val clipboard = getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
                    clipboard.setPrimaryClip(ClipData.newPlainText(label, value))
                    copiedMessage = "کد $value کپی شد"
                }

                fun refreshState() {
                    hasPending = service.hasPendingOrCached()
                    cachedText = if (hasPending) service.cachedSummary() else ""
                    galaxyCode = service.getGalaxyUserForCopy()
                    hubCode = service.getHubUserForCopy()
                }

                fun refreshPluginStatus() {
                    scope.launch {
                        val res = try {
                            service.fetchPluginStatus { statusText = it }
                        } catch (e: Throwable) {
                            Result.failure(e)
                        }
                        pluginStatusText = res.fold(
                            onSuccess = { it },
                            onFailure = { "خطای وضعیت: ${it.message}" }
                        )
                    }
                }

                LaunchedEffect(Unit) {
                    refreshState()
                    refreshPluginStatus()
                }

                Column(
                    modifier = Modifier
                        .fillMaxSize()
                        .verticalScroll(scrollState)
                        .padding(20.dp),
                    verticalArrangement = Arrangement.Top,
                    horizontalAlignment = Alignment.CenterHorizontally
                ) {
                    Image(
                        painter = painterResource(id = R.drawable.ic_cccam_logo),
                        contentDescription = null,
                        modifier = Modifier.size(72.dp)
                    )
                    Spacer(modifier = Modifier.height(8.dp))
                    Text("آپدیت خودکار CCcam", style = MaterialTheme.typography.headlineSmall)
                    Spacer(modifier = Modifier.height(4.dp))
                    Text("ریسیور: ${AppConfig.OSCAM_BASE_URL}", style = MaterialTheme.typography.bodyMedium)

                    Spacer(modifier = Modifier.height(10.dp))
                    Card(modifier = Modifier.fillMaxWidth()) {
                        Column(modifier = Modifier.padding(12.dp)) {
                            Row(
                                modifier = Modifier.fillMaxWidth(),
                                horizontalArrangement = Arrangement.SpaceBetween,
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                Text("استاتوس ریدرها / پلاگین", style = MaterialTheme.typography.titleSmall)
                                OutlinedButton(
                                    onClick = { if (!isRunning) refreshPluginStatus() },
                                    enabled = !isRunning
                                ) {
                                    Text("بروزرسانی وضعیت")
                                }
                            }
                            Spacer(modifier = Modifier.height(6.dp))
                            Text(pluginStatusText, style = MaterialTheme.typography.bodySmall)
                        }
                    }

                    if (hasPending) {
                        Spacer(modifier = Modifier.height(8.dp))
                        Text("پیشرفت نیمه‌تمام: $cachedText", style = MaterialTheme.typography.bodySmall)
                    }

                    Spacer(modifier = Modifier.height(14.dp))

                    Button(
                        onClick = {
                            if (!isRunning) {
                                isRunning = true
                                copiedMessage = null
                                statusText = "در حال اجرا..."
                                scope.launch {
                                    val res = try {
                                        service.runFullUpdate { statusText = it }
                                    } catch (e: Throwable) {
                                        Result.failure(e)
                                    }
                                    statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                    refreshState()
                                    refreshPluginStatus()
                                    isRunning = false
                                }
                            }
                        },
                        enabled = !isRunning,
                        modifier = Modifier.fillMaxWidth().height(52.dp)
                    ) {
                        Text(if (isRunning) "در حال انجام..." else "استارت (آپدیت کامل)")
                    }

                    if (hasPending) {
                        Spacer(modifier = Modifier.height(10.dp))
                        OutlinedButton(
                            onClick = {
                                if (!isRunning) {
                                    isRunning = true
                                    copiedMessage = null
                                    statusText = "در حال ادامه از مرحله قبل..."
                                    scope.launch {
                                        val res = try {
                                            service.continueUpdate { statusText = it }
                                        } catch (e: Throwable) {
                                            Result.failure(e)
                                        }
                                        statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                        refreshState()
                                        refreshPluginStatus()
                                        isRunning = false
                                    }
                                }
                            },
                            enabled = !isRunning,
                            modifier = Modifier.fillMaxWidth().height(48.dp)
                        ) {
                            Text("ادامه از مرحله قبل (پس از تغییر نت)")
                        }
                    }

                    Spacer(modifier = Modifier.height(10.dp))
                    OutlinedButton(
                        onClick = {
                            if (!isRunning) {
                                isRunning = true
                                copiedMessage = null
                                statusText = "در حال پاک کردن یوزرها..."
                                scope.launch {
                                    val res = try {
                                        service.clearOscamUsers { statusText = it }
                                    } catch (e: Throwable) {
                                        Result.failure(e)
                                    }
                                    statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                    refreshState()
                                    refreshPluginStatus()
                                    isRunning = false
                                }
                            }
                        },
                        enabled = !isRunning,
                        modifier = Modifier.fillMaxWidth().height(48.dp)
                    ) {
                        Text("پاک کردن یوزرها")
                    }

                    Spacer(modifier = Modifier.height(14.dp))
                    Card(modifier = Modifier.fillMaxWidth()) {
                        Column(modifier = Modifier.padding(12.dp)) {
                            Text("افزودن سایت جدید و ساخت ریدر", style = MaterialTheme.typography.titleSmall)
                            Spacer(modifier = Modifier.height(8.dp))
                            OutlinedTextField(
                                value = newSiteUrl,
                                onValueChange = { newSiteUrl = it },
                                label = { Text("آدرس سایت جدید (https://...)") },
                                singleLine = true,
                                modifier = Modifier.fillMaxWidth()
                            )
                            Spacer(modifier = Modifier.height(8.dp))
                            OutlinedTextField(
                                value = newSiteLabel,
                                onValueChange = { newSiteLabel = it },
                                label = { Text("نام لیبل ریدر (اختیاری)") },
                                singleLine = true,
                                modifier = Modifier.fillMaxWidth()
                            )
                            Spacer(modifier = Modifier.height(8.dp))
                            Button(
                                onClick = {
                                    if (!isRunning) {
                                        isRunning = true
                                        statusText = "در حال افزودن سایت و ساخت ریدر..."
                                        scope.launch {
                                            val res = try {
                                                service.addServerAndReader(newSiteUrl, newSiteLabel) { statusText = it }
                                            } catch (e: Throwable) {
                                                Result.failure(e)
                                            }
                                            statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                            if (res.isSuccess) {
                                                newSiteUrl = ""
                                                newSiteLabel = ""
                                            }
                                            refreshState()
                                            refreshPluginStatus()
                                            isRunning = false
                                        }
                                    }
                                },
                                enabled = !isRunning,
                                modifier = Modifier.fillMaxWidth()
                            ) {
                                Text("دریافت، ساخت ریدر و افزودن")
                            }
                        }
                    }

                    Spacer(modifier = Modifier.height(12.dp))
                    Card(modifier = Modifier.fillMaxWidth()) {
                        Column(modifier = Modifier.padding(12.dp)) {
                            Text("حذف سایت از کارافتاده و ریدر آن", style = MaterialTheme.typography.titleSmall)
                            Spacer(modifier = Modifier.height(8.dp))
                            OutlinedTextField(
                                value = removeQuery,
                                onValueChange = { removeQuery = it },
                                label = { Text("آدرس یا نام سایت برای حذف") },
                                singleLine = true,
                                modifier = Modifier.fillMaxWidth()
                            )
                            Spacer(modifier = Modifier.height(8.dp))
                            OutlinedButton(
                                onClick = {
                                    if (!isRunning) {
                                        isRunning = true
                                        statusText = "در حال حذف سایت و ریدر..."
                                        scope.launch {
                                            val res = try {
                                                service.removeServerAndReader(removeQuery) { statusText = it }
                                            } catch (e: Throwable) {
                                                Result.failure(e)
                                            }
                                            statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                            if (res.isSuccess) removeQuery = ""
                                            refreshState()
                                            refreshPluginStatus()
                                            isRunning = false
                                        }
                                    }
                                },
                                enabled = !isRunning,
                                modifier = Modifier.fillMaxWidth()
                            ) {
                                Text("حذف کامل سایت و ریدر")
                            }
                        }
                    }

                    if (galaxyCode != null || hubCode != null) {
                        Spacer(modifier = Modifier.height(14.dp))
                        SelectionContainer {
                            Column(horizontalAlignment = Alignment.CenterHorizontally) {
                                galaxyCode?.let { g ->
                                    Text("کد Galaxy: $g", style = MaterialTheme.typography.bodyLarge)
                                }
                                hubCode?.let { h ->
                                    Text("کد Hub: $h", style = MaterialTheme.typography.bodyLarge)
                                }
                            }
                        }
                        Spacer(modifier = Modifier.height(8.dp))
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            galaxyCode?.let { g ->
                                OutlinedButton(onClick = { copyText("galaxy_user", g) }) {
                                    Text("کپی Galaxy")
                                }
                            }
                            hubCode?.let { h ->
                                OutlinedButton(onClick = { copyText("hub_user", h) }) {
                                    Text("کپی Hub")
                                }
                            }
                        }
                        copiedMessage?.let { msg ->
                            Spacer(modifier = Modifier.height(4.dp))
                            Text(msg, style = MaterialTheme.typography.bodySmall)
                        }
                    }

                    Spacer(modifier = Modifier.height(16.dp))
                    if (isRunning) {
                        CircularProgressIndicator()
                        Spacer(modifier = Modifier.height(10.dp))
                    }
                    Text(statusText, style = MaterialTheme.typography.bodyMedium)
                    Spacer(modifier = Modifier.height(24.dp))
                }
            }
        }
    }
}
EOF                   
cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/MainActivity.kt
package com.example.cccamautoupdater

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.Image
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.text.selection.SelectionContainer
import androidx.compose.foundation.verticalScroll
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
                var pluginStatusText by remember { mutableStateOf("وضعیت بررسی نشده است") }
                var hasPending by remember { mutableStateOf(false) }
                var cachedText by remember { mutableStateOf("") }
                var galaxyCode by remember { mutableStateOf<String?>(null) }
                var hubCode by remember { mutableStateOf<String?>(null) }
                var copiedMessage by remember { mutableStateOf<String?>(null) }
                var newSiteUrl by remember { mutableStateOf("") }
                var newSiteLabel by remember { mutableStateOf("") }
                var removeQuery by remember { mutableStateOf("") }

                val scope = rememberCoroutineScope()
                val service = remember { CccamAndOscamService(applicationContext) }
                val scrollState = rememberScrollState()

                fun copyText(label: String, value: String) {
                    val clipboard = getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
                    clipboard.setPrimaryClip(ClipData.newPlainText(label, value))
                    copiedMessage = "کد $value کپی شد"
                }

                fun refreshState() {
                    hasPending = service.hasPendingOrCached()
                    cachedText = if (hasPending) service.cachedSummary() else ""
                    galaxyCode = service.getGalaxyUserForCopy()
                    hubCode = service.getHubUserForCopy()
                }

                fun refreshPluginStatus() {
                    scope.launch {
                        val res = try {
                            service.fetchPluginStatus { statusText = it }
                        } catch (e: Throwable) {
                            Result.failure(e)
                        }
                        pluginStatusText = res.fold(
                            onSuccess = { it },
                            onFailure = { "خطای وضعیت: ${it.message}" }
                        )
                    }
                }

                LaunchedEffect(Unit) {
                    refreshState()
                    refreshPluginStatus()
                }

                Column(
                    modifier = Modifier
                        .fillMaxSize()
                        .verticalScroll(scrollState)
                        .padding(20.dp),
                    verticalArrangement = Arrangement.Top,
                    horizontalAlignment = Alignment.CenterHorizontally
                ) {
                    Image(
                        painter = painterResource(id = R.drawable.ic_cccam_logo),
                        contentDescription = null,
                        modifier = Modifier.size(72.dp)
                    )
                    Spacer(modifier = Modifier.height(8.dp))
                    Text("آپدیت خودکار CCcam", style = MaterialTheme.typography.headlineSmall)
                    Spacer(modifier = Modifier.height(4.dp))
                    Text("ریسیور: ${AppConfig.OSCAM_BASE_URL}", style = MaterialTheme.typography.bodyMedium)

                    Spacer(modifier = Modifier.height(10.dp))
                    Card(modifier = Modifier.fillMaxWidth()) {
                        Column(modifier = Modifier.padding(12.dp)) {
                            Row(
                                modifier = Modifier.fillMaxWidth(),
                                horizontalArrangement = Arrangement.SpaceBetween,
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                Text("استاتوس ریدرها / پلاگین", style = MaterialTheme.typography.titleSmall)
                                OutlinedButton(
                                    onClick = { if (!isRunning) refreshPluginStatus() },
                                    enabled = !isRunning
                                ) {
                                    Text("بروزرسانی وضعیت")
                                }
                            }
                            Spacer(modifier = Modifier.height(6.dp))
                            Text(pluginStatusText, style = MaterialTheme.typography.bodySmall)
                        }
                    }

                    if (hasPending) {
                        Spacer(modifier = Modifier.height(8.dp))
                        Text("پیشرفت نیمه‌تمام: $cachedText", style = MaterialTheme.typography.bodySmall)
                    }

                    Spacer(modifier = Modifier.height(14.dp))

                    Button(
                        onClick = {
                            if (!isRunning) {
                                isRunning = true
                                copiedMessage = null
                                statusText = "در حال اجرا..."
                                scope.launch {
                                    val res = try {
                                        service.runFullUpdate { statusText = it }
                                    } catch (e: Throwable) {
                                        Result.failure(e)
                                    }
                                    statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                    refreshState()
                                    refreshPluginStatus()
                                    isRunning = false
                                }
                            }
                        },
                        enabled = !isRunning,
                        modifier = Modifier.fillMaxWidth().height(52.dp)
                    ) {
                        Text(if (isRunning) "در حال انجام..." else "استارت (آپدیت کامل)")
                    }

                    if (hasPending) {
                        Spacer(modifier = Modifier.height(10.dp))
                        OutlinedButton(
                            onClick = {
                                if (!isRunning) {
                                    isRunning = true
                                    copiedMessage = null
                                    statusText = "در حال ادامه از مرحله قبل..."
                                    scope.launch {
                                        val res = try {
                                            service.continueUpdate { statusText = it }
                                        } catch (e: Throwable) {
                                            Result.failure(e)
                                        }
                                        statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                        refreshState()
                                        refreshPluginStatus()
                                        isRunning = false
                                    }
                                }
                            },
                            enabled = !isRunning,
                            modifier = Modifier.fillMaxWidth().height(48.dp)
                        ) {
                            Text("ادامه از مرحله قبل (پس از تغییر نت)")
                        }
                    }

                    Spacer(modifier = Modifier.height(10.dp))
                    OutlinedButton(
                        onClick = {
                            if (!isRunning) {
                                isRunning = true
                                copiedMessage = null
                                statusText = "در حال پاک کردن یوزرها..."
                                scope.launch {
                                    val res = try {
                                        service.clearOscamUsers { statusText = it }
                                    } catch (e: Throwable) {
                                        Result.failure(e)
                                    }
                                    statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                    refreshState()
                                    refreshPluginStatus()
                                    isRunning = false
                                }
                            }
                        },
                        enabled = !isRunning,
                        modifier = Modifier.fillMaxWidth().height(48.dp)
                    ) {
                        Text("پاک کردن یوزرها")
                    }

                    Spacer(modifier = Modifier.height(14.dp))
                    Card(modifier = Modifier.fillMaxWidth()) {
                        Column(modifier = Modifier.padding(12.dp)) {
                            Text("افزودن سایت جدید و ساخت ریدر", style = MaterialTheme.typography.titleSmall)
                            Spacer(modifier = Modifier.height(8.dp))
                            OutlinedTextField(
                                value = newSiteUrl,
                                onValueChange = { newSiteUrl = it },
                                label = { Text("آدرس سایت جدید (https://...)") },
                                singleLine = true,
                                modifier = Modifier.fillMaxWidth()
                            )
                            Spacer(modifier = Modifier.height(8.dp))
                            OutlinedTextField(
                                value = newSiteLabel,
                                onValueChange = { newSiteLabel = it },
                                label = { Text("نام لیبل ریدر (اختیاری)") },
                                singleLine = true,
                                modifier = Modifier.fillMaxWidth()
                            )
                            Spacer(modifier = Modifier.height(8.dp))
                            Button(
                                onClick = {
                                    if (!isRunning) {
                                        isRunning = true
                                        statusText = "در حال افزودن سایت و ساخت ریدر..."
                                        scope.launch {
                                            val res = try {
                                                service.addServerAndReader(newSiteUrl, newSiteLabel) { statusText = it }
                                            } catch (e: Throwable) {
                                                Result.failure(e)
                                            }
                                            statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                            if (res.isSuccess) {
                                                newSiteUrl = ""
                                                newSiteLabel = ""
                                            }
                                            refreshState()
                                            refreshPluginStatus()
                                            isRunning = false
                                        }
                                    }
                                },
                                enabled = !isRunning,
                                modifier = Modifier.fillMaxWidth()
                            ) {
                                Text("دریافت، ساخت ریدر و افزودن")
                            }
                        }
                    }

                    Spacer(modifier = Modifier.height(12.dp))
                    Card(modifier = Modifier.fillMaxWidth()) {
                        Column(modifier = Modifier.padding(12.dp)) {
                            Text("حذف سایت از کارافتاده و ریدر آن", style = MaterialTheme.typography.titleSmall)
                            Spacer(modifier = Modifier.height(8.dp))
                            OutlinedTextField(
                                value = removeQuery,
                                onValueChange = { removeQuery = it },
                                label = { Text("آدرس یا نام سایت برای حذف") },
                                singleLine = true,
                                modifier = Modifier.fillMaxWidth()
                            )
                            Spacer(modifier = Modifier.height(8.dp))
                            OutlinedButton(
                                onClick = {
                                    if (!isRunning) {
                                        isRunning = true
                                        statusText = "در حال حذف سایت و ریدر..."
                                        scope.launch {
                                            val res = try {
                                                service.removeServerAndReader(removeQuery) { statusText = it }
                                            } catch (e: Throwable) {
                                                Result.failure(e)
                                            }
                                            statusText = res.fold(onSuccess = { it }, onFailure = { "خطا: ${it.message}" })
                                            if (res.isSuccess) removeQuery = ""
                                            refreshState()
                                            refreshPluginStatus()
                                            isRunning = false
                                        }
                                    }
                                },
                                enabled = !isRunning,
                                modifier = Modifier.fillMaxWidth()
                            ) {
                                Text("حذف کامل سایت و ریدر")
                            }
                        }
                    }

                    if (galaxyCode != null || hubCode != null) {
                        Spacer(modifier = Modifier.height(14.dp))
                        SelectionContainer {
                            Column(horizontalAlignment = Alignment.CenterHorizontally) {
                                galaxyCode?.let { g ->
                                    Text("کد Galaxy: $g", style = MaterialTheme.typography.bodyLarge)
                                }
                                hubCode?.let { h ->
                                    Text("کد Hub: $h", style = MaterialTheme.typography.bodyLarge)
                                }
                            }
                        }
                        Spacer(modifier = Modifier.height(8.dp))
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            galaxyCode?.let { g ->
                                OutlinedButton(onClick = { copyText("galaxy_user", g) }) {
                                    Text("کپی Galaxy")
                                }
                            }
                            hubCode?.let { h ->
                                OutlinedButton(onClick = { copyText("hub_user", h) }) {
                                    Text("کپی Hub")
                                }
                            }
                        }
                        copiedMessage?.let { msg ->
                            Spacer(modifier = Modifier.height(4.dp))
                            Text(msg, style = MaterialTheme.typography.bodySmall)
                        }
                    }

                    Spacer(modifier = Modifier.height(16.dp))
                    if (isRunning) {
                        CircularProgressIndicator()
                        Spacer(modifier = Modifier.height(10.dp))
                    }
                    Text(statusText, style = MaterialTheme.typography.bodyMedium)
                    Spacer(modifier = Modifier.height(24.dp))
                }
            }
        }
    }
}
EOF
