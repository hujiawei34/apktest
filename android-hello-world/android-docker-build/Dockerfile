FROM openjdk:17

# Install required packages
RUN apt-get update && apt-get install -y \
    wget \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# Set environment variables for Android SDK
ENV ANDROID_SDK_ROOT /opt/android-sdk
ENV PATH ${PATH}:${ANDROID_SDK_ROOT}/tools:${ANDROID_SDK_ROOT}/platform-tools

# Install Android SDK
RUN mkdir -p ${ANDROID_SDK_ROOT} && \
    cd ${ANDROID_SDK_ROOT} && \
    wget https://dl.google.com/android/repository/commandlinetools-linux-7583922_latest.zip && \
    unzip commandlinetools-linux-7583922_latest.zip && \
    rm commandlinetools-linux-7583922_latest.zip && \
    mkdir -p cmdline-tools && \
    mv tools cmdline-tools/latest

# Accept licenses and install SDK packages
RUN yes | sdkmanager --sdk_root=${ANDROID_SDK_ROOT} --licenses && \
    sdkmanager --sdk_root=${ANDROID_SDK_ROOT} "platform-tools" "platforms;android-30" "build-tools;30.0.3"

# Install Gradle
RUN wget https://services.gradle.org/distributions/gradle-7.4-bin.zip && \
    unzip gradle-7.4-bin.zip -d /opt/ && \
    rm gradle-7.4-bin.zip && \
    ln -s /opt/gradle-7.4/bin/gradle /usr/bin/gradle

# Set working directory
WORKDIR /app

# Copy project files
COPY . .

# Build the APK
CMD ["gradle", "assembleDebug"]