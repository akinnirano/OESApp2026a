
jQuery(document).ready(function() { 
	
    /*
        Fullscreen background
    */
   /* $.backstretch("assets/img/backgrounds/1.jpg"); */  

                    $.backstretch([
                    "/OESWebApp/assets/js/bg/ekiti/1.png",
                    "/OESWebApp/assets/js/bg/ekiti/2.png",
                    "/OESWebApp/assets/js/bg/ekiti/4.png",
                    "/OESWebApp/assets/js/bg/ekiti/5.png",
                    "/OESWebApp/assets/js/bg/ekiti/3.png",
                    "/OESWebApp/assets/js/bg/ekiti/6.png",
                    "/OESWebApp/assets/js/bg/ekiti/7.png",

	             ], {duration: 3000, fade: 750}); 
    
    /*
        Form validation
    */
    $('.login-form input[type="text"], .login-form input[type="password"], .login-form textarea').on('focus', function() {
    	$(this).removeClass('input-error');
    });
    
    $('.login-form').on('submit', function(e) {
    	
    	$(this).find('input[type="text"], input[type="password"], textarea').each(function(){
    		if( $(this).val() == "" ) {
    			e.preventDefault();
    			$(this).addClass('input-error');
    		}
    		else {
    			$(this).removeClass('input-error');
    		}
    	});
    	
    });
    
    
});
