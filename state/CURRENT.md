# Текущее состояние

- Дата обновления: 2026-11-29.
- Проект: Java Backend Deep Study.
- **Активный и единственный учебный трек: Hibernate Practitioner** (практическое использование Hibernate с пониманием механизмов).
- Обязательная политика курса: `docs/HIBERNATE_PRACTITIONER_SCOPE.md`.
- Основной baseline: **Java 21 LTS** (подтверждено: OpenJDK 21.0.2).
- Hibernate ORM: `7.4.17.Final`; Jakarta Persistence `3.2`.
- Build tool: Maven 3.9.9 (не в PATH, путь в `state/ENVIRONMENT.md`); БД: PostgreSQL.

## Граница текущего этапа

Курс разработчика, который **использует** Hibernate. Изучаем: mapping и идентификаторы, жизненный цикл Entity и Persistence Context, dirty checking/flush, связи, fetching и N+1, запросы, транзакции, кэши, блокировки, производительность, мини-Hibernate.

Внутренние механизмы объясняются только на уровне, нужном для предсказания поведения приложения. Внутренний bootstrap, ServiceRegistry, MetadataBuildingProcess, внутренние SPI, event engine, bytecode enhancement internals и SQL AST **не изучаем как самостоятельную цель**. Source trace — только по конкретному практическому вопросу.

Не начинаем отдельные курсы Java Core, JVM, concurrency, Maven, testing, Spring, Spring Data, REST, Kafka или архитектуры. Spring не подключаем ни на одном этапе Hibernate track.

## Текущая фаза

Этап P — Hibernate Practitioner.

- Активный урок: **P01 — Entity mapping и идентификаторы**.
- Статус P00: `DONE` (зачтён по H00).
- Статус P01: `IN_PROGRESS` (начат 2026-11-29).
- Карточка P01: `lessons/P01-entity-mapping.md`.
- H01 (подробный bootstrap) — `SUPERSEDED`, не продолжается.
- Hibernate progress: **P00 зачтён, P01 в работе**.

## Точное следующее действие

P01 `IN_PROGRESS`. Ученику нужно самостоятельно создать сущность `Product` (или аналогичную) с `@Entity`, `@Table`, `@Id`, `@GeneratedValue`, несколькими `@Column` и `@Enumerated`, затем объяснить, какой DDL и какой INSERT ожидаются.

## Правило после последнего урока Hibernate

После закрытия P11 остановиться, сохранить результаты и спросить ученика, что он хочет изучать дальше. **Не выбирать и не запускать следующий модуль самостоятельно.**

## Важные ограничения

- Все учебные примеры писать под Java 21; preview/incubator API не использовать без отдельного согласования.
- Не повторять PostgreSQL/JDBC/HikariCP/JdbcTemplate целыми курсами.
- Не использовать Spring, Spring Data, Repository, `save()` или `findAll()` как учебную основу Hibernate.
- Не расширять область обучения по собственной инициативе, даже если агент считает другую тему полезной.
- Автосохранять содержательный прогресс сразу; Git commit/push — только с разрешения ученика.

## Среда

- JDK 21.0.2, Maven 3.9.9 (вне PATH).
- Запуск с зависимостями: `bash scripts/run-main.sh <FQN>` (использует `.mvn/settings-local.xml`, Maven Central).
- Подробности — `state/ENVIRONMENT.md`.
