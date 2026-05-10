delimiter //

create trigger preventstatusrevert
before update on appointments
for each row
begin
    if new.status = 'completed' then
        signal sqlstate '45000'
        set message_text = 'lỗi: không được phép thao tác trên lịch khám này';
    end if;
end //

delimiter ;

-- update 
update appointments
set status = 'completed'
where appointment_id = 104;

-- drop trigger
drop trigger if exists preventstatusrevert;

-- new trigger
delimiter //

create trigger preventstatusrevert
before update on appointments
for each row
begin
    if old.status = 'completed' then
        signal sqlstate '45000'
        set message_text = 'lỗi: không được phép thao tác trên lịch khám này';
    end if;
end //

delimiter ;
