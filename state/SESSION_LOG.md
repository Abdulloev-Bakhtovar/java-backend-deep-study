# Журнал занятий

## 2026-11-23 — Инициализация репозитория

- Создана структура постоянного учебного проекта.
- Зафиксированы исходные предпосылки: PostgreSQL, JDBC, JDBC transactions/MVCC, HikariCP, JdbcTemplate — DONE.
- Весь Hibernate — NOT_STARTED; прежние обсуждения/самодельный ORM не засчитываются.
- На тот момент зафиксированы Hibernate ORM 7.4.17.Final и Java 17; Java baseline позднее заменён решением D-006.
- Следующий шаг: H00 — ориентация и карта архитектуры.

## 2026-11-25 — Переименование и расширение программы

- Проект расширен с Hibernate-only до Java Backend Deep Study.
- Java 21 LTS закреплена как единая базовая версия; `pom.xml` обновлён на release 21.
- Добавлены общие этапы Java Core, JVM, concurrency, IO/network, инструменты, persistence/Hibernate, Spring/backend, messaging, architecture/production.
- PostgreSQL/JDBC/HikariCP/JdbcTemplate сохранены как уже изученные предпосылки.
- Hibernate track сохранён с прогрессом 0%; его H00 не удалён.
- Точка продолжения изменена на J00 — практическая диагностика Java 21.
