CREATE DATABASE BaiTapTongHop;
USE BaiTapTongHop;

CREATE TABLE BOOK (
	book_id CHAR(5) PRIMARY KEY,
    book_name VARCHAR(200) NOT NULL,
    quantity INT CHECK(quantity >= 0),
    price DECIMAL(10,2) DEFAULT 5000
);

ALTER TABLE BOOK
ADD entry_date DATE NOT NULL;

CREATE TABLE BORROW_BOOKS (
	id_borrow_books INT PRIMARY KEY AUTO_INCREMENT,
    id_book CHAR(5),
    FOREIGN KEY (id_book) REFERENCES BOOK (book_id),
    borrowed_day DATE DEFAULT (CURRENT_DATE)
);