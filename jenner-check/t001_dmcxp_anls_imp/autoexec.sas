options obs=100; /* cap input rows for the captured run */

/* sample job-split trace the script parses (stands in for the server-side scaproc.txt) */
filename scap "scaproc.txt";
data _null_;
	file scap;
	put '/* JOBSPLIT: TASKSTARTTIME 08DEC2026:10:00:00.00 */';
	put '/* JOBSPLIT: PROCNAME SQL */';
	put '/* JOBSPLIT: DATASET INPUT SERVER SASHELP.CLASS */';
	put '/* JOBSPLIT: DATASET OUTPUT SERVER WORK.CLASS2 */';
	put '/* JOBSPLIT: ATTR SASHELP.CLASS SERVER INPUT AGE */';
	put '/* JOBSPLIT: ATTR WORK.CLASS2 SERVER OUTPUT AGE_M */';
	put 'proc sql;';
	put 'create table work.class2 as select name, age*12 as age_m from sashelp.class where age > 12;';
	put 'quit;';
	put '/* JOBSPLIT: TASKSTARTTIME 08DEC2026:10:00:05.00 */';
	put '/* JOBSPLIT: PROCNAME DATASTEP */';
	put '/* JOBSPLIT: DATASET INPUT SERVER WORK.CLASS2 */';
	put '/* JOBSPLIT: DATASET OUTPUT SERVER WORK.CLASS3 */';
	put '/* JOBSPLIT: ATTR WORK.CLASS2 SERVER INPUT AGE_M */';
	put '/* JOBSPLIT: ATTR WORK.CLASS3 SERVER OUTPUT AGE_Y */';
	put 'data work.class3;';
	put 'set work.class2;';
	put 'age_y = age_m / 12;';
	put 'run;';
run;
