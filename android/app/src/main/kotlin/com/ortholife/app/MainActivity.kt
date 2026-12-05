package com.ortholife.app

import android.app.KeyguardManager
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyPermanentlyInvalidatedException
import android.security.keystore.KeyProperties
import android.view.WindowManager
import androidx.biometric.BiometricManager
import androidx.biometric.BiometricManager.Authenticators.BIOMETRIC_STRONG
import androidx.biometric.BiometricManager.Authenticators.BIOMETRIC_WEAK
import androidx.biometric.BiometricManager.Authenticators.DEVICE_CREDENTIAL
import androidx.biometric.BiometricPrompt
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey

/**
 * FlutterFragmentActivity é exigida pelo BiometricPrompt.
 *
 * Canal "com.ortholife.app/security":
 *  - capabilities: classe da biometria (forte/fraca), credencial do aparelho e
 *    sensores existentes (digital, rosto, íris);
 *  - authenticate: BiometricPrompt oficial. No modo "biometric" exige
 *    BIOMETRIC_STRONG e usa uma chave AES do Keystore vinculada à biometria
 *    (invalidada pelo sistema se uma nova biometria for cadastrada);
 *  - enrollBiometric / removeBiometric: cria/apaga essa chave;
 *  - setSecure: FLAG_SECURE (oculta em "Recentes" e bloqueia capturas).
 * Nenhum dado biométrico chega ao app: o sistema só informa sucesso ou erro.
 */
