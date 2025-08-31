# Keep Pusher classes
-keep class com.github.chinloyal.pusher_client.** { *; }

# Keep SLF4J classes to fix R8 missing StaticLoggerBinder
-keep class org.slf4j.** { *; }
-dontwarn org.slf4j.**

# Optional: Keep Firebase Messaging classes
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**
