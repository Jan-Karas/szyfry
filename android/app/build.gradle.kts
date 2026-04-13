plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    // Zmieniono na com.example.szyfry zgodnie z Twoim namespace
    namespace = "com.example.szyfry"

    // NAPRAWA: Podniesiono compileSdk z 33 na 34, aby spełnić wymagania bibliotek
    compileSdk = 34

    ndkVersion = "21.3.6528147"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        // NAPRAWA: Zmieniono na czysty string "11", co jest bardziej stabilne w Gradle Kotlin DSL
        jvmTarget = "11"
    }

    defaultConfig {
        applicationId = "com.example.szyfry"
        minSdk = 21

        // NAPRAWA: Podniesiono targetSdk na 34, aby aplikacja była zgodna z nowymi standardami Google Play
        targetSdk = 34

        versionCode = 1
        versionName = "1.0.0"
    }

    buildTypes {
        release {
            // Dodaj podstawową konfigurację dla wersji release, jeśli jej nie było
            isMinifyEnabled = false
            isShrinkResources = false
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
        debug {
            // Konfiguracja debugowa
        }
    }
}

flutter {
    source = "../.."
}