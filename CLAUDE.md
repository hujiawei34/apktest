# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Structure

This repository contains a Docker-based Android development environment for building APK files. The project uses Chinese Aliyun mirrors for faster dependency downloads in China.

Key architecture:
- Single Android app module in `android-docker-build/app/`
- Docker containerized build environment with pre-installed Android SDK and Gradle
- Uses Java 17 and targets Android SDK 34
- Package name: `com.example.hello`

## Build Commands

### Docker-based Build (Primary Method)
```bash
cd android-docker-build

# Build using Docker Compose
docker-compose up --build

# Or build Docker image manually then run
docker build -t android-build .
docker run android-build
```

### Direct Gradle Build (Inside Container)
```bash
cd android-docker-build
./gradlew assembleDebug
./gradlew test  # Run unit tests
./gradlew connectedAndroidTest  # Run instrumentation tests
```

## Docker Environment Details

- Base image: `dev_container` (custom image with Android SDK 34, Gradle 8.4, Java 17)
- Android SDK location: `/opt/android-sdk`
- Working directory: `/app`
- APK output: `app/build/outputs/apk/debug/app-debug.apk`

The build environment includes:
- Android API Level 34
- Build Tools 34.0.0
- Gradle 8.4 with 2GB heap (`-Xmx2048m`)
- AndroidX enabled with Jetifier

## Repository Configuration

The project uses Aliyun Maven mirrors for dependency resolution:
- `https://maven.aliyun.com/repository/google`
- `https://maven.aliyun.com/repository/public`
- `https://maven.aliyun.com/repository/gradle-plugin`

## Build Script

The automated build process is handled by `scripts/build.sh` which:
1. Runs `./gradlew assembleDebug`
2. Reports build success/failure
3. Indicates APK location on successful build

Docker Compose is configured to keep container running (`tail -f /dev/null`) rather than auto-executing the build script.