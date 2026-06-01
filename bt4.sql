USE md2;


-- 1. ĐỊNH NGHĨA STORED PROCEDURE SỬ DỤNG CẤU TRÚC ĐIỀU KIỆN IF

DROP PROCEDURE IF EXISTS sp_check_order_value;

DELIMITER //

CREATE PROCEDURE sp_check_order_value(
    IN p_total_amount DECIMAL(15, 2)
)
BEGIN
    -- Bộ lọc kiểm tra điều kiện giá trị hạn mức đơn hàng
    IF p_total_amount >= 5000000.00 THEN
        -- Kịch bản đơn hàng đạt hạn mức quy định
        SELECT 'Đơn hàng giá trị cao' AS order_classification;
    ELSE
        -- Kịch bản đơn hàng dưới hạn mức quy định
        SELECT 'Đơn hàng bình thường' AS order_classification;
    END IF;
END //

DELIMITER ;

-- 2. KÍCH HOẠT THỰC THI KIỂM THỬ THỦ TỤC VỚI CÁC HẠN MỨC KHÁC NHAU

-- Thử nghiệm kịch bản đơn hàng đạt mốc 6.500.000
CALL sp_check_order_value(6500000.00);

-- Thử nghiệm kịch bản đơn hàng đạt mốc 3.200.000
CALL sp_check_order_value(3200000.00);