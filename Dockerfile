FROM eclipse-temurin:17-jdk

ARG ANDROID_SDK_TOOLS="13114758"
ARG ANDROID_COMPILE_SDKS="34 35"
ARG ANDROID_BUILD_TOOLS="34.0.0 35.0.0"

ENV ANDROID_HOME="/opt/android-sdk-root"
ENV PATH="$ANDROID_HOME/cmdline-tools/tools/bin:$ANDROID_HOME/platform-tools:$PATH"

RUN apt-get update -qq && \
    apt-get install -qq --no-install-recommends -y wget unzip ca-certificates && \
    mkdir -p $ANDROID_HOME && \
    wget -qO sdk.zip "https://dl.google.com/android/repository/commandlinetools-linux-${ANDROID_SDK_TOOLS}_latest.zip" && \
    unzip -q sdk.zip -d $ANDROID_HOME/cmdline-tools && \
    mv $ANDROID_HOME/cmdline-tools/cmdline-tools $ANDROID_HOME/cmdline-tools/tools && \
    rm sdk.zip && \
    yes | sdkmanager --licenses > /dev/null && \
    sdkmanager --update && \
    sdkmanager \
        "platform-tools" \
        $(for api in $ANDROID_COMPILE_SDKS; do echo "platforms;android-$api"; done) \
        $(for bt in $ANDROID_BUILD_TOOLS; do echo "build-tools;$bt"; done) && \
    rm -rf /var/lib/apt/lists/*

RUN sdkmanager --list | grep "platforms;android-3[45]\|build-tools;3[45]\.0\.0"
