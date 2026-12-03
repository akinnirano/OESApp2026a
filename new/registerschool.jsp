<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%> 
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean" %>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<%@ taglib uri="http://struts.apache.org/tags-logic" prefix="logic" %>

<%@ page language="java" %>
<%@ page contentType="text/html" %>
<%@ page pageEncoding="utf-8" %>
<%@ page errorPage="" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, com.hremsoft.frameworkbusinesslogic.frameworkaction.nurse.*,
 com.hremsoft.cgfns.controller.formbean.*,
com.hremsoft.oes.*" %>


<!DOCTYPE html>
<html>
<head>
 <meta charset="utf-8">
 <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
 <meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Registration Page</title>

<link rel="stylesheet" href="<%=request.getContextPath() %>/bootstrap/css/bootstrap.min.css" >

<!-- CSS -->
        <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto:400,100,300,500">
  <!-- CSS -->
        <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto:400,100,300,500">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/assets/font-awesome/css/font-awesome.min.css">
		<link rel="stylesheet" href="<%=request.getContextPath() %>/assets/css/form-elements.css">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/assets/css/style.css">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/bootstrap/styleform.css">
            <script src="<%=request.getContextPath() %>/bootstrap/formscript.js"></script>



        <!-- HTML5 Shim and Respond.js IE8 support of HTML5 elements and media queries -->
        <!-- WARNING: Respond.js doesn't work if you view the page via file:// -->
        <!--[if lt IE 9]>
            <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
            <script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
        <![endif]-->
<script src='https://www.google.com/recaptcha/api.js'></script>
   <script src="<%=request.getContextPath() %>/bootstrap/1289124521.js" type="text/javascript"></script>
 <script type="text/javascript" src="js/jquery-1.7.1.min.js"></script>
     <script type="text/javascript" src="js/jquery-ui-1.8.16.custom.min.js"></script>
     <script type="text/javascript" src="js/jquery-ui-timepicker-addon.js"></script>
     <script type="text/javascript" src="js/jquery-ui-sliderAccess.js"></script>
     <script type="text/javascript">
     $(function(){
         $( "#datepicker" ).datetimepicker();
     });
     </script>


<style>
#footer {
  height: 100px;
  background-color: #f5f5f5;
  font: 12
}


