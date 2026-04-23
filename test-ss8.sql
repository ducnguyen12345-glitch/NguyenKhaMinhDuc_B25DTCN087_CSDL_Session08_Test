create database BookStoreDB;
use BookStoreDB;

create table Category(
	category_id int primary key auto_increment,
    category_name varchar(100) not null,
    description varchar(255)
);

create table Book(
	book_id int primary key auto_increment,
    title varchar(150) not null,
    status int default 1,
    publish_date date,
    price decimal (18,2),
    category_id int not null,
    foreign key(category_id) references Category(category_id)
);

create table BookOrder(
	order_id int primary key auto_increment,
    customer_name varchar(100) not null,
    book_id int not null,
    foreign key(book_id) references Book(book_id) on delete cascade,
    order_date date default(current_date()),
    delivery_date date
);

-- ------------------------------------------------------------------------
alter table Book
add author_name varchar(100) not null;

alter table BookOrder 
modify customer_name varchar(200) not null;

alter table BookOrder
modify delivery_date date check(delivery_date >= order_date);

-- -------------------------------------------------------------------------------
insert into Category(category_id, category_name, description) 
values	(1, 'IT & Tech', 'Sách lập trình'),
		(2, 'Business', 'Sách kinh doanh'),
		(3, 'Novel', 'Tiểu thuyết');

insert into Book(book_id, title, status, publish_date, price, category_id, author_name) 
values	
(1, 'Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C. Martin'),
(2, 'Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
(3, 'JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
(4, 'Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');

insert into BookOrder(order_id, customer_name, book_id, order_date, delivery_date) 
values	(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
		(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
		(103, 'Le Hoang Yen', 4, '2025-03-12', NULL);

-- --------------------------------------------------------------------------------
update Book
set price = price + 50000
where category_id = 1;

update BookOrder
set delivery_date = '2025-12-31'
where delivery_date is null;

-- -----------------------------------------------------------------
delete from BookOrder
where order_date < '2025-02-01';
-- -----------------------------------------------------------------------------

select 
	title,
	author_name,
	case 
		when status = 1 then 'Còn hàng'
		else 'Hết hàng'
	end as status_name
from Book;


select 
	upper(title) as title_upper,
	year(curdate()) - year(publish_date) as book_publication
from Book;


select 
	b.title,
	b.price,
	c.category_name
from Book b
inner join Category c
on b.category_id = c.category_id;


select 
	title,
	price
from Book
order by price desc
limit 2;

select 
	c.category_name,
	count(b.book_id) as so_luong_sach
from Category c
join Book b
on c.category_id = b.category_id
group by c.category_name
having count(b.book_id) >= 2;


select 
	title,
	price
from Book
where price > (
	select avg(price) 
	from Book
);

select *
from Book
where book_id in (
	select book_id
	from BookOrder
);

select 
	title,
	price,
	category_id
from Book b
where price = (
	select max(price)
	from Book
	where category_id = b.category_id
);




