# Долгосрочная дорожная карта: Java → JVM → Backend Engineering

Эта карта описывает возможные будущие направления проекта, но **не является разрешением проходить их автоматически**. По прямому решению ученика текущий активный трек — только Hibernate ORM internals (этап 5, H00–H36). Все остальные разделы приостановлены. Не проводить J00 и не начинать никакие другие модули, пока ученик сам не назовёт следующее направление после завершения Hibernate.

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

Предпосылки SQL, PostgreSQL, JDBC, transaction/MVCC, HikariCP и `JdbcTemplate` уже отмечены как изученные. Углубляться в них только по необходимости.

- **DB-1 — Data access boundary.** Предпосылка уже зачтена по истории (`DONE_BY_HISTORY`): JDBC как нижний контракт, transaction boundary и connection ownership. Не запускать отдельный DB-1 урок; освежать нужные детали по ходу H-уроков.
- **H00–H03 — Архитектура Hibernate и bootstrap.** ORM/JPA/Hibernate, boot/runtime, Metadata и Service Registry.
- **H04–H08 — Mapping.** Metadata model, annotation binding, identifiers, type system, naming/schema.
- **H09–H14 — Session и загрузка/создание.** SessionFactory, Session, persistence context, entity lifecycle, CRUD, hydration, insert.
- **H15–H20 — Изменения и транзакции.** Dirty checking, flush, update/delete, optimistic/pessimistic locking, JDBC coordination.
- **H21–H24 — Ассоциации и fetching.** Relationships, cascade, orphan removal, lazy loading, proxies, N+1 и fetch strategies.
- **H25–H28 — Запросы и производительность.** HQL/JPQL, Criteria, native SQL, batching, caching.
- **H29–H36 — Модель и расширения.** Embeddables, inheritance, events, bytecode enhancement, advanced APIs, diagnostics, capstone source trace.
- **Jakarta Persistence 3.2** изучается внутри H-уроков по мере необходимости, чтобы отличать стандартный контракт от Hibernate-specific API. Отдельный JPA-1 курс в текущем scope не запускается.

Для этого модуля закреплены Hibernate ORM `7.4.17.Final` и Jakarta Persistence `3.2`. Внутренности проверять только по релизным исходникам, не по `main`.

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

1. Сейчас начать с H00 и проходить только Hibernate track последовательно.
2. PostgreSQL/JDBC и транзакционные предпосылки считать ранее изученными; освежать только нужные фрагменты.
3. Java/JVM prerequisites объяснять точечно внутри Hibernate-уроков, без отдельной диагностики или курса.
4. Не подключать Spring, Spring Data и Repository abstraction.
5. Для каждого внутреннего механизма фиксировать точную версию, документацию, исходники и воспроизводимый эксперимент.
6. После H36/capstone остановиться и дождаться, какое направление ученик выберет дальше.
