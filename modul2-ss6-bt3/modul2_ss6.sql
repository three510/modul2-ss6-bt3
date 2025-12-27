use modul2_ss6;

-- bảng danh muục sản phẩm
create table categories_2(
    categori_id int primary key auto_increment,
    categori_name varchar(50)
);
insert into categories_2(categori_name)
values ('đồ gia dụng'),
       ('đồ điện tử'),
       ('bánh kẹo');
select * from categories_2;

-- bảng sản phẩm
create table products_2(
    product_id varchar(20) primary key ,
    product_name varchar(50) not null ,
    price decimal(10),
    categori_id int,
    foreign key (categori_id) references categories_2(categori_id)
);
-- thêm s.phẩm vào giỏ hàng
insert into products_2
values ('p001','tivi samsung', 330, 2),
       ('p002','nồi cơm điện', 40, 1),
       ('p003','bim bim', 10, 3),
       ('p004','máy giặt', 390, 2);
select * from products_2;

 -- cập nhật giá cho 1 s.phẩm đã có
update products_2
set price = 400
where product_id = 'p001';
select * from products_2;

-- xóa 1 sản phẩm
delete from products_2
where product_id = 'p004';
select * from products_2;

-- hiển thị tất cả s.phẩm sắp xếp theo giá
select p.product_id, p.product_name, p.price
from products_2 p
order by p.price ASC;

-- thống kê s.lg s.p cho từng danh mục
insert into products_2
values ('p004','tivi LG', 300, 2),
       ('p005','bếp ga', 240, 1),
       ('p006','kẹo', 20, 3),
       ('p007','máy tính', 390, 2);
select * from products_2;

select c.categori_name, COUNT(p.product_id)
from categories_2 c join products_2 p on c.categori_id = p.categori_id
group by c.categori_name;

-- EX 2
-- bảng khách hàng
create table customers_2 (
                           customer_id int primary key auto_increment,
                           customer_name varchar(50) not null ,
                           email varchar(50) not null
);
insert into customers_2(customer_name, email)
values ('khách hàng A','kha@gmail.com'),
       ('khách hàng B','khb@gmail.com'),
       ('khách hàng C','khc@gmail.com'),
       ('khách hàng D','khd@gmail.com'),
       ('khách hàng E','khe@gmail.com');
select * from customers_2;
create table orders_2(
    order_id varchar(50) primary key ,
    order_date date not null ,
    customer_id int,
    foreign key (customer_id) references customers_2(customer_id)
);
insert into orders_2
values ('od_01','2025-12-20',2),
       ('od_02','2025-12-21',5),
       ('od_03','2025-12-22',1),
       ('od_04','2025-12-23',3),
       ('od_05','2025-12-24',2),
       ('od_06','2025-12-25',1),
       ('od_07','2025-12-26',5),
       ('od_08','2025-12-27',3);
select * from orders_2;

create table order_details_2(
    order_id varchar(50),
    product_id varchar(20),
    quantity int not null ,
    price_product decimal(10),
    primary key (order_id, product_id),
    foreign key (order_id) references orders_2(order_id),
    foreign key (product_id) references products_2(product_id)
);
insert into order_details_2
values ('od_01', 'p001', 2, 330),
       ('od_01', 'p003', 1, 10),

       ('od_02', 'p002', 3, 40),
       ('od_02', 'p001', 1, 330),
       ('od_02', 'p004', 6, 300),

       ('od_03', 'p004', 2, 300),

       ('od_04', 'p003', 1, 10),
       ('od_04', 'p005', 4, 240),

       ('od_05', 'p005', 2, 240),

       ('od_06', 'p001', 5, 330),

       ('od_07', 'p006', 2, 20),
       ('od_07', 'p007', 1, 390),

       ('od_08', 'p002', 1, 40);
select * from order_details_2;
-- khách hàng có đơn
select c.customer_name
from customers_2 c join orders_2 o on c.customer_id = o.customer_id
group by c.customer_name
order by COUNT(o.order_id);
-- khách hàg ko có đơn
select *
from customers_2
where customer_name not in (select c.customer_name
                            from customers_2 c join orders_2 o on c.customer_id = o.customer_id
                            group by c.customer_name
                            order by COUNT(o.order_id));
-- tổng doanh thu của mỗi khách hàng mag lại
select  c.customer_name, sum(od.quantity * od.price_product)
from customers_2 c
    join orders_2 o on c.customer_id = o.customer_id
    join order_details_2 od on o.order_id = od.order_id
group by c.customer_name;

-- khách hàng đã mua s.phẩm có giá cao nhất.
select p.product_id
from products_2 p
order by p.price desc
limit 1;


select c.customer_name
from customers_2 c
         join orders_2 o on c.customer_id = o.customer_id
         join order_details_2 od on o.order_id = od.order_id
where od.product_id = (select p.product_id
                       from products_2 p
                       order by p.price desc
                       limit 1);

-- EX3
-- tìm s.phẩm có giá nằm trong 1 khoảng cụ thể
select *
from products_2
where price between 50 and 250;
-- tìm s.phẩm có tên chứa 1 chuỗi kí tự nhất định
select *
from products_2 p
where p.product_name like '&i&';
-- tính giá t.bình của s.phẩm cho mỗi danh mục
select c.categori_name 'danh mục s.p', avg(P.price) 'giá TB'
from categories_2 c join products_2 p on c.categori_id = p.categori_id
group by c.categori_name ;
-- tìm những s.phẩm có mức giá cao hơn gía trung bình của toàn bộ s.phẩm
select *
from products_2
where price > (select avg(p.price)
               from products_2 p );
-- tìm sản phẩm có giá thấp nhất cho từng danh mục
select distinct c.categori_name,min(p.price)
from categories_2 c
    join products_2 p on c.categori_id = p.categori_id
    join order_details_2 o on p.product_id = o.product_id
group by c.categori_name



