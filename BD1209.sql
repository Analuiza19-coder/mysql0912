create database BD1209;
use BD1209;

/*Primeira tabela F*/

create table Funcionario(
codFuncionario int not null auto_increment,
nomeFuncionario varchar (45),
cargo varchar (45),
salarioHora decimal, 

constraint pkcodFuncionario primary key (codFuncionario));
  
  /* Segunda tabela P*/
 
 create table Projeto (
 codProjeto int not null auto_increment,
 nomeProjeto varchar (45),
 dataInicio date ,
 Resultado varchar (45),
 
  constraint pkcodProjeto primary key (codProjeto));
  
  /*Terceira tabela T */
  
  create table Tecnologia (
  nomeTecnologia varchar (45),
  Descricao varchar (45),
  constraint pknomeProjeto primary key (nomeTecnologia));
  
  /*Quarta tabela PT*/
  create table Projeto_Tecnologia(
  codProjeto int not null auto_increment ,
  nomeTecnologia varchar (45),
  nivelNecessario varchar (45),
  constraint pk_projeto_tecnologia primary key (nomeTecnologia,codProjeto),
  constraint fkcodProjeto foreign key (codProjeto) references Projeto (codProjeto),
  constraint fknomeTecnologia foreign key (nomeTecnologia) references Tecnologia (nomeTecnologia));
  
  show tables;
  describe Funcionario;
  describe Projeto;
  describe Tecnologia;
  describe Projeto_Tecnologia;
  
  /*Povoamento de tabelas*/
  
insert into Funcionario (codFuncionario,nomeFuncionario, cargo, salarioHora) values ( 1, 'Ana', 'empresaria', '20.000');
insert into Funcionario (codFuncionario,nomeFuncionario, cargo, salarioHora) values ( 2, 'Luiza', 'administradora', '20.000');
insert into Funcionario (codFuncionario,nomeFuncionario, cargo, salarioHora) values ( 3, 'Schinaider', 'chefe ', '200.000');
insert into Funcionario (codFuncionario,nomeFuncionario, cargo, salarioHora) values ( 4, 'Théo', 'dono', '100.000');
insert into Funcionario (codFuncionario,nomeFuncionario, cargo, salarioHora) values ( 5, 'Nina', 'gerente', '15.000');
insert into Funcionario (codFuncionario,nomeFuncionario, cargo, salarioHora) values ( 6, 'Babalu', 'gerente', '55.000');
insert into Funcionario (codFuncionario,nomeFuncionario, cargo, salarioHora) values ( 7, 'Sofia', 'desenvolvedor', '60.000');


