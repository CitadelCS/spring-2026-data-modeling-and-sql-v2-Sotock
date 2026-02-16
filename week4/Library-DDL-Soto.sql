
CREATE SCHEMA IF NOT EXISTS LIBRARY;

CREATE TABLE IF NOT EXISTS LIBRARY.PUBLISHER
(
    p_name  VARCHAR(50) PRIMARY KEY,
    address VARCHAR(255),
    phone   VARCHAR(15)
);

CREATE TABLE IF NOT EXISTS LIBRARY.LIBRARY_BRANCH(
    branch_id serial PRIMARY KEY,
    branch_name VARCHAR(50) NOT NULL UNIQUE,
    address VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS LIBRARY.BORROWER
(
    card_no       serial PRIMARY KEY,
    borrower_name VARCHAR(50)  NOT NULL,
    address       VARCHAR(255) NOT NULL,
    phone         VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS LIBRARY.BOOK
(
    book_id        serial PRIMARY KEY,
    title          VARCHAR(50) NOT NULL,
    publisher_name VARCHAR(50) NOT NULL,
    FOREIGN KEY (publisher_name)
        REFERENCES LIBRARY.PUBLISHER (p_name)
        ON UPDATE RESTRICT ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS LIBRARY.BOOK_AUTHORS
(
    book_id     serial,
    author_name VARCHAR(50),
    PRIMARY KEY (book_id, author_name),
    FOREIGN KEY (book_id)
        REFERENCES LIBRARY.BOOK (book_id)
        ON UPDATE RESTRICT ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS LIBRARY.BOOK_COPIES
(
    book_id      serial,
    branch_id    serial,
    no_of_copies INT NOT NULL,
    PRIMARY KEY (book_id, branch_id),
    FOREIGN KEY (book_id)
        REFERENCES LIBRARY.BOOK (book_id)
        ON UPDATE RESTRICT ON DELETE CASCADE,
    FOREIGN KEY (branch_id)
        REFERENCES LIBRARY.LIBRARY_BRANCH (branch_id)
        ON UPDATE RESTRICT ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS LIBRARY.BOOK_LOANS
(
    book_id   serial,
    branch_id serial,
    card_no   INT,
    date_out  VARCHAR(30) NOT NULL,
    due_date  VARCHAR(30) NOT NULL,
    PRIMARY KEY (book_id, branch_id, card_no),
    FOREIGN KEY (book_id)
        REFERENCES LIBRARY.BOOK (book_id)
        ON UPDATE RESTRICT ON DELETE CASCADE,
    FOREIGN KEY (branch_id)
        REFERENCES LIBRARY.LIBRARY_BRANCH (branch_id)
        ON UPDATE RESTRICT ON DELETE CASCADE,
    FOREIGN KEY (card_no)
        REFERENCES LIBRARY.BORROWER (card_no)
        ON UPDATE RESTRICT ON DELETE CASCADE
);
