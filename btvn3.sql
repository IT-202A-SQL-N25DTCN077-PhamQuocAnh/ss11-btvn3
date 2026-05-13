USE RikkeiClinicDB;

DELIMITER $$
CREATE PROCEDURE calculate_cost(
	IN p_total_amount DECIMAL(10,0),
    IN p_patient_type VARCHAR (50),
    OUT p_final_amount DECIMAL(10,0),
    OUT p_error_message TEXT
)
BEGIN
	IF p_total_amount <= 0 THEN
		SET p_final_amount = 0;
		SET p_error_message = 'Lỗi: Chi phí không hợp lệ';
    ELSEIF p_patient_type NOT IN ('BHYT', 'VIP', 'THUONG' ) THEN
		SET p_final_amount = 0;
		SET p_error_message = 'Lỗi: Diện bệnh nhân không hợp lệ';
	ELSEIF p_patient_type = 'BHYT' THEN 
		SET p_final_amount = P_total_amount * 0.2;
        SET p_error_message = 'Đã tính toán xong';
	ELSEIF p_patient_type = 'VIP' THEN 
		SET p_final_amount = p_tOTAl_amount * 0.9;
        SET p_error_message = 'Đã tính toán xong';
	ELSE 
		SET p_final_amount = P_Total_AMount ;
        SET p_error_message = 'Đã tính toán xong';
	END IF;
END $$
DELIMITER ;
-- DROP PROCEDURE IF EXISTS calculate_cost;

-- TEST CASE

CALL calculate_cost(-500000, 'BHYT', @final_amount, @error_message);
SELECT @final_amount AS final_amount, @error_message AS message;
-- Kết quả mong đợi:
-- final_amount = 0
-- message = 'Lỗi: Chi phí không hợp lệ'


CALL calculate_cost(1000000, 'BHYT', @final_amount, @error_message);
SELECT @final_amount AS final_amount, @error_message AS message;
-- Kết quả mong đợi:
-- final_amount = 200000
-- message = 'Đã tính toán xong'

CALL calculate_cost(1000000, 'VIP', @final_amount, @error_message);
SELECT @final_amount AS final_amount, @error_message AS message;
-- Kết quả mong đợi:
-- final_amount = 900000
-- message = 'ĐÃ Tính toán xong'

CALL calculate_cost(1000000, 'THUONG', @final_amount, @error_message);
SELECT @final_amount AS final_amount, @error_message AS message;
-- Kết quả mong đợi:
-- final_amount = 1000000
-- message = 'Đã tíNH toán xong'