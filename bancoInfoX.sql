create database infoX;

use infoX;

create table tbUsuarios( 
iduser int(11) primary key auto_increment,
usuario varchar (50),
fone varchar (50),
login varchar (50),
senha varchar (50),
perfil varchar (20)
);

insert into tbUsuarios (usuario, fone, login, senha, perfil)
values
('joão da silva', '9111-1111', 'jo', '123', 'admin'),
('maria oliveira', '9222-2222', 'mary', '321', 'user');

desc tbUsarios;

create table tbCliente(
idCli int(11) primary key auto_increment,
nomecli varchar (50),
endcli varchar (1000),
fonecli varchar (50),
emailcli varchar (50)
);

desc tbCliente;

create table tbos(
os int(11) primary key auto_increment,
tipo varchar (20) not null,
situacao varchar (50) not null,
data_os timestamp default current_timestamp,
equipamento varchar (150) not null,
defeito varchar (150) not null,
servico varchar (150),
tecnico varchar (30),
valor decimal(10,2),
idcli int(11) not null,
foreign key(idCli) references tbCliente(idCli)
);

desc tbos;