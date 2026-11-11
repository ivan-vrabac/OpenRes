# flutter_local_notifications reads its saved notifications with Gson, on boot and after an update:
# without these the shrinker strips the generic types and that receiver crashes the app.
-keepattributes Signature
-keepattributes *Annotation*
-keep class com.dexterous.** { *; }
-keep class com.google.gson.reflect.TypeToken { *; }
-keep class * extends com.google.gson.reflect.TypeToken
-keep public class * implements java.lang.reflect.Type

# Google Play's notice "Your app uses deprecated APIs or parameters for edge-to-edge" (owner 2026-11-11).
# Flutter's engine still carries the window colour calls for Android 14 and older (every release up to 3.50 beta
# does; they do nothing from Android 15 on), and Play flags any app whose code contains them. Removed from the
# code here; MainActivity.seeThroughBarsBeforeAndroid15 gives the older phones the same see-through bars.
# Harmless once Flutter drops the calls itself. Delete together with that method when minSdk reaches 35.
-assumenosideeffects class android.view.Window {
    public void setStatusBarColor(int);
    public void setNavigationBarColor(int);
    public void setNavigationBarDividerColor(int);
}
