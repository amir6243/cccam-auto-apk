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

rm -f "$RES_DIR"/mipmap-*/ic_launcher*.xml "$RES_DIR"/mipmap-anydpi-v26/ic_launcher*.xml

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

if [ -f "ic_launcher.png" ]; then
  cp -f ic_launcher.png "$RES_DIR/drawable/ic_cccam_logo.png"
  for d in mipmap-mdpi mipmap-hdpi mipmap-xhdpi mipmap-xxhdpi mipmap-xxxhdpi; do
    cp -f ic_launcher.png "$RES_DIR/$d/ic_launcher.png"
    cp -f ic_launcher.png "$RES_DIR/$d/ic_launcher_round.png"
  done
else
  cp -f "$RES_DIR/drawable/ic_cccam_foreground.xml" "$RES_DIR/drawable/ic_cccam_logo.xml"
  for d in mipmap-mdpi mipmap-hdpi mipmap-xhdpi mipmap-xxhdpi mipmap-xxxhdpi; do
    printf '<bitmap xmlns:android="http://schemas.android.com/apk/res/android" android:src="@drawable/ic_cccam_logo"/>\n' > "$RES_DIR/$d/ic_launcher.xml"
    cp -f "$RES_DIR/$d/ic_launcher.xml" "$RES_DIR/$d/ic_launcher_round.xml"
  done
  cat << 'EOF' > "$RES_DIR/mipmap-anydpi-v26/ic_launcher.xml"
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@drawable/ic_cccam_background" />
    <foreground android:drawable="@drawable/ic_cccam_foreground" />
</adaptive-icon>
EOF
  cp -f "$RES_DIR/mipmap-anydpi-v26/ic_launcher.xml" "$RES_DIR/mipmap-anydpi-v26/ic_launcher_round.xml"
fi

if [ -f "app/src/main/AndroidManifest.xml" ]; then
  sed -i 's|android:icon="[^"]*"|android:icon="@mipmap/ic_launcher"|g; s|android:roundIcon="[^"]*"|android:roundIcon="@mipmap/ic_launcher_round"|g' app/src/main/AndroidManifest.xml
fi

cat << 'EOF' > "$PKG_DIR/CccamAndOscamService.kt"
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
    const val IPTV_URL = "https://cccamiptv.tv/cccamfree-24h/"
    const val IPTV_LABEL = "CCcamIPTV.tv_free"
    const val GALAXY_URL = "https://cccamgalaxy.com/cccam-free/#generator"
    const val GALAXY_LABEL = "CCcamGalaxy_free"
    const val NET_URL = "https://cccam.net/freecccam"
    const val NET_LABEL = "cccamnet"
    const val HUB_URL = "https://cccamhub.com/cccamfree/"
    const val HUB_LABEL = "cccamhub_free"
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

data class ReaderStatusItem(
    val label: String,
    val enabled: Boolean,
    val connectedText: String,
    val user: String
)

private data class ScrapeOutcome(val data: OscamLineData?, val debugInfo: String)

fun sanitizeReaderLabel(raw: String): String {
    val decoded = try {
        android.text.Html.fromHtml(raw, android.text.Html.FROM_HTML_MODE_LEGACY).toString()
    } catch (_: Exception) {
        raw
    }
    val cleaned = decoded
        .replace(Regex("&[#A-Za-z0-9]+;"), "_")
        .replace(Regex("[^A-Za-z0-9._-]"), "_")
        .replace(Regex("_+"), "_")
        .trim('_', '.', '-')
    return if (cleaned.length < 2) "reader_src" else cleaned.take(24)
}

class CccamAndOscamService(private val context: Context) {
    private val prefs by lazy { context.applicationContext.getSharedPreferences("cccam_auto_prefs", Context.MODE_PRIVATE) }
    private val client by lazy {
        OkHttpClient.Builder()
            .connectTimeout(15, TimeUnit.SECONDS)
            .readTimeout(20, TimeUnit.SECONDS)
            .followRedirects(true)
            .build()
    }

    fun getServers(): List<ServerSource> {
        val raw = prefs.getString("servers_json", "").orEmpty()
        if (raw.isNotBlank()) {
            val parsed = runCatching {
                val arr = JSONArray(raw)
                val out = mutableListOf<ServerSource>()
                for (i in 0 until arr.length()) {
                    val o = arr.optJSONObject(i) ?: continue
                    val id = o.optString("id").trim()
                    val lbl = o.optString("label").trim()
                    val u = o.optString("url").trim()
                    if (id.isNotBlank() && lbl.isNotBlank() && u.startsWith("http")) {
                        out.add(ServerSource(id, lbl, u))
                    }
                }
                out
            }.getOrDefault(emptyList())
            if (parsed.size >= 5) return parsed
        }
        return listOf(
            ServerSource("iptv", AppConfig.IPTV_LABEL, AppConfig.IPTV_URL),
            ServerSource("galaxy", AppConfig.GALAXY_LABEL, AppConfig.GALAXY_URL),
            ServerSource("net", AppConfig.NET_LABEL, AppConfig.NET_URL),
            ServerSource("hub", AppConfig.HUB_LABEL, AppConfig.HUB_URL),
            ServerSource("premium", AppConfig.PREMIUM_LABEL, AppConfig.PREMIUM_URL)
        )
    }

    fun saveServers(servers: List<ServerSource>) {
        val arr = JSONArray()
        servers.forEach {
            arr.put(JSONObject().put("id", it.id).put("label", it.label).put("url", it.url))
        }
        prefs.edit().putString("servers_json", arr.toString()).apply()
    }

    private val ttl13HoursMs = 13L * 60L * 60L * 1000L
    private val cache24HoursMs = 24L * 60L * 60L * 1000L

    private fun nowTimeStr(): String {
        val sdf = java.text.SimpleDateFormat("HH:mm:ss", java.util.Locale.getDefault())
        return sdf.format(java.util.Date())
    }

    fun appendTimedLog(msg: String): String {
        val line = "[${nowTimeStr()}] $msg"
        val now = System.currentTimeMillis()
        val raw = prefs.getString("timed_logs_json", "[]").orEmpty()
        val kept = runCatching {
            val arr = JSONArray(raw)
            val list = mutableListOf<JSONObject>()
            for (i in 0 until arr.length()) {
                val o = arr.optJSONObject(i) ?: continue
                val ts = o.optLong("ts", now)
                if (now - ts <= cache24HoursMs) list.add(o)
            }
            list.add(JSONObject().put("ts", now).put("line", line))
            val outArr = JSONArray()
            list.takeLast(600).forEach { outArr.put(it) }
            prefs.edit().putString("timed_logs_json", outArr.toString()).apply()
            list.joinToString("\n") { it.optString("line") }
        }.getOrDefault(line)
        return kept
    }

    fun getCachedLogs24h(): String {
        val now = System.currentTimeMillis()
        val raw = prefs.getString("timed_logs_json", "[]").orEmpty()
        return runCatching {
            val arr = JSONArray(raw)
            val lines = mutableListOf<String>()
            val validObjs = JSONArray()
            for (i in 0 until arr.length()) {
                val o = arr.optJSONObject(i) ?: continue
                val ts = o.optLong("ts", now)
                if (now - ts <= cache24HoursMs) {
                    validObjs.put(o)
                    lines.add(o.optString("line"))
                }
            }
            prefs.edit().putString("timed_logs_json", validObjs.toString()).apply()
            lines.joinToString("\n")
        }.getOrDefault("")
    }

    private fun pruneExpiredCache24h(map: JSONObject): JSONObject {
        val now = System.currentTimeMillis()
        val keys = map.keys().asSequence().toList()
        for (k in keys) {
            val obj = map.optJSONObject(k) ?: continue
            val ts = obj.optLong("fetchedAt", 0L)
            if (ts <= 0L || now - ts > cache24HoursMs) {
                map.remove(k)
            }
        }
        return map
    }

