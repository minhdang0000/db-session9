create index idx_users_email_hash on users using hash (email);

select * from users where email = 'a@gmail.com';

explain select * from users where email = 'a@gmail.com';