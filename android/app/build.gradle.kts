plugins {
    id("com.android.application")
    id("kotlin-android")

    // ✅ REQUIRED for Firebase
    id("com.google.gms.google-services")

    // ⚠️ Flutter Gradle Plugin MUST stay last
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.instatank"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.example.instatank"

        // ✅ Google Maps & Firebase REQUIRE minSdk 21
        minSdk = flutter.minSdkVersion

        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // OK for now (debug signing)
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
