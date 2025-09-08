CREATE USER 'app_user'@'%' IDENTIFIED BY 'sua_senha_segura';

GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, INDEX
ON `rocketseat-db`.* TO 'app_user'@'%';

FLUSH PRIVILEGES;