/*Creayting index*/
data movie_booking;
     set movie_booking;
     index = _N_;
run;

/*Statistics*/
PROC means data = movie_booking;
run;

/*data imputation using mean*/
data tickets_booking;
   set WORK.movie_booking;
   
   capacity = coalesce(capacity,855);
   occu_perc =coalesce(occu_perc,20);
run;

/*macro DELETE*/
%macro deleting(index);
       %put index = &index;
       
       data tickets_booking;
       set tickets_booking;
       if index = &index then delete;
run;
%mend deleting;

%deleting(3);

/*macro search*/
%macro search(filter,x);
/* 	%put x = &x; */
/* 	%put filter = &filter; */
	
	%if film_code = &filter or cinema_code =&filter or index = &filter %then 
	 		%do;
	    		
	    		data result;
	    		     set movie_booking;
	    		     where film_code = &x or cinema_code = &x or index = &x;
	    		run;    
	    		proc print data = result;
	    		run;
	    		
	    	%end;
	    	
%mend search;

%search(index, 20);
	    		
	    		
  