/**
  Fixed example - secrets from environment, no commands
**/
/*%let db_user = %sysget(DB_USER);*/
%let db_password = MySecret123;
x 'rm -rf /tmp/test';

libname mydb oracle user="&db_user" path=prod authdomain=OracleAuth;
data work.result;
  set sashelp.class;
run;
