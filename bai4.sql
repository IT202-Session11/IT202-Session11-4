DROP PROCEDURE getPatient;

DELIMITER //
CREATE PROCEDURE getPatient(
IN p_patient INT ,
IN p_phone VARCHAR(20),
OUT p_total_debt DECIMAL(12,2),
OUT p_message VARCHAR(20)
)
BEGIN
	DECLARE v_debt DECIMAL(12,2) DEFAULT NULL;
    IF p_patient_id IS NULL AND p_phone IS NULL THEN
		SET p_total_debt = 0;
		SET p_message = 'Loi: VUi long nhap id va so dien thoai';
ELSE
		IF p_patient_id IS NOT NULL THEN
			SELECT total_debt INTO v_debt 
			FROM patients
			WHERE patient_id = p_patient_id
			LIMIT 1;
    ELSE 
		SELECT total_debt INTO v_debt
		FROM patients
		WHERE phone = p_phone
		LIMIT 1;
	END IF;
	IF v_debt IS NULL THEN
		SET p_total_debt = 0;
		SET p_massage = 'Loi khong tim thay benh nhan';
	ELSE 
		SET p_total_debt = v_debt;
		SET p_massage = 'Tra cuu thanh cong';
	END IF;
END IF;
END //
DELIMITER ;