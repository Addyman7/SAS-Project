/* Sample rows standing in for the Customer Acquisition workbook (PROC IMPORT) */
data Customer_Acquisition_Cleaning;
    infile datalines dsd truncover;
    input Customer Age City :$12. Limit Segment :$10.;
datalines;
1,34,BANGALORE,50000,Gold
2,15,CALCUTTA,30000,Silver
3,52,COCHIN,80000,Platinum
4,27,BOMBAY,40000,Gold
5,61,DELHI,25000,Silver
6,45,CHENNAI,60000,Platinum
;
run;


/* Calculate the mean age of customers */
PROC SQL;
     SELECT MEAN(Age) INTO :mean_age FROM Customer_Acquisition_Cleaning WHERE Age >= 18;
QUIT;

/* Replace the values of age less than 18 with the calculated mean age */
DATA Customer_Acquisition_Cleaning;
     SET Customer_Acquisition_Cleaning;
     IF Age < 18 THEN Age = &mean_age.;
RUN;
proc print data=Customer_Acquisition_Cleaning;
run;