    private fun isFreshUnder13h(serverId: String): Boolean {
        val map = pruneExpiredCache24h(getScrapedMap())
        val obj = map.optJSONObject(serverId) ?: return false
        val ts = obj.optLong("fetchedAt", 0L)
        if (ts <= 0L) return false
        val age = System.currentTimeMillis() - ts
        if (age > ttl13HoursMs) return false
        return getScrapedData(serverId) != null
    }

    private fun getScrapedMap(): JSONObject {
        val raw = prefs.getString("scraped_map_json", "{}").orEmpty()
        return runCatching { JSONObject(raw) }.getOrDefault(JSONObject())
    }

    private fun saveScrapedData(serverId: String, data: OscamLineData) {
        val map = getScrapedMap()
        val obj = JSONObject()
            .put("device", data.device ?: JSONObject.NULL)
            .put("user", data.user ?: JSONObject.NULL)
            .put("password", data.password ?: JSONObject.NULL)
            .put("group", data.group)
            .put("cccVersion", data.cccVersion)
            .put("cccMaxHops", data.cccMaxHops)
            .put("cccKeepAlive", data.cccKeepAlive)
        obj.put("fetchedAt", System.currentTimeMillis())
        map.put(serverId, obj)
        prefs.edit().putString("scraped_map_json", pruneExpiredCache24h(map).toString()).apply()
    }

    fun getScrapedData(serverId: String): OscamLineData? {
        val obj = getScrapedMap().optJSONObject(serverId) ?: return null
        val dev = obj.optString("device", "").takeIf { it.isNotBlank() && it != "null" }
        val usr = obj.optString("user", "").takeIf { it.isNotBlank() && it != "null" }
        val pwd = obj.optString("password", "").takeIf { it.isNotBlank() && it != "null" }
        if (dev == null && usr == null && pwd == null) return null
        return OscamLineData(
            device = dev,
            user = usr,
            password = pwd,
            group = obj.optString("group", "1").ifBlank { "1" },
            cccVersion = obj.optString("cccVersion", "2.3.0").ifBlank { "2.3.0" },
            cccMaxHops = obj.optString("cccMaxHops", "2").ifBlank { "2" },
            cccKeepAlive = obj.optString("cccKeepAlive", "1").ifBlank { "1" }
        )
    }

    fun hasPendingOrCached(): Boolean {
        if (getScrapedMap().length() > 0) return true
        return getServers().any { getScrapedData(it.id) != null }
    }

    fun cachedSummary(): String {
        val items = getServers().mapNotNull { srv ->
            val d = getScrapedData(srv.id) ?: return@mapNotNull null
            "${srv.label}:${d.user ?: d.device ?: "OK"}"
        }
        return if (items.isEmpty()) "empty" else items.joinToString(" | ")
    }

    private fun saveLastUser(label: String, user: String?) {
        if (user.isNullOrBlank()) return
        val raw = prefs.getString("last_users_json", "{}").orEmpty()
        val obj = runCatching { JSONObject(raw) }.getOrDefault(JSONObject())
        obj.put(label, user.trim())
        prefs.edit().putString("last_users_json", obj.toString()).apply()
    }

    fun getAllKnownUsers(): Map<String, String> {
        val out = linkedMapOf<String, String>()
        val raw = prefs.getString("last_users_json", "{}").orEmpty()
        val obj = runCatching { JSONObject(raw) }.getOrDefault(JSONObject())
        val keys = obj.keys()
        while (keys.hasNext()) {
            val k = keys.next()
            val v = obj.optString(k, "").trim()
            if (k.isNotBlank() && v.isNotBlank()) out[k] = v
        }
        return out
    }

