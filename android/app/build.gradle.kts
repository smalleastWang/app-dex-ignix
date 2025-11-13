import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
}

val keyPropertiesFile = rootProject.file("key.properties")
val keyProperties = Properties().apply {
    if (keyPropertiesFile.exists()) {
        load(keyPropertiesFile.inputStream())
    }
}

val properties = Properties().apply {
    load(project.rootProject.file("local.properties").inputStream())
}

android {
    namespace = "one.surf.protocol"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "one.surf.protocol"
        minSdk = 28
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName

        proguardFiles(
            getDefaultProguardFile("proguard-android-optimize.txt"),
            "proguard-rules.pro",
            *(fileTree("proguard-rules") { include("*.pro") }.toList()).toTypedArray()
        )
    }


    flavorDimensions += "env"
    productFlavors {
        create("sit") {
            dimension = "env"
            applicationIdSuffix = ".sit"
            resValue("string", "app_name", "Surf-SIT")
        }
        create("uat") {
            dimension = "env"
            applicationIdSuffix = ".uat"
            resValue("string", "app_name", "Surf-UAT")
        }
        create("prod") {
            dimension = "env"
            applicationIdSuffix = ".prod"
            resValue("string", "app_name", "Surf")
        }
        create("v2") {
            dimension = "env"
            resValue("string", "app_name", "Surf Protocol")
        }
    }

    signingConfigs {
        create("release") {
            if (keyPropertiesFile.exists()) {
                storeFile = file(keyProperties.getProperty("storeFile"))
                storePassword = keyProperties.getProperty("storePassword")
                keyAlias = keyProperties.getProperty("keyAlias")
                keyPassword = keyProperties.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            isDebuggable = System.getenv("DEBUGGABLE")?.toBoolean() ?: false
            isMinifyEnabled = true
            isShrinkResources = true

            // 只在 release 使用签名
            if (keyPropertiesFile.exists()) {
                signingConfig = signingConfigs.getByName("release")
            }
        }

        debug {
            isDebuggable = true
            isMinifyEnabled = false
            isShrinkResources = false
        }
    }
}

dependencies {
    implementation(platform("com.google.firebase:firebase-bom"))
    implementation("com.google.firebase:firebase-crashlytics-ktx")
}

flutter {
    source = "../.."
}
