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
('xxComplete the project documentation'),
('xxReview the code changes'),
('xxPrepare for the team meeting'),
('xxUpdate the project timeline'),
('xxTest the new features'),
('xxFix the reported bugs'),
('xxDeploy the application to production'),
('xxConduct a code review with peers');