    suspend fun runFullUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        val logTimed: (String) -> Unit = { m -> onLog(appendTimedLog(m)) }
        logTimed("شروع عملیات دریافت کدها (قانون ۱۳ ساعت فعال؛ بدون ارسال خودکار به ریسیور)...")
        runScrapeOnly(logTimed)
    }

    suspend fun continueUpdate(onLog: (String) -> Unit): Result<String> = withContext(Dispatchers.IO) {
        val logTimed: (String) -> Unit = { m -> onLog(appendTimedLog(m)) }
        logTimed("ادامه دریافت کدها برای موارد باقیمانده یا منقضیشده...")
        runScrapeOnly(logTimed)
    }

    private suspend fun runScrapeOnly(logTimed: (String) -> Unit): Result<String> {
        return try {
            val servers = getServers()
            if (servers.isEmpty()) {
                return Result.failure(IllegalStateException("صف خالی است؛ ابتدا یک سایت اضافه کنید"))
            }

            pruneExpiredCache24h(getScrapedMap()).let { pruned ->
                prefs.edit().putString("scraped_map_json", pruned.toString()).apply()
            }

            val skipped = mutableListOf<String>()
            val fetchedNow = mutableListOf<String>()
            val failedList = mutableListOf<String>()

            for (srv in servers) {
                if (isFreshUnder13h(srv.id)) {
                    skipped.add(srv.label)
                    logTimed("${srv.label} دارای کد معتبر زیر ۱۳ ساعت است؛ رد شد.")
                    continue
                }
                logTimed("دریافت کد از ${srv.label}...")
                val outcome = fetchFromSite(srv.url, logTimed)
                if (outcome.data != null) {
                    saveScrapedData(srv.id, outcome.data)
                    saveLastUser(srv.label, outcome.data.user)
                    fetchedNow.add("${srv.label}(${outcome.data.user ?: outcome.data.device ?: "OK"})")
                    logTimed("${srv.label} دریافت و در کش ذخیره شد.")
                } else {
                    failedList.add("${srv.label}: ${outcome.debugInfo}")
                    logTimed("ناموفق در ${srv.label} — میتوانید با نت دیگر یا دکمه ادامه تلاش کنید.")
                }
            }

            logTimed("مرحله دریافت متوقف شد. برای ارسال به ریسیور دکمه «انتقال به ریسیور» را بزنید.")
            val summary = buildString {
                if (fetchedNow.isNotEmpty()) append("دریافت جدید: ${fetchedNow.joinToString(" | ")}")
                if (skipped.isNotEmpty()) {
                    if (isNotEmpty()) append("\n")
                    append("دارای کد معتبر (<13h): ${skipped.joinToString(" | ")}")
                }
                if (failedList.isNotEmpty()) {
                    if (isNotEmpty()) append("\n")
                    append("باقیمانده: ${failedList.size} مورد")
                }
            }.ifBlank { "عملیات دریافت پایان یافت" }

            Result.success(summary)
        } catch (e: Exception) {
            Result.failure(e)
        }
    }

    suspend fun pushCachedToOscam(
        onLog: (String) -> Unit,
        partialFailures: List<String> = emptyList()
    ): Result<String> = withContext(Dispatchers.IO) {
        val logTimed: (String) -> Unit = { m -> onLog(appendTimedLog(m)) }
        try {
            val servers = getServers()
            val okLabels = mutableListOf<String>()
            val errLabels = mutableListOf<String>()
            var anyCached = false

            logTimed("شروع انتقال کدهای ذخیرهشده به ریسیور (OSCam)...")
            for (srv in servers) {
                val data = getScrapedData(srv.id) ?: continue
                anyCached = true
                logTimed("اعمال تنظیمات در ریدر ${srv.label}...")
                try {
                    ensureReaderExists(srv.label)
                    updateOscamReaderFields(srv.label, data)
                    saveLastUser(srv.label, data.user)
                    okLabels.add("${srv.label}(${data.user ?: "-"})")
                    logTimed("ریدر ${srv.label} بهروزرسانی شد.")
                } catch (e: Exception) {
                    errLabels.add("${srv.label}: ${e.message}")
                    logTimed("خطا در انتقال ${srv.label}: ${e.message}")
                }
            }

            if (!anyCached) {
                val msg = "هیچ کد ذخیرهشدهای برای انتقال به ریسیور موجود نیست."
                logTimed(msg)
                return@withContext Result.failure(IllegalStateException(msg))
            }

            if (okLabels.isEmpty() && (partialFailures.isNotEmpty() || errLabels.isNotEmpty())) {
                val detail = (partialFailures + errLabels).joinToString("\n")
                return@withContext Result.failure(IllegalStateException(detail))
            }

            val summary = buildString {
                if (okLabels.isNotEmpty()) append("منتقل شد به ریسیور: ${okLabels.joinToString(" | ")}")
                if (partialFailures.isNotEmpty() || errLabels.isNotEmpty()) {
                    if (isNotEmpty()) append("\n")
                    append("خطا در انتقال: ${(partialFailures + errLabels).size} مورد")
                }
            }
            logTimed("پایان انتقال به ریسیور.")
            Result.success(summary.ifBlank { "انتقال انجام شد" })
        } catch (e: Exception) {
            logTimed("خطای کلی انتقال: ${e.message}")
            Result.failure(e)
        }
    }

    suspend fun setReadersPower(enable: Boolean, onLog: (String) -> Unit): Result<String> =
        withContext(Dispatchers.IO) {
            try {
                val labels = getServers().map { it.label }
                val actionWord = if (enable) "روشن کردن" else "خاموش کردن"
                val ok = mutableListOf<String>()
                val fail = mutableListOf<String>()

                for (lbl in labels) {
                    onLog("$actionWord ریدر $lbl...")
                    val done = runCatching {
                        setSingleReaderEnabled(lbl, enable)
                    }.isSuccess
                    if (done) ok.add(lbl) else fail.add(lbl)
                }

                if (ok.isEmpty() && fail.isNotEmpty()) {
                    return@withContext Result.failure(IllegalStateException("خطا در تغییر وضعیت ریدرها: ${fail.joinToString()}"))
                }
                val stateLabel = if (enable) "روشن" else "خاموش"
                val msg = "ریدرها $stateLabel شدند (${ok.joinToString(" | ")})" +
                    if (fail.isNotEmpty()) " | ناموفق: ${fail.joinToString()}" else ""
                Result.success(msg)
            } catch (e: Exception) {
                Result.failure(e)
            }
        }

    private fun setSingleReaderEnabled(label: String, enable: Boolean) {
        val actionParam = if (enable) "Enable" else "Disable"
        val quickUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label&action=$actionParam"
        val quickOk = runCatching {
            client.newCall(Request.Builder().url(quickUrl).get().build()).execute().use { it.isSuccessful }
        }.getOrDefault(false)

        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"
        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->
            if (!resp.isSuccessful) {
                if (quickOk) return else throw IllegalStateException("HTTP ${resp.code}")
            }
            resp.body?.string().orEmpty()
        }

        val doc = Jsoup.parse(html)
        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }
            ?: run {
                if (quickOk) return else throw IllegalStateException("فرم $label یافت نشد")
            }

        val formBuilder = FormBody.Builder()
        val added = mutableSetOf<String>()
        for (input in form.select("input[name]")) {
            val name = input.attr("name")
            if (name.isBlank() || name in added) continue
            val type = input.attr("type").lowercase()
            when {
                name == "enable" -> {
                    if (enable) formBuilder.add(name, "1")
                    added.add(name)
                }
                type == "checkbox" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value").ifEmpty { "1" })
                    added.add(name)
                }
                type == "radio" -> if (input.hasAttr("checked")) {
                    formBuilder.add(name, input.attr("value"))
                    added.add(name)
                }
                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") {
                    formBuilder.add(name, input.attr("value").ifEmpty { "Save" })
                    added.add(name)
                }
                else -> {
                    formBuilder.add(name, input.attr("value"))
                    added.add(name)
                }
            }
        }
        if (enable && "enable" !in added) {
            formBuilder.add("enable", "1")
        }
        for (select in form.select("select[name]")) {
            val name = select.attr("name")
            if (name.isBlank() || name in added) continue
            val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()
            if (opt != null) {
                formBuilder.add(name, opt.attr("value"))
                added.add(name)
            }
        }
        if ("action" !in added) formBuilder.add("action", "Save")
        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->
            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"
        }
        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { resp ->
            if (!resp.isSuccessful && !quickOk) {
                throw IllegalStateException("خطا در ذخیره وضعیت $label: ${resp.code}")
            }
        }
    }

    suspend fun addServerAndReader(urlInput: String, customLabelInput: String, onLog: (String) -> Unit): Result<String> =
        withContext(Dispatchers.IO) {
            try {
                val cleanUrl = urlInput.trim()
                if (!cleanUrl.startsWith("http")) {
                    return@withContext Result.failure(IllegalArgumentException("آدرس سایت باید با http یا https شروع شود"))
                }
                val rawLabel = customLabelInput.trim().ifBlank { deriveLabelFromUrl(cleanUrl) }
                val label = sanitizeReaderLabel(rawLabel)

                onLog("دریافت اطلاعات از سایت جدید...")
                val outcome = fetchFromSite(cleanUrl, onLog)
                val data = outcome.data ?: return@withContext Result.failure(
                    IllegalStateException("اطلاعاتی از سایت پیدا نشد (${outcome.debugInfo})")
                )

                onLog("ساخت و فعالسازی ریدر $label...")
                ensureReaderExists(label)
                updateOscamReaderFields(label, data)
                saveLastUser(label, data.user)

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
                val targetLabel = matched.firstOrNull()?.label ?: sanitizeReaderLabel(q)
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

    suspend fun fetchReadersStatusList(onLog: (String) -> Unit): Result<List<ReaderStatusItem>> =
        withContext(Dispatchers.IO) {
            try {
                val liveStatusMap = linkedMapOf<String, String>()
                runCatching {
                    val statusHtml = client.newCall(
                        Request.Builder().url("${AppConfig.OSCAM_BASE_URL}/status.html").get().build()
                    ).execute().use { if (it.isSuccessful) it.body?.string().orEmpty() else "" }
                    if (statusHtml.isNotBlank()) {
                        val doc = Jsoup.parse(statusHtml)
                        for (row in doc.select("tr")) {
                            val cells = row.select("td")
                            if (cells.size >= 8) {
                                val lbl = cells[1].text().trim()
                                val st = cells.lastOrNull()?.text()?.trim().orEmpty()
                                if (lbl.isNotBlank() && st.isNotBlank()) {
                                    liveStatusMap[lbl] = st
                                }
                            }
                        }
                    }
                }

                val labels = getServers().map { it.label }
                val items = mutableListOf<ReaderStatusItem>()
                for (lbl in labels) {
                    val cfgUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$lbl"
                    val resp = client.newCall(Request.Builder().url(cfgUrl).get().build()).execute()
                    val code = resp.code
                    val html = resp.use { if (it.isSuccessful) it.body?.string().orEmpty() else "" }

                    if (code == 500 || html.isBlank()) {
                        items.add(
                            ReaderStatusItem(
                                label = lbl,
                                enabled = false,
                                connectedText = if (code == 500) "ریدر ساخته نشده (500)" else "خطا $code",
                                user = ""
                            )
                        )
                    } else {
                        val doc = Jsoup.parse(html)
                        val enabled = doc.select("input[name=enable]").firstOrNull()?.hasAttr("checked") == true
                        val userVal = doc.select("input[name=user]").firstOrNull()?.attr("value").orEmpty()
                        if (userVal.isNotBlank()) saveLastUser(lbl, userVal)
                        val live = liveStatusMap[lbl]
                        val connText = when {
                            !live.isNullOrBlank() -> live
                            enabled -> "ON"
                            else -> "OFF"
                        }
                        items.add(
                            ReaderStatusItem(
                                label = lbl,
                                enabled = enabled,
                                connectedText = connText,
                                user = userVal
                            )
                        )
                    }
                }
                Result.success(items)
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

                val clickOscamTabJs = """\n                    (function() {\n                        const els = Array.from(document.querySelectorAll('button, a, [role="tab"], [role="button"], label, span, div'));\n                        const tab = els.find(el => {\n                            const t = (el.innerText || el.textContent || '').trim().toLowerCase().replace(/\s+/g, ' ');\n                            if (!t || t.length > 35) return false;\n                            return t === 'oscam reader' || t === 'oscam format' || t === 'oscam' || t.includes('oscam reader');\n                        });\n                        if (!tab) return 'NO_OSCAM_TAB';\n                        const clickable = tab.closest('button, a, [role="tab"], [role="button"], label') || tab;\n                        try { clickable.scrollIntoView({behavior: 'instant', block: 'center'}); } catch (e) {}\n                        const r = clickable.getBoundingClientRect();\n                        const cx = Math.max(1, r.left + (r.width > 0 ? r.width / 2 : 10));\n                        const cy = Math.max(1, r.top + (r.height > 0 ? r.height / 2 : 10));\n                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {\n                            try { clickable.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window, clientX: cx, clientY: cy})); } catch (e) {}\n                        });\n                        try { clickable.click(); } catch (e) {}\n                        if (clickable !== tab) { try { tab.click(); } catch (e) {} }\n                        return 'OSCAM_TAB_CLICKED';\n                    })();\n                """.trimIndent()

                val dumpJs = """\n                    (function() {\n                        const vals = Array.from(document.querySelectorAll('input, textarea, pre, code, [contenteditable]'))\n                            .map(el => (el.value || el.innerText || el.textContent || '').trim())\n                            .filter(v => v.length > 0 && !v.toUpperCase().includes('VISA'));\n                        const bodyTxt = (document.body ? (document.body.innerText || document.body.textContent || '') : '');\n                        return bodyTxt + '\n' + vals.join('\n');\n                    })();\n                """.trimIndent()

                val clickGenJs = """\n                    (function() {\n                        const gen = document.getElementById('generator') || document.querySelector('main, form, section, .container') || document.body;\n                        if (gen) { try { gen.scrollIntoView({behavior: 'instant', block: 'center'}); } catch (e) {} }\n                        const candidates = Array.from(document.querySelectorAll('button, a, input[type="submit"], input[type="button"], [role="button"], .btn, .button, span, div'));\n                        const matchers = ['get my free c-line', 'generate free cline now', 'show my active cccam line', 'generate free cline', 'generate'];\n                        let target = null;\n                        for (const m of matchers) {\n                            target = candidates.find(el => {\n                                const txt = (el.innerText || el.value || el.textContent || '').trim().toLowerCase().replace(/\s+/g, ' ');\n                                if (!txt || txt.length > 70) return false;\n                                if (!txt.includes(m)) return false;\n                                const rect = el.getBoundingClientRect();\n                                const style = window.getComputedStyle(el);\n                                return style.display !== 'none' && style.visibility !== 'hidden' && (rect.width > 0 || rect.height > 0 || el.tagName === 'A' || el.tagName === 'BUTTON');\n                            });\n                            if (target) break;\n                        }\n                        if (!target) {\n                            window.scrollBy(0, Math.round(window.innerHeight * 0.45));\n                            return 'NOT_FOUND';\n                        }\n                        const clickable = target.closest('a, button, input[type="submit"], input[type="button"], [role="button"], form') || target;\n                        try { clickable.scrollIntoView({behavior: 'instant', block: 'center'}); } catch (e) {}\n                        const r = clickable.getBoundingClientRect();\n                        const cx = Math.max(1, r.left + (r.width > 0 ? r.width / 2 : 10));\n                        const cy = Math.max(1, r.top + (r.height > 0 ? r.height / 2 : 10));\n                        ['pointerdown', 'mousedown', 'mouseup', 'click'].forEach(n => {\n                            try { clickable.dispatchEvent(new MouseEvent(n, {bubbles: true, cancelable: true, view: window, clientX: cx, clientY: cy})); } catch (e) {}\n                        });\n                        try { clickable.click(); } catch (e) {}\n                        if (clickable !== target) { try { target.click(); } catch (e) {} }\n                        return 'CLICKED:' + ((clickable.innerText || clickable.value || clickable.textContent || '').trim().replace(/\s+/g, ' ').slice(0, 35));\n                    })();\n                """.trimIndent()

                fun pollText(attempt: Int) {
                    if (finished) return
                    if (attempt in listOf(1, 2, 4, 7, 10)) {
                        webView.evaluateJavascript(clickGenJs) { r ->
                            val st = r?.removeSurrounding("\"")
                            if (!st.isNullOrBlank() && st != "NOT_FOUND") clickStatus = st
                        }
                    }
                    if (attempt in listOf(2, 3, 5, 8, 11, 14)) {
                        webView.evaluateJavascript(clickOscamTabJs) { _ -> }
                    }
                    webView.evaluateJavascript(dumpJs) { raw ->
                        if (finished) return@evaluateJavascript
                        val clean = raw?.removeSurrounding("\"")?.replace("\\n", "\n")?.replace("\\u003d", "=") ?: ""
                        if (clean.isNotBlank()) {
                            val lines = clean.lines().map { it.trim() }.filter {
                                it.isNotEmpty() && !it.contains("WE ACCEPT", true) && !it.contains("Pause animations", true)
                            }
                            val idx = lines.indexOfFirst {
                                it.contains("device", true) || it.contains("user", true) ||
                                    it.contains("password", true) || it.contains("host", true) ||
                                    it.contains("port", true) || it.startsWith("C:", true) || it.contains("[reader]", true)
                            }
                            lastSample = if (idx >= 0) {
                                lines.subList(idx, minOf(lines.size, idx + 8)).joinToString(" | ").take(280)
                            } else {
                                lines.filter {
                                    !it.contains("VISA", true) && !it.contains("PAYPAL", true) &&
                                        !it.contains("RECOMMENDED", true) && !it.contains("PREMIUM", true) &&
                                        !it.contains("renewal", true) && !it.contains("$")
                                }.takeLast(6).joinToString(" | ").take(280)
                            }
                        }
                        val parsed = parseOscamData(clean)
                        if (parsed != null && (parsed.user != null || parsed.device != null)) {
                            finishOnce(ScrapeOutcome(parsed, "OK"))
                        } else if (attempt < 20) {
                            onLog("در انتظار دریافت اطلاعات... ($attempt/20)")
                            handler.postDelayed({ pollText(attempt + 1) }, 1600)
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
                                view?.evaluateJavascript(clickGenJs) { r ->
                                    clickStatus = r?.removeSurrounding("\"") ?: "null"
                                }
                            }
                        }, 1000)
                        handler.postDelayed({
                            if (!finished) {
                                view?.evaluateJavascript(clickOscamTabJs) { _ -> }
                            }
                        }, 2200)
                        handler.postDelayed({ pollText(1) }, 2600)
                    }
                }

                handler.postDelayed({ finishOnce(ScrapeOutcome(null, "click=$clickStatus | sample=$lastSample")) }, 36_000)
                webView.loadUrl(url)
            }
        }

    private fun parseOscamData(text: String): OscamLineData? {
    val cleanText = text.replace("\r", "\n")

    fun isJunkValue(v: String): Boolean {
        val low = v.lowercase().trim()
        if (low.isBlank()) return true
        val badTokens = listOf(
            "0.0.0.0", "localhost", "127.0.0.1",
            "http", "uptime", "review", "visa", "paypal", "mastercard",
            "generator", "recommended", "premium", "usd", "eur", "price",
            "renewal", "support", "instant activation", "test line"
        )
        if (badTokens.any { low.contains(it) } || v.contains("$")) return true
        return false
    }

    val cLineRe = Regex("(?im)(?:^|\\s)C:\\s+([A-Za-z0-9.-]+\\.[A-Za-z0-9.-]+)\\s+(\\d{2,5})\\s+([A-Za-z0-9._-]+)(?:\\s+([A-Za-z0-9._-]+))?")
    val cMatch = cLineRe.find(cleanText)
    if (cMatch != null) {
        val host = cMatch.groupValues[1].trim()
        val port = cMatch.groupValues[2].trim()
        val cUser = cMatch.groupValues[3].trim()
        val cPass = cMatch.groupValues.getOrNull(4)?.trim()?.takeIf { it.isNotBlank() && !isJunkValue(it) }
        if (!isJunkValue(host) && !isJunkValue(cUser) && cUser.length >= 2) {
            return OscamLineData(
                device = "$host,$port",
                user = cUser,
                password = cPass
            )
        }
    }

    fun cleanKeyValue(keys: List<String>, allowSpaces: Boolean = false): String? {
        val joined = keys.joinToString("|")
        val re = Regex("(?im)^[ \t]*(?:" + joined + ")[ \t]*[:=][ \t]*([^\r\n#;]+)$")
        for (m in re.findAll(cleanText)) {
            val raw1 = m.groupValues.getOrNull(1)?.trim().orEmpty()
            var v = raw1.trim('"', '\'')\n            if (v.isBlank() || isJunkValue(v)) continue\n            if (!allowSpaces) {\n                v = v.split(Regex("[ \t]+")).firstOrNull().orEmpty()\n            }\n            if (v.isNotBlank() && !isJunkValue(v)) return v\n        }\n        return null\n    }\n\n    val devRaw = cleanKeyValue(listOf("device", "host", "server", "hostname"))\n    val portRaw = cleanKeyValue(listOf("port"))?.let { pStr ->\n        Regex("\\b(\\d{2,5})\\b").find(pStr)?.groupValues?.getOrNull(1)\n    }\n    val userVal = cleanKeyValue(listOf("user", "username", "login"))\n    val passVal = cleanKeyValue(listOf("password", "pass"))\n\n    val finalDevice = when {\n        devRaw != null && (devRaw.contains(",") || devRaw.contains(":")) ->\n            devRaw.replace(":", ",").replace(Regex("[ \t]*,[ \t]*"), ",")\n        devRaw != null && portRaw != null -> "$devRaw,$portRaw"\n        else -> null\n    }\n\n    if (finalDevice == null || isJunkValue(finalDevice) || userVal == null || isJunkValue(userVal)) {\n        return null\n    }\n\n    val group = Regex("(?im)^[ \t]*group[ \t]*=[ \t]*([0-9]+)[ \t]*$").find(cleanText)?.groupValues?.getOrNull(1) ?: "1"\n    val ver = Regex("(?im)^[ \t]*cccversion[ \t]*=[ \t]*([0-9.]+)[ \t]*$").find(cleanText)?.groupValues?.getOrNull(1) ?: "2.3.0"\n    val hops = Regex("(?im)^[ \t]*cccmaxhops[ \t]*=[ \t]*([0-9]+)[ \t]*$").find(cleanText)?.groupValues?.getOrNull(1) ?: "2"\n    val keepAlive = Regex("(?im)^[ \t]*ccckeepalive[ \t]*=[ \t]*([01])[ \t]*$").find(cleanText)?.groupValues?.getOrNull(1) ?: "1"\n\n    return OscamLineData(\n        device = finalDevice,\n        user = userVal,\n        password = passVal,\n        group = group,\n        cccVersion = ver,\n        cccMaxHops = hops,\n        cccKeepAlive = keepAlive\n    )\n}\n\n    private fun ensureReaderExists(label: String) {\n        val checkUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"\n        val exists = runCatching {\n            client.newCall(Request.Builder().url(checkUrl).get().build()).execute().use { resp ->\n                if (!resp.isSuccessful) return@use false\n                val html = resp.body?.string().orEmpty()\n                Jsoup.parse(html).select("form").any { it.select("input[name=user]").isNotEmpty() }\n            }\n        }.getOrDefault(false)\n\n        if (exists) return\n\n        val readersHtml = client.newCall(\n            Request.Builder().url("${AppConfig.OSCAM_BASE_URL}/readers.html").get().build()\n        ).execute().use { resp ->\n            if (!resp.isSuccessful) throw IllegalStateException("خطا در باز کردن تب Readers: ${resp.code}")\n            resp.body?.string().orEmpty()\n        }\n        val doc = Jsoup.parse(readersHtml)\n        val addForm = doc.select("form").firstOrNull { form ->\n            form.select("input[name=label], input[name*=label], select[name*=protocol], select[name=protocol]").isNotEmpty()\n        } ?: doc.select("form").firstOrNull()\n\n        if (addForm != null) {\n            val builder = FormBody.Builder()\n            var addedLabel = false\n            for (input in addForm.select("input[name]")) {\n                val n = input.attr("name")\n                if (n.isBlank()) continue\n                if (n.equals("label", true) || n.contains("label", true)) {\n                    builder.add(n, label)\n                    addedLabel = true\n                } else if (input.attr("type").equals("hidden", true) || input.hasAttr("checked")) {\n                    builder.add(n, input.attr("value"))\n                }\n            }\n            for (sel in addForm.select("select[name]")) {\n                val n = sel.attr("name")\n                if (n.isBlank()) continue\n                val ccOpt = sel.select("option").firstOrNull {\n                    it.attr("value").equals("cccam", true) || it.text().contains("cccam", true)\n                } ?: sel.select("option[selected]").firstOrNull() ?: sel.select("option").firstOrNull()\n                if (ccOpt != null) builder.add(n, ccOpt.attr("value"))\n            }\n            if (!addedLabel) builder.add("label", label)\n            if (addForm.select("select[name=protocol], input[name=protocol]").isEmpty()) {\n                builder.add("protocol", "cccam")\n            }\n            builder.add("action", "Add")\n\n            val actionAttr = addForm.attr("action").ifBlank { "readers.html" }\n            val postUrl = if (actionAttr.startsWith("http")) actionAttr else "${AppConfig.OSCAM_BASE_URL}/${actionAttr.removePrefix("/")}"\n            client.newCall(Request.Builder().url(postUrl).post(builder.build()).build()).execute().close()\n        }\n\n        val createdAfterPost = runCatching {\n            client.newCall(Request.Builder().url(checkUrl).get().build()).execute().use { resp ->\n                resp.isSuccessful && Jsoup.parse(resp.body?.string().orEmpty()).select("form").any { it.select("input[name=user]").isNotEmpty() }\n            }\n        }.getOrDefault(false)\n\n        if (!createdAfterPost) {\n            for (getUrl in listOf(\n                "${AppConfig.OSCAM_BASE_URL}/readers.html?label=$label&protocol=cccam&action=Add",\n                "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label&protocol=cccam&action=Add"\n            )) {\n                runCatching { client.newCall(Request.Builder().url(getUrl).get().build()).execute().close() }\n                val nowOk = runCatching {\n                    client.newCall(Request.Builder().url(checkUrl).get().build()).execute().use { resp ->\n                        resp.isSuccessful && Jsoup.parse(resp.body?.string().orEmpty()).select("form").any { it.select("input[name=user]").isNotEmpty() }\n                    }\n                }.getOrDefault(false)\n                if (nowOk) break\n            }\n        }\n    }\n\n    private fun deleteOscamReader(label: String) {\n        val delUrl = "${AppConfig.OSCAM_BASE_URL}/readers.html?label=$label&action=Delete"\n        client.newCall(Request.Builder().url(delUrl).get().build()).execute().use { resp ->\n            if (!resp.isSuccessful && resp.code != 404) {\n                throw IllegalStateException("خطا در حذف ریدر $label: ${resp.code}")\n            }\n        }\n    }\n\n    private fun updateOscamReaderFields(label: String, data: OscamLineData) {\n        val configUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label"\n        val html = client.newCall(Request.Builder().url(configUrl).get().build()).execute().use { resp ->\n            if (!resp.isSuccessful) {\n                throw IllegalStateException("خطا در خواندن $label: ${resp.code}")\n            }\n            resp.body?.string().orEmpty()\n        }\n        val doc = Jsoup.parse(html)\n        val form = doc.select("form").firstOrNull { it.select("input[name=user]").isNotEmpty() }\n            ?: throw IllegalStateException("فرم $label پیدا نشد")\n        val formBuilder = FormBody.Builder()\n        val addedNames = mutableSetOf<String>()\n        var foundUser = false\n\n        for (input in form.select("input[name]")) {\n            val name = input.attr("name")\n            if (name.isBlank() || name in addedNames) continue\n            val type = input.attr("type").lowercase()\n            when {\n                name == "user" -> {\n                    formBuilder.add(name, data.user?.trim().orEmpty())\n                    addedNames.add(name)\n                    foundUser = true\n                }\n                name == "password" && data.password != null -> {\n                    formBuilder.add(name, data.password.trim())\n                    addedNames.add(name)\n                }\n                name == "device" && data.device != null -> {\n                    formBuilder.add(name, data.device.trim())\n                    addedNames.add(name)\n                }\n                name == "group" -> {\n                    formBuilder.add(name, input.attr("value").ifBlank { data.group })\n                    addedNames.add(name)\n                }\n                name == "cccmaxhops" -> {\n                    formBuilder.add(name, input.attr("value").ifBlank { data.cccMaxHops })\n                    addedNames.add(name)\n                }\n                name == "ccckeepalive" || name == "enable" -> {\n                    formBuilder.add(name, "1")\n                    addedNames.add(name)\n                }\n                type == "checkbox" -> if (input.hasAttr("checked")) {\n                    formBuilder.add(name, input.attr("value").ifEmpty { "1" })\n                    addedNames.add(name)\n                }\n                type == "radio" -> if (input.hasAttr("checked")) {\n                    formBuilder.add(name, input.attr("value"))\n                    addedNames.add(name)\n                }\n                type == "submit" -> if (input.attr("value").equals("Save", true) || name == "action") {\n                    formBuilder.add(name, input.attr("value").ifEmpty { "Save" })\n                    addedNames.add(name)\n                }\n                else -> {\n                    formBuilder.add(name, input.attr("value"))\n                    addedNames.add(name)\n                }\n            }\n        }\n        if ("enable" !in addedNames) {\n            formBuilder.add("enable", "1")\n            addedNames.add("enable")\n        }\n        for (select in form.select("select[name]")) {\n            val name = select.attr("name")\n            if (name.isBlank() || name in addedNames) continue\n            if (name == "cccversion") {\n                val targetOpt = select.select("option").firstOrNull {\n                    it.attr("value").contains(data.cccVersion) || it.text().contains(data.cccVersion)\n                } ?: select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()\n                if (targetOpt != null) {\n                    formBuilder.add(name, targetOpt.attr("value"))\n                    addedNames.add(name)\n                }\n            } else {\n                val opt = select.select("option[selected]").firstOrNull() ?: select.select("option").firstOrNull()\n                if (opt != null) {\n                    formBuilder.add(name, opt.attr("value"))\n                    addedNames.add(name)\n                }\n            }\n        }\n        if (!foundUser) throw IllegalStateException("فیلد user در $label پیدا نشد")\n        if ("action" !in addedNames) formBuilder.add("action", "Save")\n        val postUrl = form.attr("action").ifBlank { "readerconfig.html" }.let { a ->\n            if (a.startsWith("http")) a else "${AppConfig.OSCAM_BASE_URL}/${a.removePrefix("/")}"\n        }\n        client.newCall(Request.Builder().url(postUrl).post(formBuilder.build()).build()).execute().use { postResp ->\n            if (!postResp.isSuccessful) {\n                throw IllegalStateException("خطا در ذخیره $label: ${postResp.code}")\n            }\n        }\n\n        if (!data.user.isNullOrBlank()) {\n            val enableUrl = "${AppConfig.OSCAM_BASE_URL}/readerconfig.html?label=$label&action=Enable"\n            runCatching {\n                client.newCall(Request.Builder().url(enableUrl).get().build()).execute().close()\n            }\n        }\n    }\n}\nEOF\n\ncat << 'EOF' > "$PKG_DIR/MainActivity.kt"\npackage com.example.cccamautoupdater\n\nimport android.content.ClipData\nimport android.content.ClipboardManager\nimport android.content.Context\nimport android.os.Bundle\nimport androidx.activity.ComponentActivity\nimport androidx.activity.compose.setContent\nimport androidx.compose.foundation.BorderStroke\nimport androidx.compose.foundation.clickable\nimport androidx.compose.foundation.layout.*\nimport androidx.compose.foundation.rememberScrollState\nimport androidx.compose.foundation.text.selection.SelectionContainer\nimport androidx.compose.foundation.verticalScroll\nimport androidx.compose.material3.*\nimport androidx.compose.runtime.*\nimport androidx.compose.ui.Alignment\nimport androidx.compose.ui.Modifier\nimport androidx.compose.ui.graphics.Color\nimport androidx.compose.ui.unit.dp\nimport kotlinx.coroutines.launch\n\nclass MainActivity : ComponentActivity() {\n    override fun onCreate(savedInstanceState: Bundle?) {\n        super.onCreate(savedInstanceState)\n        setContent {\n            Surface(modifier = Modifier.fillMaxSize(), color = MaterialTheme.colorScheme.background) {\n                var isRunning by remember { mutableStateOf(false) }\n                var statusText by remember { mutableStateOf("آماده به کار") }\n                var readerItems by remember { mutableStateOf<List<ReaderStatusItem>>(emptyList()) }\n                var statusError by remember { mutableStateOf<String?>(null) }\n                var hasPending by remember { mutableStateOf(false) }\n                var cachedText by remember { mutableStateOf("صف خالی است") }\n                var knownUsers by remember { mutableStateOf<Map<String, String>>(emptyMap()) }\n                var copiedMessage by remember { mutableStateOf<String?>(null) }\n                var newSiteUrl by remember { mutableStateOf("") }\n                var newSiteLabel by remember { mutableStateOf("") }\n                var removeQuery by remember { mutableStateOf("") }\n\n                var showAddCard by remember { mutableStateOf(false) }\n                var showRemoveCard by remember { mutableStateOf(false) }\n\n                val scope = rememberCoroutineScope()\n                val service = remember { CccamAndOscamService(applicationContext) }\n                val pageScrollState = rememberScrollState()\n                val logScrollState = rememberScrollState()\n\n                fun appendLog(msg: String) {\n                    statusText = if (statusText == "آماده به کار") msg else "$statusText\n$msg"\n                }\n\n                fun copyText(label: String, value: String) {\n                    val clipboard = getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager\n                    clipboard.setPrimaryClip(ClipData.newPlainText(label, value))\n                    copiedMessage = "کد $value کپی شد"\n                }\n\n                fun refreshState() {\n                    hasPending = service.hasPendingOrCached()\n                    cachedText = if (hasPending) service.cachedSummary() else "صف خالی است"\n                    knownUsers = service.getAllKnownUsers()\n                }\n\n                fun refreshPluginStatus(silent: Boolean = false) {\n                    scope.launch {\n                        val res = try {\n                            service.fetchReadersStatusList { msg -> if (!silent) appendLog(msg) }\n                        } catch (e: Throwable) {\n                            Result.failure(e)\n                        }\n                        res.fold(\n                            onSuccess = { list ->\n                                statusError = null\n                                readerItems = list\n                                refreshState()\n                            },\n                            onFailure = { err ->\n                                statusError = "خطای وضعیت: ${err.message}"\n                            }\n                        )\n                    }\n                }\n\n                LaunchedEffect(Unit) {\n                    refreshState()\n                    refreshPluginStatus(silent = false)\n                    while (true) {\n                        kotlinx.coroutines.delay(5000L)\n                        if (!isRunning) {\n                            refreshPluginStatus(silent = true)\n                        }\n                    }\n                }\n\n                Column(\n                    modifier = Modifier\n                        .fillMaxSize()\n                        .verticalScroll(pageScrollState)\n                        .padding(18.dp),\n                    verticalArrangement = Arrangement.Top,\n                    horizontalAlignment = Alignment.CenterHorizontally\n                ) {\n                    Text("آپدیت خودکار CCcam", style = MaterialTheme.typography.headlineSmall)\n                    Spacer(modifier = Modifier.height(4.dp))\n                    Text("ریسیور: ${AppConfig.OSCAM_BASE_URL}", style = MaterialTheme.typography.bodyMedium)\n\n                    Spacer(modifier = Modifier.height(10.dp))\n                    Card(modifier = Modifier.fillMaxWidth()) {\n                        Column(modifier = Modifier.padding(12.dp)) {\n                            Row(\n                                modifier = Modifier.fillMaxWidth(),\n                                horizontalArrangement = Arrangement.SpaceBetween,\n                                verticalAlignment = Alignment.CenterVertically\n                            ) {\n                                Text("مانیتور استاتوس ریدرها / پلاگین", style = MaterialTheme.typography.titleSmall)\n                                OutlinedButton(\n                                    onClick = { if (!isRunning) refreshPluginStatus() },\n                                    enabled = !isRunning\n                                ) {\n                                    Text("بروزرسانی وضعیت")\n                                }\n                            }\n                            Spacer(modifier = Modifier.height(8.dp))\n                            if (statusError != null) {\n                                Text(statusError!!, color = Color(0xFFB71C1C), style = MaterialTheme.typography.bodySmall)\n                            } else if (readerItems.isEmpty()) {\n                                Text("در حال بررسی وضعیت ریدرها...", style = MaterialTheme.typography.bodySmall)\n                            } else {\n                                readerItems.forEach { item ->\n                                    val isConnected = item.connectedText.contains("CONNECTED", true) ||\n                                        item.connectedText.contains("OK", true) ||\n                                        item.connectedText.contains("card", true)\n                                    val rowColor = if (isConnected) Color(0xFF1B5E20) else Color(0xFFB71C1C)\n                                    val badge = if (item.enabled) "روشن" else "خاموش"\n                                    Text(\n                                        text = "${item.label}: $badge | ${item.connectedText}" +\n                                            if (item.user.isNotBlank()) " (${item.user})" else "",\n                                        color = rowColor,\n                                        style = MaterialTheme.typography.bodySmall,\n                                        modifier = Modifier.padding(vertical = 2.dp)\n                                    )\n                                }\n                            }\n                        }\n                    }\n\n                    Spacer(modifier = Modifier.height(8.dp))\n                    Text("وضعیت صف: $cachedText", style = MaterialTheme.typography.bodySmall)\n\n                    Spacer(modifier = Modifier.height(14.dp))\n\n                    Button(\n                        onClick = {\n                            if (!isRunning) {\n                                isRunning = true\n                                copiedMessage = null\n                                statusText = "شروع آپدیت کامل..."\n                                scope.launch {\n                                    val res = try {\n                                        service.runFullUpdate { msg -> appendLog(msg) }\n                                    } catch (e: Throwable) {\n                                        Result.failure(e)\n                                    }\n                                    appendLog(\n                                        res.fold(\n                                            onSuccess = { ok -> ok },\n                                            onFailure = { err -> "خطا: ${err.message}" }\n                                        )\n                                    )\n                                    refreshState()\n                                    refreshPluginStatus()\n                                    isRunning = false\n                                }\n                            }\n                        },\n                        enabled = !isRunning,\n                        modifier = Modifier.fillMaxWidth().height(52.dp)\n                    ) {\n                        Text(if (isRunning) "در حال انجام..." else "استارت (آپدیت کامل)")\n                    }\n\n                    Spacer(modifier = Modifier.height(10.dp))\n                    Button(\n                        onClick = {\n                            if (!isRunning) {\n                                isRunning = true\n                                copiedMessage = null\n                                appendLog("در حال ادامه و ارسال به ریسیور...")\n                                scope.launch {\n                                    val res = try {\n                                        service.continueUpdate { msg -> appendLog(msg) }\n                                    } catch (e: Throwable) {\n                                        Result.failure(e)\n                                    }\n                                    appendLog(\n                                        res.fold(\n                                            onSuccess = { ok -> ok },\n                                            onFailure = { err -> "خطا: ${err.message}" }\n                                        )\n                                    )\n                                    refreshState()\n                                    refreshPluginStatus()\n                                    isRunning = false\n                                }\n                            }\n                        },\n                        enabled = !isRunning,\n                        modifier = Modifier.fillMaxWidth().height(50.dp)\n                    ) {\n                        Text("ادامه / اعمال روی ریسیور")\n                    }\n\n                    Spacer(modifier = Modifier.height(10.dp))\n                    Row(\n                        modifier = Modifier.fillMaxWidth(),\n                        horizontalArrangement = Arrangement.spacedBy(10.dp)\n                    ) {\n                        Button(\n                            onClick = {\n                                if (!isRunning) {\n                                    isRunning = true\n                                    copiedMessage = null\n                                    appendLog("روشن کردن ریدرها...")\n                                    scope.launch {\n                                        val res = try {\n                                            service.setReadersPower(true) { msg -> appendLog(msg) }\n                                        } catch (e: Throwable) {\n                                            Result.failure(e)\n                                        }\n                                        appendLog(\n                                            res.fold(\n                                                onSuccess = { ok -> ok },\n                                                onFailure = { err -> "خطا: ${err.message}" }\n                                            )\n                                        )\n                                        refreshPluginStatus()\n                                        isRunning = false\n                                    }\n                                }\n                            },\n                            enabled = !isRunning,\n                            colors = ButtonDefaults.buttonColors(containerColor = Color(0xFF1B5E20)),\n                            modifier = Modifier.weight(1f).height(48.dp)\n                        ) {\n                            Text("روشن", color = Color.White)\n                        }\n\n                        Button(\n                            onClick = {\n                                if (!isRunning) {\n                                    isRunning = true\n                                    copiedMessage = null\n                                    appendLog("خاموش کردن ریدرها...")\n                                    scope.launch {\n                                        val res = try {\n                                            service.setReadersPower(false) { msg -> appendLog(msg) }\n                                        } catch (e: Throwable) {\n                                            Result.failure(e)\n                                        }\n                                        appendLog(\n                                            res.fold(\n                                                onSuccess = { ok -> ok },\n                                                onFailure = { err -> "خطا: ${err.message}" }\n                                            )\n                                        )\n                                        refreshPluginStatus()\n                                        isRunning = false\n                                    }\n                                }\n                            },\n                            enabled = !isRunning,\n                            colors = ButtonDefaults.buttonColors(containerColor = Color(0xFFB71C1C)),\n                            modifier = Modifier.weight(1f).height(48.dp)\n                        ) {\n                            Text("خاموش", color = Color.White)\n                        }\n                    }\n\n                    Spacer(modifier = Modifier.height(14.dp))\n                    Card(modifier = Modifier.fillMaxWidth()) {\n                        Column(modifier = Modifier.padding(12.dp)) {\n                            Row(\n                                modifier = Modifier\n                                    .fillMaxWidth()\n                                    .clickable { showAddCard = !showAddCard },\n                                horizontalArrangement = Arrangement.SpaceBetween,\n                                verticalAlignment = Alignment.CenterVertically\n                            ) {\n                                Text("افزودن سایت جدید و ساخت ریدر", style = MaterialTheme.typography.titleSmall)\n                                Text(if (showAddCard) "بستن ▲" else "باز کردن ▼", style = MaterialTheme.typography.bodySmall)\n                            }\n                            if (showAddCard) {\n                                Spacer(modifier = Modifier.height(8.dp))\n                                OutlinedTextField(\n                                    value = newSiteUrl,\n                                    onValueChange = { txt -> newSiteUrl = txt },\n                                    label = { Text("آدرس سایت جدید (https://...)") },\n                                    singleLine = true,\n                                    modifier = Modifier.fillMaxWidth()\n                                )\n                                Spacer(modifier = Modifier.height(8.dp))\n                                OutlinedTextField(\n                                    value = newSiteLabel,\n                                    onValueChange = { txt -> newSiteLabel = txt },\n                                    label = { Text("نام لیبل ریدر (اختیاری)") },\n                                    singleLine = true,\n                                    modifier = Modifier.fillMaxWidth()\n                                )\n                                Spacer(modifier = Modifier.height(8.dp))\n                                Button(\n                                    onClick = {\n                                        if (!isRunning) {\n                                            isRunning = true\n                                            appendLog("در حال افزودن سایت و ساخت ریدر...")\n                                            scope.launch {\n                                                val res = try {\n                                                    service.addServerAndReader(newSiteUrl, newSiteLabel) { msg -> appendLog(msg) }\n                                                } catch (e: Throwable) {\n                                                    Result.failure(e)\n                                                }\n                                                appendLog(\n                                                    res.fold(\n                                                        onSuccess = { ok -> ok },\n                                                        onFailure = { err -> "خطا: ${err.message}" }\n                                                    )\n                                                )\n                                                if (res.isSuccess) {\n                                                    newSiteUrl = ""\n                                                    newSiteLabel = ""\n                                                }\n                                                refreshState()\n                                                refreshPluginStatus()\n                                                isRunning = false\n                                            }\n                                        }\n                                    },\n                                    enabled = !isRunning,\n                                    modifier = Modifier.fillMaxWidth()\n                                ) {\n                                    Text("دریافت، ساخت ریدر و افزودن")\n                                }\n                            }\n                        }\n                    }\n\n                    Spacer(modifier = Modifier.height(12.dp))\n                    Card(modifier = Modifier.fillMaxWidth()) {\n                        Column(modifier = Modifier.padding(12.dp)) {\n                            Row(\n                                modifier = Modifier\n                                    .fillMaxWidth()\n                                    .clickable { showRemoveCard = !showRemoveCard },\n                                horizontalArrangement = Arrangement.SpaceBetween,\n                                verticalAlignment = Alignment.CenterVertically\n                            ) {\n                                Text("حذف سایت از کارافتاده و ریدر آن", style = MaterialTheme.typography.titleSmall)\n                                Text(if (showRemoveCard) "بستن ▲" else "باز کردن ▼", style = MaterialTheme.typography.bodySmall)\n                            }\n                            if (showRemoveCard) {\n                                Spacer(modifier = Modifier.height(8.dp))\n                                OutlinedTextField(\n                                    value = removeQuery,\n                                    onValueChange = { txt -> removeQuery = txt },\n                                    label = { Text("آدرس یا نام سایت برای حذف") },\n                                    singleLine = true,\n                                    modifier = Modifier.fillMaxWidth()\n                                )\n                                Spacer(modifier = Modifier.height(8.dp))\n                                OutlinedButton(\n                                    onClick = {\n                                        if (!isRunning) {\n                                            isRunning = true\n                                            appendLog("در حال حذف سایت و ریدر...")\n                                            scope.launch {\n                                                val res = try {\n                                                    service.removeServerAndReader(removeQuery) { msg -> appendLog(msg) }\n                                                } catch (e: Throwable) {\n                                                    Result.failure(e)\n                                                }\n                                                appendLog(\n                                                    res.fold(\n                                                        onSuccess = { ok -> ok },\n                                                        onFailure = { err -> "خطا: ${err.message}" }\n                                                    )\n                                                )\n                                                if (res.isSuccess) removeQuery = ""\n                                                refreshState()\n                                                refreshPluginStatus()\n                                                isRunning = false\n                                            }\n                                        }\n                                    },\n                                    enabled = !isRunning,\n                                    modifier = Modifier.fillMaxWidth()\n                                ) {\n                                    Text("حذف کامل سایت و ریدر")\n                                }\n                            }\n                        }\n                    }\n\n                    Spacer(modifier = Modifier.height(14.dp))\n                    Card(\n                        modifier = Modifier.fillMaxWidth(),\n                        border = BorderStroke(1.dp, MaterialTheme.colorScheme.outlineVariant)\n                    ) {\n                        Column(\n                            modifier = Modifier.padding(12.dp),\n                            horizontalAlignment = Alignment.Start\n                        ) {\n                            Text("باکس کپی یوزرها", style = MaterialTheme.typography.titleSmall)\n                            Spacer(modifier = Modifier.height(6.dp))\n                            if (knownUsers.isEmpty()) {\n                                Text("هنوز یوزری دریافت یا ثبت نشده است.", style = MaterialTheme.typography.bodySmall)\n                            } else {\n                                SelectionContainer {\n                                    Column {\n                                        knownUsers.forEach { (lbl, usr) ->\n                                            Row(\n                                                modifier = Modifier\n                                                    .fillMaxWidth()\n                                                    .padding(vertical = 4.dp),\n                                                horizontalArrangement = Arrangement.SpaceBetween,\n                                                verticalAlignment = Alignment.CenterVertically\n                                            ) {\n                                                Text("$lbl: $usr", style = MaterialTheme.typography.bodyMedium)\n                                                OutlinedButton(onClick = { copyText(lbl, usr) }) {\n                                                    Text("کپی")\n                                                }\n                                            }\n                                        }\n                                    }\n                                }\n                            }\n                            copiedMessage?.let { msg ->\n                                Spacer(modifier = Modifier.height(4.dp))\n                                Text(msg, color = Color(0xFF1B5E20), style = MaterialTheme.typography.bodySmall)\n                            }\n                        }\n                    }\n\n                    Spacer(modifier = Modifier.height(14.dp))\n                    if (isRunning) {\n                        CircularProgressIndicator()\n                        Spacer(modifier = Modifier.height(10.dp))\n                    }\n                    Card(\n                        modifier = Modifier.fillMaxWidth(),\n                        border = BorderStroke(1.dp, MaterialTheme.colorScheme.outlineVariant)\n                    ) {\n                        Column(\n                            modifier = Modifier\n                                .fillMaxWidth()\n                                .heightIn(min = 90.dp, max = 180.dp)\n                                .verticalScroll(logScrollState)\n                                .padding(12.dp)\n                        ) {\n                            Text(\n                                text = statusText,\n                                style = MaterialTheme.typography.bodySmall,\n                                color = if (statusText.contains("خطا") || statusText.contains("ناموفق")) {\n                                    Color(0xFFB71C1C)\n                                } else {\n                                    MaterialTheme.colorScheme.onSurface\n                                }\n                            )\n                        }\n                    }\n                    Spacer(modifier = Modifier.height(8.dp))\n                    Row(\n                        modifier = Modifier.fillMaxWidth(),\n                        horizontalArrangement = Arrangement.spacedBy(8.dp)\n                    ) {\n                        OutlinedButton(\n                            onClick = { copyText("log", statusText) },\n                            modifier = Modifier.weight(1f)\n                        ) {\n                            Text("\u06a9\u067e\u06cc \u0644\u0627\u06af")\n                        }\n                        OutlinedButton(\n                            onClick = {\n                                try {\n                                    val dir = android.os.Environment.getExternalStoragePublicDirectory(\n                                        android.os.Environment.DIRECTORY_DOWNLOADS\n                                    )\n                                    if (!dir.exists()) dir.mkdirs()\n                                    val ts = java.text.SimpleDateFormat("yyyyMMdd_HHmmss", java.util.Locale.US)\n                                        .format(java.util.Date())\n                                    val outFile = java.io.File(dir, "cccam_log_$ts.txt")\n                                    outFile.writeText(statusText, Charsets.UTF_8)\n                                    copiedMessage = "\u0641\u0627\u06cc\u0644 \u0630\u062e\u06cc\u0631\u0647 \u0634\u062f: ${outFile.name}"\n                                } catch (e: Exception) {\n                                    copiedMessage = "\u062e\u0637\u0627 \u062f\u0631 \u0630\u062e\u06cc\u0631\u0647 \u0644\u0627\u06af: ${e.message}"\n                                }\n                            },\n                            modifier = Modifier.weight(1f)\n                        ) {\n                            Text("\u062f\u0627\u0646\u0644\u0648\u062f \u0644\u0627\u06af (.txt)")
                        }
                    }
                    Spacer(modifier = Modifier.height(24.dp))
                }
            }
        }
    }
}
EOF