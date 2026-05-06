delimiter //

create procedure CalculateFinalBill(
in p_total_cost decimal(10,2),
in p_patient_type varchar(20),
out p_final_amount decimal(10,2),
out p_message varchar(100)
)
begin
if p_total_cost < 0 then
set p_final_amount = 0;
set p_message = 'Loi: Chi phi khong hop le';


else
    if p_patient_type = 'BHYT' then
        set p_final_amount = p_total_cost * 0.2;

    elseif p_patient_type = 'VIP' then
        set p_final_amount = p_total_cost * 0.9;

    else
        set p_final_amount = p_total_cost;
    end if;

    set p_message = 'Da tinh toan xong';
end if;


end//

delimiter ;

call CalculateFinalBill(1000000, 'BHYT', @money, @msg);
select @money, @msg;

call CalculateFinalBill(1000000, 'VIP', @money, @msg);
select @money, @msg;

call CalculateFinalBill(1000000, 'THUONG', @money, @msg);
select @money, @msg;

call CalculateFinalBill(-500000, 'VIP', @money, @msg);
select @money, @msg;


-- IO:
-- IN: p_total_cost (decimal), p_patient_type (varchar)
-- OUT: p_final_amount (decimal), p_message (varchar)

-- Giai phap:
-- Kiem tra chi phi co hop le hay khong (>= 0)
-- Neu chi phi am thi dung ngay va tra ve loi
-- Neu hop le thi xet theo dien benh nhan
-- BHYT: tra 20% chi phi
-- VIP: giam 10%
-- THUONG: tra 100%
-- Tra ve ket qua va thong bao

-- Ket luan:
-- Dung IF ELSE de xu ly tung truong hop ro rang
