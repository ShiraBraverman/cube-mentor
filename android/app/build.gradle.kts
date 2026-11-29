import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Release (upload) signing: android/key.properties (git-ignored, see
// android/key.properties.example) points at the upload keystore.
val keystorePropertiesFile = rootProject.file("key.properties")
val keystoreProperties = Properties().apply {
    if (keystorePropertiesFile.exists()) {
        FileInputStream(keystorePropertiesFile).use { load(it) }
    }
}
val hasReleaseKeystore = keystorePropertiesFile.exists()

android {
    namespace = "com.cubementor.cube_mentor"
    // Compiles against API 37: flutter_local_notifications and
    // androidx.core 1.19 require it. Runtime behavior follows targetSdk
    // (Android 16, API 36) below, which stays unchanged.
    compileSdk = 37
    // NDK r27+ links 16 KB-page-aligned shared libraries for Android 15+
    // devices with 16 KB memory pages (Play requirement for targetSdk 35+).
    ndkVersion = "28.2.13676358" // NDK r28 (>= r27)

    // Release lint crashes inside AGP while parsing the camera plugin's
    // Javadoc (NoSuchMethodError in JavaDocParser); analysis and tests run
    // through `flutter analyze` / `flutter test` instead.
    lint {
        checkReleaseBuilds = false
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        // flutter_local_notifications (daily reminder) uses java.time on
        // every supported API level.
        isCoreLibraryDesugaringEnabled = true
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.cubementor.cube_mentor"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        // google_mobile_ads requires API 24+.
        minSdk = 24
        targetSdk = 36
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName

        externalNativeBuild {
            cmake {
                arguments += listOf(
                    "-DANDROID_STL=c++_static",
                    // 16 KB page size support for libcubementor.so.
                    "-DANDROID_SUPPORT_FLEXIBLE_PAGE_SIZES=ON",
                )
            }
        }
    }

    // CubeMentor native core (solvers), loaded through Dart FFI as
    // libcubementor.so.
    externalNativeBuild {
        cmake {
            path = file("../../src/cpp/CMakeLists.txt")
            version = "3.22.1"
        }
    }

    signingConfigs {
        if (hasReleaseKeystore) {
            create("release") {
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
                storeFile = file(keystoreProperties.getProperty("storeFile"))
                storePassword = keystoreProperties.getProperty("storePassword")
            }
        }
    }

    buildTypes {
        release {
            // Upload key from key.properties. Without it (CI test APKs,
            // `flutter run --release`) the build falls back to the debug key,
            // which Google Play rejects.
            signingConfig = if (hasReleaseKeystore) {
                signingConfigs.getByName("release")
            } else {
                logger.warn(
                    "android/key.properties not found: release build is signed " +
                        "with the DEBUG key and cannot be uploaded to Google Play."
                )
                signingConfigs.getByName("debug")
            }
            isMinifyEnabled = true
            isShrinkResources = true
            // Android Vitals: bundle full native debug symbols (libcubementor
            // and plugin .so files) in the AAB so Play Console symbolicates
            // native crashes and ANRs. The R8 mapping.txt is bundled by AGP
            // automatically for Java/Kotlin deobfuscation. Dart stack traces
            // need `--split-debug-info` (see android/README.md).
            ndk {
                debugSymbolLevel = "FULL"
            }
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro",
            )
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
