# Окружение ученика

## Проверено агентом 2026-11-29 (Windows, bash)

- ОС: Windows; IDE: IntelliJ IDEA.
- `java -version` → **OpenJDK 21.0.2** (Oracle build), runtime `C:\master\openjdk\openjdk-21.0.2`. Baseline Java 21 подтверждён.
- `mvn` **не в PATH**. Рабочий Maven 3.9.9 найден в wrapper-кэше:
  `~/.m2/wrapper/dists/apache-maven-3.9.9-bin/d5e8846b/apache-maven-3.9.9/bin/mvn`
  (`mvn -v` → Apache Maven 3.9.9, Java 21.0.2). Enforcer-требование `[3.9.9,)` выполняется.
- Доступ на запись в рабочий каталог: **подтверждён** (создание/чтение/удаление временного файла).

## Ограничение сети Maven — РЕШЕНО 2026-11-29

- `~/.m2/settings.xml` содержит mirror `maven-public` → `https://nexus.aisoms.ru/repository/maven-public/` с `<mirrorOf>*</mirrorOf>`; этот Nexus **недоступен** (connect timeout).
- Решение (согласовано с учеником): добавлен локальный `.mvn/settings-local.xml` **без mirror**, Maven Central используется напрямую. Глобальный `~/.m2/settings.xml` не изменён.
- Команда запуска:
  ```bash
  mvn -s .mvn/settings-local.xml -Preal-hibernate <goal>
  ```
- Проверено: `dependency:resolve` успешно; `hibernate-core-7.4.17.Final.jar` и `jakarta.persistence-api-3.2.0` загружены в `~/.m2/repository`.
- Maven не в PATH; полный путь: `~/.m2/wrapper/dists/apache-maven-3.9.9-bin/d5e8846b/apache-maven-3.9.9/bin/mvn`.
- Локально доступны: `org.postgresql:postgresql` (до 42.7.13), `org.jboss.logging:jboss-logging`, `jakarta.transaction:jakarta.transaction-api`.

## База для практики

- Локальный PostgreSQL; исторически URL `jdbc:postgresql://localhost:5433/db_lessons`.
- Точную версию сервера/порт уточнять только в уроке, где это влияет на эксперимент.
- Пароли не записывать в Git; локальные секреты — только `.env` / переменные окружения.
