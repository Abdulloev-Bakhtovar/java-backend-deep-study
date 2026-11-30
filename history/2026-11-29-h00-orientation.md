# H00 — Ориентация в Hibernate: итог занятия

- Дата: 2026-11-29.
- Статус: `DONE`.
- Версии: Hibernate ORM `7.4.17.Final`, Jakarta Persistence `3.2`, Java 21.

## Что разобрано

1. **Зачем ORM.** Ручное перекладывание реляционной и объектной моделей дублируется в каждом репозитории. ORM даёт mapping, identity map и автоматическую синхронизацию состояния.
2. **Три оси.**
   - Подход (ORM) vs реализация (Hibernate) vs спецификация (Jakarta Persistence).
   - Два фасада: `EntityManager`/`EntityManagerFactory` (JPA) и `Session`/`SessionFactory` (native).
   - Boot-time (Metadata, ServiceRegistry, SessionFactory) vs runtime (Session, persistence context).
3. **Границы слоёв.** Hibernate → JDBC → driver → PostgreSQL. Различия СУБД знает `Dialect`; протокол и кодирование типов — JDBC driver; исполнение и MVCC — PostgreSQL.
4. **Жизненные циклы.** `SessionFactory` — immutable, дорогое, thread-safe, shared. `Session` — mutable, дешёвое, per-thread.
5. **Persistence context.** Identity map (PK → инстанс), состояние сущностей, снапшоты для dirty checking. Не содержит connection/транзакцию — это поля `Session`.

## Ошибки ученика и их исправление

| Ошибка | Исправление |
|---|---|
| «Различия БД — забота JDBC» | Различия SQL — `Dialect`; driver — протокол и типы |
| Инверсия shared/per-thread (Session = shared) | Session/EntityManager/persistence context/Connection — per-thread; SessionFactory/Metadata/ServiceRegistry/Dialect — shared |
| «Persistence context содержит connection и транзакцию» | Connection и транзакция — поля `Session`; persistence context — карта объектов и снапшоты |
| Причина запрета шаринга Session — только транзакционная | Есть вторая, независимая: mutable-структуры не thread-safe (гонка) |

## Остаточные пробелы (всплывут в H09/H15)

- Точная структура `EntityEntry` и механизм снапшотов.
- Две независимые причины запрета шаринга `Session` (память + транзакция) — названа только транзакционная.

## Следующий шаг

H01 — архитектура и bootstrap: ServiceRegistry, Metadata, построение SessionFactory.
