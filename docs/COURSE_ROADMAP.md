# Долгосрочная дорожная карта: Java → JVM → Backend Engineering

Эта карта описывает возможные будущие направления проекта, но **не является разрешением проходить их автоматически**. По прямому решению ученика текущий активный трек — **Hibernate Practitioner** (этап 5, P00–P11). Обязательная политика содержания и метода — `docs/HIBERNATE_PRACTITIONER_SCOPE.md`; она имеет приоритет над этим разделом. Все остальные разделы приостановлены. Не проводить J00 и не начинать никакие другие модули, пока ученик сам не назовёт следующее направление после завершения Hibernate.

Если для понимания конкретного Hibernate-механизма нужен фрагмент Java/JVM/JDBC/SQL, объяснить его локально внутри соответствующего H-урока, не переводя статус будущего модуля в активный.

Изменение активного направления допускается только после явного решения ученика и фиксации этого решения в `state/DECISIONS.md` и `state/CURRENT.md`.

## Этап 0. Диагностика и фундамент Java

- **J00 — Диагностика Java 21.** Короткие практические задачи на объектную модель, коллекции, generics, exceptions, streams и concurrency. Результат — персональная карта пробелов без повторения азов.
- **J01 — Java type system.** Primitive/reference types, значения и ссылки, boxing/unboxing, null, pass-by-value, overload/override, varargs.
- **J02 — Объектная модель.** Классы, интерфейсы, наследование, композиция, records, enums, sealed classes, immutability, equals/hashCode/toString.
- **J03 — Generics.** Type erasure, bounds, wildcards, PECS, bridge methods, generic methods и ограничения типов.
- **J04 — Collections Framework.** Контракты, сложность операций, HashMap/HashSet, TreeMap, List, Queue/Deque, iterator/fail-fast и внутренние структуры.
- **J05 — Exceptions.** Checked/unchecked, exception design, try-with-resources, suppressed exceptions и границы обработки.
- **J06 — Functional Java.** Lambda, functional interfaces, method references, Stream API, collectors, Optional и side effects.
- **J07 — Core APIs.** String, BigDecimal, Date/Time API, Comparator, regex, locale и полезные стандартные классы.
- **J08 — Reflection и annotations.** Reflection, runtime metadata, proxies на концептуальном уровне, annotation processing и ограничения.
- **J09 — Java Platform.** Packages, classpath/module path, JPMS, service loading и packaging.

## Этап 1. JVM и исполнение Java

- **V01 — От исходника до исполнения.** `javac`, class-файлы, bytecode, verification, интерпретация и JIT.
- **V02 — Class loading lifecycle.** Loading, linking, initialization, class loaders, delegation и class identity.
- **V03 — Память и объекты.** Stack frames, heap, metaspace, object reachability, references, escape analysis и типичные утечки.
- **V04 — Garbage Collection.** Достижимость, поколения/regions, паузы, throughput/latency, GC logs и выбор collector.
- **V05 — JIT и оптимизация.** Tiered compilation, inlining, deoptimization, профилирование и почему microbenchmark легко испортить.
- **V06 — Java Memory Model.** Visibility, ordering, atomicity, happens-before, safe publication и data races.
- **V07 — Диагностика JVM.** Thread dump, heap dump, JFR, jcmd/jstack/jmap, профилировщики и чтение логов.

## Этап 2. Concurrency и асинхронность

- **C01 — Thread и жизненный цикл.** start/run/join/interrupt, состояния и interruption policy.
- **C02 — Синхронизация.** synchronized, volatile, monitors, locks, atomics и CAS.
- **C03 — Конкурентные структуры.** ConcurrentHashMap, BlockingQueue, immutable state, deadlock/livelock/starvation.
- **C04 — Executors и Futures.** Thread pools, ExecutorService, Future, CompletableFuture, cancellation и error propagation.
- **C05 — Virtual Threads Java 21.** Модель, pinning, ограничения, throughput и сравнение с platform threads.
- **C06 — Практика concurrency.** Producer-consumer, bounded work, backpressure, race conditions и тестирование конкурентного кода.

## Этап 3. IO, сеть и стандартная платформа

- **I01 — IO и NIO.** Streams/readers, buffering, channels, buffers, Path/Files, charset и resource lifecycle.
- **I02 — Сериализация и форматы.** Binary/text formats, JSON как формат интеграции, schema evolution и риски Java native serialization.
- **I03 — Networking.** TCP/UDP основы, sockets, timeout, DNS, connection lifecycle.
- **I04 — HTTP Client Java.** HTTP request/response, headers, body handlers, timeout, TLS basics и connection reuse.

