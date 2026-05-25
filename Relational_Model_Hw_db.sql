create database college_notice_db;
use college_notice_db;
create table users(
user_id int primary key auto_increment,
username varchar(30) not null,
user_password varchar(50) not null,
role enum('Teacher', 'Student')
);
create table notices(
notice_id int primary key auto_increment,
title varchar(50),
content varchar(300),
created_by varchar(30),
created_at datetime default(now())
);

delimiter $$
create procedure get_all_notices()
begin
    select * from notices;
end $$
delimiter ;

call get_all_notices();

delimiter $$
create procedure insert_into_user(
    in p_username varchar(30),
    in p_password varchar(50),
    in p_role enum('Teacher','Student')
)
begin
    insert into users (username, user_password, role)
    values (p_username, p_password, p_role);
end $$
delimiter ;
drop procedure insert_into_user;
call insert_into_user('ram', '09877', 'Teacher');

delimiter $$
create procedure get_log_details()
begin
	select * from users;
end $$
delimiter ;

call get_log_details();

delimiter $$
create procedure create_notice(
	in n_title varchar(60),
	in n_content varchar(300),
    in n_created_by varchar(30)
)
begin 
	insert into notices(title, content, created_by) values
    (n_title, n_content, n_created_by);
end $$
delimiter ;
call create_notice('anish harayo', '21 barsa ko anish parajuli bhai harayako xa teslai kusley vaita yo bhaney call garnu hos', 'tsheringg');
drop procedure create_notice;


delimiter $$
create procedure delete_notice(in d_notice int)
begin
    delete from notices where notice_id = d_notice;
end $$
delimiter ;
drop procedure delete_notice;

call delete_notice(1);

delimiter $$
create procedure updatenotice(
    in p_userid int,
    in n_noticeid int,
    in n_title varchar(50),
    in n_content varchar(300)
)
begin
    call checkpermission(p_userid);
    update notices
    set title = n_title,
	content = n_content
    where notice_id = n_noticeid;
end $$
delimiter ;

delimiter $$
create procedure checkpermission(
    in p_userid int
)
begin
    declare user_role enum('teacher','student');

    select role into user_role
    from users
    where user_id = p_userid;

    if user_role = 'teacher' then
        select 'allowed' as permission;
    else
        signal sqlstate '45000'
        set message_text = 'permission denied: only teachers can perform this action';
    end if;
end $$
delimiter ;


drop table users;
desc users;
select * from users;
desc notices;
select * from notices;
delete from notices where notice_id = 2;