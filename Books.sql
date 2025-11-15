CREATE TABLE Books (
    BookID INTEGER PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    Author VARCHAR(50) NOT NULL,
    ISBN VARCHAR(20) UNIQUE,
    Price DECIMAL(8, 2) CHECK (Price > 0)
);
CREATE TABLE Orders (
    OrderID INTEGER PRIMARY KEY,
    BookID INTEGER,
    OrderDate DATE NOT NULL,
    Quantity INTEGER CHECK (Quantity > 0),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);
ALTER TABLE Books
ADD CONSTRAINT UQ_Books_ISBN UNIQUE (ISBN);
-- Insert 5 records into the Books table
INSERT INTO Books (BookID, Title, Author, ISBN, Price) VALUES
(101, 'The Secret Garden', 'Frances Hodgson Burnett', '978-0140366881', 12.99),
(102, 'Data Structures in SQL', 'Alice Developer', '978-1593275841', 45.50),
(103, 'A Brief History of Time', 'Stephen Hawking', '978-0553380163', 18.75),
(104, 'The Alchemist', 'Paulo Coelho', '978-0062315007', 9.50),
(105, '1984', 'George Orwell', '978-0451524935', 11.20);
-- Sample INSERTs into Orders
INSERT INTO Orders (OrderID, BookID, OrderDate, Quantity) VALUES
(1, 101, '2025-10-01', 2),
(2, 103, '2025-10-01', 1),
(3, 101, '2025-10-02', 3),
(4, 104, '2025-10-03', 1);

-- DELETE Statement: Remove specific rows (e.g., all orders placed on '2025-10-01')
DELETE FROM Orders
WHERE OrderDate = '2025-10-01';