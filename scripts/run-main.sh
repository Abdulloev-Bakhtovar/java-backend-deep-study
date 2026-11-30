#!/usr/bin/env bash
# Запуск одного класса с classpath из Maven-профиля real-hibernate.
#
# Зачем: Maven не в PATH, а глобальный ~/.m2/settings.xml содержит недоступный
# mirror. Скрипт использует локальный .mvn/settings-local.xml (Maven Central).
#
# Использование:
#   scripts/run-main.sh ru.bakhtsoft.learning.h01.BootstrapProbe
#
# Требования: JDK 21 в PATH, Maven 3.9.9+ (путь можно задать через MVN_HOME).

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

MAIN_CLASS="${1:?usage: scripts/run-main.sh <fully.qualified.MainClass>}"

if [[ -n "${MVN_HOME:-}" ]]; then
  MVN="$MVN_HOME/bin/mvn"
elif command -v mvn >/dev/null 2>&1; then
  MVN="mvn"
else
  # Maven wrapper cache — типичное место на этой машине.
  MVN="$(ls -d "$HOME"/.m2/wrapper/dists/apache-maven-3.9.*/apache-maven-3.9.*/bin/mvn 2>/dev/null | sort -V | tail -1)"
  if [[ -z "$MVN" ]]; then
    echo "Maven не найден. Установите Maven 3.9.9+ или задайте MVN_HOME." >&2
    exit 1
  fi
fi

CP_FILE="target/hibernate-classpath.txt"

"$MVN" -s .mvn/settings-local.xml -q -B -Preal-hibernate \
  dependency:build-classpath -Dmdep.outputFile="$CP_FILE"

"$MVN" -s .mvn/settings-local.xml -q -B -Preal-hibernate compile

CP="target/classes:$(cat "$CP_FILE")"

# Windows JVM ожидает ';' как разделитель classpath.
case "$(uname -s)" in
  MINGW*|MSYS*|CYGWIN*) CP="target/classes;$(cat "$CP_FILE")" ;;
esac

java -cp "$CP" "$MAIN_CLASS"