class MainActivity : FlutterFragmentActivity() {
    private val channelName = "com.ortholife.app/security"
    private val keyAlias = "ortholife_biometric_v1"
    private var pending: MethodChannel.Result? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Protegido desde o início; o Dart ajusta conforme a preferência.
        setSecure(true)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName).setMethodCallHandler { call, result ->
            try {
                when (call.method) {
                    "capabilities" -> result.success(capabilities())
                    "authenticate" -> authenticate(call, result)
                    "enrollBiometric" -> result.success(enrollKey())
                    "removeBiometric" -> {
                        deleteKey()
                        result.success(true)
                    }
                    "setSecure" -> {
                        setSecure(call.argument<Boolean>("secure") ?: true)
                        result.success(null)
                    }
                    "setPrivacyCover" -> result.success(null) // Android usa FLAG_SECURE
                    else -> result.notImplemented()
                }
            } catch (e: Exception) {
                // Nunca inclui dados do usuário na mensagem.
                result.error("security_error", e.javaClass.simpleName, null)
            }
        }
    }

    private fun setSecure(secure: Boolean) {
        if (secure) {
            window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
        } else {
            window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
        }
    }

    private fun status(code: Int): String = when (code) {
        BiometricManager.BIOMETRIC_SUCCESS -> "ok"
        BiometricManager.BIOMETRIC_ERROR_NONE_ENROLLED -> "none_enrolled"
        BiometricManager.BIOMETRIC_ERROR_NO_HARDWARE -> "no_hardware"
        BiometricManager.BIOMETRIC_ERROR_HW_UNAVAILABLE -> "unavailable"
        BiometricManager.BIOMETRIC_ERROR_SECURITY_UPDATE_REQUIRED -> "update_required"
        BiometricManager.BIOMETRIC_ERROR_UNSUPPORTED -> "unsupported"
        else -> "unknown"
    }

    private fun capabilities(): Map<String, Any> {
        val bm = BiometricManager.from(this)
        val km = getSystemService(Context.KEYGUARD_SERVICE) as KeyguardManager
        val pm = packageManager
        val q = Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q
        return mapOf(
            "platform" to "android",
            "sdk" to Build.VERSION.SDK_INT,
            "strong" to status(bm.canAuthenticate(BIOMETRIC_STRONG)),
            "weak" to status(bm.canAuthenticate(BIOMETRIC_WEAK)),
            "device" to km.isDeviceSecure,
            "fingerprint" to pm.hasSystemFeature(PackageManager.FEATURE_FINGERPRINT),
            "face" to (q && pm.hasSystemFeature(PackageManager.FEATURE_FACE)),
            "iris" to (q && pm.hasSystemFeature(PackageManager.FEATURE_IRIS)),
            "hasKey" to (loadKey() != null),
        )
    }

    // ---------------- Chave vinculada à biometria ----------------

    private fun keyStore(): KeyStore = KeyStore.getInstance("AndroidKeyStore").apply { load(null) }

    private fun loadKey(): SecretKey? = try {
        keyStore().getKey(keyAlias, null) as? SecretKey
    } catch (e: Exception) {
        null
    }

    private fun deleteKey() {
        try {
            keyStore().deleteEntry(keyAlias)
        } catch (_: Exception) {
        }
    }

    private fun enrollKey(): Boolean = try {
        deleteKey()
        val builder = KeyGenParameterSpec.Builder(
            keyAlias,
            KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT,
        )
            .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
            .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
            .setKeySize(256)
            .setUserAuthenticationRequired(true)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
            builder.setInvalidatedByBiometricEnrollment(true)
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            // Cada uso exige biometria forte (sem janela de validade).
            builder.setUserAuthenticationParameters(0, KeyProperties.AUTH_BIOMETRIC_STRONG)
        }
        val generator = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, "AndroidKeyStore")
        generator.init(builder.build())
        generator.generateKey()
        true
    } catch (e: Exception) {
        false
    }

    // ---------------- Autenticação ----------------

    private fun authenticate(call: MethodCall, result: MethodChannel.Result) {
        if (pending != null) {
            result.success(mapOf("result" to "in_progress"))
            return
        }
        val mode = call.argument<String>("mode") ?: "biometric"
        val title = call.argument<String>("title") ?: "ORTHO LIFE"
        val subtitle = call.argument<String>("subtitle") ?: ""
        val negative = call.argument<String>("negative") ?: "Cancelar"

        val builder = BiometricPrompt.PromptInfo.Builder()
            .setTitle(title)
            .setSubtitle(subtitle)
            .setConfirmationRequired(false)
        var crypto: BiometricPrompt.CryptoObject? = null

        if (mode == "biometric") {
            val key = loadKey()
            if (key == null) {
                result.success(mapOf("result" to "no_key"))
                return
            }
            val cipher = Cipher.getInstance("AES/GCM/NoPadding")
            try {
                cipher.init(Cipher.ENCRYPT_MODE, key)
            } catch (e: KeyPermanentlyInvalidatedException) {
                deleteKey()
                result.success(mapOf("result" to "key_invalidated"))
                return
            }
            crypto = BiometricPrompt.CryptoObject(cipher)
            builder.setAllowedAuthenticators(BIOMETRIC_STRONG).setNegativeButtonText(negative)
        } else {
            val r = Build.VERSION.SDK_INT >= Build.VERSION_CODES.R
            // Antes do Android 11 o sistema só aceita credencial combinada com biometria fraca.
            val allowed = when {
                !r -> BIOMETRIC_WEAK or DEVICE_CREDENTIAL
                mode == "device" -> DEVICE_CREDENTIAL
                else -> BIOMETRIC_STRONG or DEVICE_CREDENTIAL
            }
            builder.setAllowedAuthenticators(allowed)
        }

        pending = result
        val prompt = BiometricPrompt(this, ContextCompat.getMainExecutor(this), object : BiometricPrompt.AuthenticationCallback() {
            override fun onAuthenticationSucceeded(res: BiometricPrompt.AuthenticationResult) {
                if (crypto != null) {
                    // Prova de que a chave vinculada à biometria foi liberada pelo sistema.
                    try {
                        res.cryptoObject?.cipher?.doFinal(byteArrayOf(0x4f, 0x4c)) ?: throw IllegalStateException()
                    } catch (e: Exception) {
                        finish("error")
                        return
                    }
                }
                finish("success")
            }

            override fun onAuthenticationError(code: Int, msg: CharSequence) {
                finish(
                    when (code) {
                        BiometricPrompt.ERROR_NEGATIVE_BUTTON -> "fallback"
                        BiometricPrompt.ERROR_USER_CANCELED, BiometricPrompt.ERROR_CANCELED, BiometricPrompt.ERROR_TIMEOUT -> "canceled"
                        BiometricPrompt.ERROR_LOCKOUT -> "locked_out"
                        BiometricPrompt.ERROR_LOCKOUT_PERMANENT -> "locked_out_permanent"
                        BiometricPrompt.ERROR_NO_BIOMETRICS -> "not_enrolled"
                        BiometricPrompt.ERROR_NO_DEVICE_CREDENTIAL -> "no_credential"
                        BiometricPrompt.ERROR_HW_UNAVAILABLE, BiometricPrompt.ERROR_HW_NOT_PRESENT -> "unavailable"
                        else -> "error"
                    },
                )
            }

            // Leitura não reconhecida: o próprio prompt pede nova tentativa.
            override fun onAuthenticationFailed() {}
        })
        try {
            if (crypto != null) prompt.authenticate(builder.build(), crypto) else prompt.authenticate(builder.build())
        } catch (e: Exception) {
            finish("unavailable")
        }
    }

    private fun finish(result: String) {
        val r = pending ?: return
        pending = null
        r.success(mapOf("result" to result))
    }
}
