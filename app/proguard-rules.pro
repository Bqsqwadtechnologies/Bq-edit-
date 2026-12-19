# Project-specific R8 rules.
# Keep metadata required by Kotlin reflection, annotations and library adapters.
-keepattributes *Annotation*,Signature,InnerClasses,EnclosingMethod,RuntimeVisibleAnnotations

# Preserve JNI entry points.
-keepclasseswithmembernames class * {
    native <methods>;
}

# Preserve enum APIs used by serializers and SDK callbacks.
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}
