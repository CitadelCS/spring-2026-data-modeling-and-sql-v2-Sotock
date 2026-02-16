-- =========================
-- PUBLISHER (3 rows)
-- =========================
INSERT INTO LIBRARY.PUBLISHER (p_name, address, phone) VALUES
                                                           ('Penguin Books', '375 Hudson St, New York, NY', '212-366-2000'),
                                                           ('HarperCollins', '195 Broadway, New York, NY', '212-207-7000'),
                                                           ('OReilly Media', '1005 Gravenstein Hwy N, Sebastopol, CA', '800-998-9938');

-- =========================
-- LIBRARY_BRANCH (3 rows)
-- =========================
INSERT INTO LIBRARY.LIBRARY_BRANCH (branch_name, address) VALUES
                                                              ('Central Branch', '100 Main St'),
                                                              ('West Branch', '200 Oak Ave'),
                                                              ('East Branch', '300 Pine Rd');

-- =========================
-- BORROWER (3 rows)
-- =========================
INSERT INTO LIBRARY.BORROWER (borrower_name, address, phone) VALUES
                                                                 ('Alice Johnson', '12 Maple St', '555-1111'),
                                                                 ('Brian Smith', '45 Cedar Ave', '555-2222'),
                                                                 ('Carla Gomez', '78 Birch Rd', '555-3333');

-- =========================
-- BOOK (3 rows)
-- =========================
INSERT INTO LIBRARY.BOOK (title, publisher_name) VALUES
                                                     ('Database Fundamentals', 'Penguin Books'),
                                                     ('Advanced SQL', 'OReilly Media'),
                                                     ('Modern Web Systems', 'HarperCollins');

-- =========================
-- BOOK_AUTHORS (3 rows)
-- Uses real generated book_ids
-- =========================
INSERT INTO LIBRARY.BOOK_AUTHORS (book_id, author_name)
SELECT book_id, author_name
FROM (
         VALUES
             ('Database Fundamentals', 'John Carter'),
             ('Advanced SQL', 'Emily Davis'),
             ('Modern Web Systems', 'Michael Brown')
     ) AS v(title, author_name)
         JOIN LIBRARY.BOOK b ON b.title = v.title;

-- =========================
-- BOOK_COPIES (3 rows)
-- =========================
INSERT INTO LIBRARY.BOOK_COPIES (book_id, branch_id, no_of_copies)
SELECT b.book_id, br.branch_id, copies
FROM (
         VALUES
             ('Database Fundamentals', 'Central Branch', 5),
             ('Advanced SQL', 'West Branch', 3),
             ('Modern Web Systems', 'East Branch', 7)
     ) AS v(title, branch_name, copies)
         JOIN LIBRARY.BOOK b ON b.title = v.title
         JOIN LIBRARY.LIBRARY_BRANCH br ON br.branch_name = v.branch_name;

-- =========================
-- BOOK_LOANS (3 rows)
-- =========================
INSERT INTO LIBRARY.BOOK_LOANS (book_id, branch_id, card_no, date_out, due_date)
SELECT b.book_id, br.branch_id, bo.card_no, v.date_out, v.due_date
FROM (
         VALUES
             ('Database Fundamentals', 'Central Branch', 'Alice Johnson', '2026-02-01', '2026-02-15'),
             ('Advanced SQL', 'West Branch', 'Brian Smith', '2026-02-05', '2026-02-19'),
             ('Modern Web Systems', 'East Branch', 'Carla Gomez', '2026-02-10', '2026-02-24')
     ) AS v(title, branch_name, borrower_name, date_out, due_date)
         JOIN LIBRARY.BOOK b ON b.title = v.title
         JOIN LIBRARY.LIBRARY_BRANCH br ON br.branch_name = v.branch_name
         JOIN LIBRARY.BORROWER bo ON bo.borrower_name = v.borrower_name;
