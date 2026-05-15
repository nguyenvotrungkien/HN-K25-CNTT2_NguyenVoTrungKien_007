create database hosital;
use hosital;
create table PATIENTS (
    patient_id varchar(10) primary key not null,
    full_name varchar(100) not null,
    phone_number int unique ,
    gender varchar(20) not null,
    date_of_birth date 
);
create table DOCTORS(
    doctor_id varchar(10) primary key not null,
    full_name varchar(100) not null,
    specialty varchar(50) not null,
    phone_number int unique,
    rating decimal(4,2) check(rating between 0.0 and 5.0) default 5.0
);
create table APPOINTMENTS(
    appointment_id varchar(10) primary key not null,
    patient_id varchar(10) not null,
    doctor_id varchar(10) not null,
    appointment_time datetime not null,
    fee int check(fee > 0),
    status varchar(10) check(status in('Booked', 'Completed', 'Cancelled')),
    foreign key (patient_id) references PATIENTS(patient_id),
	foreign key (doctor_id) references DOCTORS(doctor_id)
);
create table MEDICAL_RECORDS(
    record_id varchar(10) primary key not null,
    appointment_id varchar(10) not null,
    symptoms varchar(50) not null,
    diagnosis varchar(50) not null,
    prescription varchar(50) not null,
    record_date date default(current_date())
);
create table VISIT_LOG(
    log_id varchar(10) primary key not null,
    record_id varchar(10) not null,
    doctor_id varchar(10) not null,
    log_time date not null,
    note varchar(100),
    foreign key (record_id) references MEDICAL_RECORDS(record_id),
	foreign key (doctor_id) references DOCTORS(doctor_id)
);
insert into PATIENTS values
(1,'Nguyen Thi Lan',0901234567,'Female','1999-03-12'),
(2,'Tran Van Minh',0902345678,'Male','1996-11-25'),
(3,'Le Hoai Phuong',0913456789,'Female','2001-07-8'),
(4,'Pham Duc Anh',0984567890,'Male','1998-01-19'),
(5,'Hoang Ngoc Mai',0975678901,'Female','2000-9-30');
insert into DOCTORS values 
(1,'BS. Nguyen Van Hai','Noi',0931112223,4.8),
(2,'BS. Tran Thu Ha','Nhi',0932223334,5),
(3,'BS. Le Quoc Tuan','Ngoai',0933334445,4.6),
(4,'BS. Pham Minh Chau','Da lieu',0934445556,4.9),
(5,'BS. Hoang Gia Bao','Tim mach',0935556667,4.7);
insert into APPOINTMENTS values 
(7001,1,1,'2024-05-20 8:00',200000,'Booked'),
(7002,2,2,'2024-05-20 9:30',250000,'Completed'),
(7003,3,3,'2024-05-20 10:15',300000,'Booked'),
(7004,4,5,'2024-05-21 7:00',350000,'Completed'),
(7005,5,4,'2024-05-21 8:45',220000,'Cancelled');
insert into MEDICAL_RECORDS values
(8001,7002,'Sốt cao, ho','Viêm họng','Paracetamol + siro ho','2024-05-20 10:00'),
(8002,7004,'Đau ngực nhẹ','Theo dõi tim mạch','Vitamin + tái khám','2024-05-21 8:00'),
(8003,7001,'Đau bụng','Rối loạn tiêu hóa','Men tiêu hóa','2024-05-20 9:00'),
(8004,7003,'Đau vai gáy','Căng cơ','Giảm đau + nghỉ ngơi','2024-05-20 11:00'),
(8005,7005,'Ngứa da','Dị ứng','Thuốc bôi ngoài da','2024-05-21 9:00');
insert into VISIT_LOG values
(1,8003,1,'2024-05-20 9:05','Đã khám lần đầu'),
(2,8001,2,'2024-05-20 10:05','Hoàn tất khám'),
(3,8004,3,'2024-05-20 11:10','Tư vấn vật lý trị liệu'),
(4,8002,5,'2024-05-21 8:10','Hướng dẫn tái khám'),
(5,8005,4,'2024-05-21 9:05','Bệnh nhân hủy hẹn');

