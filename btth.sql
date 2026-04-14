use cntt3_database;
drop table borrowbook;
drop table book;


create table book (
	book_id char(5),
    book_name varchar(200) not null,
    quantity int check(quantity >= 0 ) not null ,
    price decimal(10,2) default 5000,
    primary key (book_id)
);
create table borrowBook (
	borrow_id int auto_increment,
    book_id char(5),
    date_borroe_book date default (current_date()),
    primary key (borrow_id),
    foreign key (book_id) references book(book_id)
);
Alter table book
add column import_date date
