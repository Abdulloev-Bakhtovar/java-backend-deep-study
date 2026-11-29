# Карта программы и слоёв Java backend

Это ориентир по всей программе. Каждый слой изучается отдельно; не следует смешивать его контракт с деталями нижнего уровня.

```text
Business / application code
        |
        v
Java language + JDK APIs
        |
        v
Libraries / frameworks (Spring, Hibernate, Kafka clients, ...)
        |
        v
JVM runtime (class loading, JIT, memory, GC, JMM)
        |
        +--------------------------+
        |                          |
        v                          v
HTTP / messaging             JDBC / drivers
        |                          |
        v                          v
Remote services              PostgreSQL / other DBMS
```

## Обязательные разграничения

- **Java language** определяет синтаксис, типизацию и семантику кода.
- **JDK** поставляет компилятор, runtime-инструменты и стандартные API.
- **JVM** исполняет bytecode и задаёт runtime-модель; разные JVM implementations могут иметь разные детали.
- **Library** предоставляет API/реализацию для конкретной задачи; **framework** обычно управляет частью lifecycle/control flow приложения.
- **JDBC** — API доступа к БД; driver реализует протокол конкретной СУБД; Hibernate организует ORM, но SQL по-прежнему выполняется через JDBC.
- **PostgreSQL** отвечает за SQL execution, transaction isolation, locks, MVCC и хранение данных.
- **HTTP/Kafka/SOAP** — отдельные protocol/integration layers, не части языка Java.

## Persistence / Hibernate sub-map

```text
Application
    |
    v
Jakarta Persistence API / Hibernate Native API
    |       EntityManager / Session
    v
EntityManagerFactory / SessionFactory
    |
    +--> Bootstrap / ServiceRegistry / Metadata
    |
    v
Session / persistence context
    |
    +--> identity map / EntityKey / EntityEntry / snapshots
    +--> lifecycle / events / action queue
    +--> proxies / persistent collections
    |
    v
Load & flush processing
    |
    +--> mapping model / persisters / loaders
    +--> dirty checking / cascades / locking
    +--> HQL/JPQL: SQM -> SQL AST -> JDBC operations
    |
    v
Dialect / JDBC coordinator / JdbcServices
    |
    v
JDBC Driver -> PostgreSQL
```

Не считать эту схему достаточным изучением. Каждая тема раскрывается через контракт, эксперимент и конкретную версию исходников.
