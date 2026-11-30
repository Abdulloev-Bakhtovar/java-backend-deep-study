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

## 2026-11-29 — Возврат к Hibernate-only и старт H00

- Решением D-009 активный трек снова ограничен Hibernate internals; J00 и другие модули не запускаются.
- `/start`: контекст восстановлен из `state/`, `docs/`; подтверждён baseline Java 21.
- Проверена среда: OpenJDK 21.0.2; Maven 3.9.9 найден вне PATH; запись в каталог подтверждена.
- Обнаружено ограничение: Maven mirror `nexus.aisoms.ru` недоступен, `hibernate-core:7.4.17.Final` не закэширован (записано в `state/ENVIRONMENT.md`).
- H00 переведён в `IN_PROGRESS`: выдан верхнеуровневый каркас архитектуры и первая практика (схема цепочки + 3 контрольных вопроса).
- Следующий шаг: ревью ответа ученика по H00.

## 2026-11-29 — H00: первая попытка и ревью

- Ученик попросил выдать схему архитектуры (не запоминает чужие схемы) — схема выдана с аннотациями boot-time/runtime и shared/per-thread.
- Верно: Hibernate как надстройка над JDBC; JPA как спецификация vs Hibernate как реализация.
- Исправлена неточность: различия СУБД знает `Dialect`, протокол — JDBC driver.
- Слабое место: жизненный цикл SessionFactory/Session — объяснено заново (immutable metamodel vs mutable unit-of-work state).
- Ошибка переноса: ученик инвертировал shared/per-thread (Session пометил shared, SessionFactory — per-thread). Разобрано с последствиями.
- H00 остаётся `IN_PROGRESS`; выдано минимальное задание на исправление классификации.

## 2026-11-29 — H00: классификация shared/per-thread

- Ученик исправил инверсию: все 6 объектов классифицированы верно (SessionFactory/Metadata/Dialect — shared; Session/persistence context/Connection — per-thread).
- Обоснования даны для 4 из 6; отсутствуют для persistence context и Metadata.
- Ответ про два потока ухватил транзакционный аспект (общая транзакция/соединение), но не назвал не-потокобезопасность mutable-структур persistence context.
- Осталось: два однострочных обоснования → закрытие H00 → H01.

## 2026-11-29 — H00: обоснования и исправление ошибки

- Metadata: обоснование верное (константная модель маппинга, не меняется на runtime).
- persistence context: выявлена фактическая ошибка — ученик считает, что там лежат connection и транзакция. Исправлено: connection/транзакция — поля `Session`; persistence context = identity map + снапшоты + прокси.
- Запрошено одно предложение для подтверждения исправленной модели; после него H00 закрывается.

## 2026-11-29 — H00 закрыт

- Ответ ученика по persistence context верен: identity map (PK → объект), состояние, снапшот для dirty checking, per-thread из-за mutable state.
- Мелкая неточность: ключ — PK сущности, а не «каждого поля»; снапшот — на уровне сущности (`EntityEntry`). Не блокирует.
- H00 переведён в `DONE`; итог и остаточные пробелы записаны в `lessons/00-orientation.md`.
- Следующий урок: H01 — архитектура и bootstrap.

## 2026-11-29 — H01 старт: среда и source trace

- Проблема Maven mirror решена: `.mvn/settings-local.xml` без недоступного mirror; `hibernate-core:7.4.17.Final` + sources загружены с Maven Central.
- Добавлен `scripts/run-main.sh` для запуска классов с classpath профиля `real-hibernate`.
- Проверен реальный bootstrap без БД: `SessionFactoryImpl`, `instanceof EntityManagerFactory = true`, Metadata `Person -> probe_person`.
- Зафиксированы наблюдения: без диалекта — `ServiceException`; без настроек соединения — `UserSuppliedConnectionProviderImpl` + WARN HHH102003.
- Source trace по `7.4.17.Final`: `MetadataBuildingProcess.build = complete(prepare(...))`, `MetadataImpl.buildSessionFactory` → `SessionFactoryBuilderImpl.build` → `instantiateSessionFactory` → `new SessionFactoryImpl`; `openSession` → `SessionBuilderImpl.openSession` → `new SessionImpl`.
- Создана карточка `lessons/H01-architecture-bootstrap.md`; ученику выдана практика — самостоятельный bootstrap.

## 2026-11-29 — /reframe-hibernate: переход на Hibernate Practitioner

- Прочитан `docs/HIBERNATE_PRACTITIONER_SCOPE.md`; он объявлен обязательной политикой активного курса с приоритетом над дорожной картой.
- H00 сохранён как `DONE` и зачтён как P00.
- H01 (подробный bootstrap/source trace) остановлен: статус `SUPERSEDED`, не `DONE`. Файл и эксперименты сохранены.
- Дорожная карта этапа 5 перестроена на P00–P11; прежние H02–H36 помечены `SUPERSEDED`.
- Обновлены `AGENTS.md`, `prompts/START_NEW_AGENT.md`, `prompts/ROLE_TUTOR.md`, `prompts/MASTER_PROMPT.md`, `commands/start.md`, `commands/next.md`, `README.md`, `docs/COURSE_RULES.md`, `docs/TEACHING_PROTOCOL.md`.
- Следующий урок: `P01 — Entity mapping и идентификаторы`; создана карточка `lessons/P01-entity-mapping.md`.
