/* cap input rows for the captured run */
options obs=100;

/* sample stand-in for the movie_booking table the script reads from WORK */
data movie_booking;
   input film_code cinema_code total_sales tickets_sold tickets_out show_time occu_perc ticket_price ticket_use capacity date :yymmdd10. month quarter day;
   format date yymmdd10.;
   datalines;
1801 101 12500000 100 0 3 12.5 125000 100 800 2018-05-01 5 2 1
1801 102 8000000 64 0 2 . 125000 64 . 2018-05-02 5 2 2
1403 304 30909500 26 0 4 4.26 150000 26 610 2018-06-06 6 2 6
1403 305 4500000 30 1 1 . 150000 30 . 2018-06-07 6 2 7
1520 101 9750000 78 0 3 9.75 125000 78 800 2018-06-08 6 2 8
1520 207 6200000 50 2 2 6.2 124000 50 805 2018-07-01 7 3 1
1601 304 2000000 16 0 1 2.1 125000 16 . 2018-07-02 7 3 2
1601 102 15000000 120 0 5 15 125000 120 810 2018-07-03 7 3 3
;
run;
