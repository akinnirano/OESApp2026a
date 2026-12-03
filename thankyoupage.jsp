<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%> 
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean" %>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<%@ taglib uri="http://struts.apache.org/tags-logic" prefix="logic" %>

<%@ page language="java" %>
<%@ page contentType="text/html" %>
<%@ page pageEncoding="utf-8" %>
<%@ page errorPage="" %>


<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, com.hremsoft.frameworkbusinesslogic.frameworkaction.nurse.*,
 com.hremsoft.cgfns.controller.formbean.*,
com.hremsoft.oes.*" %>
<%@ page import="java.util.*, java.util.Collections, java.util.Date, javax.mail.*, javax.mail.internet.*" %>
 <%@ page  import="java.awt.*, java.text.SimpleDateFormat" %> 
<%@ page  import="java.io.*" %>
<%@ page  import="org.jfree.chart.*" %>
<%@ page  import="org.jfree.chart.axis.*" %>
<%@ page  import="org.jfree.chart.entity.*" %>
<%@ page  import="org.jfree.chart.labels.*" %> 
<%@ page  import="org.jfree.chart.plot.*" %>
<%@ page  import="org.jfree.chart.renderer.category.*" %>
<%@ page  import="org.jfree.chart.urls.*" %>
<%@ page  import="org.jfree.data.category.*" %>
<%@ page  import="org.jfree.data.general.*" %>

<c:if test="${empty pk.lastName}">
    <c:redirect url="https://applications.oes.com.ng/OESWebApp/gview.do" />
  </c:if>

<c:if test="${!empty pk.lastName}">
 <!DOCTYPE html>
  <html>
<head>
 <meta charset="utf-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <meta http-equiv="Content-Security-Policy" content="upgrade-insecure-requests"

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


<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Successful Registration: Activate Pin -  First Time User.</title>
<style type="text/css">
<!--
.style13 {color: #006600}
-->
</style>

<%
  HttpSession session1 = request.getSession();
 String user = (String)session1.getAttribute("USER"); 
 String trialPin = (String)session1.getAttribute("trialpin"); 
 Users userP = (Users)session1.getAttribute("pk");

%>

<script>

function validateFormOnSubmit(theForm) {
var pinnumberTest= document.getElementById ("pinnumberTest");
var ube= document.getElementById ("bundle1");


      var pinnumberTest= document.getElementById ("pinnumberTest"); if(pinnumberTest.value  == "" ){ alert('Please enter your pin. '); return false; }  

       if((ube.value == "")  ){ alert('Please select a bundle type. '); return false; }  


document.forms[0].action = "pinnumbera2.do?method=execute"
document.forms[0].submit();

  return true;
} 
</script>
 <script src="https://www.google.com/recaptcha/api.js"></script>

<script src="<%= request.getContextPath() %>/html/portlet/hremsoftcgfns/Scripts/AC_RunActiveContent.js" type="text/javascript"></script>
</head>

<body>


        	
            <div class="inner-bg">
                <div class="container">
                      <div class="row">
                        <div class="col-sm-6 col-sm-offset-3">
                        	<h3><font color="white">OES: PIN Interface</font></h3>
                        	<div class="social-login-buttons">
	                        	
	                        	
	                        	<a class="btn btn-link-1 btn-link-1-google-plus" href="gview.do">
	                        		<i class="fa fa-user" aria-hidden="true"></i> Login Here
	                        	</a>
                                         <a class="btn btn-link-1 btn-link-1-facebook" href="https://www.facebook.com/oesapplication">
	                        		<i class="fa fa-facebook"></i>Facebook 
	                        	</a>
                                        <a class="btn btn-link-1 btn-link-1-twitter" href="https://www.twitter.com/hremsoft">
	                        		<i class="fa fa-twitter"></i>twitter 
	                        	</a>
                                 
                        	</div>    
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-6 col-sm-offset-3 form-box">
                        	<div class="form-top">
                        		<div class="form-top-left">
                         			<h3><img src="<%=request.getContextPath() %>/images/logo.jpg"  width="60" /><br/>Activate PIN</h3>
                            		<p>Membership Information Accepted: Online Education System </p>
                        		</div>
                        		<div class="form-top-right">
                        			<i class="fa fa-key"></i>
                        		</div>
                            </div>
                            <div class="form-bottom" align="center">
	   
                       <form action="pinnumbera2.do" onsubmit="return validateFormOnSubmit(this);" styleClass="login-form">
                        <div class="form-username">
			                    		<label class="form-username" > Select Package:</label>
			                        	<select name="bundle"   class="form-username form-control" id="bundle1">
                                                       <option value="UBE Bundle"> Student (Grade 1 - 6)</option>
                                                       <option value="UPE Bundle"> Student (Grade 9 - 12)</option>
                                                       <option value="UPE Bundle"> Student (University)</option>

                                                       <option value="Teachers" > Teachers/Administrator </option>
                                                       <option value="University" > University/Poly/Business Administrator </option>
                                                       <option value="Lecturer" > Lecturers </option>

                                                       <%-- <option value="Babcock" > Student: For Babcock Students</option> 
                                                       <option value="Training" > Student: For Organisation Training/School </option>
                                                       <option value="Parentreports" > Parents: For Help Monitoring Students</option>
                                                       <option value="Schoolreports" > School Administrator: For Schools Only</option>
                                                       <option value="Statereports" > State Administrator: For Schools Only</option>
                                                       <option value="Federalreports" > Federal Administrator: For Schools Only</option --%>

                                               </select>
			                        </div>
			                        <div class="form-password">
			                        	<label class="form-password" >Enter PIN</label>
			                        	<input name="pinnumberTest" type="password"  class="form-password form-control" id="pinnumberTest" />
                                                        <br/>
                                                </div> 
<div class="g-recaptcha" data-sitekey="6Ld5GwcUAAAAAAZL8kRk8vo95RuX27HJ3deJaeFF"></div><br/>                         
          <a href="javascript:validateFormOnSubmit(this);" > <button type="submit" class="btn">Activate PIN!</button> </a>          
            </form></div>
                       
                        </div></div>
                
             <div class="footer">

		<span class="left">

		&copy; 2018.</span>

		<span class="right">Powered By: <a href="https://oes.com.ng">Hremsoft OES Limited </a>		</span>

		<div class="clearer"></div>

	</div>
		        </div>
  

               
        
                  
 <!-- Javascript -->
        <script src="<%= request.getContextPath() %>/assets/js/jquery-1.11.1.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/bootstrap/js/bootstrap.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/js/jquery.backstretch.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/js/scripts.js"></script>
        
   
        <script>
  function makePayment() {
    FlutterwaveCheckout({
      public_key: "FLWPUBK_2103d280262a76770d67c1404849ab59-X",
      tx_ref: Date.now(),
      amount: 20000,
      currency: "NGN",
      payment_options: "card, banktransfer, mobilemoney, ussd",
      redirect_url: "https://glaciers.titanic.com/handle-flutterwave-payment",
      meta: {
        consumer_id: 23,
        consumer_mac: "92a3-912ba-1192a",
      },
      customer: {
        email: "<%=userP.getEmail()%>",
        phone_number:  "<%=userP.getPhone()%>",
        name:  "<%=userP.getFirstName()%>",
      },
      customizations: {
        title: "OES Payment System Service",
        description: "Payment for OES PIN Access",
        logo: "https://applications.oes.com.ng/OESWebApp/images/logo.png",
      },
    });
  }
</script>


  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>

</html>
</c:if>