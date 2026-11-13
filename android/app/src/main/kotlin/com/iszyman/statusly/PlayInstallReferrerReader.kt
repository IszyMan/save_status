package com.iszyman.statusly

import android.content.Context
import android.net.Uri
import android.os.Handler
import android.os.Looper
import com.android.installreferrer.api.InstallReferrerClient
import com.android.installreferrer.api.InstallReferrerStateListener
import io.flutter.plugin.common.MethodChannel
import java.util.Locale

class PlayInstallReferrerReader(context: Context) {

    private val appContext = context.applicationContext

    private val preferences = appContext.getSharedPreferences(
        "statusly_install_referrer",
        Context.MODE_PRIVATE
    )

    private val handler = Handler(Looper.getMainLooper())

    private val pendingResults = mutableListOf<MethodChannel.Result>()

    private var client: InstallReferrerClient? = null

    private var timeout: Runnable? = null

    private var closed = false

    fun read(result: MethodChannel.Result) {
        if (closed) {
            result.error(
                "REFERRER_CLOSED",
                "Install referrer reader is unavailable.",
                null
            )
            return
        }

        if (preferences.getBoolean("lookup_complete", false)) {
            result.success(
                mapOf(
                    "status" to "ok",
                    "referral_code" to preferences
                        .getString("referral_code", "")
                        .orEmpty()
                )
            )
            return
        }

        pendingResults.add(result)

        // Share one lookup between simultaneous Flutter requests.
        if (pendingResults.size > 1) return

        val activeClient = InstallReferrerClient
            .newBuilder(appContext)
            .build()

        client = activeClient

        val timeoutTask = Runnable {
            if (client === activeClient) {
                finishError(
                    "REFERRER_TIMEOUT",
                    "Could not read the Google Play install referrer. Please retry."
                )
            }
        }

        timeout = timeoutTask
        handler.postDelayed(timeoutTask, 10000L)

        try {
            activeClient.startConnection(
                object : InstallReferrerStateListener {

                    override fun onInstallReferrerSetupFinished(
                        responseCode: Int
                    ) {
                        handler.post {
                            if (client !== activeClient || closed) {
                                return@post
                            }

                            when (responseCode) {
                                InstallReferrerClient
                                    .InstallReferrerResponse.OK -> {
                                    try {
                                        val details =
                                            activeClient.installReferrer

                                        val rawReferrer =
                                            details.installReferrer.orEmpty()

                                        val referralCode = extractCode(
                                            rawReferrer
                                        )

                                        // Persist before acknowledging success.
                                        val saved = preferences.edit()
                                            .putString(
                                                "referral_code",
                                                referralCode
                                            )
                                            .putBoolean(
                                                "lookup_complete",
                                                true
                                            )
                                            .commit()

                                        if (!saved) {
                                            finishError(
                                                "REFERRER_STORAGE",
                                                "Could not save installation attribution."
                                            )
                                            return@post
                                        }

                                        finishSuccess(
                                            mapOf(
                                                "status" to "ok",
                                                "referral_code" to referralCode
                                            )
                                        )
                                    } catch (exception: Exception) {
                                        finishError(
                                            "REFERRER_READ_FAILED",
                                            "Could not read installation attribution. Please retry."
                                        )
                                    }
                                }

                                InstallReferrerClient
                                    .InstallReferrerResponse
                                    .FEATURE_NOT_SUPPORTED -> {
                                    // Allow normal use where the API is unavailable.
                                    // Do not cache this as a successful lookup.
                                    finishSuccess(
                                        mapOf(
                                            "status" to "unsupported",
                                            "referral_code" to ""
                                        )
                                    )
                                }

                                else -> {
                                    finishError(
                                        "REFERRER_UNAVAILABLE",
                                        "Google Play installation attribution is temporarily unavailable. Please retry."
                                    )
                                }
                            }
                        }
                    }

                    override fun onInstallReferrerServiceDisconnected() {
                        handler.post {
                            if (client === activeClient && !closed) {
                                finishError(
                                    "REFERRER_DISCONNECTED",
                                    "Google Play disconnected. Please retry."
                                )
                            }
                        }
                    }
                }
            )
        } catch (exception: Exception) {
            finishError(
                "REFERRER_CONNECTION_FAILED",
                "Could not connect to Google Play installation attribution."
            )
        }
    }

    private fun extractCode(rawReferrer: String): String {
        if (rawReferrer.isBlank()) return ""

        return try {
            val code = Uri.parse(
                "https://statusly.invalid/?$rawReferrer"
            ).getQueryParameter("referral_code")
                ?.trim()
                ?.uppercase(Locale.ROOT)
                .orEmpty()

            // Matches your generated six-character referral codes.
            if (Regex("^[A-Z0-9]{6}$").matches(code)) {
                code
            } else {
                ""
            }
        } catch (exception: Exception) {
            ""
        }
    }

    private fun finishSuccess(value: Map<String, String>) {
        val results = pendingResults.toList()
        pendingResults.clear()

        releaseConnection()

        results.forEach { result ->
            result.success(value)
        }
    }

    private fun finishError(code: String, message: String) {
        val results = pendingResults.toList()
        pendingResults.clear()

        releaseConnection()

        results.forEach { result ->
            result.error(code, message, null)
        }
    }

    private fun releaseConnection() {
        timeout?.let { handler.removeCallbacks(it) }
        timeout = null

        val previousClient = client
        client = null

        try {
            previousClient?.endConnection()
        } catch (_: Exception) {
            // The connection may already have been disconnected.
        }
    }

    fun close() {
        closed = true

        finishError(
            "REFERRER_CLOSED",
            "Install referrer reader was closed."
        )
    }
}