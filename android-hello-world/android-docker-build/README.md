# Android Docker Build

This project provides a Docker-based environment for building Android applications. It includes all necessary tools such as JDK, Android SDK, and Gradle to compile and package your Android app into an APK file.

## Project Structure

The project is organized as follows:

- `app/` - Contains the Android application module with source code and resources.
  - `src/main/java/com/example/hello/MainActivity.java` - The main entry point of the application.
  - `src/main/res/layout/activity_main.xml` - The layout file for the main activity.
  - `build.gradle` - Gradle build configuration for the app module.
  
- `build.gradle` - Top-level Gradle build file for project-wide configurations.
- `settings.gradle` - Gradle settings file specifying included modules.
- `gradle/wrapper/gradle-wrapper.properties` - Configuration for the Gradle wrapper.
- `Dockerfile` - Defines the Docker image configuration for building the app.
- `docker-compose.yml` - Defines services and configurations for running the Docker container.
- `scripts/build.sh` - Shell script to build the Android application inside the Docker container.
- `README.md` - Documentation for the project.

## Building the APK

To build the APK using Docker, follow these steps:

1. **Build the Docker Image**:
   Navigate to the project directory and run the following command to build the Docker image:
   ```
   docker build -t android-build .
   ```

2. **Run the Docker Container**:
   Use Docker Compose to run the build process:
   ```
   docker-compose up --build
   ```

3. **Locate the APK**:
   After the build process completes, the APK file will be located in the `app/build/outputs/apk/debug/` directory.

## Prerequisites

- Docker and Docker Compose installed on your machine.
- Basic knowledge of Docker and Android development.

## Notes

- Ensure that your Docker environment has sufficient resources allocated for building Android applications.
- You can customize the `Dockerfile` and `build.sh` script as needed for your specific project requirements.