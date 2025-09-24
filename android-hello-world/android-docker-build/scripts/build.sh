#!/bin/bash

# Navigate to the app directory
cd /app

# Run the Gradle build to assemble the APK
./gradlew assembleDebug

# Check if the build was successful
if [ $? -eq 0 ]; then
    echo "Build successful! APK is located at app/build/outputs/apk/debug/app-debug.apk"
else
    echo "Build failed."
    exit 1
fi