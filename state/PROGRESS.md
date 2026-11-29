# Прогресс программы

**Активный трек: только Hibernate ORM internals.** Все остальные направления в статусе `PARKED` до прямого решения ученика после завершения Hibernate. Агент не должен самостоятельно менять это ограничение.

Обозначения: `DONE` — подтверждено практикой/экспериментом и объяснением ученика; `IN_PROGRESS` — изучается; `NOT_STARTED` — не начиналось внутри активного трека; `NOT_ASSESSED` — статус требует диагностики; `PARKED` — не входит в текущую область обучения и не должен запускаться агентом; `DONE_BY_HISTORY` — зачтено по ранее изученной подготовке.

## Java Core

| ID | Тема | Статус | Комментарий |
|---|---|---|---|
| J00 | Диагностика Java 21 | PARKED | Не проводить в текущем Hibernate-only этапе |
| J01 | Type system и ссылки | PARKED | Проверить pass-by-value, boxing, overload/override |
| J02 | Объектная модель | PARKED | Проверить composition, immutability, records/sealed |
| J03 | Generics | PARKED | Type erasure, wildcards, PECS |
| J04 | Collections | PARKED | Контракты, сложность, HashMap internals |
| J05 | Exceptions | PARKED | Error model, resource handling |
| J06 | Functional Java / Streams | PARKED | Lazy operations, collectors, side effects |
| J07 | Core JDK APIs | PARKED | Strings, BigDecimal, Date/Time, regex |
| J08 | Reflection / annotations | PARKED | Metadata, proxies, processing |
| J09 | Modules / packaging | PARKED | Classpath, module path, JPMS |

## JVM и concurrency

| ID | Тема | Статус |
|---|---|---|
| V01–V07 | Bytecode, class loading, memory, GC, JIT, JMM, diagnostics | PARKED |
| C01–C06 | Threads, synchronization, concurrent collections, executors, virtual threads, labs | PARKED |
| I01–I04 | IO/NIO, formats/serialization, networking, HTTP Client | PARKED |

## Инженерные инструменты

| ID | Тема | Статус |
|---|---|---|
| E01 | Maven | PARKED |
| E02 | Unit/integration testing | PARKED |
| E03 | Testcontainers | PARKED |
| E04 | Debugging, logging, static analysis | PARKED |
| E05 | Git / CI basics | PARKED |

## Подтверждённые ранее изученные предпосылки

| Тема | Статус | Примечание |
|---|---|---|
| PostgreSQL / relational model / SQL | DONE_BY_HISTORY | Освежать точечно |
| Transactions / isolation / MVCC / VACUUM | DONE_BY_HISTORY | PostgreSQL internals изучались ранее |
| JDBC / PostgreSQL protocol | DONE_BY_HISTORY | API, PreparedStatement, ResultSet, batch, metadata |
| JDBC transactions | DONE_BY_HISTORY | autoCommit, commit, rollback, savepoint |
| HikariCP / connection pool | DONE_BY_HISTORY | Не повторять целиком |
| Spring JDBC `JdbcTemplate` | DONE_BY_HISTORY | Не означает, что Spring ORM изучен |

## Hibernate ORM 7.4.17.Final

Все темы ниже пока `NOT_STARTED`.

| ID | Тема | Статус |
|---|---|---|
| H00 | Ориентация и карта архитектуры | NOT_STARTED |
| H01–H03 | Архитектура, bootstrap, Service Registry | NOT_STARTED |
| H04–H08 | Mapping, annotations, identifiers, types, naming/schema | NOT_STARTED |
| H09–H14 | Session, Persistence Context, lifecycle, CRUD, hydration, insert | NOT_STARTED |
| H15–H20 | Dirty checking, flush, update/delete, locking, transactions | NOT_STARTED |
| H21–H24 | Associations, cascade, lazy loading, fetching | NOT_STARTED |
| H25–H28 | HQL/JPQL, Criteria/native, batching, caching | NOT_STARTED |
| H29–H36 | Model extensions, events, enhancement, diagnostics, capstone | NOT_STARTED |
| JPA-1 | Jakarta Persistence 3.2 | PARKED | Изучать стандарт только внутри Hibernate-уроков; отдельный курс не запускать |

## Backend ecosystem и production

| Область | Статус |
|---|---|
| Spring Core / Boot / MVC / Transactions / Data | PARKED |
| HTTP / REST / API design | PARKED |
| Security / OAuth2 / OIDC | PARKED |
| Messaging / Apache Kafka / integration patterns | PARKED |
| Architecture / DDD / distributed systems | PARKED |
| Performance / observability / reliability / containers / CI/CD | PARKED |
| Capstone projects | PARKED |

## Правило

Не менять `PARKED` на активный статус без прямого решения ученика. Не менять `NOT_ASSESSED` на `DONE` без диагностики/практики. Не менять `NOT_STARTED` на `DONE` после одного объяснения. После завершения Hibernate остановиться и спросить ученика, что изучать дальше.
