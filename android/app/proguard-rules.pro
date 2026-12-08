# flutter_local_notifications keeps scheduled notifications as JSON through
# Gson. R8 strips the generic signatures its TypeToken needs, so in release
# every schedule/cancel threw "Missing type parameter" and no reminder was
# scheduled. Keep them (as the plugin's README asks).
-keepattributes Signature
-keep class com.dexterous.** { *; }
-keep class com.google.gson.reflect.TypeToken { *; }
-keep class * extends com.google.gson.reflect.TypeToken

# Meta Audience Network (gma_mediation_meta) references this annotation
# from its own classes; it is compile-time only and not shipped.
-dontwarn com.facebook.infer.annotation.**
