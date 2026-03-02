PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS Department (
    dept_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    building TEXT
);

CREATE TABLE IF NOT EXISTS Professor (
    prof_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    dept_id INTEGER,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE IF NOT EXISTS Course (
    course_code TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    credits INTEGER,
    dept_id INTEGER,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE IF NOT EXISTS Student (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    major_dept_id INTEGER,
    FOREIGN KEY (major_dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE IF NOT EXISTS Classroom (
    room_id TEXT PRIMARY KEY,
    capacity INTEGER
);

CREATE TABLE IF NOT EXISTS Section (
    section_id INTEGER PRIMARY KEY,
    course_code TEXT,
    prof_id INTEGER,
    room_id TEXT,
    semester TEXT,
    FOREIGN KEY (course_code) REFERENCES Course(course_code),
    FOREIGN KEY (prof_id) REFERENCES Professor(prof_id),
    FOREIGN KEY (room_id) REFERENCES Classroom(room_id)
);

CREATE TABLE IF NOT EXISTS Enrollment (
    student_id INTEGER,
    section_id INTEGER,
    grade TEXT,
    PRIMARY KEY (student_id, section_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (section_id) REFERENCES Section(section_id)
);