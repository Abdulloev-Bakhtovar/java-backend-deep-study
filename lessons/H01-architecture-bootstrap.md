# H01 — Архитектура и bootstrap

- Модуль: Persistence / Hibernate.
- Статус: `SUPERSEDED` (2026-11-29). Урок остановлен по `/reframe-hibernate`: подробный разбор bootstrap, ServiceRegistry, MetadataBuildingProcess и `BootstrapProbe` исключён из активного курса (`docs/HIBERNATE_PRACTITIONER_SCOPE.md`, раздел 5). Материал и эксперименты сохранены как справочные, не как `DONE`.
- Baseline/версии: Java 21, Hibernate ORM `7.4.17.Final`, Jakarta Persistence `3.2`.
- Предпосылки: H00 `DONE`; PostgreSQL/JDBC — `DONE_BY_HISTORY`.
- Цель: понять, из чего состоит boot-time Hibernate и как из конфигурации получается `SessionFactory`.

## 1. Проблема и мотивация

`SessionFactory` — immutable и дорогой. Значит его построение — отдельная фаза со своим состоянием: настройки, сервисы, модель маппинга. Нужно понимать, **что именно** происходит между «я задал properties» и «я получил рабочий `SessionFactory`», иначе ошибки старта (нет диалекта, нет connection provider, невалидный маппинг) выглядят как магия.

## 2. Термины и контракт

| Термин | Что это | Слой |
|---|---|---|
| `BootstrapServiceRegistry` | сервисы, нужные до чтения конфигурации (class loading, JAXB, integrator) | Hibernate |
| `StandardServiceRegistry` | сервисы, собранные из конфигурации: `JdbcEnvironment`/`Dialect`, `ConnectionProvider`, `TypeConfiguration`, транзакции | Hibernate |
| `MetadataSources` | вход: какие классы/XML/пакеты сканировать | Hibernate |
| `Metadata` | **результат** разбора: модель маппинга (entity → table, property → column, types) | Hibernate |
| `SessionFactoryBuilder` | опции поверх Metadata (interceptor, statistics, batch size…) | Hibernate |
| `SessionFactory` | immutable runtime-фабрика | Hibernate + JPA (`EntityManagerFactory`) |

Контракт JPA: `EntityManagerFactory` создаётся из persistence unit. Контракт Hibernate: `Metadata.buildSessionFactory()`. Второй — реализация первого.

## 3. Ментальная модель / последовательность

```
properties / cfg.xml / persistence.xml
        │
        ▼
BootstrapServiceRegistryBuilder ──► BootstrapServiceRegistry
        │
        ▼
StandardServiceRegistryBuilder ──► StandardServiceRegistry
        │        (applySetting, configure)
        │        build() → initialize() + applyServiceRegistrations()
        ▼
MetadataSources(registry) ──► buildMetadata()
        │        prepare()  : сбор ресурсов (классы, XML)
        │        complete() : binding → InFlightMetadataCollector
        ▼
Metadata (immutable модель маппинга)
        │
        ▼
metadata.buildSessionFactory()
        │  → SessionFactoryBuilderImpl.build()
        │  → instantiateSessionFactory(...)
        ▼
SessionFactoryImpl  (immutable, thread-safe)
```

## 4. Внутренний механизм (проверено по исходникам 7.4.17.Final)

