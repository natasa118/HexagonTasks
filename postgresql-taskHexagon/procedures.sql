CREATE OR REPLACE PROCEDURE insertUser(
    IN p_name TEXT,
    IN p_lastName TEXT,
    IN p_email TEXT
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO TestUsers (name, lastName, email)
    VALUES (p_name, p_lastName, p_email);
END;
$$;


CREATE OR REPLACE PROCEDURE updateUser(
    IN p_id INT,
	IN p_name TEXT,
    IN p_lastName TEXT,
    IN p_email TEXT
)
LANGUAGE plpgsql
AS $$
BEGIN
	IF EXISTS (SELECT 1 FROM TestUsers WHERE id = p_id) THEN
    UPDATE TestUsers 
	SET name = p_name,
		lastName = p_lastName,
		email = p_email
	WHERE id = p_id;
	END IF;
END;
$$;

CREATE OR REPLACE PROCEDURE deleteUser(
    IN p_id INT
)
LANGUAGE plpgsql
AS $$
BEGIN
	IF EXISTS (SELECT 1 FROM TestUsers WHERE id = p_id) THEN
    DELETE FROM TestUsers
	WHERE id = p_id;
	END IF;
END;
$$;


CREATE OR REPLACE PROCEDURE selectUser(
    IN p_id INT,
	INOUT p_result refcursor
)
LANGUAGE plpgsql
AS $$
BEGIN
	OPEN p_result FOR
	SELECT * from TestUsers where id = p_id;
END;
$$;
