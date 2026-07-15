CREATE TABLE positions (
    position_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    position_name VARCHAR(100) NOT NULL
);

CREATE TABLE unit_types (
    unit_type_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL
);

CREATE TABLE structural_units (
    structural_unit_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    structural_unit_name VARCHAR(255) NOT NULL,
    unit_type_id INTEGER NOT NULL,
    FOREIGN KEY (unit_type_id)
        REFERENCES unit_types(unit_type_id)
);

CREATE TABLE branches (
    branch_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    branch_address VARCHAR(255) NOT NULL
);

CREATE TABLE projects (
    project_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL
);

CREATE TABLE employees (
    employee_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    salary NUMERIC(10,2) NOT NULL,
    hire_date DATE NOT NULL,
    position_id INTEGER NOT NULL,
    structural_unit_id INTEGER NOT NULL,
    branch_id INTEGER NOT NULL,

    FOREIGN KEY (position_id)
        REFERENCES positions(position_id),

    FOREIGN KEY (structural_unit_id)
        REFERENCES structural_units(structural_unit_id),

    FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,

    PRIMARY KEY (employee_id, project_id),

    FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id),

    FOREIGN KEY (project_id)
        REFERENCES projects(project_id)
);
