# H00 — Ориентация в Hibernate и карта архитектуры

- Статус: `NOT_STARTED`.
- Модуль: Persistence / Hibernate.
- Предпосылки: `PRE-DB` считается ранее пройденным; Java/JVM-фрагменты объясняются точечно по необходимости, отдельную диагностику не проводить.
- Версия: Hibernate ORM `7.4.17.Final`, Jakarta Persistence `3.2`, Java 21.

## Цели

После урока ученик должен различать:
- ORM как подход и Hibernate ORM как реализацию;
- Jakarta Persistence как спецификацию/API и Hibernate как провайдера/реализацию;
- native Hibernate API (`Session`, `SessionFactory`) и JPA API (`EntityManager`, `EntityManagerFactory`);
- boot-time и runtime;
- что Hibernate добавляет поверх JDBC, не подменяя сам JDBC.

## Содержание

Это первый урок активного Hibernate-only трека. Не начинать параллельные курсы или диагностику Java. Объяснить только верхний архитектурный уровень. Не уходить пока в детали Persistence Context, dirty checking, SQL AST или внутренние классы.

## Первая практика

Самостоятельно изобразить и объяснить верхнеуровневую цепочку:

`Application → EntityManager/Session → SessionFactory → mapping/runtime services → JDBC → PostgreSQL`.

Ученик должен обозначить долгоживущие объекты и объекты одной единицы работы. Детальные роли будут изучаться в последующих уроках.

## Контрольные вопросы

1. Почему Hibernate — не замена JDBC?
2. Чем Jakarta Persistence отличается от Hibernate ORM?
3. Почему `SessionFactory` и `Session` не должны иметь одинаковый жизненный цикл?

## Критерии DONE

- Ученик своими словами объяснил основные различия.
- Самостоятельно построил верхнеуровневую цепочку.
- Не смешивает JPA API и Hibernate-specific API.
- Результат сохранён в карточке урока и state-файлах.
