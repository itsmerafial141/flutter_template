# Keep Firebase and Google services model classes
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Keep Flutter embedding
-keep class io.flutter.embedding.** { *; }

# Keep GetX generated classes (if any dynamic usage)
-keep class ** extends GetxController { *; }

# Keep data classes used by reflection (Hive adapters are generated, generally safe)
-keep class **.R$* { *; }
-keepclassmembers class * {
    @com.google.gson.annotations.SerializedName <fields>;
}

# Keep Sentry SDK classes so obfuscation does not strip crash reporting
-keep class io.sentry.** { *; }
-keep class io.sentry.android.** { *; }
-keep class org.slf4j.** { *; }
-keepclassmembers class io.sentry.android.** { *; }
-dontwarn io.sentry.**
-dontwarn org.slf4j.**


-dontwarn com.google.android.play.core.splitcompat.SplitCompatApplication
-dontwarn com.google.android.play.core.splitinstall.SplitInstallException
-dontwarn com.google.android.play.core.splitinstall.SplitInstallManager
-dontwarn com.google.android.play.core.splitinstall.SplitInstallManagerFactory
-dontwarn com.google.android.play.core.splitinstall.SplitInstallRequest$Builder
-dontwarn com.google.android.play.core.splitinstall.SplitInstallRequest
-dontwarn com.google.android.play.core.splitinstall.SplitInstallSessionState
-dontwarn com.google.android.play.core.splitinstall.SplitInstallStateUpdatedListener
-dontwarn com.google.android.play.core.tasks.OnFailureListener
-dontwarn com.google.android.play.core.tasks.OnSuccessListener
-dontwarn com.google.android.play.core.tasks.Task
