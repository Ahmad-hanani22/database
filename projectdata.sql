create table Department (
dep_num varchar(10) constraint num_pk primary key,
dep_name varchar(15) not NULL,
dlocation varchar(15),
d_entry_price  decimal (10,2),
number_of_employee int
);

create table Doctors (
doc_num_phone varchar(20) constraint phone_pk primary key,
doc_fname varchar(15) not NULL,
doc_lname varchar(15) not NULL,
dpassward varchar(15),
doc_salary  decimal (10,2),
doc_Bdate date,
dep_number varchar(6) not null ,
doc_email varchar(18),
doc_gender char,
doc_work_hour int,
doc_work_day int,
foreign key (dep_number) references Department (dep_num)
);

create table Patient (
pat_num_phone varchar(20) constraint pphone_pk primary key,
pat_fname varchar(15),
pat_lname varchar(15),
p_address varchar(15),
p_age int,
pat_gender char,
depr_number int not null,
foreign key (depr_number) references Department (dep_num)
);


create table medicine (
med_id int constraint id_pk primary key,
med_name varchar(15),
med_price  decimal (10,2),
med_expiration_date date
);

create table buy (
buy_index int constraint index_pk primary key,
med_id int not null,
pat_phone varchar(20) not null,
foreign key (med_id) references medicine(med_id),
foreign key (pat_phone) references Patient(pat_num_phone)
);

create table deals (
deals_index int constraint inxx_pk primary key,
patient_phone varchar(20),
doctor_phone varchar(20),
visit_date date,
foreign key (patient_phone) references Patient(pat_num_phone),
foreign key (doctor_phone) references Doctors(doc_num_phone)
);