-- câu 2
-- update
update APPOINTMENTS a 
join PATIENTS p on p.patient_id = a.patient_id
set fee = fee + (fee * 0.1) 
where a.status = 'Completed' and p.date_of_birth < '2000-1-1';
-- delete
delete from VISIT_LOG where log_time < '2024-05-20';
-- phần III
-- câu 1:Liệt kê các thông tin bác sĩ gồm full_name, specialty và rating của những bác sĩ có rating lớn hơn 4.7 hoặc thuộc chuyên khoa “Nhi”.
select full_name, specialty,rating from DOCTORS where rating > 4.7 or specialty = 'Nhi';
-- câu 2:Liệt kê các thông tin bệnh nhân gồm full_name và phone_number của những bệnh nhân có ngày sinh trong khoảng từ 1998-01-01 đến 2001-12-31 và số điện thoại bắt đầu bằng “090”.
select full_name, phone_number from PATIENTS where phone_number like('090%') and (date_of_birth between 1998-01-01 and 2001-12-31) ;
-- câu 3:Liệt kê các phiếu hẹn gồm appointment_id, appointment_time và fee, trong đó danh sách được sắp xếp theo fee giảm dần và chỉ hiển thị 2 phiếu ở trang thứ hai.
select appointment_id, appointment_time, fee from APPOINTMENTS order by fee desc limit 2;
-- phần IV 
--  Câu 1 (5 điểm): Liệt kê các thông tin khám gồm họ tên bệnh nhân, họ tên bác sĩ, chuyên khoa, phí khám và thời điểm hẹn khám, với dữ liệu được lấy từ các bảng liên quan trong hệ thống.
select p.full_name, d.full_name, d.specialty, a.fee, a.appointment_time 
from PATIENTS p
join APPOINTMENTS a on p.patient_id = a.patient_id
join DOCTORS d on d.doctor_id = a.doctor_id;
-- câu 2 Liệt kê các thông tin bác sĩ gồm họ tên bác sĩ và tổng phí khám mà bác sĩ đó đã thực hiện (chỉ tính phiếu Completed), chỉ hiển thị những bác sĩ có tổng phí lớn hơn 500.000.
select d.full_name, sum(a.fee) totalfee
from DOCTORS d
join APPOINTMENTS a on d.doctor_id = a.doctor_id
where a.status = 'Completed' 
group by d.full_name
having totalfee > 500.000;
-- câu 3 Liệt kê các thông tin bác sĩ gồm doctor_id, full_name và rating của những bác sĩ có điểm đánh giá cao nhất.
select doctor_id, full_name, rating 
from DOCTORS 
order by rating desc
limit 1;
-- phần V 
-- câu 1 Tạo một chỉ mục trên bảng appointments dựa trên hai thông tin là trạng thái hẹn khám và phí khám nhằm phục vụ việc tối ưu truy vấn.
create index appointmentsindex on appointments(status,fee);
-- câu 2 Tạo một khung nhìn dữ liệu hiển thị họ tên bác sĩ, tổng số phiếu hẹn mà bác sĩ đã nhận và tổng doanh thu phí khám mà bác sĩ đó mang lại, trong đó không tính các phiếu bị hủy.
create view DOCTOR_view as (
select d.full_name, count(a.appointment_id) totalappointment , sum(a.fee) totalfees
from DOCTORS d
join APPOINTMENTS a on d.doctor_id = a.doctor_id
where a.status = 'Completed' 
group by d.full_name
);
select * from DOCTOR_view;
-- phần VI 
-- câu 1 Viết một trigger sao cho khi trạng thái của một phiếu hẹn trong bảng
delimiter //
create trigger updateappointments
before update on appointments
for each row 
begin
if new.status = 'Completed' then 
insert into VISIT_LOG values (new.appointment_id, old.doctor_id, 'Visit completed', current_date());
end if;
end //
delimiter ;
-- câu 2 Viết một trigger sao cho khi thêm mới một bản ghi vào bảng appointments có trạng thái Completed thì hệ thống tự động tăng điểm đánh giá của bác sĩ tương ứng trong bảng doctors thêm 0.1, nhưng đảm bảo điểm đánh giá không vượt quá 5.0.
delimiter //
create trigger inserttrigger 
before insert on appointments
for each row 
begin 
declare V_insert 
if new.status = 'Completed' then 
update DOCTORS set rating = rating + 0.1 where V_raiting 
-- phần VII 