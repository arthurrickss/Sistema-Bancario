-- criando usuario

CREATE USER IF NOT EXISTS 'thiago_rodrigues'@'%';
CREATE USER IF NOT EXISTS 'robson_santana'@'%';
CREATE USER IF NOT EXISTS 'arthur_santos'@'%';

-- criando role

CREATE ROLE 'r_dba'@'%';

-- associar role ao usuario

GRANT 'r_dba' TO 'thiago_rodrigues'@'%';
GRANT 'r_dba' TO 'arthur_santos'@'%';
GRANT 'r_dba' TO 'robson_santana'@'%';

-- definindo permissões

GRANT ALL PRIVILEGES ON *.* TO 'r_dba'@'%' WITH GRANT OPTION;
