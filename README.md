# Домашнее задание к занятию «Базы данных»

Выполнил: VO

## Задание 1

По данным из Excel-файла исходная таблица была разделена на семь связанных таблиц.

Это позволяет не повторять в каждой строке сотрудника одинаковые должности, подразделения, адреса филиалов и названия проектов.

### Таблица `employees`

Основная таблица с данными сотрудников.

| Столбец | Тип PostgreSQL | Описание |
|---|---|---|
| `employee_id` | `INTEGER` | ID сотрудника, PRIMARY KEY |
| `last_name` | `VARCHAR(100)` | Фамилия сотрудника |
| `first_name` | `VARCHAR(100)` | Имя сотрудника |
| `middle_name` | `VARCHAR(100)` | Отчество сотрудника |
| `salary` | `NUMERIC(10,2)` | Оклад сотрудника |
| `hire_date` | `DATE` | Дата найма |
| `position_id` | `INTEGER` | Ссылка на должность, FOREIGN KEY |
| `structural_unit_id` | `INTEGER` | Ссылка на подразделение, FOREIGN KEY |
| `branch_id` | `INTEGER` | Ссылка на филиал, FOREIGN KEY |

### Таблица `positions`

Содержит список должностей.

| Столбец | Тип PostgreSQL | Описание |
|---|---|---|
| `position_id` | `INTEGER` | ID должности, PRIMARY KEY |
| `position_name` | `VARCHAR(100)` | Название должности |

Одна должность может относиться к нескольким сотрудникам.

### Таблица `unit_types`

Содержит типы подразделений: группа, отдел и департамент.

| Столбец | Тип PostgreSQL | Описание |
|---|---|---|
| `unit_type_id` | `INTEGER` | ID типа подразделения, PRIMARY KEY |
| `type_name` | `VARCHAR(100)` | Название типа подразделения |

### Таблица `structural_units`

Содержит список структурных подразделений.

| Столбец | Тип PostgreSQL | Описание |
|---|---|---|
| `structural_unit_id` | `INTEGER` | ID подразделения, PRIMARY KEY |
| `structural_unit_name` | `VARCHAR(255)` | Название подразделения |
| `unit_type_id` | `INTEGER` | Ссылка на тип подразделения, FOREIGN KEY |

Один тип подразделения может использоваться у нескольких структурных подразделений.

### Таблица `branches`

Содержит адреса филиалов.

| Столбец | Тип PostgreSQL | Описание |
|---|---|---|
| `branch_id` | `INTEGER` | ID филиала, PRIMARY KEY |
| `branch_address` | `VARCHAR(255)` | Адрес филиала |

В одном филиале может работать несколько сотрудников.

### Таблица `projects`

Содержит список проектов.

| Столбец | Тип PostgreSQL | Описание |
|---|---|---|
| `project_id` | `INTEGER` | ID проекта, PRIMARY KEY |
| `project_name` | `VARCHAR(100)` | Название проекта |

### Таблица `employee_projects`

Промежуточная таблица для связи сотрудников с проектами.

| Столбец | Тип PostgreSQL | Описание |
|---|---|---|
| `employee_id` | `INTEGER` | Ссылка на сотрудника, PRIMARY KEY и FOREIGN KEY |
| `project_id` | `INTEGER` | Ссылка на проект, PRIMARY KEY и FOREIGN KEY |

Составной первичный ключ состоит из двух столбцов:

```text
employee_id + project_id
```

Таблица нужна для связи «многие ко многим»:

- один сотрудник может работать на нескольких проектах;
- на одном проекте может работать несколько сотрудников.

### Связи между таблицами

- `positions` — `employees`: один ко многим;
- `unit_types` — `structural_units`: один ко многим;
- `structural_units` — `employees`: один ко многим;
- `branches` — `employees`: один ко многим;
- `employees` — `employee_projects`: один ко многим;
- `projects` — `employee_projects`: один ко многим.

Между таблицами `employees` и `projects` связь «многие ко многим» выполнена через таблицу `employee_projects`.

### Схема базы данных

![Схема базы данных](img/database-schema.png)

## Задание 2

PostgreSQL 16 был развёрнут в Docker-контейнере.

Для запуска использовался файл [`docker-compose.yaml`](docker-compose.yaml). Контейнер PostgreSQL доступен на локальном порту `5433`, так как порт `5432` на виртуальной машине уже занят.

Схема базы данных описана в SQL-скрипте:

[`schema.sql`](schema.sql)

Для выполнения скрипта использовалась команда:

```bash
docker compose exec -T postgres psql -U student_db -d company_db < schema.sql
```

После выполнения скрипта были созданы семь таблиц:

- `branches`;
- `employee_projects`;
- `employees`;
- `positions`;
- `projects`;
- `structural_units`;
- `unit_types`.

Проверка показала, что в таблице `employee_projects` создан составной первичный ключ из столбцов `employee_id` и `project_id`, а также внешние ключи на таблицы `employees` и `projects`.

### Результат выполнения SQL-скрипта

![Результат создания таблиц PostgreSQL](img/postgresql-result.png)
