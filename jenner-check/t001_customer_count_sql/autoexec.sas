options obs=100;

/* The original query reads a `customers` table that lives outside the
   repo. We stand in a small sample table with the one column the query
   touches — gender — so the COUNT runs against realistic data. */
data customers;
    length customer_id 8 gender $1;
    input customer_id gender $;
    datalines;
1 F
2 M
3 F
4 M
5 F
6 M
7 F
8 F
9 M
10 F
11 M
12 F
;
run;
