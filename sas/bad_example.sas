/**
  Fixed example - secrets from environment, no commands
**/
%let db_user = %sysget(DB_USER);
libname mydb oracle user="&db_user" path=prod authdomain=OracleAuth;
data work.result;
  set sashelp.class;
run;
