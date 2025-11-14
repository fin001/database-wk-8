-- Use case: Library Management System

-- Table: Members

CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    date_joined DATE NOT NULL
);

-- Table: Books

CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    genre VARCHAR(50),
    published_year INT
);

-- Table: Copies
-- Represents physical copies of a book
-- One-to-Many: Books -> Copies

CREATE TABLE Copies (
    copy_id INT PRIMARY KEY,
    book_id INT NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

-- Table: Borrowings
-- Tracks which member borrowed which copy
-- Many-to-One: Members -> Borrowings
-- Many-to-One: Copies -> Borrowings

CREATE TABLE Borrowings (
    borrowing_id INT PRIMARY KEY,
    member_id INT NOT NULL,
    copy_id INT NOT NULL,
    borrowed_date DATE NOT NULL,
    due_date DATE NOT NULL,
    returned_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (copy_id) REFERENCES Copies(copy_id)
);


-- Table: Librarians

CREATE TABLE Librarians (
    librarian_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);


-- Table: LibrarianProfiles
-- One-to-One relationship with Librarians

CREATE TABLE LibrarianProfiles (
    profile_id INT PRIMARY KEY,
    librarian_id INT UNIQUE NOT NULL,
    address VARCHAR(200) NOT NULL,
    hire_date DATE NOT NULL,
    FOREIGN KEY (librarian_id) REFERENCES Librarians(librarian_id)
);


-- Table: BookTags
-- Many-to-Many: Books <-> Tags

CREATE TABLE Tags (
    tag_id INT PRIMARY KEY,
    tag_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE BookTags (
    book_id INT NOT NULL,
    tag_id INT NOT NULL,
    PRIMARY KEY (book_id, tag_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (tag_id) REFERENCES Tags(tag_id)
);
