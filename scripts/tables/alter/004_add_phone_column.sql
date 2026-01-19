-- liquibase formatted sql
-- changeset instructor:demo:004-1
-- comment: Agregar columna phone_number a users

ALTER TABLE users 
ADD COLUMN phone_number VARCHAR(15);

-- rollback ALTER TABLE users DROP COLUMN phone_number;