# PRE-DB — Подтверждённые предпосылки для persistence-модуля

- Статус: `DONE_BY_HISTORY`.
- Это не уроки, которые нужно повторять в начале.

## Считается ранее изученным

- PostgreSQL и реляционная модель, SQL.
- Транзакции, уровни изоляции, MVCC (`xmin`/`xmax`), VACUUM/autovacuum.
- JDBC API и путь Java → JDBC driver → PostgreSQL.
- PreparedStatement/ResultSet, batch, metadata, SQLException.
- JDBC transactions: autoCommit, commit, rollback, savepoint.
- HikariCP/connection pool.
- Spring JDBC `JdbcTemplate`.

## Правило

При появлении конкретного пробела агент объясняет только нужный фрагмент и возвращается к активной теме. Не открывать заново полный курс PostgreSQL/JDBC.
