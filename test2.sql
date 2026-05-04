create database test2;
use test2;

create table Majors (
	major_id varchar(5) primary key not null,
    major_name varchar(150) not null unique,
    department varchar(100) not null,
    duration_years int not null,
    tuition_fee decimal(15, 2) not null, 
    status varchar(20) not null check(status in('Active', 'Suspended', 'Full'))
); 

create table Candidates (
	candidate_id varchar(5) primary key not null,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15) not null,
    hometown varchar(100) not null
);

create table Applications (
	app_id int primary key not null auto_increment,
    candidate_id varchar(5) not null,
    major_id varchar(5) not null,
    apply_date date not null,
    priority_score decimal(4, 2),
    foreign key (candidate_id) references Candidates(candidate_id),
    foreign key (major_id) references Majors(major_id)
);

create table Admissions (
	admission_id int primary key not null auto_increment,
    app_id int not null,
    total_score decimal(4, 2) not null,
    result varchar(50) not null check(result in('Admitted', 'Rejected', 'Pending')),
    foreign key (app_id) references Applications(app_id)
);

alter table Majors
modify tuition_fee decimal(15, 2) not null check(tuition_fee > 0);

alter table Majors
modify status varchar(20) not null check(status in('Active', 'Suspended', 'Full')) default ('Active');
 
alter table Candidates
add birth_year int;

insert into Majors 
values
	('M01', 'Công nghệ thông tin', 'CNTT', 4, 30000000.00, 'Active'), 
	('M02', 'Quản trị kinh doanh', 'Kinh tế', 4, 25000000.00, 'Active'), 
	('M03', 'Ngôn ngữ Anh', 'Ngoại ngữ', 4, 22000000.00, 'Full'), 
	('M04', 'Kỹ thuật ô tô', 'Cơ khí', 5, 28000000.00, 'Active'), 
	('M05', 'Trí tuệ nhân tạo', 'CNTT', 4, 45000000.00, 'Active');

insert into Candidates 
values
	('C01', 'Nguyễn Phan Anh', 'anh.np@gmail.com', '0912345678', 'Hà Nội', 2006), 
	('C02', 'Trần Thị Mai', 'mai.tt@gmail.com', '0987654321', 'Đà Nẵng', 2004), 
	('C03', 'Nguyễn Minh Khôi', 'khoi.nm@gmail.com', '0944556677', 'Hải Phòng', 2005), 
	('C04', 'Lê Bảo Châu', 'chau.lb@gmail.com', '0966112233', 'TP HCM', 2006), 
	('C05', 'Ngô Quang Đăng', 'dang.nq@gmail.com', '0977889900', 'Cần Thơ', 2003);

insert into Applications 
values 
	(1, 'C01', 'M01', '2025-11-10', 0.50), 
	(2, 'C03', 'M05', '2025-11-12', 0.00), 
	(3, 'C05', 'M01', '2025-11-15', 1.00), 
	(4, 'C02', 'M02', '2025-12-01', 0.00), 
	(5, 'C01', 'M05', '2025-12-05', 0.50), 
	(6, 'C04', 'M03', '2025-12-10', 0.00);
    
insert into Admissions 
values 
	(1, 1, 27.50, 'Admitted'), 
	(2, 2, 24.00, 'Pending'), 
	(3, 3, 29.00, 'Admitted');

set sql_safe_updates = 0;

update Candidates 
set hometown = 'Quảng Nam'
where candidate_id = 'C02';

update Majors 
set tuition_fee = tuition_fee * 0.9
where department = 'Ngoại ngữ';

delete from Admissions
where result = 'Rejected';

update Majors
set status = 'Full' 
where tuition_fee > 40000000;

update Applications 
set priority_score = 0
where date = '11/2025';

select major_name, department
from Majors 
where tuition_fee between 20000000 and 30000000;

select full_name, email
from Candidates
where full_name like 'Nguyễn%';

select major_name, department
from Majors
order by tuition_fee desc;

select *
from Candidates 
order by birth_year 
limit 3;

select *
from Applications
where date = '%11-2025';

select department 
from Majors
where department like 'Công nghệ' or like '%Anh';