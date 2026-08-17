package com.nahianprince.unishuffle

import android.content.Context
import android.os.Build
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import java.net.HttpURLConnection
import java.net.URL
import java.net.URLEncoder
import kotlin.concurrent.thread

class MainActivity : FlutterActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        trackFirstInstall()
    }

    private fun trackFirstInstall() {
        val prefs = getSharedPreferences("app_prefs", Context.MODE_PRIVATE)
        val isFirstLaunch = prefs.getBoolean("is_first_launch", true)

        if (isFirstLaunch) {
            thread {
                try {
                    val deviceModel = URLEncoder.encode(Build.MODEL, "UTF-8")
                    val manufacturer = URLEncoder.encode(Build.MANUFACTURER, "UTF-8")
                    val androidVersion = URLEncoder.encode(Build.VERSION.RELEASE, "UTF-8")

                    val scriptUrl = "https://script.google.com/macros/s/AKfycbxnym4isYGur545ihafn0Tjk2FiIngx3rvJSIswQj9vrRW67EY17bNRoBkpapxW7v9L/exec" +
                            "?model=$deviceModel&brand=$manufacturer&os=$androidVersion"

                    val url = URL(scriptUrl)
                    val connection = url.openConnection() as HttpURLConnection
                    connection.requestMethod = "GET"
                    connection.instanceFollowRedirects = true // Crucial for Google Apps Script redirects
                    connection.connectTimeout = 5000
                    connection.readTimeout = 5000

                    if (connection.responseCode == HttpURLConnection.HTTP_OK) {
                        prefs.edit().putBoolean("is_first_launch", false).apply()
                    }
                    connection.disconnect()
                } catch (e: Exception) {
                    e.printStackTrace()
                }
            }
        }
    }
}