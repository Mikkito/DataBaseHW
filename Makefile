# Параметры подключения к базе
DB_NAME=homework
DB_USER=postgres
DB_HOST=localhost
DB_PORT=5432
DB_PASSWORD=postgres

DB_URL=postgres://$(DB_USER):$(DB_PASSWORD)@$(DB_HOST):$(DB_PORT)/$(DB_NAME)?sslmode=disable
MIGRATIONS_DIR=migrations

# ------------------------------
# Общие команды
# ------------------------------

.PHONY: help
help:
	@echo "Доступные команды:"
	@echo "  make table1     - поднять миграцию для таблицы 1"
	@echo "  make query11     - выполнить SQL-запрос задачи №1"
	@echo "  make query12     - выполнить SQL-запрос задачи №2"
	@echo "  make droptable1 - откатить миграцию для таблицы 1"
	@echo "  make table2     - поднять миграцию для таблицы 2"
	@echo "  make query21     - выполнить SQL-запрос задачи №1 таблицы 2"
	@echo "  make query22     - выполнить SQL-запрос задачи №2 таблицы 2"
	@echo "  make query23     - выполнить SQL-запрос задачи №3 таблицы 2"
	@echo "  make query24     - выполнить SQL-запрос задачи №4 таблицы 2"
	@echo "  make query25     - выполнить SQL-запрос задачи №5 таблицы 2"
	@echo "  make droptable2 - откатить миграцию для таблицы 2"
	@echo "  make table3     - поднять миграцию для таблицы 3"
	@echo "  make query31     - выполнить SQL-запрос задачи №1 таблицы 3"
	@echo "  make query32     - выполнить SQL-запрос задачи №2 таблицы 3"
	@echo "  make query33     - выполнить SQL-запрос задачи №3 таблицы 3"
	@echo "  make droptable3 - откатить миграцию для таблицы 3"
	@echo "  make table4     - поднять миграцию для таблицы 4"
	@echo "  make query41     - выполнить SQL-запрос задачи №1 таблицы 4"
	@echo "  make query42     - выполнить SQL-запрос задачи №2 таблицы 4"
	@echo "  make query43     - выполнить SQL-запрос задачи №3 таблицы 4"
	@echo "  make droptable4 - откатить миграцию для таблицы 4"

# ------------------------------
# Таблица 1
# ------------------------------

.PHONY: table1
table1:
	migrate -path $(MIGRATIONS_DIR)/table1 -database "$(DB_URL)" up
	@echo ""
	@echo "Таблица 1 успешно создана!"
	@echo "Дальнейшие шаги:"
	@echo "  make query11     - выполнить первый запрос"
	@echo "  make droptable1 - откатить миграцию для таблицы 1"

.PHONY: query11
query11:
	set PGPASSWORD=$(DB_PASSWORD) && psql -h $(DB_HOST) -p $(DB_PORT) -U $(DB_USER) -d $(DB_NAME) -f queries/task_11_query.sql

.PHONY: query12
query12:
	set PGPASSWORD=$(DB_PASSWORD) && psql -h $(DB_HOST) -p $(DB_PORT) -U $(DB_USER) -d $(DB_NAME) -f queries/task_12_query.sql

.PHONY: droptable1
droptable1:
	migrate -path $(MIGRATIONS_DIR)/table1 -database "$(DB_URL)" down
	@echo "Таблица 1 откатана."

# ------------------------------
# Таблица 2
# ------------------------------

.PHONY: table2
table2:
	migrate -path $(MIGRATIONS_DIR)/table2 -database "$(DB_URL)" up
	@echo ""
	@echo "Таблица 2 успешно создана!"
	@echo "Дальнейшие шаги:"
	@echo "  make query21     - выполнить второй запрос"
	@echo "  make droptable2 - откатить миграцию для таблицы 2"

.PHONY: query21
query21:
	set PGPASSWORD=$(DB_PASSWORD) && psql -h $(DB_HOST) -p $(DB_PORT) -U $(DB_USER) -d $(DB_NAME) -f queries/task_21_query.sql

