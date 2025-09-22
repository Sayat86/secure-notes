create table users
(
    id bigserial primary key,
    username varchar(100) not null unique,
    password varchar(255) not null,
    role varchar(20) not null
);

create table notes
(
    id bigserial primary key,
    text varchar(100) not null,
    user_id bigint not null references users (id)
);