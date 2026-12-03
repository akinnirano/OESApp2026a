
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
com.hremsoft.entity.earn.*" %>

<!DOCTYPE html>
<html>
<head>
 <meta charset="utf-8">
 <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
 <meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>OES PIN Application Page</title>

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
 <script src="https://js.paystack.co/v1/inline.js"></script>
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

    var id=document.getElementById("name").value;
    var id1=document.getElementById("phone").value;
    var id2=document.getElementById("email").value;

    localStorage.setItem("sent", id);
    localStorage.setItem("sent1", id1);
    localStorage.setItem("sent2", id2);

    window.close("");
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
<%--
  HttpSession session1 = request.getSession();
 Users registering = (Users)session1.getAttribute("usrV");

--%>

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
		            <div class="form-bottom"><div align="center"><h3><font>Pin Purchase Interface &nbsp;</font></h3></div> </div>

		       <div align="left">
				  
                  <html:form action ="usera.do" method ="Post" enctype="multipart/form-data" onsubmit="return validateFormOnSubmit(this);" styleId="myfor">
                            <table border="0"cellpadding="3" cellspacing="" bgcolor='' >

                           <div align="center">All Information on this Interface is important.</div>
        
<div class="row form-bottom1">
 <div class="col"><div class="form-group  col-md-10">
    <label for="exampleInputPassword1">Name:</label>
    <input type="text" name="firstname" class="form-control" id="name" placeholder="First Name">
  </div></div>   
      <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1"></label>
  </div></div> 
     
  </div>
<div class="row form-bottom1">
   
    <div class="col"><div class="form-group  col-md-10">
    <label for="exampleInputPassword1">Phone:</label>
    <input type="text" name="phone"  id="phone"  class="form-control" id="phone" placeholder="Phone No">
  </div></div><div class="col"><div class="form-group  col-md-10">
    <label for="exampleInputEmail1">Email address</label>
    <input type="email" name="email" id="email"  class="form-control"  placeholder="Email">
    <small id="emailHelp" class="form-text text-muted">We'll never share your email with anyone else.</small>
  </div></div></div>

<div class="form-group col-md-12" >

  <div align="center">
  <a href="javascript:validateFormOnSubmit(this);" ><button type="submit" class="btn btn-primary">Submit Details</button></font></a>
</div></div>


           </html:form>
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