## Этап 4. Инструменты и инженерная практика

- **E01 — Maven глубоко.** Lifecycle, POM, scopes, dependency mediation, BOM, plugins, profiles, reproducible builds и Maven Wrapper.
- **E02 — Тестирование.** Unit/integration tests, JUnit, assertions, test doubles, Mockito; границы полезности mock.
- **E03 — Testcontainers и интеграционные тесты.** PostgreSQL/Kafka в тестах, изоляция, миграции и повторяемость.
- **E04 — Отладка и качество.** IntelliJ debugger, logging, static analysis, code review, refactoring и clean code без догматизма.
- **E05 — Git и delivery workflow.** Branches, commits, merge/rebase, conflict resolution и CI basics.

## Этап 5. Persistence и Hibernate — ЕДИНСТВЕННЫЙ АКТИВНЫЙ ЭТАП

**Активный трек: Hibernate Practitioner.** Обязательная политика содержания и метода — `docs/HIBERNATE_PRACTITIONER_SCOPE.md`. Она имеет приоритет над этим разделом в части содержания и метода обучения. При каждом `/start` агент обязан перечитать её.

Это курс разработчика, который **использует** Hibernate, а не разработчика Hibernate ORM. Внутренние механизмы изучаются только настолько, насколько они объясняют наблюдаемое поведение приложения.

Предпосылки SQL, PostgreSQL, JDBC, transaction/MVCC, HikariCP и `JdbcTemplate` уже отмечены как изученные. Углубляться в них только по необходимости.

- **P00 — Короткая ориентация.** ORM vs JDBC, JPA vs Hibernate, `SessionFactory` vs `Session`, общая схема работы. Зачитывается по H00, отдельно не повторяется.
- **P01 — Entity mapping и идентификаторы.** `@Entity`, `@Table`, `@Id`, `@GeneratedValue` (IDENTITY/SEQUENCE/TABLE/AUTO), `@SequenceGenerator`, `@Column`, `@Transient`, `@Enumerated`, nullable/unique/length/precision, даты, UUID, enum, `@Embeddable`/`@Embedded`/`@AttributeOverride`, `AttributeConverter`.
- **P02 — Жизненный цикл Entity и Persistence Context.** transient/managed/detached/removed, `persist`/`find`/`getReference`/`merge`/`remove`/`detach`/`clear`/`refresh`, identity map, L1 cache и его границы.
- **P03 — Dirty checking, snapshots, flush.** как замечаются изменения, когда выполняется UPDATE, `flush()` vs `commit()`, AUTO/COMMIT flush mode, auto-flush перед запросом, `clear()`/`refresh()`.
- **P04 — Связи между сущностями.** `@ManyToOne`/`@OneToMany`/`@OneToOne`/`@ManyToMany`, owning side, `mappedBy`, `@JoinColumn`, join table, bidirectional, cascade vs `orphanRemoval`, синхронизация сторон, ошибки FK/transient references.
- **P05 — Fetching и загрузка связей.** LAZY/EAGER, proxy и lazy initialization, N+1, `JOIN FETCH`, `@EntityGraph`, `@Fetch`, `@BatchSize`, ограничения fetch join с коллекциями и пагинацией.
- **P06 — Запросы.** JPQL/HQL vs SQL, параметры, joins, fetch joins, агрегаты, DTO/interface/constructor projections, native SQL, pagination/sorting, Criteria обзорно.
- **P07 — Транзакции.** Границы транзакции и единицы работы, `begin`/`commit`/`rollback`, связь с JDBC transaction, flush при commit, поведение при rollback, propagation/isolation, `@Transactional` (Spring vs Jakarta).
- **P08 — Кэширование.** L1 = Persistence Context, L2 cache, query cache, включение/отключение, concurrency strategies, инвалидация, риски устаревших данных.
- **P09 — Конкурентный доступ и блокировки.** `@Version`, lost update, stale state, pessimistic read/write locks, lock modes, связь с isolation level и блокировками PostgreSQL.
- **P10 — Производительность и типичные проблемы production.** JDBC batching, влияние IDENTITY/SEQUENCE на batching, bulk update/delete, read-only и projections, N+1, лишние SELECT/UPDATE, LazyInitializationException, MultipleBagFetchException, constraint violations, SQL logging и bind parameters.
- **P11 — Мини-Hibernate.** Учебная мини-ORM на Java 21 + JDBC + PostgreSQL: аннотации через reflection, ResultSet → object, identity map, `find`/`persist`, snapshots и dirty checking, flush с INSERT/UPDATE, простая транзакционная граница, ограниченный пример связи.

