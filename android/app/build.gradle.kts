plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "ctc.dz.visite_pre_rdex"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "ctc.dz.visite_pre_rdex"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // One flavor per environment. Pair each with its Dart entry point:
    //   flutter run --flavor dev     -t lib/main_dev.dart
    //   flutter run --flavor staging -t lib/main_staging.dart
    //   flutter run --flavor prod    -t lib/main_prod.dart
    // dev/staging get their own application id, so all three can be
    // installed side by side and never overwrite the production app.
    flavorDimensions += "environment"
    productFlavors {
        create("dev") {
            dimension = "environment"
            applicationIdSuffix = ".dev"
            versionNameSuffix = "-dev"
            // AGP escapes the value itself: write a plain "&".
            resValue("string", "app_name", "D&E Dev")
        }
        create("staging") {
            dimension = "environment"
            applicationIdSuffix = ".staging"
            versionNameSuffix = "-staging"
            resValue("string", "app_name", "D&E Staging")
        }
        create("prod") {
            dimension = "environment"
            resValue("string", "app_name", "Diagnostic & Expertise")
        }
    }

    buildTypes {
        release {
            // TODO(release): add the CTC upload keystore (key.properties,
            // git-ignored). Debug keys are only acceptable for internal tests;
            // the Play Store rejects debug-signed bundles.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
