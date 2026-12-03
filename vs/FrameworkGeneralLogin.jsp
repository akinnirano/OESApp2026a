<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core"%> 
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean" %>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<%@ taglib uri="http://struts.apache.org/tags-logic" prefix="logic" %>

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
<title>OES UPE Login Page</title>

<!-- Latest compiled and minified CSS -->
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css" integrity="sha384-BVYiiSIFeK1dGmJRAkycuHAHRg32OmUcww7on3RYdg4Va+PmSTsz/K68vbdEjh4u" crossorigin="anonymous">

<!-- Optional theme -->
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap-theme.min.css" integrity="sha384-rHyoN1iRsVXV4nD0JutlnGaslCJuC7uwjduW9SVrLvRYooPp2bWYgmgJQIXwl/Sp" crossorigin="anonymous">

<!-- Latest compiled and minified JavaScript -->
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js" integrity="sha384-Tc5IQib027qvyjSMfHjOMaLkfuWVxZxUPnCJA7l2mCWNIpG9mGCD8wGNIcPD7Txa" crossorigin="anonymous"></script>

<!-- CSS -->
        <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto:400,100,300,500">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/assets/bootstrap/css/bootstrap.min.css">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/assets/font-awesome/css/font-awesome.min.css">
		<link rel="stylesheet" href="<%=request.getContextPath() %>/assets/css/form-elements.css">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/assets/css/style.css">
 <script src="https://www.google.com/recaptcha/api.js"></script>
        <link rel="manifest" href="<%=request.getContextPath() %>/common/manifest/manifest.webmanifest">



      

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

</head>

<body>


        	
            <div class="inner-bg">
                <div class="container">
                      <div class="row">
                        <div class="col-sm-6 col-sm-offset-3">
                        	<h3><font color="white">OES: Login Interface</font></h3>
                        	<div class="social-login-buttons">
	                        	
	                        	
	                        	<a class="btn btn-link-1 btn-link-1-google-plus" href="register.do">
	                        		<i class="fa fa-user" aria-hidden="true"></i> Register Here - <font size="-1">Student</font>
	                        	</a><a class="btn btn-link-1 btn-link-1-google-plus" href="createschoolout.do">
	                        		<i class="fa fa-user" aria-hidden="true"></i> Register Here - <font size="-1">School</font>
	                        	</a>
                                         <!--  a class="btn btn-link-1 btn-link-1-facebook" href="https://applications.oes.com.ng/OESWebApp/pinpurchase.do">
	                        		<i class="fa fa-bank"></i> Purchase Pin
	                        	</a -->
                                    <a class="btn btn-link-1 btn-link-1-twitter" href="querypass.do">
	                        		<i class="fa fa-user" aria-hidden="true"></i> Lost Password
	                        	</a>
                                      
                        	</div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-6 col-sm-offset-3 form-box">
                        	<div class="form-top">
                        		<div class="form-top-left">
                         			<h3><img src="<%= request.getContextPath() %>/assets/js/vs/Widget-01-300x300.png" width="100"/></a><br/>Login to Online Education System</h3>
                        		</div>
                        		<div class="form-top-right">
                        			<i class="fa fa-key"></i>
                        		</div>
                            </div>
                            <div class="form-bottom" align="center">
			                    <form action="frameworklogin11a.do" method="post" class="login-form">

			                    	<div class="form-username">
			                    		<label class="form-username" >Username</label>
			                        	<input name="username"   class="form-username form-control" id="form-username" />
			                        </div>
			                        <div class="form-password">
			                        	<label class="form-password" >Password</label>
			                        	<input name="password" type="password"  class="form-password form-control" id="form-password" />
			                       <br/> </div>                                 <div class="g-recaptcha" data-sitekey="6Ld5GwcUAAAAAAZL8kRk8vo95RuX27HJ3deJaeFF"></div><br/>
			                       <a href="javascript:validateFormOnSubmit(this);" > <button type="submit" class="btn">Sign in!</button> </a>
			                    </form>

		                    </div>
                        </div>
                    </div>
                  
                </div>
         <div align"button">  Hremsoft Online Examination Simulation Limited </div>

            </div>
            
       




 <!-- Javascript -->
        <script src="<%= request.getContextPath() %>/assets/js/jquery-1.11.1.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/bootstrap/js/bootstrap.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/js/jquery.backstretch.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/js/vs/scripts.js"></script>
        
   


</body>
</html>
<% 
  HttpSession session1 = request.getSession();
session1.invalidate(); 
%>