Для этого модуля закреплены Hibernate ORM `7.4.17.Final` и Jakarta Persistence `3.2`. Source trace — только по конкретному практическому вопросу и в минимальном объёме.

### Исключено из активного курса

Не изучаем отдельными темами: внутренний bootstrap и полную цепочку ServiceRegistry, построчный разбор `MetadataBuildingProcess`/`SessionFactoryImpl`/`SessionImpl`, внутренние SPI/event engine/integrators, устройство логгера, bytecode enhancement internals, SQL AST internals, разработку расширений Hibernate. Если что-то из этого понадобится для реальной проблемы — объяснить ровно нужный фрагмент и вернуться к программе.

### История

- **H00** — краткая ориентация, `DONE` (зачтена как P00).
- **H01** — подробный bootstrap/source trace, `SUPERSEDED` по `/reframe-hibernate`; материал сохранён в `lessons/H01-architecture-bootstrap.md` как справочный.

## Этап 6. Spring и backend web

- **SPR-1 — Spring Core.** IoC container, bean lifecycle, dependency injection, configuration и proxies.
- **SPR-2 — Spring Boot.** Auto-configuration, starters, configuration properties, profiles, actuator и application lifecycle.
- **WEB-1 — HTTP и REST.** Семантика HTTP, идемпотентность, status codes, resource design, validation, pagination и error model.
- **SPR-3 — Spring MVC.** Request lifecycle, DispatcherServlet, controllers, filters/interceptors и exception handling.
- **SPR-4 — Spring Transactions.** Proxy model, propagation, isolation, rollback rules и связь с JDBC/Hibernate transaction.
- **SPR-5 — Spring Data JPA.** Repository abstraction, query derivation, specifications, projections и реальные границы абстракции.
- **SEC-1 — Security.** Authentication/authorization, Spring Security, sessions, OAuth2/OIDC, JWT и common web vulnerabilities.
- **API-1 — API design.** OpenAPI, versioning, backward compatibility, rate limiting и API contracts.

## Этап 7. Messaging и интеграции

- **M01 — Messaging fundamentals.** Queue/topic, delivery semantics, ordering, retries, DLQ и idempotency.
- **M02 — Apache Kafka.** Topics/partitions, consumer groups, offsets, rebalance, delivery semantics, transactions и schema evolution.
- **M03 — Reliable integration.** Outbox/inbox, deduplication, retry policies, saga и transactional boundaries.
- **M04 — SOAP и legacy integration.** WSDL, XML Schema, SOAP envelopes, generated clients и interoperability.

## Этап 8. Архитектура, эксплуатация и performance

- **A01 — Design principles.** SOLID, cohesion/coupling, composition, patterns и trade-offs.
- **A02 — Application architecture.** Layered, hexagonal/clean architecture, modular monolith, DDD tactical patterns.
- **A03 — Distributed systems.** Timeouts, retries, circuit breakers, consistency, idempotency, failure modes и service boundaries.
- **P01 — Performance engineering.** CPU/memory/IO profiling, allocation, GC, database query plans, connection pools и load testing.
- **P02 — Observability.** Structured logs, metrics, tracing, correlation IDs, dashboards и alerting.
- **P03 — Reliability and security.** Graceful shutdown, resilience, secrets, dependency vulnerabilities и operational readiness.
- **D01 — Containers and CI/CD.** Docker, application packaging, environment config, pipeline and deployment basics.

## Этап 9. Сквозные проекты

- **CAPSTONE-1 — Java Core/JVM lab.** Набор проверяемых экспериментов с bytecode, collections, concurrency и memory.
- **CAPSTONE-2 — Persistence service.** Java 21 + PostgreSQL + JDBC/Hibernate; SQL trace, transactions, performance and tests.
- **CAPSTONE-3 — Production backend.** Spring Boot REST + PostgreSQL + Kafka + tests + observability + containerization.

## Порядок и адаптация текущего этапа

1. Сейчас начать с P01 и проходить только Hibernate Practitioner track последовательно по `docs/HIBERNATE_PRACTITIONER_SCOPE.md`.
2. PostgreSQL/JDBC и транзакционные предпосылки считать ранее изученными; освежать только нужные фрагменты.
3. Java/JVM prerequisites объяснять точечно внутри Hibernate-уроков, без отдельной диагностики или курса.
4. Не подключать Spring, Spring Data и Repository abstraction.
5. Внутренние механизмы объяснять только на уровне, нужном для предсказания поведения приложения; source trace — по конкретному практическому вопросу.
6. После P11 остановиться и дождаться, какое направление ученик выберет дальше.
