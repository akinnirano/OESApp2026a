<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%> 
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean" %>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<%@ taglib uri="http://struts.apache.org/tags-logic" prefix="logic" %>

<%@ page language="java" %>
<%@ page contentType="text/html" %>
<%@ page pageEncoding="utf-8" %>
<%@ page errorPage="" %>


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
        <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Roboto:400,100,300,500">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/assets/bootstrap/css/bootstrap.min.css">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/assets/font-awesome/css/font-awesome.min.css">
		<link rel="stylesheet" href="<%=request.getContextPath() %>/assets/css/form-elements.css">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/assets/css/style.css">



        <!-- HTML5 Shim and Respond.js IE8 support of HTML5 elements and media queries -->
        <!-- WARNING: Respond.js doesn't work if you view the page via file:// -->
        <!--[if lt IE 9]>
            <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
            <script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
        <![endif]-->

   
<!-- link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" / -->

<script>
function validateFormOnSubmit(theForm) {
var reason = "";
var username= document.getElementById ("email1");if(email1.value  == "" ){ alert('Please enter your email. '); return false; }  
	
var password= document.getElementById ("name2");if(name2.value  == "" )  { alert('Please enter your username');  return false;    }   

document.forms[0].action = "retreivepasswordback.do?method=execute";  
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


</head>

<body>


        	
            <div class="inner-bg">
                <div class="container">
                      <div class="row">
                        <div class="col-sm-6 col-sm-offset-3">
                        	<h3><font color="white">OES: Password Retrieval System</font></h3>
                        	<div class="social-login-buttons">
	                        	
	                        	
	                        	<a class="btn btn-link-1 btn-link-1-google-plus" href="register.do">
	                        		<i class="fa fa-user" aria-hidden="true"></i> Register Here
	                        	</a>
                                         <a class="btn btn-link-1 btn-link-1-facebook" href="https://www.facebook.com/oesapplication">
	                        		<i class="fa fa-facebook"></i> Facebook
	                        	</a>
                                    <a class="btn btn-link-1 btn-link-1-twitter" href="gview.do">
	                        		<i class="fa fa-user" aria-hidden="true"></i> Sign In
	                        	</a>
                        	</div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-6 col-sm-offset-3 form-box">
                        	<div class="form-top">
                        		<div class="form-top-left">
                         			<h3><img src="<%=request.getContextPath() %>/images/logo.jpg"  width="110" /><br/><font color="red">Wrong Password or Email Entered</font>.</h3>
                            		<p>Please enter your username and email you registered:</p>
                        		</div>
                        		<div class="form-top-right">
                        			<i class="fa fa-key"></i>
                        		</div>
                            </div>
                            <div class="form-bottom">
			                    <html:form action="retreivepasswordback.do" method="post" styleClass="login-form">

			                    	<div class="form-group">
			                    	<td width="48%" align="left">Your E. Address : </td>
    <td width="52%" align="left"><html:text styleClass="teamNoticeBox" property="email1" />
                                                 </td>    </div>
			                        <div class="form-group">
			                        <td  width="48%">Your Username:  </td>
    <td align="left"><html:text styleClass="teamNoticeBox" property="name2" />
                                                  </td>  </div>
			                       <a href="javascript:validateFormOnSubmit(this);" > <button type="submit" class="btn">Dig Out!</button> </a>
			                    </html:form>

		                    </div>
                        </div>
                    </div>
                  
                </div>
         <div align="button">  Hremsoft Online Examination Simulation Limited </div>

            </div>
            
      

       <script src="<%= request.getContextPath() %>/assets/js/jquery-1.11.1.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/bootstrap/js/bootstrap.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/js/jquery.backstretch.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/js/scripts.js"></script>
        






  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</html>
 
