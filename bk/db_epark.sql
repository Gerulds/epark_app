drop database if exists db_epark;
create database if not exists db_epark;
use db_epark;
-- drop table Users
-- 2. Crear la tabla con la estructura definitiva
CREATE TABLE Users (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    PhoneNumber VARCHAR(20) UNIQUE NOT NULL,
    
    -- Campos ocultos para manejar el login sin contraseña (OTP)
    CurrentOtpCode VARCHAR(6) NULL,     
    OtpExpiration DATETIME NULL,        
    
    -- Campos de negocio (Agregados para la lógica de la app)
    Role VARCHAR(30) DEFAULT 'driver',
    WalletBalance DECIMAL(12, 2) DEFAULT 0.00,
    
    -- Campos de auditoría y estado
    IsActive BOOLEAN DEFAULT TRUE,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 3. Índices para búsquedas ultra rápidas en el Login
CREATE INDEX Idx_Users_Email ON Users(Email);
CREATE INDEX Idx_Users_Phone ON Users(PhoneNumber);

select * from Users


