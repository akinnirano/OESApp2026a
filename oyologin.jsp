<%@ page language="java" %>
<%@ page contentType="text/html" %>
<%@ page pageEncoding="utf-8" %>
<%@ page errorPage="" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession" %>


 <!DOCTYPE html>
  <html>
<head>
 <meta charset="utf-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />

<title>Oyo Technical Schools - Digitalization</title>
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0-alpha.6/css/bootstrap.min.css" integrity="sha384-rwoIResjU2yc3z8GV/NPeZWAv56rSmLldC3R/AZzGRnGxQQKnKkoFVhFQhNUwEyJ" crossorigin="anonymous">

<!-- CSS -->
        <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto:400,100,300,500">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/assets/bootstrap/css/bootstrap.min.css">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/assets/font-awesome/css/font-awesome.min.css">
		<link rel="stylesheet" href="<%=request.getContextPath() %>/assets/css/form-elements.css">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/assets/css/style.css">
        <link rel="manifest" href="<%=request.getContextPath() %>/common/manifest/manifest.webmanifest">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.13.0/css/all.min.css">



      
 <script src="https://www.google.com/recaptcha/api.js"></script>

<script>
function validateFormOnSubmit(theForm) {
var reason = "";
var username= document.getElementById ("username");if(username.value  == "" ){ alert('Please enter your username. '); return false; }  
	
var password= document.getElementById ("password");if(password.value  == "" )  { alert('Please enter your password');  return false;    }   

document.forms[0].action = "frameworklogin11a.do?method=execute";  
document.forms[0].submit();

  return true;
} 
 
 </script>



<script src='https://www.google.com/recaptcha/api.js?hl=en'></script>

<!--Start of Tawk.to Script-->
<script type="text/javascript">
var Tawk_API=Tawk_API||{}, Tawk_LoadStart=new Date();
(function(){
var s1=document.createElement("script"),s0=document.getElementsByTagName("script")[0];
s1.async=true;
s1.src='https://embed.tawk.to/58d1073366272e0ab0734c66/default';
s1.charset='UTF-8';
s1.setAttribute('crossorigin','*');
s0.parentNode.insertBefore(s1,s0);
})();
</script>
<!--End of Tawk.to Script-->



<script id="mcjs">!function(c,h,i,m,p){m=c.createElement(h),p=c.getElementsByTagName(h)[0],m.async=1,m.src=i,p.parentNode.insertBefore(m,p)}(document,"script","https://chimpstatic.com/mcjs-connected/js/users/e56d314fef8b7cb8ee5e89a7d/99bb4cfdb8e85a8e23ad771ae.js");</script>
<script type="text/javascript" src="//downloads.mailchimp.com/js/signup-forms/popup/embed.js" data-dojo-config="usePlainJson: true, isDebug: false"></script><script type="text/javascript">require(["mojo/signup-forms/Loader"], function(L) { L.start({"baseUrl":"mc.us17.list-manage.com","uuid":"e56d314fef8b7cb8ee5e89a7d","lid":"5fdc06491c"}) })</script>

<style>
html {
  position: relative;
  min-height: 100%;
}
body {
  margin-bottom: 80px; /* Margin bottom by footer height */
}
.footer {
  position: absolute;
  bottom: 0;
  width: 100%;
  height: 80px; /* Set the fixed height of the footer here */
  background-color: #f5f5f5;
}

.seeeye{
  position:relative;
  display:flex;
  align-items:center;
}

.passvisible{  
    position:absolute;
    right: 10px;
    cursor: pointer;
}
</style>

</head>

<body>

<!--   <nav class="navbar navbar-light" style="background-color: #e3f2fd;">
    <a class="navbar-brand" href="#">
      <img src="<%=request.getContextPath() %>/images/logo.png" width="50">
    </a>
  </nav>  -->


  <body>
            <div class="inner-bg">
                <div class="container">
                      <div class="row">
                        <div class="col-sm-5 col-sm-offset-7" >
	                        	
	                        	
	                        		<!-- a class="btn btn-link-1 btn-link-1-google-plus" href="register.do">
	                        		<i class="fa fa-user" aria-hidden="true"></i> Register Here - <font size="-1">Student</font>
	                        	</a><a class="btn btn-link-1 btn-link-1-google-plus" href="createschoolout.do">
	                        		<i class="fa fa-user" aria-hidden="true"></i> Register Here - <font size="-1">School</font>
	                        	</a -->
                            <br>
                            <br>
                            <br>
                            <br>
                            <br>
                            <br>
                            <a class="btn btn-link-1 btn-link-1-facebook" href="https://oes.com.ng/registerteacher">
	                        		<i class="fa fa-bank"></i> Registration Form
	                        	</a>
                                    <a class="btn btn-link-1 btn-link-1-twitter" href="querypass.do">
	                        		<i class="fa fa-user" aria-hidden="true"></i> Forgot Password
	                        	</a>
                                        
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-5 col-sm-offset-7 form-box">
                        	<!-- div class="form-top">
                        		<div class="form-top-left">
                         			<img src="<%=request.getContextPath() %>/images/logo.png" width="60"/></div>
                        		<div class="form-top-right">
                        			<i class="fa fa-key"></i>
                        		</div>
                            </div -->
                            <div class="form-bottom" align="center">
			                    <form action="frameworklogin11a.do" method="post" class="login-form">

			                    	<div class="form-username">
			                    		<label class="form-username" >Username</label>
			                        	<input name="username"   class="form-username form-control" id="form-username" />
			                        </div>
			                        <div>
			                        	<label class="form-password" >Password</label>
                                <div class="seeeye"><input name="password" type="password"  class="form-password form-control" id="form-password" /> <i class="far fa-eye passvisible" id="togglePassword"></i></div>
			                        	 

			                       <br/> </div>                                 <div class="g-recaptcha" data-sitekey="6Ld5GwcUAAAAAAZL8kRk8vo95RuX27HJ3deJaeFF" style="word-wrap:break-word;width:100%;z-index: 99999;"></div><br/>

			                       <a href="javascript:validateFormOnSubmit(this);" > <button type="submit" class="btn">Sign in!</button> </a>
			                    </form>

		                    </div>
                        </div>
                    </div>
                  
                </div>
<div class="footer" style="background-color: #e3f2fd;" >
         <div>  <font color="#000"><strong>Oyo State Government & Hremsoft OES Limited<br/>2024 </strong></font></div>

            </div>
            
      </div>


 

 <!-- Javascript -->
        <script src="<%= request.getContextPath() %>/assets/js/jquery-1.11.1.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/bootstrap/js/bootstrap.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/js/jquery.backstretch.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/js/scripts6.js"></script>
        
   



  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</html>
<% 
  HttpSession session1 = request.getSession();
session1.invalidate(); 
%>
<script>

const togglePassword = document.querySelector('#togglePassword');
const password = document.querySelector('#form-password');
togglePassword.addEventListener('click', function (e) {
    // toggle the type attribute
    const type = password.getAttribute('type') === 'password' ? 'text' : 'password';
    password.setAttribute('type', type);
    // toggle the eye slash icon
    this.classList.toggle('fa-eye-slash');
});
  
  
  </script>