</style>
<script>
function validateFormOnSubmit1(theForm) {
var reason = "";
var channel= document.getElementById("schoolname");
if(channel.value  == "" ){ alert('Please enter your school name. '); return false; } 
var title= document.getElementById("title");
if(title.value  == "" ){ alert('Please enter your Principal Title. '); return false; }  

var firstName= document.getElementById("firstname");
if(firstName.value  == "" ){ alert('Please enter your FirstName. '); return false; }  
var lastName= document.getElementById("lastname");
var codeschool= document.getElementById("codeschool");
if(codeschool.value  == "" ){ alert('Please enter your codeschool. '); return false; }  

var phone= document.getElementById("phone");
if(phone.value  == "" ){ alert('Please enter your phone. '); return false; }  

var principalname= document.getElementById("principalname");
if(principalname.value  == "" ){ alert('Please enter your principal name. '); return false; }  

var email= document.getElementById("email");
var nextofkin= document.getElementById("nextofkin");
var relationship= document.getElementById("relationship");
var username= document.getElementById("username");

var password= document.getElementById("password");
var passwordAgain= document.getElementById("passwordAgain");


if(preferredprogram.value  == "" ){ alert('Please enter your preferred program. '); return false; }  
if(title.value  == "" ){ alert('Please enter your title. '); return false; }  
if(placeofbirth.value  == "" ){ alert('Please enter your place of birth. '); return false; }  
if(email.value  == "" ){ alert('Please enter your email '); return false; }  
if(phonenumber.value  == "" ){ alert('Please enter your phonenumber'); return false; }  
if(type.value  == "" ){ alert('Please enter your nextofkin'); return false; }  
if(username.value  == "" ){ alert('Please enter your username'); return false; }  
if(password.value  == "" ){ alert('Please enter your password'); return false; }  
if(passwordAgain.value  == "" ){ alert('Please enter your passwordAgain'); return false; }  

	
var phone= document.getElementById ("phone");if(phone.value  == "" ){ alert('Please enter your Phone. '); return false; }  
var email= document.getElementById ("email");if(email.value  == "" )  { alert('Please enter your Email');  return false;    }   

var upe= document.getElementById ("form-agree0");
  
var mee= document.getElementById ("form-agree1");

       if( (upe.checked == false)  ){ 
alert('Please you must be in agreement to move on. '); return false; 
} else{ 
document.forms[0].action = "addqaschoolaction.do?method=execute";  
document.forms[0].submit();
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
 DBFrameworkGeneralLogin report3 = new DBFrameworkGeneralLogin();
//Collection bankvalue = report22.getAllBankInfo();

 

//Iterator bankv = null;
//if (null != bankvalue ){
//             bankv = bankvalue.iterator();
 //      }

%>

</head>
 
<body>
<br/><br/>

        	
            <div class="inner-bg">
                <div class="container">
                     
                       <div class="form-top" bgcolor="blue">
                        		<div class="form-top-left">
                         			<a href=""><img src="<%=request.getContextPath() %>/bootstrap/logo/coat-of-arms.jpg" width="100" /></a><br/>
                        		</div>
                                        
                        		<div class="form-top-right" >
                        		<font size="3"><a href="http://oeqalagos.com">Home</a></font>	<a href="gview.do"><i class="fa fa-sign-in"></i><br/></a>
                        		</div>
                        		<div  align="right">
                                     <font size="3">Login</font></div>

                      </div>
               <div class="form-top">
		            <div class="form-bottom"><div align="center"><h3><font>Registration Form &nbsp;</font></h3></div> </div>

				  
                  <html:form action ="addqaschoolaction.do" method ="Post" enctype="multipart/form-data" onsubmit="return validateFormOnSubmit1(this);" styleId="bodybag" >
                            <table border="0"cellpadding="3" cellspacing="" bgcolor='' >

                           <div align="center"><h2 id="heading">Sign Up Your School/User Account</h2>
                <p>Fill all form field and Login for next step (You will be validated.)</p>
 <ul id="progressbar">
                        <li class="active" id="account"><strong>School Info</strong></li>
                        <li  class="active" id="personal"><strong>School Contact and other Information</strong></li>
                        <li  class="active" id="payment"><strong>Principal Details with School Logo</strong></li>
                        <li id="confirm"><strong>Finish</strong></li>
                    </ul><br/></div>
  <div class="row">
 <div class="col"><div class="form-group  col-md-10">
    <label for="exampleInputPassword1">School Name:</label>

<span class="input-group-append">
    <input type="text" id="schoolname" name="schoolname" class="form-control" placeholder="Enter School Name">
                <!-- button class="btn btn-outline-secondary border-left-0 border" type="button">
<i class="fa fa-user"></i>                </button -->
              </span>
  </div></div>
   <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1"></label>
  </div></div>
  </div>
                           
                           <div class="row">
 <div class="col"><div class="form-group  col-md-10">
    <label for="exampleInputPassword1">Ownership Type:</label>

<span class="input-group-append">
    <select type="text" name="schooltype" class="form-control" id="schooltype" placeholder="">
      <option value="Government">Regular - Government</option>
      <option value="Private">Regular - Private</option>
</select>
                <!-- button class="btn btn-outline-secondary border-left-0 border" type="button">
<i class="fa fa-user"></i>                </button -->
              </span>
  </div></div>
   <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1"></label>
  </div></div>
  </div>
     

          <div class="row">
 <div class="col"><div class="form-group  col-md-10">
    <label for="exampleInputPassword1">School Mode of Work:</label>

  <select type="text" name="schoolid" class="form-control" id="schooltype" placeholder="">
      <option value="Government">Day School</option>
      <option value="Boarding">Boarding School</option>
      <option value="Day & Boarding">Day & Boarding School</option>
</select>    <input type="hidden" name="project" class="form-control"  value="yes">

  </div></div>
  
   <div class="col">   <div class="form-group col-md-10">
      <label for="exampleInputPassword1">Type:</label>

<span class="input-group-append">
     <select type="text" class="form-control" name="type" >
                                                  <option value="PRE-PRIMARY">Pre-Primary Education </option>
                                                  <option value="LOWER PRIMARY">Lower Primary Education </option>
                                                  <option value="UPPER PRIMARY">Upper Primary Education </option>
                                                       <option value="JSS">JSS Education</option>
                                                       <option value="SSS">SSS Education</option>
                                                       <option value="University">University Education</option>
                                                       <option value="College of Education">College of Education</option>
                                                       <option value="Polytechnic">Polytechnic Education</option>

                                                       <option value="BUSINESS">Others</option>
                                                                                        </select>
                <!-- button class="btn btn-outline-secondary border-left-0 border" type="button">
<i class="fa fa-user"></i>                </button -->
              </span>
  </div></div>
  </div>
     

  
<div>
  <b> <font color="blue">School Contact Information </font> </b>
    <hr/>    
  </div>
  <div class="row">
  <div class="col">   <div class="form-group col-md-10">    
  <label for="exampleInputPassword1">School Email:</label>
    <input type="text" name="email1"  class="form-control" id="email1" placeholder="School Email">
  </div></div>
  
  <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1">School Website:</label>
    <input type="text" name="website"  class="form-control" id="website" placeholder="School Website">
  </div></div>
  </div>
  
  <div class="row">
  <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1">School Code:</label>
    <input type="text" name="codeschool"  class="form-control" id="codeschool" placeholder="Type your school acronym">
  </div></div> 

	<div class="col">     <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1">Staff Population:</label>
    <input type="text" name="noofstaffs"  class="form-control" id="noofstaffs" placeholder="No of Staff">
  </div></div> </div>  
  </div>
 <div class="row">
  <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1">Latitude:</label>
    <input type="text" name="latitude"  class="form-control" id="latitude" placeholder="Latitude">
  </div></div> 

	<div class="col">     <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1">Longtitude:</label>
    <input type="text" name="longtitude"  class="form-control" id="longtitude" placeholder="Longtitude">
  </div></div> </div>  
  </div>
  <div class="row form-bottom1">
   
    <div class="col"><div class="form-group  col-md-10">
    <label for="exampleInputPassword1">Phone:</label>
    <input type="text" name="phone"  id="phone"  class="form-control"  placeholder="Phone No">
  </div></div><div class="col"><div class="form-group  col-md-10">
    <label for="exampleInputEmail1">Email address</label>
    <input type="email" name="email" id="email"  class="form-control"  placeholder="Email">
    <small id="emailHelp" class="form-text text-muted">We'll never share your email with anyone else.</small>
  </div></div></div>
	 <div>
	
	 <div class="row">
<div class="col"> <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1">Year of Establishment:</label>
     <input type="date"  name="yearofestablishment"  class="form-control" id="datepicker" placeholder="Year of Establishment">

  </div>
</div></div><div class="col">
<div class="form-group  col-md-10">
    <label for="formGroupExampleInput2">Select Country (with states):</label>
    <html:select styleClass="form-control" property ="countryName" styleId="country" ></html:select>
  </div></div>
    </div>
 
 <div class="row">
     <div class="col"><div class="form-group  col-md-10">
    <label for="formGroupExampleInput2">Select State (with Local Government):</label>
<html:select styleClass="form-control" property ="stateName" styleId="state" ></html:select></div>
</div>  <div class="col"><div class="form-group  col-md-10">
<label for="cars">Choose a Local Government:</label>
<select  name="lga" id="lga">
  <optgroup label="Abuja">
    <option value="Abaji">Abaji</option>
    <option value="Abuja Municipal Area Council">Abuja Municipal Area Council</option>
    <option value="Bwari">Bwari</option>
    <option value="Gwagwalada">Gwagwalada</option>
    <option value="Kuje">Kuje</option>
    <option value="Kwali">Kwali</option>
    

  </optgroup>
<optgroup label="Lagos">
    <option value="Agege">Agege</option>
    <option value="Ajeromi Ifelodun">Ajeromi-Ifelodun</option>
    <option value="Alimosho">Alimosho</option>
    <option value="Amuwo Odofin">Amuwo-Odofin</option>
    <option value="Apapa">Apapa</option>
    <option value="Badagry">Badagry</option>
    <option value="Epe">Epe</option>
    <option value="Eti Osa">Eti-Osa</option>
    <option value="Ibeju Lekki">Ibeju/Lekki</option>
    <option value="Ifako Ijaiye">Ifako Ijaiye</option>
    <option value="Ikeja">Ikeja</option>
    <option value="Ikorodu">Ikorodu</option>
    <option value="Kosofe">Kosofe</option>
    <option value="Lagos Island">Lagos Island</option>
    <option value="Lagos Mainland">Lagos Mainland</option>
    <option value="Mushin">Mushin</option>
    <option value="Ojo">Ojo</option>
    <option value="Oshodi Isolo">Oshodi Isolo</option>
    <option value="Shomolu">Shomolu</option>
    <option value="Surulere">Surulere</option>

  </optgroup>
<optgroup label="Ogun">
    <option value="Ifo">Ifo</option>
    <option value="Ado-Odo/Ota">Ado-Odo/Ota</option>
    <option value="Ijebu North">Ijebu North</option>
    <option value="Shagamu">Shagamu</option>
    <option value="Abeokuta South">Abeokuta South</option>
    <option value="Obafemi-Owode">Obafemi-Owode</option>
    <option value="Abeokuta North">Abeokuta North</option>
    <option value="Egbado North">Egbado North</option>
    <option value="Egbado South">Egbado South</option>
    <option value="Ijebu Ode">Ijebu Ode</option>
    <option value="Ijebu East">Ijebu East</option>
    <option value="Ipokia">Ipokia</option>    
    <option value="Odogbolu">Odogbolu</option>
    <option value="Ikenne">Ikenne</option>
    <option value="Odeda">Odeda</option>
    <option value="Imeko Afon">Imeko Afon</option>
    <option value="Ogun Waterside">Ogun Waterside</option>
    <option value="Ijebu North East">Ijebu North East</option>
    <option value="Remo North">Remo North</option>
    <option value="Ewekoro">Ewekoro</option> 

  </optgroup>
<optgroup label="Oyo">
    <option value="Afijio">Afijio</option>
    <option value="Akinyele">Akinyele</option>
    <option value="Egbeda">Egbeda</option>
    <option value="Ibadan North">Ibadan North</option>
    <option value="Ibadan North-East">Ibadan North-east</option>
    <option value="Ibadan North-West">Ibadan North-West</option>
    <option value="Ibadan South-West">Ibadan South-West</option>
    <option value="Ibadan South-East">Ibadan South-East</option>
    <option value="Ibarapa Central">Ibarapa Central</option>
    <option value="Ibarapa East">Ibarapa East</option>
    <option value="Ibarapa North">Ibarapa North</option>    
    <option value="Ido">Ido</option>
    <option value="Irepo">Irepo</option>
    <option value="Iseyin">Iseyin</option>
    <option value="Kajola">Kajola</option>
    <option value="Lagelu">Lagelu</option>
    <option value="Ogbomosho North">Ogbomosho North</option>
    <option value="Ogbomosho South">Ogbomosho South</option>
    <option value="Oyo West">Oyo West</option>
    <option value="Oyo East">Oyo East</option>    
    <option value="Atisbo">Atisbo</option> 
    <option value="Atiba">Atiba</option>
    <option value="Saki West">Saki West</option>
    <option value="Saki East">Saki East</option>
    <option value="Itesiwaju">Itesiwaju</option>
    <option value="Iwajowa">Iwajowa</option>
    <option value="Olorunsogo">Olorunsogo</option>
    <option value="Oluyole">Oluyole</option>
    <option value="Ogo oluwa">Ogo oluwa</option>
    <option value="Surulere">Surulere</option>
    <option value="Orelope">Orelope</option>
    <option value="Ori Ire">Ori Ire</option>
    <option value="Ona Ara">Ona Ara</option>
      

  </optgroup>

</select></div></div>
</div>
  <div>
  <b> Principal/Headmaster Personal Information  </b>
    <hr/>    
  </div>       
   
<div class="row">

 <div class="col"><div class="form-group  col-md-10">
    <label for="exampleInputPassword1">Full Name:</label>
    <input type="text" name="principalname" class="form-control" id="firstname" placeholder="First Name & Surname">
  </div></div>
  
      <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1">Email:</label>
    <input type="text" name="principalemail"  class="form-control" id="principalemail" placeholder="Email">
  </div></div></div>
<div class="row">

 <div class="col"><div class="form-group  col-md-10">
    <label for="formGroupExampleInput2">School Address</label>
    <input type="text" name="street" class="form-control" id="formGroupExampleInput22" placeholder="Address">
  </div></div>
   <div class="col">   <div class="form-group  col-md-5">
    <label for="formGroupExampleInput1">Sex</label>
<select name="gender" class="form-control" id="exampleFormControlSelect1301">
      <option value="Male">Male</option>
    <option value="Female">Female</option>
   
    </select>
  </div> 
</div>
</div>
<div>
  <b> Next Of KIN Information   </b>
  <hr/>    
 </div>  
    <div class="row">

	<div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1">Emergency Contact:</label>
    <input type="text" name="nextofkin"  class="form-control" id="nextofkin" placeholder="Next of Kin">
	 </div></div>
	<div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1">Relationship:</label>
	<input type="text" name="relationship"  class="form-control" id="relationship" placeholder="Relationship">
	 </div></div></div>
	 
	 <div class="row">
	 <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1">Phone No:</label>
	<input type="text" name="phonenumber"  class="form-control" id="phonenumber" placeholder="Phone Number">
  </div></div>
    <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1">School Logo (Not Important but Good for Branding):</label>
	<html:file  property="passport"  />
	 </div></div></div>

 <div class="row">
<div class="form-group col-md-12" > 


    
                         
                         <div class="form-group col-md-12" >
    

  <div>
  <b> Applicaton Portal Access Information  </b>
  <hr/>    
 </div>
      <div class="row">
	 <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1">Username:</label>
	<html:text styleClass="teamNoticeBox" property="username" styleId="username" />
  </div></div>
    <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1"></label>
  </div></div> 
  </div>
   <div class="row">
	 <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1">Password:</label>
	<html:password styleClass="teamNoticeBox"  property="password" styleId="password" />
  </div></div>
    <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1"></label>
  </div></div> 
  </div>
   <div class="row">
	 <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1">Password:</label>
	<html:password styleClass="teamNoticeBox" property="passwordAgain" styleId="passwordAgain" />
  </div></div>
    <div class="col">   <div class="form-group col-md-10">
    <label for="exampleInputPassword1"></label>
  </div></div> 
  </div>       


<div class="form-group col-md-12" >
 <div align="center"> <a href="https://misteducare.com/t_and_c.html"  target="_blank" />Read Agreement</a><br/><br/>
<input type="radio" name="agreement"    id="form-agree0" />Agree
<input type="radio" name="agreement"    id="form-agree1" />Disagree
                                             
                              </div>
             <div class="g-recaptcha" data-sitekey="6Ld5GwcUAAAAAAZL8kRk8vo95RuX27HJ3deJaeFF"></div><br/>   
<br/>
  <a href="javascript:validateFormOnSubmit1(this);" ><button type="submit" class="btn btn-primary">Submit</button></a>
</div></div>

           </html:form>
		                    </div>
                           
                        </div>
                    </div>
                  
                </div>
<br/><br/>

<!-- Footer -->

	<!-- ./Footer -->
  <div id="footer">
		<div class="container">
	                <div>
				<div class="col-xs-12 col-sm-12 col-md-12 mt-2 mt-sm-5">
					<ul class="list-unstyled list-inline social text-center">
						<li class="list-inline-item"><a href=""><i class="fa fa-bank"></i>Home</a></li>
						<li class="list-inline-item"><a href=""><i class="fa fa-user"></i>Login</a></li>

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
					<p align="center">&copy All right Reversed.<a class="ml-2" href="" target="_blank">OEQA Federal </a>
				</div>
				</hr>
			</div>	
	 </div></div>

            </div>

            
      

   


 <!-- Javascript -->
<script src="https://code.jquery.com/jquery-3.2.1.slim.min.js" integrity="sha384-KJ3o2DKtIkvYIK3UENzmM7KCkRr/rE9/Qpg6aAZGJwFDMVNA/GpGFF93hXpG5KkN" crossorigin="anonymous"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.12.9/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>
        <script type="text/javascript" src="https://code.jquery.com/jquery-2.1.4.min.js"></script>

        <script src="<%= request.getContextPath() %>/assets/js/jquery.backstretch.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/js/scripts.js"></script>
        
        <!--[if lt IE 10]>
            <script src="assets/js/placeholder.js"></script>
        <![endif]-->

<script language="javascript">
populateCountries("country", "state");
 </script>


<script type="text/javascript">

function validateAndPay1(){
      var email = document.getElementById('email').value;
      if(!simpleValidEmail(email)){
        alert("Please provide a valid email");
        return;
      }
    
      
      // We are not validating firstname and lastname
      var firstname = document.getElementById('firstname').value;
      var lastname  = document.getElementById('lastname').value;
          var phone=document.getElementById("phone").value;

      payWithPaystack2(email, firstname, lastname, phone);
    }

function validateAndPay(){
      var email = document.getElementById('email').value;
      if(!simpleValidEmail(email)){
        alert("Please provide a valid email");
        return;
      }
    
      
      // We are not validating firstname and lastname
      var firstname = document.getElementById('firstname').value;
      var lastname  = document.getElementById('lastname').value;
          var phone=document.getElementById("phone").value;

      payWithPaystack1(email, firstname, lastname, phone);
    }


 function simpleValidEmail( email ) {
      return email.length < 256 && /^[^@]+@[^@]+[A-Za-z0-9]{2,}\.[^@]+[A-Za-z0-9]{2,}$/.test(email);
    };


$(document).ready(function() {
    $("#email").focusout(function() {
 var email = document.getElementById('email').value;
 var lastname = document.getElementById('lastname').value;

 var firstname = document.getElementById('firstname').value;
$.ajax({
        type: "POST",
        url: "createuser.do",
        data: {email: email, lastname: lastname, firstname: firstname},
        dataType: 'json',
       success: function (data, status) {
             
      $.each(data, function( index, value ) {
                                  count = count +1;
                              
                 });
              }, 
		  error: function (xhr, desc, err) {
  		  console.log(xhr);
                  console.warn(xhr.responseText);
		  console.log("Desc: " + desc + "\nErr:" + err);
 		 }
   	 });    
	});
});

$(document).ready(function() {
    $('#exampleFormControlSelect121').on('change', function() {
    alert( $(this).find(":selected").val());
$("#pickup").text("Please, visit the bank you order from to collect your Preferred Card.");

});

});


$(function() {
    $('#row_dim').hide(); 
    $('#type').change(function(){
        if($('#type').val() == 'parcel') {
            $('#row_dim').show(); 
        } else {
            $('#row_dim').hide(); 
        } 
    });
});

</script>
       
<script>
<%
  HttpSession session1 = request.getSession();
// Contacts contact = (Contacts)session1.getAttribute("contact");

%>

 function payWithPaystack1(email, firstname, lastname, phone){

      var handler = PaystackPop.setup({
      key: 'pk_live_23dc49a6e1280a030a173b7bc3dea8596ff9d5c8',
      email: email,
      amount: 1500,
      ref: ''+Math.floor((Math.random() * 1000000000) + 1), // generates a pseudo-unique reference. Please replace with a reference you generated. Or remove the line entirely so our API will generate one for you
      firstname: firstname,
      lastname: lastname,
      // label: "Optional string that replaces customer email"
      metadata: {
         custom_fields: [
            {
                display_name: "Mobile Number",
                variable_name: "mobile_number",
                value: phone
            } 
         ]
      },
      callback: function(response){
          alert('success. transaction ref is ' + response.reference + '. You may now complete your registration. ');
      var firstname = document.getElementById('firstname').value;
      var lastname  = document.getElementById('lastname').value;
      var email  = document.getElementById('email').value;
var phone  = document.getElementById('phone').value;
           //window.location = "http://app.earnretail.com/earnretail/storepayment.do?reference=" + response.reference+"&firstname="+firstname+"&lastname="+lastname+"&email="+email+"&fee="+"15000"+"&phone="+phone;
 
        
      },
      onClose: function(){
          alert('window closed');
      }
    });
    handler.openIframe();
  }


function payWithPaystack2(email, firstname, lastname, phone){

      var handler = PaystackPop.setup({
      key: 'pk_live_23dc49a6e1280a030a173b7bc3dea8596ff9d5c8',
      email: email,
      amount: 3000,
      ref: ''+Math.floor((Math.random() * 1000000000) + 1), // generates a pseudo-unique reference. Please replace with a reference you generated. Or remove the line entirely so our API will generate one for you
      firstname: firstname,
      lastname: lastname,
      // label: "Optional string that replaces customer email"
      metadata: {
         custom_fields: [
            {
                display_name: "Mobile Number",
                variable_name: "mobile_number",
                value: phone
            } 
         ]
      },
      callback: function(response){
          alert('success. transaction ref is ' + response.reference +'. You may now complete your registration. ');
      var firstname = document.getElementById('firstname').value;
      var lastname  = document.getElementById('lastname').value;
      var email  = document.getElementById('email').value;
var phone  = document.getElementById('phone').value;
           //window.location = "http://application.misteducare.com/mistglobal/storepayment.do?reference=" + response.reference+"&firstname="+firstname+"&lastname="+lastname+"&email="+email+"&fee="+"30000"+"&phone="+phone;
 
        
      },
      onClose: function(){
          alert('window closed');
      }
    });
    handler.openIframe();
  }

  function payWithPaystack(){


    var handler = PaystackPop.setup({
      key: 'pk_live_23dc49a6e1280a030a173b7bc3dea8596ff9d5c8',
      email: '<c:out value = "${contact.email}"/>',
      amount: 1000,
      ref: ''+Math.floor((Math.random() * 1000000000) + 1), // generates a pseudo-unique reference. Please replace with a reference you generated. Or remove the line entirely so our API will generate one for you
      firstname: '<c:out value = "${contact.firstName}"/>',
      lastname: '<c:out value = "${contact.lastName}"/>',
      // label: "Optional string that replaces customer email"
      metadata: {
         custom_fields: [
            {
                display_name: "Mobile Number", 
                variable_name: "mobile_number",
                value: "+"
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

$('#prebank').on('change', function() {
     var bankname = this.value;
     if(bankname === "United Bank of Africa"){
    document.getElementById('master').style.display = 'none';
    document.getElementById('visa').style.display = 'none';
    document.getElementById('both').style.display = '';
 }

if(bankname === "Zenith Bank"){
    document.getElementById('master').style.display = 'none';
    document.getElementById('visa').style.display = 'none';
    document.getElementById('both').style.display = '';
 }

if(bankname === "First Bank"){
    document.getElementById('master').style.display = 'none';
    document.getElementById('visa').style.display = '';
    document.getElementById('both').style.display = 'none';
 }

});
$('#askquestion1').on('change', function() {
     var yes = this.value;
     if(yes== 2){
    document.getElementById('kyc').style.display = '';
  }
  if(yes== 1){
    document.getElementById('kyc').style.display = 'none';
  }
});

$('#askquestion2').on('change', function() {
     var yes = this.value;
     if(yes== 2){
     document.getElementById('kyc').style.display = '';
 }
 if(yes== 1){
    document.getElementById('kyc').style.display = 'none';
  }
});
$('#askquestion3').on('change', function() {
     var yes = this.value;
     if(yes== 2){
      document.getElementById('kyc').style.display = '';
 }
 if(yes== 1){
    document.getElementById('kyc').style.display = 'none';
  }
});
  
$('#paymenttype').on('change', function() {
     var paymentty = this.value;
    //  alert("We are not receiving payment yet. We will revert back to you shortly, however, kindly please submit your form.");
     if( paymentty === "Payment At The Bank" ){
    document.getElementById('paybank').style.display = '';
    document.getElementById('paydirect').style.display = 'none';
    document.getElementById('payonline').style.display = 'none';

  }
    if( paymentty === "Online Payment" ){
    document.getElementById('paybank').style.display = 'none';
    document.getElementById('paydirect').style.display = 'none';
    document.getElementById('payonline').style.display = '';

  }
    if( paymentty === "Direct Transfer" ){
    document.getElementById('paybank').style.display = 'none';
    document.getElementById('paydirect').style.display = '';
    document.getElementById('payonline').style.display = 'none';

  }
});



</script>

<!-- script>
var country_arr = new Array("Nigeria");

// States
var s_a = new Array();
s_a[0]="";

s_a[1]="Abia|Abuja Federal Capital Territory|Adamawa|Akwa Ibom|Anambra|Bauchi|Bayelsa|Benue|Borno|Cross River|Delta|Ebonyi|Edo|Ekiti|Enugu|Gombe|Imo|Jigawa|Kaduna|Kano|Katsina|Kebbi|Kogi|Kwara|Lagos|Nassarawa|Niger|Ogun|Ondo|Osun|Oyo|Plateau|Rivers|Sokoto|Taraba|Yobe|Zamfara";



function populateStates( countryElementId, stateElementId ){
	
	var selectedCountryIndex = document.getElementById( countryElementId ).selectedIndex;

	var stateElement = document.getElementById( stateElementId );
	
	stateElement.length=0;	// Fixed by Julian Woods
	stateElement.options[0] = new Option('Select State','');
	stateElement.selectedIndex = 0;
	
	var state_arr = s_a[selectedCountryIndex].split("|");
	
	for (var i=0; i<state_arr.length; i++) {
		stateElement.options[stateElement.length] = new Option(state_arr[i],state_arr[i]);
	}
}

function populateCountries(countryElementId, stateElementId){
	// given the id of the <select> tag as function argument, it inserts <option> tags
	var countryElement = document.getElementById(countryElementId);
	countryElement.length=0;
	countryElement.options[0] = new Option('Select Country','-1');
	countryElement.selectedIndex = 0;
	for (var i=0; i<country_arr.length; i++) {
		countryElement.options[countryElement.length] = new Option(country_arr[i],country_arr[i]);
	}

	// Assigned all countries. Now assign event listener for the states.

	if( stateElementId ){
		countryElement.onchange = function(){
			populateStates( countryElementId, stateElementId );
		};
	}
}
</script -->
 

  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>
</html>
