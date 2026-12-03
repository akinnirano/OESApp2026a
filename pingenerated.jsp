
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%> 
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean" %>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<%@ taglib uri="http://struts.apache.org/tags-logic" prefix="logic" %>

<%@ page language="java" %>
<%@ page contentType="text/html" %>
<%@ page pageEncoding="utf-8" %>
<%@ page errorPage="" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, 
         java.util.Iterator, 
         com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.*,
 com.hremsoft.cgfns.controller.formbean.*,
com.hremsoft.oes.*" %>

<!DOCTYPE html>
<html>
<head>
 <meta charset="utf-8">
 <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
 <meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>PIN Application Generation</title>

<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">

<!-- CSS -->
        <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Roboto:400,100,300,500">
  <!-- CSS -->
        <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Roboto:400,100,300,500">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/assets/font-awesome/css/font-awesome.min.css">
		<link rel="stylesheet" href="<%=request.getContextPath() %>/assets/css/form-elements.css">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/assets/css/style.css">



        <!-- HTML5 Shim and Respond.js IE8 support of HTML5 elements and media queries -->
        <!-- WARNING: Respond.js doesn't work if you view the page via file:// -->
        <!--[if lt IE 9]>
            <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
            <script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
        <![endif]-->

   <script src="<%= request.getContextPath() %>/common/1289124521.js" type="text/javascript"></script>