| Уровень | Класс/интерфейс | Метод/операция | Ответственность |
|---|---|---|---|
| API | `org.hibernate.Session` | — | `extends SharedSessionContract, jakarta.persistence.EntityManager` |
| API | `org.hibernate.SessionFactory` | — | `extends jakarta.persistence.EntityManagerFactory, Referenceable, Serializable` |
| SPI | `org.hibernate.engine.spi.SessionFactoryImplementor` | — | `extends SessionFactory` |
| Impl | `org.hibernate.internal.SessionFactoryImpl` | ctor | `implements SessionFactoryImplementor`; строит `EventEngine`, `JdbcServices`, `MappingMetamodel` |
| Impl | `org.hibernate.internal.SessionImpl` | ctor | `extends AbstractSharedSessionContract`; создаёт `persistenceContext` и `actionQueue` |
| Boot | `org.hibernate.boot.registry.StandardServiceRegistryBuilder` | `build()` | `StandardServiceRegistryImpl.create(...)` → `initialize()` + `applyServiceRegistrations()` |
| Boot | `org.hibernate.boot.model.process.spi.MetadataBuildingProcess` | `build()` = `complete(prepare(...))` | двухфазный разбор ресурсов и binding |
| Boot | `org.hibernate.boot.internal.MetadataImpl` | `buildSessionFactory()` | `getSessionFactoryBuilder().build()` |
| Boot | `org.hibernate.boot.internal.SessionFactoryBuilderImpl` | `build()` | `instantiateSessionFactory(metadata, options, bootstrapContext)` |
| Boot | `org.hibernate.internal.SessionFactoryRegistry` | `instantiateSessionFactory` | `new SessionFactoryImpl(...)` |
| Runtime | `org.hibernate.internal.SessionFactoryImpl` | `openSession()` | `defaultSessionOpenOptions.openSession()` |
| Runtime | `org.hibernate.engine.creation.internal.SessionBuilderImpl` | `openSession()` | `createSession()` |
| Runtime | `org.hibernate.internal.SessionFactoryImpl` | анонимный `createSession()` | `new SessionImpl(SessionFactoryImpl.this, this)` |

Source: `hibernate-core-7.4.17.Final-sources.jar`, пути указаны выше.

## 5. Практика ученика

Написать минимальный bootstrap **без подключения к БД** и распечатать построенную Metadata:

1. `StandardServiceRegistryBuilder` с настройками:
   - `hibernate.boot.allow_jdbc_metadata_access=false`
   - `hibernate.dialect=org.hibernate.dialect.PostgreSQLDialect`
   - `hibernate.hbm2ddl.auto=none`
2. `MetadataSources(registry).addAnnotatedClass(...)` → `buildMetadata()`.
3. Для каждой `PersistentClass` вывести: имя сущности, имя таблицы, id-свойство и его тип, все свойства с типами и колонками.
4. `metadata.buildSessionFactory()`, вывести `getClass().getName()`, проверить `instanceof EntityManagerFactory`, закрыть.

## 6. Эксперимент / наблюдения (выполнено Tutor'ом как проверка среды)

- `HHH000001: Hibernate ORM core version 7.4.17.Final` — версия подтверждена в рантайме.
- Без `hibernate.dialect` и без JDBC metadata → `ServiceException: Unable to determine Dialect without JDBC metadata`.
- С явным диалектом → `JdbcEnvironmentImpl`, `PostgreSQLDialect`, `dialect.version = 14.0` (дефолт без метаданных).
- Без настроек соединения → `ConnectionProvider = UserSuppliedConnectionProviderImpl` + `WARN HHH102003: No appropriate connection provider encountered; client must supply connections`.
- Metadata: `Probe2$Person -> table probe_person`, `id type=long`, `age type=integer`, `name type=string`.
- `sf.getClass().getName()` = `org.hibernate.internal.SessionFactoryImpl`; `sf instanceof EntityManagerFactory` = `true`.

## 7. Разбор ошибок и решений

- `jakarta.persistence.Table` vs `org.hibernate.mapping.Table` — конфликт имён при wildcard-import. Решение: явный импорт или FQN.
- `registry.getService(Dialect.class)` не компилируется: `Dialect` не реализует `org.hibernate.service.Service`. Правильный путь — `registry.getService(JdbcEnvironment.class).getDialect()`.

## 8. Контрольные вопросы

1. Почему `Metadata` строится до `SessionFactory`, а не внутри неё?
2. Почему без диалекта bootstrap падает, хотя БД ещё не нужна?
3. Что произойдёт, если `SessionFactory` строить на каждый запрос?

## 9. Критерии завершения

- [ ] Ученик написал bootstrap сам.
- [ ] Metadata распечатана: entity → table, property → column/type.
- [ ] Объяснил, зачем нужны `StandardServiceRegistry` и `Metadata` отдельно.
- [ ] Объяснил, почему `SessionFactoryImpl` immutable.
- [ ] State-файлы обновлены.

## 10. Итог и следующий шаг

Ожидается самостоятельная реализация bootstrap.
