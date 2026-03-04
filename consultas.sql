
CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50),
    email VARCHAR(100),
    telefono VARCHAR(20)
);

drop table clientes;
drop table pedidos;

    CREATE TABLE pedidos (
    id_pedido SERIAL PRIMARY KEY,
    fecha DATE,
    id_cliente INT,
	foreign key(id_cliente) references clientes(id)
);

INSERT INTO pedidos (fecha, id_cliente) VALUES
('2025-01-10', 1),
('2025-01-12', 2),
('2025-01-15', 3),
('2025-01-18', 1),
('2025-01-20', 4),
('2025-01-22', 5),
('2025-01-25', 2),
('2025-01-27', 6),
('2025-01-29', 7),
('2025-02-01', 3);

insert into pedidos (fecha, id_cliente) values ('2025-03-15', 11);

INSERT INTO clientes (nombre, email, telefono) VALUES
('Juan Pérez', 'juan.perez@email.com', '987654321'),
('María López', 'maria.lopez@email.com', '912345678'),
('Carlos Gómez', 'carlos.gomez@email.com', '956123789'),
('Ana Torres', 'ana.torres@email.com', '934567812'),
('Luis Fernández', 'luis.fernandez@email.com', '923456789'),
('Sofía Ramírez', 'sofia.ramirez@email.com', '945678123'),
('Pedro Castillo', 'pedro.castillo@email.com', '978123456'),
('Laura Sánchez', 'laura.sanchez@email.com', '965432187'),
('Diego Morales', 'diego.morales@email.com', '932187654'),
('Valentina Rojas', 'valentina.rojas@email.com', '954321876');


select * from clientes;
select * from pedidos;

delete from clientes where id = 2;

select id_pedido, nombre, email, fecha from pedidos p
join clientes c
on p.id_cliente = c.id;

-- foreign key
delete from pedidos where id_cliente = 2;

create table users (
id serial primary key,
nombre varchar(30),
edad integer
);

drop table users;

insert into users (nombre, edad) values('Consuelo', 27);
insert into users (nombre, edad) values('Maria', 32);
insert into users  (nombre, edad) values('Juan', 27);
insert into users  (nombre, edad) values('Consuelo', 45);
insert into users  (nombre, edad) values('Pedro', 27);

select * from users;

-- Actualizar la edad al usuario de nombre consuelo
update users set edad = 35 where nombre = 'Consuelo';

-- actualiza el usuario con 27 años
update users set edad = 28 where edad = 27;

-- Actualizar la edad al usuario de nombre consuelo
update users set edad = 30 where id = 1;

update users set edad = 28 where id = 3;


INSERT INTO clientes (nombre, email, telefono) VALUES
('Valentina López', 'valentina.lopez@email.com', '9876543352');

select * from clientes;
select * from pedidos;



-- Ejercicios 1 - Ver pedidos con nombre del cliente


select id_pedido, nombre, fecha from clientes
JOIN pedidos 
ON clientes.id = pedidos.id_cliente;

-- contar los pedidos por cliente
select nombre, count(id_pedido) as cantidad_pedidos from pedidos p
join clientes c
ON p.id_cliente = c.id
group by c.id;

-- clientes que han hecho más de un pedido

select c.nombre, count(p.id_pedido) as cantidad_pedidos
from pedidos p
join clientes c
ON p.id_cliente = c.id
group by c.id
having count(p.id_pedido) > 1;

--
create table departamentos (
id_departamento serial primary key,
nombre varchar(60) not null

);

drop table empleados;
select * from empleados;


create table empleados (
id_empleado serial primary key,
nombre varchar(30),
cargo varchar(30),
salario numeric(10, 2),
fecha_ingreso date,
id_departamento int

);

alter table empleados
add constraint fk_departamento
foreign key (id_departamento) references departamentos(id_departamento);


-- INSERTAR DATOS DEPARTAMENTOS
INSERT INTO departamentos (nombre) VALUES
('Ventas'),
('Marketing'),
('TI'),
('Recursos Humanos');

-- INSERTAR DATOS EMPLEADOS

INSERT INTO empleados (nombre, cargo, salario, fecha_ingreso, id_departamento) VALUES
('Ana Torres', 'Ejecutiva de Ventas', 950000, '2023-03-10', 1),
('Luis Fernández', 'Analista de Marketing', 1100000, '2022-11-05', 2),
('Carla Rojas', 'Desarrolladora', 1800000, '2021-08-20', 3),
('Diego Morales', 'Soporte TI', 1200000, '2024-01-15', 3),
('Sofía Ramírez', 'Reclutadora', 1000000, '2023-06-01', 4),
('Pedro Castillo', 'Vendedor', 900000, '2024-05-12', 1);

select * from departamentos;
select * from empleados;




1 Mostrar empleados con su departamento

select id_empleado, e.nombre, cargo, d.nombre as nombre_departamento from empleados e
JOIN departamentos d
ON e.id_departamento = d.id_departamento;



-- Subconsultas: es una consulta SQL que se ejecuta dentro de otra consulta


Estructura general:

SELECT columna
FROM tabla
WHERE columna = (
    SELECT columna
    FROM otra_tabla
);


- crear una tabla departamentos: id_departamento, nombre

- crear empleados: id_empleado, nombre, cargo, salario, fecha_ingreso, id_departamento

1 Mostrar empleados con su departamento

select id_empleado, e.nombre, cargo, d.nombre as nombre_departamento from empleados e
JOIN departamentos d
ON e.id_departamento = d.id_departamento;




2 Empleados del departamento TI

select id_empleado, e.nombre, cargo, d.nombre as nombre_departamento from empleados e
JOIN departamentos d
ON e.id_departamento = d.id_departamento
WHERE d.nombre = 'TI';



3 Cantidad de empleados por departamento

select d.nombre as departamento, count(e.id_departamento) as total_empleados
from empleados e
join departamentos d
ON e.id_departamento = d.id_departamento
group by d.nombre;

4 Salario promedio por departamento
5 Departamento con más empleados

