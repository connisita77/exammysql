- - -- -- -- -- ----------------------
- - FUNCIONES PARA CLIENTES 
- - -- -- -- -- ----------------------

USE tu_base_de_datos; 

DELIMITER // 
CREATE FUNCTION total_compras_clientes(idCliente INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN

    DECLARE total DECIMAL(10,2);
    SELECT IFNULL(SUM(monto), 0)
    INTO total
    FROM ventas
    WHERE cliente_id = idCliente;
    RETURN total;
END //
DELIMITER ;

-- Ejemplo de consulta combinada:
-- Muestra todos los clientes con su total gastado
SELECT 
    c.id_cliente,
    CONCAT(c.nombre, ' ', c.apellido) AS cliente,
    total_compras_cliente(c.id_cliente) AS total_gastado
FROM cliente c;


-- 2️⃣ Función: obtener_id_cliente
-- Recibe un correo y devuelve el ID del cliente
DELIMITER //
CREATE FUNCTION obtener_id_cliente(correoCliente VARCHAR(100))
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE idC INT;
    SELECT id_cliente INTO idC
    FROM cliente
    WHERE correo = correoCliente
    LIMIT 1;
    RETURN idC;
END //
DELIMITER ;