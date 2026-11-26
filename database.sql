CREATE TABLE roles (
    role_id INT PRIMARY KEY,
    role_name VARCHAR(20) NOT NULL
);

CREATE TABLE users (
    user_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username VARCHAR(20) NOT NULL UNIQUE,
    password VARCHAR(64) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(15),
    kolej VARCHAR(50),
    room VARCHAR(20),
    department VARCHAR(50),
    role_id INT NOT NULL REFERENCES roles(role_id)
);

CREATE TABLE reports (
    report_id INT GENERATED ALWAYS AS IDENTITY (START WITH 1001) PRIMARY KEY,
    student_id INT NOT NULL REFERENCES users(user_id),
    title VARCHAR(100) NOT NULL,
    block VARCHAR(5) NOT NULL,
    room VARCHAR(20) NOT NULL,
    category VARCHAR(20) NOT NULL,
    description VARCHAR(1000) NOT NULL,
    priority VARCHAR(20) NOT NULL,
    department VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL,
    technician_id INT REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO roles VALUES (1, 'Student'), (2, 'Technician'), (3, 'Admin');

INSERT INTO users (username, password, full_name, email, department, role_id) VALUES
('T001', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'Ali Hassan', 'ali@aduanhub.test', 'Electrical Department', 2),
('T002', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'Muthu Raman', 'muthu@aduanhub.test', 'Plumbing Department', 2),
('T003', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'Tan Wei Ming', 'tan@aduanhub.test', 'Maintenance Department', 2),
('A001', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'College Admin', 'admin@aduanhub.test', NULL, 3);
