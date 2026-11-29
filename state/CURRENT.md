# Текущее состояние

- Дата обновления: 2026-11-29.
- Проект: Java Backend Deep Study.
- **Активный и единственный учебный трек: Hibernate ORM internals.**
- Основной baseline: **Java 21 LTS**.
- Hibernate ORM: `7.4.17.Final`; Jakarta Persistence `3.2`.
- Build tool: Maven; БД: PostgreSQL.

## Граница текущего этапа

Изучаем только Hibernate ORM изнутри: архитектуру, bootstrap, metadata, mapping, type system, Session/SessionFactory, persistence context, entity lifecycle, hydration, dirty checking, flush, action queue, SQL generation, JDBC coordination, transactions, associations, fetching, query engine, batching, caching, events, bytecode enhancement и диагностику.

Jakarta Persistence рассматриваем внутри Hibernate-уроков, когда нужно отделить стандарт от реализации. Java/JVM/SQL/JDBC поясняем точечно, только если они необходимы для понимания конкретного механизма.

Не начинаем отдельные курсы Java Core, JVM, concurrency, Maven, testing, Spring, Spring Data, REST, Kafka или архитектуры. Spring не подключаем ни на одном этапе Hibernate track.

## Текущая фаза

Этап H — изучение Hibernate с нуля.

- Следующий урок: **H00 — Ориентация в Hibernate и карта архитектуры**.
- Статус H00: `NOT_STARTED`.
- Hibernate progress: **0% в рамках проекта**.
- Не считать старые MiniEntityManager/ORM упражнения пройденными.

## Подтверждённые ранее изученные предпосылки

PostgreSQL/SQL, транзакции и MVCC, JDBC, JDBC transactions, HikariCP/connection pool, Spring JDBC `JdbcTemplate`. Освежать только те фрагменты, которые непосредственно нужны Hibernate-теме.

## Точное следующее действие

Начать `H00` по `lessons/00-orientation.md`: объяснить ORM/JPA/Hibernate, верхнеуровневые слои, bootstrap/runtime и место JDBC. После короткой модели попросить ученика самостоятельно изобразить архитектурную цепочку. Не выдавать сразу все внутренние детали следующих уроков.

## Правило после последнего урока Hibernate

После закрытия последней темы Hibernate (ориентир — H36/capstone) остановиться, сохранить результаты и спросить ученика, что он хочет изучать дальше. **Не выбирать и не запускать следующий модуль самостоятельно.**

## Важные ограничения

- Все учебные примеры писать под Java 21; preview/incubator API не использовать без отдельного согласования.
- Не повторять PostgreSQL/JDBC/HikariCP/JdbcTemplate целыми курсами.
- Не использовать Spring, Spring Data, Repository, `save()` или `findAll()` как учебную основу Hibernate.
- Не расширять область обучения по собственной инициативе, даже если агент считает другую тему полезной.
- Автосохранять содержательный прогресс сразу; Git commit/push — только с разрешения ученика.
