/* Bad lint header - single asterisk, should fail SASjs lint */
%let x={sas002}abcdfgedjdjdjdjjdjd;
data work.test;
set sashelp.class;
run;
