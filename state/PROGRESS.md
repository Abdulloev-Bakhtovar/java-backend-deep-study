# Прогресс программы

**Активный трек: Hibernate Practitioner** (`docs/HIBERNATE_PRACTITIONER_SCOPE.md`). Все остальные направления в статусе `PARKED` до прямого решения ученика после завершения Hibernate. Агент не должен самостоятельно менять это ограничение.

Обозначения: `DONE` — подтверждено практикой/экспериментом и объяснением ученика; `IN_PROGRESS` — изучается; `NOT_STARTED` — не начиналось внутри активного трека; `SUPERSEDED` — урок остановлен по изменению scope, материал сохранён; `PARKED` — не входит в текущую область обучения и не должен запускаться агентом; `DONE_BY_HISTORY` — зачтено по ранее изученной подготовке.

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

## Hibernate Practitioner — Hibernate ORM 7.4.17.Final

Политика курса: `docs/HIBERNATE_PRACTITIONER_SCOPE.md`.

| ID | Тема | Статус |
|---|---|---|
| P00 | Короткая ориентация | DONE | Зачтён по H00 (2026-11-29) |
| P01 | Entity mapping и идентификаторы | IN_PROGRESS | Начат 2026-11-29; ждём самостоятельную сущность |
| P02 | Жизненный цикл Entity и Persistence Context | NOT_STARTED |
| P03 | Dirty checking, snapshots, flush | NOT_STARTED |
| P04 | Связи между сущностями | NOT_STARTED |
| P05 | Fetching и загрузка связей | NOT_STARTED |
| P06 | Запросы | NOT_STARTED |
| P07 | Транзакции | NOT_STARTED |
| P08 | Кэширование | NOT_STARTED |
| P09 | Конкурентный доступ и блокировки | NOT_STARTED |
| P10 | Производительность и типичные проблемы production | NOT_STARTED |
| P11 | Мини-Hibernate | NOT_STARTED |

### История прежнего Hibernate internals track

| ID | Тема | Статус |
|---|---|---|
| H00 | Ориентация и карта архитектуры | DONE | Закрыт 2026-11-29; зачтён как P00 |
| H01 | Архитектура и bootstrap (подробный source trace) | SUPERSEDED | Остановлен 2026-11-29 по `/reframe-hibernate`; материал сохранён в `lessons/H01-architecture-bootstrap.md` |
| H02–H36 | Прежняя карта internals | SUPERSEDED | Заменена программой P00–P11 |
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

Не менять `PARKED` на активный статус без прямого решения ученика. Не менять `NOT_STARTED` на `DONE` после одного объяснения. Не менять `SUPERSEDED` обратно на активный без решения ученика. После завершения P11 остановиться и спросить ученика, что изучать дальше.
