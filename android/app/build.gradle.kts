plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "id.pipo"
    compileSdk = 36
    ndkVersion = "27.0.12077973"

    flavorDimensions += "flavor-type"
    productFlavors {
        create("dev") {
            dimension ="flavor-type"
            applicationId = "id.flutter.template.dev"
            resValue(
                type = "string",
                name = "app_name",
                value = "Farmalite Dev")

            buildConfigField(
                type = "String",
                name = "FLAVOR",
                value = "\"dev\"")
        }
        create("staging") {
            dimension ="flavor-type"
            applicationId = "id.flutter.template.qa"
            resValue(
                type = "string",
                name = "app_name",
                value = "Farmalite Staging")
            buildConfigField(
                type = "String",
                name = "FLAVOR",
                value = "\"staging\"")
        }
        create("production") {
            dimension = "flavor-type"
            applicationId = "id.flutter.template"
            resValue(
                type = "string",
                name = "app_name",
                value = "Farmalite")
            buildConfigField(
                type = "String",
                name = "FLAVOR",
                value = "\"production\"")
        }
    }

    buildFeatures {
        buildConfig = true
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "id.pipo"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")

            // Enable ProGuard/R8 minification and obfuscation
            isMinifyEnabled = true
            // Shrink unused resources (reduces APK size)
            isShrinkResources = true
            // ProGuard configuration files
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }

    bundle {
        language {
            enableSplit = false
        }
        density {
            enableSplit = true
        }
        abi {
            enableSplit = true
        }
    }
}

dependencies {    
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}

flutter {
    source = "../.."
}
