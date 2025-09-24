Android Hello World

This is a minimal Android "Hello World" project generated for quick opening in Android Studio or building with Gradle.

How to build

- Open the `android-hello-world` folder in Android Studio and let it sync.
- Or build from the command line with a compatible Gradle and Android SDK installed:

```bash
cd android-hello-world
# use your installed gradle command or ./gradlew if you add the wrapper
gradle assembleDebug
```

Files
- `app/` - Android app module with source and resources.
- `build.gradle`, `settings.gradle` - Gradle build files.

Notes
- This project doesn't include the Gradle wrapper binaries. If you need the wrapper, generate it with `gradle wrapper` or let Android Studio add it.
