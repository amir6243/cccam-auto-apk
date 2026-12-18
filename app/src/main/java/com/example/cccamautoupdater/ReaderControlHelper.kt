package com.example.cccamautoupdater

import android.os.Handler
import android.os.Looper

class ReaderControlHelper(
    private val fetchStatus: () -> Unit,
    private val setReaderEnabled: (Boolean) -> Unit,
    private val resumeCheckpoint: () -> Unit,
    private val syncReadersToReceiver: () -> Unit = {}
) {
    private val handler = Handler(Looper.getMainLooper())
    private var running = false
    private var isChecking = false

    private val pollRunnable = object : Runnable {
        override fun run() {
            if (!running) return
            if (!isChecking) {
                isChecking = true
                try {
                    fetchStatus()
                } finally {
                    isChecking = false
                }
            }
            handler.postDelayed(this, 5000L)
        }
    }

    fun startAutoStatus() {
        if (running) return
        running = true
        handler.post(pollRunnable)
    }

    fun stopAutoStatus() {
        running = false
        handler.removeCallbacks(pollRunnable)
    }

    fun onPowerOnClick() = setReaderEnabled(true)
    fun onPowerOffClick() = setReaderEnabled(false)
    fun onResumeClick() {
        resumeCheckpoint()
        syncReadersToReceiver()
    }

    fun tagLineStatus(lineKey: String, seenKeys: MutableSet<String>): String {
        return if (seenKeys.add(lineKey)) "جدید" else "قدیمی"
    }
}
