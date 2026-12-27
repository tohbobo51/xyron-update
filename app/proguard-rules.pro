# Keep native/JNI game engine bridges intact
-keepclasseswithmembernames class com.nvidia.devtech.*, com.wardrumstudios.utils.*
-keep public class com.nvidia.devtech.* { *; }
-keep public class com.wardrumstudios.utils.* { *; }
-keep public class com.xyron.game.main.* { *; }

# Keep WebView JS bridge and @JavascriptInterface methods intact
-keep class com.xyron.game.webui.** { *; }
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}

# Keep attributes required for reflection / JNI / debugging
-keepattributes Exceptions, InnerClasses, Signature, Deprecated, SourceFile, LineNumberTable, *Annotation*, EnclosingMethod

-dontwarn android.webkit.JavascriptInterface
-dontwarn org.jetbrains.annotations.**