insert into Projeto ( codProjeto,nomeProjeto,dataInicio,Resultado) values (1, 'TecMais', '2024/01/01', 'Desenvolvimento');
insert into Projeto ( codProjeto,nomeProjeto,dataInicio,Resultado) values (2, 'TecLogo', '2024/06/01', 'Entregue');
insert into Projeto ( codProjeto,nomeProjeto,dataInicio,Resultado) values (3, 'AgroTec', '2024/03/01', 'Em andamento');
insert into Projeto ( codProjeto,nomeProjeto,dataInicio,Resultado) values (4, 'AgroPop', '2020/02/13', 'Pendente');
insert into Projeto ( codProjeto,nomeProjeto,dataInicio,Resultado) values (5, 'bookteceduc', '2015/12/02', 'Em andamento');
   
   insert into Tecnologia (nomeTecnologia,descricao) values ('SQL', 'Avançado');
   insert into Tecnologia (nomeTecnologia,descricao) values ('JavaScript', 'especialista');
   insert into Tecnologia (nomeTecnologia,descricao) values ('Payton', 'Avançado');
   insert into Tecnologia (nomeTecnologia,descricao) values ('Word', 'baixo');
   insert into Tecnologia (nomeTecnologia,descricao) values ('SQL', 'Avançado');
   insert into Tecnologia (nomeTecnologia,descricao) values ('Excel', 'medio');
   
   insert into Projeto_Tecnologia (codProjeto,nomeTecnologia,nivelnecessario) values (1,'Word', 'basico');
   insert into Projeto_Tecnologia (codProjeto,nomeTecnologia,nivelnecessario) values (2,'Excel', 'baixo');
   insert into Projeto_Tecnologia (codProjeto,nomeTecnologia,nivelnecessario) values (3,'SQL', 'avançado');
   insert into Projeto_Tecnologia (codProjeto,nomeTecnologia,nivelnecessario) values (4,'JavaScript', 'especialista');
   insert into Projeto_Tecnologia (codProjeto,nomeTecnologia,nivelnecessario) values (5,'Payton', 'avançado');
   insert into Projeto_Tecnologia (codProjeto,nomeTecnologia,nivelnecessario) values (2,'Payton', 'especialista');
   insert into Projeto_Tecnologia (codProjeto,nomeTecnologia,nivelnecessario) values (3,'JavaScript', 'avançado');
   insert into Projeto_Tecnologia (codProjeto,nomeTecnologia,nivelnecessario) values (4,'Payton', 'avançado');
   insert into Projeto_Tecnologia (codProjeto,nomeTecnologia,nivelnecessario) values (5,'SQL', 'medio');
   
   /*Vizualização das tabelas*/
    
    select* from Projeto_Tecnologia;
    select *from Tecnologia;
    select * from Funcionario;
    select * from Projeto;
    
    
    /*Atualização de coluna*/
    
    alter table Funcionario modify column cargo varchar (50);
    
     /*consulta de estrutura */
     
     describe Projeto_Tecnologia;
     
     /*Atualização condicional*/
     
     update funcionario set salarioHora= '65.000' where codfuncionario=7;
     
     /*Exclusão condicional*/
     
     select  nomeProjeto, min(Resultado) as 'Nome Projeto','Resultado' from Projeto;
select  nomeProjeto, min(Resultado) as 'Nome Projeto','Resultado' from Projeto group by nomeProjeto;
select  nomeProjeto  as ' Nome Projeto ', min(Resultado) as 'Resultado' from Projeto group by nomeProjeto; 
select  nomeProjeto  as ' Nome Projeto', min(Resultado) as 'Resultado' from Projeto group by nomeProjeto order by min(Resultado) ;
     delete from Projeto where codProjeto=4;
     
    /*Join*/
    
    alter table Tecnologia add column nomedProjeto varchar (45);
    update Tecnologia set nomedProjeto = 'TecLogo' where nometecnologia= 'Excel';
     update Tecnologia set nomedProjeto = 'AgroTec' where nometecnologia= 'JavaScript';
      update Tecnologia set nomedProjeto = 'TecMais' where nometecnologia= 'Word';
       update Tecnologia set nomedProjeto = 'bookteceduc' where nometecnologia= 'SQL';
        update Tecnologia set nomedProjeto = 'AgroPop' where nometecnologia= 'Payton';
		alter table Tecnologia drop column nomedProjeto;
        
select nomeProjeto,nomeTecnologia from Tecnologia
inner join Projeto_Tecnologia
on  Tecnologia.nomeProjeto= Projeto_Tecnologia.nomeTecnologia;


select * from Projeto_Tecnologia where nivelNecessario ='avançado' and  dataInicio=> '2015/12/02';

select * from  Projeto where not Resultado='Entregue'  order by Resultado desc;
select *from Projeto_Tecnologia where not nomeTecnologia ='SQL' or nivelNecessario ='avançado';
select * from Projeto_Tecnologia where not  nomeTecnologia in  ('avançado', 'especialista'); 
select * from  Projeto where not  nomeProjeto =   'Agropop' and  Resultado  ='em andamento';
select * from  Funcionario  where salarioHora between '50.000' and '70.000';
select * from  Funcionario  where salarioHora between '50.000' and '70.000' and  cargo ='gerente';
select * from Projeto_Tecnologia order by nivelNecessario asc;
select * from  Projeto  where dataInicio between '2024/01/01' and '2024/12/31';
select * from Funcionario where salarioHora > '75.000' 
 and cargo != 'gerente';



















    
    
     
     
     
     
     
     
     
     
     
     
     
    
    
    
   
   
   


  

  
  
