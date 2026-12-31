/**
  Good example - no secrets, no commands
**/
data work.clean;
  set sashelp.class;
  where age > 12;
run;
proc print data=work.clean;
run;
