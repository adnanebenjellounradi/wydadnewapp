package com.example.wydad

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import android.view.WindowManager
import androidx.biometric.BiometricManager
import androidx.biometric.BiometricPrompt
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec

// FlutterFragmentActivity : nécessaire à la fenêtre empreinte / Face / code du téléphone (BiometricPrompt)
class MainActivity : FlutterFragmentActivity() {
    private var cameraResult: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "wac/screen_guard")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "secureOn" -> {
                        window.addFlags(WindowManager.LayoutParams.FLAG_SECURE); result.success(null)
                    }
                    "secureOff" -> {
                        window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE); result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
        // Caméra pour la vérification d'identité ShareID (WebView du wallet)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "wac/camera")
            .setMethodCallHandler { call, result ->
                if (call.method != "request") {
                    result.notImplemented(); return@setMethodCallHandler
                }
                if (Build.VERSION.SDK_INT < 23 ||
                    checkSelfPermission(Manifest.permission.CAMERA) == PackageManager.PERMISSION_GRANTED) {
                    result.success(true)
                } else {
                    cameraResult?.success(false)
                    cameraResult = result
                    requestPermissions(arrayOf(Manifest.permission.CAMERA), CAMERA_REQUEST)
                }
            }
        // Verrou du wallet (empreinte / visage / code du téléphone) + stockage chiffré (Android Keystore)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "wac/secure")
            .setMethodCallHandler { call, result ->
                try {
                    when (call.method) {
                        "canAuth" -> result.success(canAuth())
                        "auth" -> authenticate(
                            call.argument<String>("title") ?: "",
                            call.argument<String>("subtitle") ?: "",
                            result
                        )
                        "write" -> {
                            secureWrite(call.argument<String>("key")!!, call.argument<String>("value")!!)
                            result.success(true)
                        }
                        "read" -> result.success(secureRead(call.argument<String>("key")!!))
                        "delete" -> {
                            securePrefs().edit().remove(call.argument<String>("key")!!).apply()
                            result.success(true)
                        }
                        else -> result.notImplemented()
                    }
                } catch (e: Exception) {
                    result.error("secure", e.message, null)
                }
            }
    }

    // ─── Empreinte / visage / code du téléphone ───
    private fun authenticators(): Int =
        if (Build.VERSION.SDK_INT >= 30)
            BiometricManager.Authenticators.BIOMETRIC_WEAK or BiometricManager.Authenticators.DEVICE_CREDENTIAL
        else BiometricManager.Authenticators.BIOMETRIC_WEAK

    private fun canAuth(): Boolean {
        val bm = BiometricManager.from(this)
        if (bm.canAuthenticate(authenticators()) == BiometricManager.BIOMETRIC_SUCCESS) return true
        // Android < 11 : code / schéma du téléphone accepté via setDeviceCredentialAllowed
        if (Build.VERSION.SDK_INT < 30) {
            val km = getSystemService(Context.KEYGUARD_SERVICE) as android.app.KeyguardManager
            return km.isDeviceSecure
        }
        return false
    }

    private fun authenticate(title: String, subtitle: String, result: MethodChannel.Result) {
        var done = false
        fun reply(ok: Boolean) {
            if (!done) {
                done = true; result.success(ok)
            }
        }
        val prompt = BiometricPrompt(this, ContextCompat.getMainExecutor(this),
            object : BiometricPrompt.AuthenticationCallback() {
                override fun onAuthenticationSucceeded(r: BiometricPrompt.AuthenticationResult) = reply(true)
                override fun onAuthenticationError(code: Int, msg: CharSequence) = reply(false)
            })
        val b = BiometricPrompt.PromptInfo.Builder().setTitle(title)
        if (subtitle.isNotEmpty()) b.setSubtitle(subtitle)
        if (Build.VERSION.SDK_INT >= 30) {
            b.setAllowedAuthenticators(authenticators())
        } else {
            @Suppress("DEPRECATION")
            b.setDeviceCredentialAllowed(true)
        }
        prompt.authenticate(b.build())
    }

    // ─── Stockage chiffré : AES-GCM, clé dans l'Android Keystore (jamais exportée) ───
    private fun securePrefs() = getSharedPreferences("wac_secure_store", Context.MODE_PRIVATE)

    private fun key(): SecretKey {
        val ks = KeyStore.getInstance("AndroidKeyStore").apply { load(null) }
        (ks.getKey(KEY_ALIAS, null) as? SecretKey)?.let { return it }
        val g = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, "AndroidKeyStore")
        g.init(
            KeyGenParameterSpec.Builder(KEY_ALIAS, KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT)
                .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                .setKeySize(256)
                .build()
        )
        return g.generateKey()
    }

    private fun secureWrite(k: String, v: String) {
        val c = Cipher.getInstance("AES/GCM/NoPadding")
        c.init(Cipher.ENCRYPT_MODE, key())
        val enc = c.doFinal(v.toByteArray(Charsets.UTF_8))
        val packed = Base64.encodeToString(c.iv, Base64.NO_WRAP) + ":" + Base64.encodeToString(enc, Base64.NO_WRAP)
        securePrefs().edit().putString(k, packed).apply()
    }

    private fun secureRead(k: String): String? {
        val packed = securePrefs().getString(k, null) ?: return null
        val parts = packed.split(":")
        if (parts.size != 2) return null
        return try {
            val c = Cipher.getInstance("AES/GCM/NoPadding")
            c.init(Cipher.DECRYPT_MODE, key(), GCMParameterSpec(128, Base64.decode(parts[0], Base64.NO_WRAP)))
            String(c.doFinal(Base64.decode(parts[1], Base64.NO_WRAP)), Charsets.UTF_8)
        } catch (e: Exception) {
            null
        }
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<out String>, grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == CAMERA_REQUEST) {
            cameraResult?.success(grantResults.isNotEmpty() && grantResults[0] == PackageManager.PERMISSION_GRANTED)
            cameraResult = null
        }
    }

    companion object {
        private const val CAMERA_REQUEST = 4242
        private const val KEY_ALIAS = "wac_secure_key"
    }
}
