#!/usr/bin/env bash
# Port of the saved dashboard cloud-environment install.
# Bump the Temurin major here (and in this check) when the project's Java requirement changes.
set -euo pipefail

if ! /usr/local/bin/java -version 2>&1 | grep -q 'version "25'; then
  tmp=$(mktemp -d)
  curl -fsSL -o "$tmp/jdk25.tar.gz" "https://api.adoptium.net/v3/binary/latest/25/ga/linux/x64/jdk/hotspot/normal/eclipse?project=jdk"
  sudo mkdir -p /usr/lib/jvm
  sudo tar -xzf "$tmp/jdk25.tar.gz" -C /usr/lib/jvm
  jdk_dir=$(find /usr/lib/jvm -maxdepth 1 -type d -name 'jdk-25*' | sort | tail -n 1)
  sudo ln -sfn "$jdk_dir" /usr/lib/jvm/temurin-25
  rm -rf "$tmp"
fi

sudo ln -sf /usr/lib/jvm/temurin-25/bin/java /usr/local/bin/java
sudo ln -sf /usr/lib/jvm/temurin-25/bin/javac /usr/local/bin/javac
sudo ln -sf /usr/lib/jvm/temurin-25/bin/jar /usr/local/bin/jar
printf '%s\n' 'export JAVA_HOME=/usr/lib/jvm/temurin-25' 'export PATH="/usr/lib/jvm/temurin-25/bin:$PATH"' | sudo tee /etc/profile.d/java25.sh >/dev/null
sudo chmod 644 /etc/profile.d/java25.sh

mkdir -p "$HOME/.gradle"
printf '%s\n' 'org.gradle.java.home=/usr/lib/jvm/temurin-25' > "$HOME/.gradle/gradle.properties"

export JAVA_HOME=/usr/lib/jvm/temurin-25
export PATH="$JAVA_HOME/bin:$PATH"

[ ! -d '/agent/repos/XP_Stream' ] || cd '/agent/repos/XP_Stream' || exit $?
./gradlew --version
# Shared NFRT cache for both NeoForge modules; skip Fabric and full :build.
./gradlew :mods:xp_stream:neoforge:createMinecraftArtifacts
