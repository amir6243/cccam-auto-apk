#!/usr/bin/env bash
set -e

mkdir -p app/src/main/java/com/example/cccamautoupdater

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

private data class ScrapeOutcome(
    val username: String?,
    val debugInfo: String
)

class CccamAndOscamService(private val context: Context) {
    private val client = OkHttpClient()

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        try {
            onLog("دریافت یوزرنیم از CCCamGalaxy...")
            val galaxyRes = fetchUserFromSite(AppConfig.GALAXY_URL, onLog)
            val galaxyUser = galaxyRes.username
                ?: return@withContext Result.failure(
                    IllegalStateException("یوزرنیم Galaxy پیدا نشد\n---\n${galaxyRes.debugInfo}")
                )

            onLog("دریافت یوزرنیم از CCCamHub...")
            val hubRes = fetchUserFromSite(AppConfig.HUB_URL, onLog)
            val hubUser = hubRes.username
                ?: return@withContext Result.failure(
                    IllegalStateException("یوزرنیم Hub پیدا نشد\n---\n${hubRes.debugInfo}")
                )

            onLog("ثبت ${AppConfig.GALAXY_LABEL}: $galaxyUser")
            updateOscamReaderUser(AppConfig.GALAXY_LABEL, galaxyUser)

            onLog("ثبت ${AppConfig.HUB_LABEL}: $hubUser")
            updateOscamReaderUser(AppConfig.HUB_LABEL, hubUser)

            Result.success("انجام شد! Galaxy: $galaxyUser | Hub: $hubUser")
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
                        const inputs = Array.from(document.querySelectorAll('input, textarea, pre, code'))
                            .map(el => (el.value || el.innerText || el.textContent || '').trim())
                            .filter(v => v.length > 0);
                        const bodyText = document.body ? document.body.innerText : '';
                        return bodyText + '\n' + inputs.join('\n');
                    })();
                """.trimIndent()

                val clickJs = """
                    (function() {
                        const all = Array.from(document.querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"], div, span'));
                        const candidates = all.filter(el => {
                            const t = (el.innerText || el.value || '').trim().toLowerCase();
                            return t.includes('generate free cline') || t.includes('generate');
                        });
                        candidates.sort((a, b) => {
                            const la = (a.innerText || a.value || '').trim().length;
                            const lb = (b.innerText || b.value || '').trim().length;
                            return la - lb;
                        });
                        const target = candidates.find(el => {
                            const t = (el.innerText || el.value || '').trim().toLowerCase();
                            return t.includes('generate free cline');
                        }) || candidates[0];

                        if (!target) return 'NOT_FOUND';
                        target.scrollIntoView({behavior: 'instant', block: 'center'});
                        try { target.focus(); } catch (e) {}
                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(evtName => {
                            target.dispatchEvent(new MouseEvent(evtName, {bubbles: true, cancelable: true, view: window}));
                        });
                        try { target.click(); } catch (e) {}
                        const btnOrLink = target.closest('button, a, [role="button"]');
                        if (btnOrLink && btnOrLink !== target) {
                            try { btnOrLink.click(); } catch (e) {}
                        }
                        return 'CLICKED:' + ((target.innerText || target.value || '').trim().replace(/\s+/g, ' ').slice(0, 40));
                    })();
                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    webView.evaluateJavascript(dumpJs) { rawText ->
                        if (finished) return@evaluateJavascript
                        val cleanText = rawText
                            ?.removeSurrounding("\"")
                            ?.replace("\\n", "\n")
                            ?.replace("\\u003d", "=")
                            ?: ""

                        if (cleanText.isNotBlank()) {
                            val lines = cleanText.lines().map { it.trim() }.filter { it.isNotEmpty() }
                            val cfgIdx = lines.indexOfFirst {
                                val l = it.lowercase()
                                l.contains("cccam.cfg") || l.startsWith("c:") || l.contains("user")
                            }
                            lastSample = if (cfgIdx >= 0) {
                                lines.subList(cfgIdx, minOf(lines.size, cfgIdx + 8))
                                    .joinToString(" | ")
                                    .take(280)
                            } else {
                                lines.takeLast(8).joinToString(" | ").take(280)
                            }
                        }

                        val extracted = parseUserFromText(cleanText)
                        if (extracted != null) {
                            finishOnce(ScrapeOutcome(extracted, "OK"))
                        } else if (attempt < 6) {
                            onLog("در انتظار تولید کد... ($attempt/6)")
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
                            if (finished) return@postDelayed
                            view?.evaluateJavascript(clickJs) { res ->
                                clickStatus = res?.removeSurrounding("\"") ?: "null"
                            }
                        }, 1500)

                        handler.postDelayed({ pollText(1) }, 4500)
                    }
                }

                handler.postDelayed({
                    finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample"))
                }, 24_000)

                webView.loadUrl(url)
            }
        }

    private fun parseUserFromText(text: String): String? {
        Regex("""(?im)^\s*user\s*[:=]\s*([A-Za-z0-9._-]+)\s*$""").find(text)?.groupValues?.getOrNull(1)?.let { return it }

        val lines = text.lines().map { it.trim() }.filter { it.isNotEmpty() }
        for (i in lines.indices) {
            if (lines[i].startsWith("C:", ignoreCase = true)) {
                val parts = lines[i].split(Regex("""\s+"""))
                if (parts.size >= 5) return parts[3]
                if (i + 1 < lines.size) {
                    val nextParts = lines[i + 1].split(Regex("""\s+"""))
                    if (nextParts.isNotEmpty() && nextParts[0].matches(Regex("""[A-Za-z0-9._-]+"""))) {
                        return nextParts[0]
                    }
                }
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
                name == "user" -> {
                    formBuilder.add(name, newUser.trim())
                    foundUser = true
                }
                type == "checkbox" -> if (input.hasAttr("checked")) formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                type == "submit" -> if (input.attr("value").equals("Save", ignoreCase = true) || name == "action") {
                    formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                }
                else -> formBuilder.add(name, input.attr("value"))
            }
        }

        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank()) continue
            val selected = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (selected != null) formBuilder.add(name, selected.attr("value"))
        }

        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")
        if (form.select("input[name=action]").isEmpty()) formBuilder.add("action", "Save")

        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { action ->
            if (action.startsWith("http")) action else "${AppConfig.OSCAM_BASE_URL}/${action.removePrefix("/")}"
        }

        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { resp ->
            if (!resp.isSuccessful) throw IllegalStateException("خطا در ذخیره $label: ${resp.code}")
        }
    }
}
EOF

cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/DailyUpdateWorker.kt
package com.example.cccamautoupdater

import android.content.Context
import androidx.work.Constraints
import androidx.work.CoroutineWorker
import androidx.work.ExistingPeriodicWorkPolicy
import androidx.work.NetworkType
import androidx.work.PeriodicWorkRequestBuilder
import androidx.work.WorkManager
import androidx.work.WorkerParameters
import java.util.concurrent.TimeUnit

class DailyUpdateWorker(appContext: Context, workerParams: WorkerParameters) : CoroutineWorker(appContext, workerParams) {
    override suspend fun doWork(): Result {
        val result = CccamAndOscamService(applicationContext).runFullUpdate { }
        return if (result.isSuccess) Result.success() else Result.retry()
    }

    companion object {
        fun enableDailyAutoUpdate(context: Context) {
            val constraints = Constraints.Builder().setRequiredNetworkType(NetworkType.CONNECTED).build()
            val request = PeriodicWorkRequestBuilder<DailyUpdateWorker>(24, TimeUnit.HOURS).setConstraints(constraints).build()
            WorkManager.getInstance(context).enqueueUniquePeriodicWork("cccam_daily_update", ExistingPeriodicWorkPolicy.UPDATE, request)
        }
    }
}
EOF

cat << 'EOF' > app/src/main/java/com/example/cccamautoupdater/MainActivity.kt
package com.example.cccamautoupdater

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.layout.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.launch

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        DailyUpdateWorker.enableDailyAutoUpdate(this)

        setContent {
            Surface(modifier = Modifier.fillMaxSize(), color = MaterialTheme.colorScheme.background) {
                var isRunning by remember { mutableStateOf(false) }
                var statusText by remember { mutableStateOf("آماده به کار") }
                val scope = rememberCoroutineScope()
                val service = remember { CccamAndOscamService(this@MainActivity) }

                Column(
                    modifier = Modifier.fillMaxSize().padding(24.dp),
                    verticalArrangement = Arrangement.Center,
                    horizontalAlignment = Alignment.CenterHorizontally
                ) {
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
                                    val res = service.runFullUpdate { statusText = it }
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
