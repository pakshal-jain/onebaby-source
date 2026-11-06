# ── Flutter core ────────────────────────────────────────────────────────────
# Flutter's own rules are applied automatically by the Gradle plugin; these are
# belt-and-suspenders keeps plus rules for the native plugins this app uses so
# R8 shrinking never strips a class reached only via reflection/JNI.
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }
-keep class io.flutter.embedding.** { *; }
-dontwarn io.flutter.embedding.**

# ── flutter_local_notifications ─────────────────────────────────────────────
# Uses Gson + scheduled receivers reached by the OS via reflection.
-keep class com.dexterous.** { *; }
-keep class com.google.gson.** { *; }
-keep class * extends com.google.gson.TypeAdapter
-keepattributes Signature
-keepattributes *Annotation*

# ── in_app_purchase / Play Billing ──────────────────────────────────────────
-keep class com.android.billingclient.** { *; }
-keep class com.android.vending.billing.** { *; }
-dontwarn com.android.billingclient.**

# ── flutter_sound / audioplayers ────────────────────────────────────────────
-keep class com.dooboolab.** { *; }
-keep class xyz.canardoux.** { *; }
-dontwarn com.dooboolab.**

# ── permission_handler / image_picker / shared_preferences ──────────────────
# These ship consumer rules in their AARs; keep their entrypoints defensively.
-keep class androidx.core.app.** { *; }
-keep class androidx.lifecycle.** { *; }

# ── Kotlin / coroutines / annotations ───────────────────────────────────────
-dontwarn kotlin.**
-dontwarn kotlinx.**
-keepclassmembers class **$WhenMappings { <fields>; }

# Keep enum values() / valueOf() (used by fromJson/serialization).
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

# Keep native-method-bearing classes (JNI).
-keepclasseswithmembernames class * {
    native <methods>;
}
