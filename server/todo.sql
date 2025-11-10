DROP TABLE IF EXISTS task;
DROP TABLE IF EXISTS account;

create table task (
    id serial primary key,
    description varchar(255) not null
);

create table account (
    id serial primary key,
    email varchar(50) not null unique,
    password varchar(255) not null
);

insert into task (description) values
('zz Complete the project documentation'),
('zzReview the code changes'),
('zzPrepare for the team meeting'),
('zzUpdate the project timeline'),
('zzTest the new features'),
('zzFix the reported bugs'),
('zzDeploy the application to production'),
('zzConduct a code review with peers');