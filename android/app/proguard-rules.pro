# Don't remove any Firebase class
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Razorpay
-keep class com.razorpay.** { *; }
-dontwarn com.razorpay.**

# Kotlin
-keep class kotlin.** { *; }
-dontwarn kotlin.**

# Retrofit (if used)
-keep class retrofit2.** { *; }
-dontwarn retrofit2.**