.PHONY: query22
query22:
	set PGPASSWORD=$(DB_PASSWORD) && psql -h $(DB_HOST) -p $(DB_PORT) -U $(DB_USER) -d $(DB_NAME) -f queries/task_22_query.sql

.PHONY: query23
query23:
	set PGPASSWORD=$(DB_PASSWORD) && psql -h $(DB_HOST) -p $(DB_PORT) -U $(DB_USER) -d $(DB_NAME) -f queries/task_23_query.sql

.PHONY: query24
query24:
	set PGPASSWORD=$(DB_PASSWORD) && psql -h $(DB_HOST) -p $(DB_PORT) -U $(DB_USER) -d $(DB_NAME) -f queries/task_24_query.sql

.PHONY: query25
query25:
	set PGPASSWORD=$(DB_PASSWORD) && psql -h $(DB_HOST) -p $(DB_PORT) -U $(DB_USER) -d $(DB_NAME) -f queries/task_25_query.sql

.PHONY: droptable2
droptable2:
	migrate -path $(MIGRATIONS_DIR)/table2 -database "$(DB_URL)" down
	@echo "Таблица 2 откатана."

# ------------------------------
# Таблица 3
# ------------------------------

.PHONY: table3
table3:
	migrate -path $(MIGRATIONS_DIR)/table3 -database "$(DB_URL)" up
	@echo ""
	@echo "Таблица 3 успешно создана!"
	@echo "Дальнейшие шаги:"
	@echo "  make query31     - выполнить запрос"
	@echo "  make droptable3 - откатить миграцию для таблицы 3"

.PHONY: query31
query31:
	set PGPASSWORD=$(DB_PASSWORD) && psql -h $(DB_HOST) -p $(DB_PORT) -U $(DB_USER) -d $(DB_NAME) -f queries/task_31_query.sql

.PHONY: query32
query32:
	set PGPASSWORD=$(DB_PASSWORD) && psql -h $(DB_HOST) -p $(DB_PORT) -U $(DB_USER) -d $(DB_NAME) -f queries/task_32_query.sql

.PHONY: query33
query33:
	set PGPASSWORD=$(DB_PASSWORD) && psql -h $(DB_HOST) -p $(DB_PORT) -U $(DB_USER) -d $(DB_NAME) -f queries/task_33_query.sql

.PHONY: droptable3
droptable3:
	migrate -path $(MIGRATIONS_DIR)/table3 -database "$(DB_URL)" down
	@echo "Таблица 3 откатана."

# ------------------------------
# Таблица 4
# ------------------------------

.PHONY: table4
table4:
	migrate -path $(MIGRATIONS_DIR)/table4 -database "$(DB_URL)" up
	@echo ""
	@echo "Таблица 4 успешно создана!"
	@echo "Дальнейшие шаги:"
	@echo "  make query41     - выполнить запрос"
	@echo "  make droptable4 - откатить миграцию для таблицы 3"

.PHONY: query41
query41:
	set PGPASSWORD=$(DB_PASSWORD) && psql -h $(DB_HOST) -p $(DB_PORT) -U $(DB_USER) -d $(DB_NAME) -f queries/task_41_query.sql

.PHONY: query42
query42:
	set PGPASSWORD=$(DB_PASSWORD) && psql -h $(DB_HOST) -p $(DB_PORT) -U $(DB_USER) -d $(DB_NAME) -f queries/task_42_query.sql

.PHONY: query43
query43:
	set PGPASSWORD=$(DB_PASSWORD) && psql -h $(DB_HOST) -p $(DB_PORT) -U $(DB_USER) -d $(DB_NAME) -f queries/task_43_query.sql

.PHONY: droptable4
droptable4:
	migrate -path $(MIGRATIONS_DIR)/table4 -database "$(DB_URL)" down
	@echo "Таблица 4 откатана."