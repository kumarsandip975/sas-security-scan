/* Bad example - scanner should catch these */
%let db_password = MySecret123;
libname mydb oracle user=scott password=tiger path=prod;
x 'rm -rf /tmp/test';
data _null_;
  call system('ls -la');
run;
