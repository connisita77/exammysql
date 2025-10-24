-- ------------------------------------------
-- PROCEDIMIENTO PARA REGISTRAR CLIENTE
---------------------------------------------

USE tu_base_de_datos; 

DELIMITER ///
CREATE PROCEDURE registrar_cliente(
    IN p_nombre  VARCHAR(50),
    IN p_apellido VARCHAR(50),
    IN p_correo VARCHAR(100),
    IN p_telefono VARCHAR(20),
    OUT p_id_generado INT
)
BEGIN 

INSERT INTO cliente (nombre, apellido, correo, telefono)
VALUES (p_nombre, p_apellido, p_correo, p_telefono);

SET p_id_generado = LAST_INSERT_ID();

SELECT CONCAT('Cliente registrado con ID:', p_id_generado) AS mensaje;
END //
DELIMITER ;