<style>
#footer {
  height: 100px;
  background-color: #f5f5f5;
  font: 12
}
</style>
<script>
function validateFormOnSubmit(theForm) {
alert("I am getting here");


var passwordAgain= document.getElementById ("passwordAgain");if(passwordAgain.value  == "" ){ alert('Please enter your passwordAgain. '); return false; }  
	
var username= document.getElementById ("username");if(username.value  == "" ){ alert('Please enter your username. '); return false; }  
var password= document.getElementById ("password");if(password.value  == "" )  { alert('Please enter your password');  return false;    }   




if (password.value.trim()  === passwordAgain.value.trim()){
document.forms[0].action = "usera3.do?method=execute";  
document.forms[0].submit();
}else{
alert('Please enter the same password');return false;
}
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
<%
  HttpSession session1 = request.getSession();
 PinAdmin pinadmin = (PinAdmin)session1.getAttribute("PinValue");

%>

</head>
 
<body>
<br/><br/>




        	
           <div class="inner-bg">
                <div class="container">
                     
                       <div class="form-top">
                        		<div class="form-top-left">
                         			<img src="http://applications.oes.com.ng/OESWebApp/images/logo.png" width="170" /><br/>
                        		</div>
 
                        		<div class="form-top-right" >
                        			<a href="gview.do"><i class="fa fa-bank"></i></a>
                        		</div>

                      </div><br/>
               <div class="form-top"><br/>
		            <div class="form-bottom"><div align="center"><h3><font>Pin Generated &nbsp;</font></h3></div> </div>

		       <div align="center">
<% 
if(pinadmin.getItemNumber().equals("N500")){

%>
				For 1 month duration<br/>
60 Login Limits <br/>
Cost: N500 <br/>
Full Access to all the OES Modules.<br/>
Free E-Learning Platform Module / School Work<br/>
You have ability to refer and be rewarded  <br/>

<b><font size="+2" color="red">PIN Generated:<%=pinadmin.getPinNumber() %></font></b> 

<%}%>
<% 
if(pinadmin.getItemNumber().equals("N700")){

%>
				For 2 months duration<br/>
90 Login Limits <br/>
Cost: N700 <br/>
Full Access to all the OES Modules.<br/>
Free E-Learning Platform Module / School Work<br/>
You have ability to refer and be rewarded  <br/>

<b><font size="+2" color="red">PIN Generated:<%=pinadmin.getPinNumber() %></font></b> 

<%}%>
<% 
if(pinadmin.getItemNumber().equals("N1000")){

%>
				For 3 months duration<br/>
120 Login Limits <br/>
Cost: N1000 <br/>
Full Access to all the OES Modules.<br/>
Free E-Learning Platform Module / School Work<br/>
You have ability to refer and be rewarded  <br/>

<b><font size="+2">PIN Generated:<%=pinadmin.getPinNumber() %></font></b> <br/>
Please, copy this PIN and use it when registering your profile on OES Application.

<%}%>

<% 
if(pinadmin.getItemNumber().equals("N2000")){

%>
				For 6 months duration<br/>
250 Login Limits <br/>
Cost: N2000 <br/>
Full Access to all the OES Modules.<br/>
Free E-Learning Platform Module / School Work<br/>
You have ability to refer and be rewarded  <br/>

<b><font size="+2" color="red">PIN Generated:<%=pinadmin.getPinNumber() %></font></b> 

<%}%>
   
<% 
if(pinadmin.getItemNumber().equals("N4000")){

%>
				For 1 year duration<br/>
401 Login Limits <br/>
Cost: N4000 <br/>
Full Access to all the OES Modules.<br/>
Free E-Learning Platform Module / School Work<br/>
You have ability to refer and be rewarded  <br/>

<b><font size="+2" color="red">PIN Generated:<%=pinadmin.getPinNumber() %></font></b> 

<%}%> 

<% 
if(pinadmin.getItemNumber().equals("N5000")){

%>
				For 1 year duration<br/>
501 Login Limits <br/>
Cost: N5000 <br/>
Full Access to all the OES Modules.<br/>
Free E-Learning Platform Module / School Work<br/>
You have ability to refer and be rewarded  <br/>

<b><font size="+2" color="red">PIN Generated:<%=pinadmin.getPinNumber() %></font></b> 

<%}%>   
 <div class="card-footer">
        <a class="btn btn-danger" href="gview.do"><font color="white">Login</font></a>
        </div>           
 </div>
                           
                        </div>
                    </div>
                  
                </div><br/><br/><br/><br/>
<div id="footer">
		<div class="container">
	                <div>
				<div class="col-xs-12 col-sm-12 col-md-12 mt-2 mt-sm-5">
					<ul class="list-unstyled list-inline social text-center">
						<li class="list-inline-item"><a href="http://oes.com.ng"><i class="fa fa-bank"></i>Home</a></li>
						<li class="list-inline-item"><a href="http://applications.oes.com.ng/OESWebApp/"><i class="fa fa-user"></i>Login</a></li>

					</ul>
				</div>
				</hr>
			</div>	

			<!-- div>
				<div class="col-xs-12 col-sm-12 col-md-12 mt-2 mt-sm-5">
					<ul class="list-unstyled list-inline social text-center">
						<li class="list-inline-item"><a href="javascript:void();"><i class="fa fa-facebook"></i></a></li>
						<li class="list-inline-item"><a href="javascript:void();"><i class="fa fa-twitter"></i></a></li>
						<li class="list-inline-item"><a href="javascript:void();"><i class="fa fa-instagram"></i></a></li>
						<li class="list-inline-item"><a href="javascript:void();"><i class="fa fa-google-plus"></i></a></li>
						<li class="list-inline-item"><a href="javascript:void();" target="_blank"><i class="fa fa-envelope"></i></a></li>
					</ul>
				</div>
				</hr>
			</div -->	
			<div>
				<div class="col-xs-12 col-sm-12 col-md-12 mt-2 xt-black">
					<p align="center">&copy All right Reversed.<a class="ml-2" href="http://oes.com.ng" target="_blank">Online Examination Simulation</a>
				</div>
				</hr>
			</div>	
	 </div></div>

            </div>
            
      




 <!-- Javascript -->
<script src="https://code.jquery.com/jquery-3.2.1.slim.min.js" integrity="sha384-KJ3o2DKtIkvYIK3UENzmM7KCkRr/rE9/Qpg6aAZGJwFDMVNA/GpGFF93hXpG5KkN" crossorigin="anonymous"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.9/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>
  <script src="<%= request.getContextPath() %>/assets/js/jquery-1.11.1.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/bootstrap/js/bootstrap.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/js/jquery.backstretch.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/js/scripts.js"></script>

        
        <!--[if lt IE 10]>
            <script src="assets/js/placeholder.js"></script>
        <![endif]-->


  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</html>