<%-- =registering.getLastName() --%>
<script>


  function payWithPaystack1(){
  window.open("https://www.w3schools.com", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=400,height=400");

    var handler = PaystackPop.setup({
      key: 'pk_live_23dc49a6e1280a030a173b7bc3dea8596ff9d5c8',
      email: 'info@hremsoft.com',
      amount: 50000,
      ref: ''+Math.floor((Math.random() * 1000000000) + 1), // generates a pseudo-unique reference. Please replace with a reference you generated. Or remove the line entirely so our API will generate one for you
      firstname: 'Akinniran',
      lastname: 'Oke',
      // label: "Optional string that replaces customer email"
      metadata: {
         custom_fields: [
            {
                display_name: "Mobile Number",
                variable_name: "mobile_number",
                value: "+2348033905561"
            } 
         ]
      },
      callback: function(response){
          alert('success. transaction ref is ' + response.reference);

         $.ajax({
        type: "POST",
        url: "storepayment.do",
        data: {resp: response.reference},
        dataType: 'json',
       success: function (data, status) {
  
              }, 
		  error: function (xhr, desc, err) {
  		  console.log(xhr);
                  console.warn(xhr.responseText);
		  console.log("Desc: " + desc + "\nErr:" + err);
 		 }
   	 });    
        
      },
      onClose: function(){
          alert('window closed');
      }
    });
    handler.openIframe();
  }



 function payWithPaystack2(){
  

    var handler = PaystackPop.setup({
      key: 'pk_live_23dc49a6e1280a030a173b7bc3dea8596ff9d5c8',
      email: 'info@hremsoft.com',
      amount: 70000,
      ref: ''+Math.floor((Math.random() * 1000000000) + 1), // generates a pseudo-unique reference. Please replace with a reference you generated. Or remove the line entirely so our API will generate one for you
      firstname: 'Akinniran',
      lastname: 'Oke',
      // label: "Optional string that replaces customer email"
      metadata: {
         custom_fields: [
            {
                display_name: "Mobile Number",
                variable_name: "mobile_number",
                value: "+2348033905561"
            } 
         ]
      },
      callback: function(response){
          alert('success. transaction ref is ' + response.reference);

         $.ajax({
        type: "POST",
        url: "storepayment.do",
        data: {resp: response.reference},
        dataType: 'json',
       success: function (data, status) {
  
              }, 
		  error: function (xhr, desc, err) {
  		  console.log(xhr);
                  console.warn(xhr.responseText);
		  console.log("Desc: " + desc + "\nErr:" + err);
 		 }
   	 });    
        
      },
      onClose: function(){
          alert('window closed');
      }
    });
    handler.openIframe();
  }

 function payWithPaystack3(){
  

    var handler = PaystackPop.setup({
      key: 'pk_live_23dc49a6e1280a030a173b7bc3dea8596ff9d5c8',
      email: 'info@hremsoft.com',
      amount: 100000,
      ref: ''+Math.floor((Math.random() * 1000000000) + 1), // generates a pseudo-unique reference. Please replace with a reference you generated. Or remove the line entirely so our API will generate one for you
      firstname: 'Akinniran',
      lastname: 'Oke',
      // label: "Optional string that replaces customer email"
      metadata: {
         custom_fields: [
            {
                display_name: "Mobile Number",
                variable_name: "mobile_number",
                value: "+2348033905561"
            } 
         ]
      },
      callback: function(response){
          alert('success. transaction ref is ' + response.reference);

         $.ajax({
        type: "POST",
        url: "storepayment.do",
        data: {resp: response.reference},
        dataType: 'json',
       success: function (data, status) {
  
              }, 
		  error: function (xhr, desc, err) {
  		  console.log(xhr);
                  console.warn(xhr.responseText);
		  console.log("Desc: " + desc + "\nErr:" + err);
 		 }
   	 });    
        
      },
      onClose: function(){
          alert('window closed');
      }
    });
    handler.openIframe();
  }


 function payWithPaystack4(){
  

    var handler = PaystackPop.setup({
      key: 'pk_live_23dc49a6e1280a030a173b7bc3dea8596ff9d5c8',
      email: 'info@hremsoft.com',
      amount: 200000,
      ref: ''+Math.floor((Math.random() * 1000000000) + 1), // generates a pseudo-unique reference. Please replace with a reference you generated. Or remove the line entirely so our API will generate one for you
      firstname: 'Akinniran',
      lastname: 'Oke',
      // label: "Optional string that replaces customer email"
      metadata: {
         custom_fields: [
            {
                display_name: "Mobile Number",
                variable_name: "mobile_number",
                value: "+2348033905561"
            } 
         ]
      },
      callback: function(response){
          alert('success. transaction ref is ' + response.reference);

         $.ajax({
        type: "POST",
        url: "storepayment.do",
        data: {resp: response.reference},
        dataType: 'json',
       success: function (data, status) {
  
              }, 
		  error: function (xhr, desc, err) {
  		  console.log(xhr);
                  console.warn(xhr.responseText);
		  console.log("Desc: " + desc + "\nErr:" + err);
 		 }
   	 });    
        
      },
      onClose: function(){
          alert('window closed');
      }
    });
    handler.openIframe();
  }

 function payWithPaystack5(){
  

    var handler = PaystackPop.setup({
      key: 'pk_live_23dc49a6e1280a030a173b7bc3dea8596ff9d5c8',
      email: 'info@hremsoft.com',
      amount: 400000,
      ref: ''+Math.floor((Math.random() * 1000000000) + 1), // generates a pseudo-unique reference. Please replace with a reference you generated. Or remove the line entirely so our API will generate one for you
      firstname: 'Akinniran',
      lastname: 'Oke',
      // label: "Optional string that replaces customer email"
      metadata: {
         custom_fields: [
            {
                display_name: "Mobile Number",
                variable_name: "mobile_number",
                value: "+2348033905561"
            } 
         ]
      },
      callback: function(response){
          alert('success. transaction ref is ' + response.reference);

         $.ajax({
        type: "POST",
        url: "storepayment.do",
        data: {resp: response.reference},
        dataType: 'json',
       success: function (data, status) {
  
              }, 
		  error: function (xhr, desc, err) {
  		  console.log(xhr);
                  console.warn(xhr.responseText);
		  console.log("Desc: " + desc + "\nErr:" + err);
 		 }
   	 });    
        
      },
      onClose: function(){
          alert('window closed');
      }
    });
    handler.openIframe();
  }

 function payWithPaystack6(){
  

    var handler = PaystackPop.setup({
      key: 'pk_live_23dc49a6e1280a030a173b7bc3dea8596ff9d5c8',
      email: 'info@hremsoft.com',
      amount: 500000,
      ref: ''+Math.floor((Math.random() * 1000000000) + 1), // generates a pseudo-unique reference. Please replace with a reference you generated. Or remove the line entirely so our API will generate one for you
      firstname: 'Akinniran',
      lastname: 'Oke',
      // label: "Optional string that replaces customer email"
      metadata: {
         custom_fields: [
            {
                display_name: "Mobile Number",
                variable_name: "mobile_number",
                value: "+2348033905561"
            } 
         ]
      },
      callback: function(response){
          alert('success. transaction ref is ' + response.reference);

         $.ajax({
        type: "POST",
        url: "storepayment.do",
        data: {resp: response.reference},
        dataType: 'json',
       success: function (data, status) {
  
              }, 
		  error: function (xhr, desc, err) {
  		  console.log(xhr);
                  console.warn(xhr.responseText);
		  console.log("Desc: " + desc + "\nErr:" + err);
 		 }
   	 });    
        
      },
      onClose: function(){
          alert('window closed');
      }
    });
    handler.openIframe();
  }
</script>
