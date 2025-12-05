android {
    namespace "com.example.hangman_game"  // ваш package name
    compileSdkVersion 34  // минимум 34
    
    compileOptions {
        sourceCompatibility JavaVersion.VERSION_1_8
        targetCompatibility JavaVersion.VERSION_1_8
    }

    kotlinOptions {
        jvmTarget = '1.8'
    }

    defaultConfig {
        applicationId "com.example.hangman_game"  // ваш ID
        minSdkVersion 21  // можно 19 для совместимости
        targetSdkVersion 34
        versionCode 1      // для первой версии
        versionName "1.0.0"
    }

    buildTypes {
        release {
            // TODO: Добавьте свой signingConfig для релиза
            signingConfig signingConfigs.debug  // временно для теста
            minifyEnabled true
            shrinkResources true
            proguardFiles getDefaultProguardFile('proguard-android.txt'), 'proguard-rules.pro'
        }
    }
}