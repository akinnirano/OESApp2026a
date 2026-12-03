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

            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.13.0/css/all.min.css">


        <!-- HTML5 Shim and Respond.js IE8 support of HTML5 elements and media queries -->
        <!-- WARNING: Respond.js doesn't work if you view the page via file:// -->
        <!--[if lt IE 9]>
            <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
            <script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
        <![endif]-->
<script src='https://www.google.com/recaptcha/api.js'></script>
   <script src="<%=request.getContextPath() %>/bootstrap/1289124521.js" type="text/javascript"></script>



<style>
#footer {
  height: 100px;
  background-color: #f5f5f5;
  font: 12
}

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

if(!isNaN(codeschool.value)){
 alert("Ensure the Acronym or Code is not a a number. E.g Lagos High School can be LHS");
}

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

%>

</head>
 
<body>
<br/><br/>

        	
            <div class="inner-bg">
                <div class="container">
                     
                       <div class="form-top" bgcolor="blue">
                        		<div class="form-top-left">
                         			<a href=""><img src="<%=request.getContextPath() %>/images/logo.png" width="60" /></a><br/>
                        		</div>
                                        
                        		<!-- div class="form-top-right" >
                        		<font size="3"><a href="http://oes.com.ng">Home</a></font>	<a href="gview.do"><i class="fa fa-sign-in"></i><br/></a>
                        		</div -->
                        		<div  align="right">
                              <a href="http://applications.oes.com.ng/OESWebApp/"><font size="3">Login</font></a></div>

                      </div>
               <div class="form-top">

				  
                  <html:form action ="addqaschoolaction.do" method ="Post" enctype="multipart/form-data" onsubmit="return validateFormOnSubmit1(this);" styleId="bodybag"  >
                            <table border="0"cellpadding="3" cellspacing="" bgcolor='' >

                           <div align="center"><h3 id="heading">Sign Up Your School/User Account</h3></div>

  

    <div class="col-md-6">
      <label for="inputEmail4" class="form-label"><font color="red" ><sup>**</sup></font><font color="black"><b>Name of School</b></font></label>
      <input type="text" class="form-control" id="schoolname" name="schoolname" required>
    </div>
 


   <input type="hidden" name="project" class="form-control"  value="yes">
    </div>
    <div class="col-12">
      <label for="inputAddress" class="form-label"><font color="black"><b>Type:</b></font></label>
      <select type="text" class="form-control" name="type" >
        <option value="PRE-PRIMARY">Pre-Primary Education </option>
        <option value="LOWER PRIMARY">Lower Primary Education </option>
        <option value="UPPER PRIMARY">Upper Primary Education </option>
             <option value="JSS">JSS Education</option>
             <option value="SSS">SSS Education</option>
             <option value="PRIMARY">Primary Education</option>
             <option value="SECONDARY">JSS & SSS Education</option>
             <option value="UNIVERSITY">University Education</option>
             <option value="COLLEGE OF EDUCATION">College of Education</option>
             <option value="POLYTECHNIC">Polytechnic Education</option>

             <option value="BUSINESS">Others/Training/Coaching</option>
                                              </select>    </div>

                           
  <div class="row">
 <div class="col-auto"><div class="form-group">
    <label for="exampleInputPassword1">Ownership Type:</label>

<span class="input-group-append">
    <select type="text" name="schooltype" class="form-control" id="schooltype" placeholder="">
      <option value="Government">Regular - Government</option>
      <option value="Private">Regular - Private</option>
</select></span>
  </div></div>
   <div class="col-auto">   <div class="form-group">
    <label for="exampleInputPassword1"></label>
  </div></div>
  </div>
     

     

  
<div>
  <b> <font color="blue"><font color="black">School Contact Information </font> </b>
    <hr/>    
  </div>
  <div class="col-md-6">
    <label for="exampleInputPassword1"><font color="black"><b>School Email:</b></font></label>
    <input type="text" name="email"  class="form-control" id="email1" placeholder="" required>
  </div>  
  <div class="col-md-6">
    <label for="exampleInputPassword1"><font color="black"><b>School Website:</b></font></label>
    <input type="text" name="website"  class="form-control" id="website" placeholder="">
  </div>
  <div class="col-md-6">
    <label for="exampleInputPassword1"><font color="red" ><sup>**</sup></font><font color="black"><b>School Code:</b></font></label>
    <input type="text" name="codeschool"  id="codeschool" class="form-control" id="codeschool" placeholder="Type your school acronym to avoid getting NA_OES Acronym" required>
  </div> 
  <div class="col-md-6">
    <label for="exampleInputPassword1"><font color="black"><b>No of Staff:</b></font></label>
    <input type="text" name="noofstaffs"  class="form-control" id="noofstaffs" placeholder="No of Staff">
  </div> 
  <div class="col-md-6">
    <label for="exampleInputPassword1"><font color="black"><b>Phone:</b></font></label>
    <input type="text" name="phone" id="phone" id="phone"  class="form-control"  placeholder="Phone No">
    <input type="hidden" name="rolename"  value="Administrator"  class="form-control"  >
  </div> 
  <div class="row form-bottom1">
   
    <div class="col-auto"><div class="form-group">
  </div></div><div class="col-auto"><div class="form-group">
  </div></div></div>
	 <div>
	
	 <div class="row">
<div class="col-auto"> <div class="col-auto">   <div class="form-group">
    <label for="exampleInputPassword1">Year of Establishment:</label>
     <input type="date"  name="yearofestablishment"  class="form-control" id="datepicker" placeholder="Year of Establishment">

  </div>
</div></div>
<div class="col-auto">
<div class="form-group">
    <label for="formGroupExampleInput2">Select Country (with states):</label>
    <html:select styleClass="form-control" property ="countryName" styleId="country" ></html:select>
  </div></div>
    </div>
 
 <iv class="row">
     <div class="col-auto"><div class="form-group">
    <label for="formGroupExampleInput2">Select State (with Local Government):</label>
<html:select styleClass="form-control" property ="stateName" styleId="state" ></html:select></div>
</div>  <div class="col-auto"><div class="form-group">
<label for="cars">Choose a Local Government:</label>
<select  name="lga" id="lga" required>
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

 <optgroup label="Jigawa">		
<option value="Auyo">Auyo</option>		
<option value="Babura">Babura</option>		
<option value="Biriniwa">Biriniwa</option>		
<option value="Birnin Kudu">Birnin Kudu</option>		
<option value="Buji">Buji</option>		
<option value="Dutse">Dutse</option>		
<option value="Gagarawa">Gagarawa</option>		
<option value="Garki">Garki</option>		
<option value="Gumel">Gumel</option>		
<option value="Guri">Guri</option>		
<option value="Gwaram">Gwaram</option>		
<option value="Gwiwa">Gwiwa</option>		
<option value="Hadejia">Hadejia</option>		
<option value="Jahun">Jahun</option>		
<option value="Kafin Kausa">Kafin Kausa</option>		
<option value="Kaugama">Kaugama</option>		
<option value="Kazaure">Kazaure</option>		
<option value="Kiri Kasama">Kiri Kasama</option>		
<option value="Kiyawa">Kiyawa</option>		
<option value="Maigatari">Maigatari</option>		
<option value="Malam Madori">Malam Madori</option>		
<option value="Miga">Miga</option>		
<option value="Ringim">Ringim</option>		
<option value="Roni">Roni</option>		
<option value="Sule Tankarkar">Sule Tankarkar</option>		
<option value="Taura">Taura</option>		
<option value="Yankwashi">Yankwashi</option>		
  </optgroup>		
		
		
 <optgroup label="Kaduna">		
<option value="Birnin Gwari">Birnin Gwari</option>		
<option value="Chikun">Chikun</option>		
<option value="Giwa">Giwa</option>		
<option value="Igabi">Igabi</option>		
<option value="Ikara">Ikara</option>		
<option value="Jaba">Jaba</option>		
<option value="Jema'a">Jema'a</option>		
<option value="Kachia">Kachia</option>		
<option value="Kaduna North">Kaduna North</option>		
<option value="Kaduna South">Kaduna South</option>		
<option value="Kagarko">Kagarko</option>		
<option value="Kajuru">Kajuru</option>		
<option value="Kauru">Kauru</option>		
<option value="Kubau">Kubau</option>		
<option value="Kudan">Kudan</option>		
<option value="Lere">Lere</option>		
<option value="Makarf">Makarf</option>		
<option value="Sabon Gari">Sabon Gari</option>		
<option value="Sanga">Sanga</option>		
<option value="Soba">Soba</option>		
<option value="Zangon Kataf">Zangon Kataf</option>		
<option value="Zaria">Zaria</option>		
	  </optgroup>	
		
 <optgroup label="Kano">		
<option value="Ajingi">Ajingi</option>		
<option value="Albasu">Albasu</option>		
<option value="Bagwai">Bagwai</option>		
<option value="Bebeji">Bebeji</option>		
<option value="Bichi">Bichi</option>		
<option value="Bunkure">Bunkure</option>		
<option value="Dala Kano">Dala Kano</option>		
<option value="Dambatta">Dambatta</option>		
<option value="Dawakin Kudu">Dawakin Kudu</option>		
<option value="Dawakin Tofa">Dawakin Tofa</option>		
<option value="Doguwa">Doguwa</option>		
<option value="Fagge">Fagge</option>		
<option value="Gabasawa">Gabasawa</option>		
<option value="Garko">Garko</option>		
<option value="Garun Mallam">Garun Mallam</option>		
<option value="Gaya">Gaya</option>		
<option value="Gezawa">Gezawa</option>		
<option value="Gwale">Gwale</option>		
<option value="Gwarzo">Gwarzo</option>		
<option value="Kabo">Kabo</option>		
<option value="Kano">Kano</option>		
<option value="Karaye">Karaye</option>		
<option value="Kibiya">Kibiya</option>		
<option value="Kiru">Kiru</option>		
<option value="Kumbotso">Kumbotso</option>		
<option value="Kunchi">Kunchi</option>		
<option value="Kura">Kura</option>		
<option value="Madobi">Madobi</option>		
<option value="Makoda">Makoda</option>		
<option value="Minjibir">Minjibir</option>		
<option value="Rano">Rano</option>		
<option value="Rimin Gado">Rimin Gado</option>		
<option value="Rogo">Rogo</option>		
<option value="Shanono">Shanono</option>		
<option value="Sumaila">Sumaila</option>		
<option value="Takai">Takai</option>		
<option value="Tarauni">Tarauni</option>		
<option value="Tofa">Tofa</option>		
<option value="Tsanyawa">Tsanyawa</option>		
<option value="Tudun Wada">Tudun Wada</option>		
<option value="Ungogo">Ungogo</option>		
<option value="Warawa">Warawa</option>		
<option value="Wudil">Wudil</option>		
  </optgroup>		
		
		
 <optgroup label="Katsina">		
<option value="Bakori">Bakori</option>		
<option value="Batagarawa">Batagarawa</option>		
<option value="Batsari">Batsari</option>		
<option value="Baure">Baure</option>		
<option value="Bindawa">Bindawa</option>		
<option value="Charanchi">Charanchi</option>		
<option value="Dan Musa">Dan Musa</option>		
<option value="Dandume">Dandume</option>		
<option value="Danja">Danja</option>		
<option value="Daura">Daura</option>		
<option value="Dutsi">Dutsi</option>		
<option value="Dutsin-Ma">Dutsin-Ma</option>		
<option value="Faskari">Faskari</option>		
<option value="Funtua">Funtua</option>		
<option value="Ingawa">Ingawa</option>		
<option value="Jibia">Jibia</option>		
<option value="Kafur">Kafur</option>		
<option value="Kaita">Kaita</option>		
<option value="Kankara">Kankara</option>		
<option value="Kankia">Kankia</option>		
<option value="Katsina">Katsina</option>		
<option value="Kurfi">Kurfi</option>		
<option value="Kusada">Kusada</option>		
<option value="Mai'Adua">Mai'Adua</option>		
<option value="Malum Fashi">Malum Fashi</option>		
<option value="Mani">Mani</option>		
<option value="Mashi">Mashi</option>		
<option value="Matazu">Matazu</option>		
<option value="Musawa">Musawa</option>		
<option value="Rimi">Rimi</option>		
<option value="Sabuwa">Sabuwa</option>		
<option value="Safana">Safana</option>		
<option value="Sandamu">Sandamu</option>		
<option value="Zango">Zango</option>		
  </optgroup>		
		
		
 <optgroup label="Kebbi">		
<option value="Aleiro">Aleiro</option>		
<option value="Arewa Dandi">Arewa Dandi</option>		
<option value="Argungu">Argungu</option>		
<option value="Augie">Augie</option>		
<option value="Bagudo">Bagudo</option>		
<option value="no">Birnin Kebbi</option>		
<option value="Bunza">Bunza</option>		
<option value="Dandi">Dandi</option>		
<option value="Fakai">Fakai</option>		
<option value="Gwandu">Gwandu</option>		
<option value="Jega">Jega</option>		
<option value="Kalgo">Kalgo</option>		
<option value="Koko/Besse">Koko/Besse</option>		
<option value="Maiyama">Maiyama</option>		
<option value="Ngaski">Ngaski</option>		
<option value="Sakaba">Sakaba</option>		
<option value="Shanga">Shanga</option>		
<option value="Suru">Suru</option>		
<option value="Wasagu">Wasagu</option>		
<option value="Yauri">Yauri</option>		
<option value="Zuru">Zuru</option>		
  </optgroup>		
		
		
 <optgroup label="Kogi">		
<option value="Adavi">Adavi</option>		
<option value="Ajaokuta">Ajaokuta</option>		
<option value="Ankpa">Ankpa</option>		
<option value="Bassa">Bassa</option>		
<option value="Dekina">Dekina</option>		
<option value="Ibaji">Ibaji</option>		
<option value="Idah">Idah</option>		
<option value="Igalamela">Igalamela</option>		
<option value="Ijumu">Ijumu</option>		
<option value="Kabba/Bunu">Kabba/Bunu</option>		
<option value="Koton karfe">Koton karfe</option>		
<option value="Lokoja">Lokoja</option>		
<option value="Mopa-Muro">Mopa-Muro</option>		
<option value="Ofu">Ofu</option>		
<option value="Ogori/Magongo">Ogori/Magongo</option>		
<option value="Okehi">Okehi</option>		
<option value="Okene">Okene</option>		
<option value="Olamaboro">Olamaboro</option>		
<option value="Omala">Omala</option>		
<option value="Yagba East">Yagba East</option>		
<option value="Yagba wes">Yagba west</option>		
  </optgroup>		
		
		
 <optgroup label="Kwara">		
<option value="Asa">Asa</option>		
<option value="Baruten">Baruten</option>		
<option value="Edu">Edu</option>		
<option value="Ekiti">Ekiti</option>		
<option value="Ifelodun">Ifelodun</option>		
<option value="Ilorin East">Ilorin East</option>		
<option value="Ilorin South">Ilorin South</option>		
<option value="Ilorin North">Ilorin North</option>		
<option value="Irepodun">Irepodun</option>		
<option value="Isin">Isin</option>		
<option value="Kaiama">Kaiama</option>		
<option value="Moro">Moro</option>		
<option value="Offa">Offa</option>		
<option value="Oke Ero">Oke Ero</option>		
<option value="Oyun">Oyun</option>		
<option value="Pategi">Pategi</option>		
  </optgroup>		
		
		
 <optgroup label="Nasarawa">		
<option value="Akwanga">Akwanga</option>		
<option value="Awe">Awe</option>		
<option value="Doma">Doma</option>		
<option value="Karu">Karu</option>		
<option value="Keana">Keana</option>		
<option value="Keffi">Keffi</option>		
<option value="Kokona">Kokona</option>		
<option value="Lafia">Lafia</option>		
<option value="Nasarawa">Nasarawa</option>		
<option value="Nasarawa Egon">Nasarawa Egon</option>		
<option value="Obi">Obi</option>		
<option value="Toto">Toto</option>		
<option value="Wamba">Wamba</option>		
  </optgroup>		
		
		
 <optgroup label="Niger">		
<option value="Agaie">Agaie</option>		
<option value="Agwara">Agwara</option>		
<option value="Bida">Bida</option>		
<option value="Borgi">Borgi</option>		
<option value="Bosso">Bosso</option>		
<option value="Chanchaga">Chanchaga</option>		
<option value="Edati">Edati</option>		
<option value="Gbako">Gbako</option>		
<option value="Gurara">Gurara</option>		
<option value="Katcha">Katcha</option>		
<option value="Kontagora">Kontagora</option>		
<option value="Lapai">Lapai</option>		
<option value="Lavun">Lavun</option>		
<option value="Magama">Magama</option>		
<option value="Mariga">Mariga</option>		
<option value="Mashegu">Mashegu</option>		
<option value="Mokwa">Mokwa</option>		
<option value="Munya">Munya</option>		
<option value="Paikoro">Paikoro</option>		
<option value="Rafi">Rafi</option>		
<option value="Rijau">Rijau</option>		
<option value="Shiroro">Shiroro</option>		
<option value="Suleja">Suleja</option>		
<option value="Tafa">Tafa</option>		
<option value="Wushishi">Wushishi</option>		
  </optgroup>		
		
		
 <optgroup label="Plateau">		
<option value="Barkin Ladi">Barkin Ladi</option>		
<option value="Bassa">Bassa</option>		
<option value="Bokkos">Bokkos</option>		
<option value="Jos East">Jos East</option>		
<option value="Jos North">Jos North</option>		
<option value="Jos South">Jos South</option>		
<option value="Kanam">Kanam</option>		
<option value="Kanke">Kanke</option>		
<option value="Langtang North">Langtang North</option>		
<option value="Langtang South">Langtang South</option>		
<option value="Mangu">Mangu</option>		
<option value="Mikang">Mikang</option>		
<option value="Pankshin">Pankshin</option>		
<option value="Qua'an Pan">Qua'an Pan</option>		
<option value="Riyom">Riyom</option>		
<option value="Shendam">Shendam</option>		
<option value="Wase">Wase</option>		
  </optgroup>		
		
		
 <optgroup label="Sokoto">		
<option value="Binji">Binji</option>		
<option value="Bodinga">Bodinga</option>		
<option value="dange Shuni">dange Shuni</option>		
<option value="Gada">Gada</option>		
<option value="Goronyo">Goronyo</option>		
<option value="Gudu">Gudu</option>		
<option value="Gwadabawa">Gwadabawa</option>		
<option value="Illela">Illela</option>		
<option value="Isa">Isa</option>		
<option value="Kebbe">Kebbe</option>		
<option value="Kware">Kware</option>		
<option value="Rabah">Rabah</option>		
<option value="Sabon Birni">Sabon Birni</option>		
<option value="Shagari">Shagari</option>		
<option value="Silame">Silame</option>		
<option value="Sokoto North">Sokoto North</option>		
<option value="Sokoto South">Sokoto South</option>		
<option value="Tambuwal">Tambuwal</option>		
<option value="Tangaza">Tangaza</option>		
<option value="Tureta">Tureta</option>		
<option value="Wamako">Wamako</option>		
<option value="Wurno">Wurno</option>		
<option value="Yabo">Yabo</option>		
  </optgroup>		
		
		
 <optgroup label="Taraba">		
<option value="Ardo Kola">Ardo Kola</option>		
<option value="Bali">Bali</option>		
<option value="Donga">Donga</option>		
<option value="Gashaka">Gashaka</option>		
<option value="Gassol">Gassol</option>		
<option value="Ibi">Ibi</option>		
<option value="Jalingo">Jalingo</option>		
<option value="Karim Lamido">Karim Lamido</option>		
<option value="Kurmi">Kurmi</option>		
<option value="Lau">Lau</option>		
<option value="Sardauna">Sardauna</option>		
<option value="Takum">Takum</option>		
<option value="Ussa">Ussa</option>		
<option value="Wukari">Wukari</option>		
<option value="yorro">yorro</option>		
<option value="Zing">Zing</option>		
  </optgroup>		
		
		
		
 <optgroup label="Yobe">		
<option value="no">Bade</option>		
<option value="Bursari">Bursari</option>		
<option value="Damaturu">Damaturu</option>		
<option value="Geidam">Geidam</option>		
<option value="Gujba">Gujba</option>		
<option value="Gulani">Gulani</option>		
<option value="Fika">Fika</option>		
<option value="Fune">Fune</option>		
<option value="Jakusko">Jakusko</option>		
<option value="karasuwa">karasuwa</option>		
<option value="Machina">Machina</option>		
<option value="Nangere">Nangere</option>		
<option value="Nguru">Nguru</option>		
<option value="Potiskum">Potiskum</option>		
<option value="Tarmuwa">Tarmuwa</option>		
<option value="Yunusari">Yunusari</option>		
<option value="Yusufari">Yusufari</option>		
  </optgroup>		
		
		
		
 <optgroup label="Zamfara">		
<option value="Anka">Anka</option>		
<option value="Bakura">Bakura</option>		
<option value="Birnin Magaji/Kiyaw">Birnin Magaji/Kiyaw</option>		
<option value="Bukuyum">Bukuyum</option>		
<option value="Bungudu">Bungudu</option>		
<option value="Chafe">Chafe</option>		
<option value="Gummi">Gummi</option>		
<option value="Gusau">Gusau</option>		
<option value="Kaura Namoda">Kaura Namoda</option>		
<option value="maradum">maradum</option>		
<option value="Maru">Maru</option>		
<option value="Shinkafi">Shinkafi</option>		
<option value="Talata Mafara">Talata Mafara</option>		
<option value="Zurmi">Zurmi</option>		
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
<optgroup label="Abia">
    <option value="Aba North">Aba North</option>
    <option value="Aba South">Aba South</option>
    <option value="Arochukwu">Arochukwu</option>
    <option value="Bende">Bende</option>
    <option value="Ikwuano">Ikwuano</option>
    <option value="Isiala Ngwa North">Isiala Ngwa North</option>
    <option value="Isiala Ngwa South">Isiala Ngwa South</option>
    <option value="Isuikwuato">Isuikwuato</option>
    <option value="Obi Ngwa">Obi Ngwa</option>
    <option value="Ohafia">Ohafia</option>
    <option value="Osisioma Ngwa">Osisioma Ngwa</option>    
    <option value="Ugwunagbo">Ugwunagbo</option>
    <option value="Ukwa East">Ukwa East</option>
    <option value="Ukwa West">Ukwa West</option>
    <option value="Umuahia North">Umuahia North</option>
    <option value="Umuahia South">Umuahia South</option>
    <option value="Umu Nneochi">Umu Nneochi</option>
  </optgroup>

<optgroup label="Adamawa">
    <option value="Demsa">Demsa</option>
    <option value="Fufore">Fufore</option>
    <option value="Ganye">Ganye</option>
    <option value="Girei">Girei</option>
    <option value="Gombi">Gombi</option>
    <option value="Guyuk">Guyuk</option>
    <option value="Hong">Hong</option>
    <option value="Jada">Jada</option>
    <option value="Lamurde">Lamurde</option>
    <option value="Madagali">Madagali</option>
    <option value="Maiha">Maiha</option>    
    <option value="Mayo_Belwa">Mayo_Belwa</option>
    <option value="Michika">Michika</option>
    <option value="Numan">Numan</option>
    <option value="Mubi North">Mubi North</option>
    <option value="Mubi South">Mubi South</option>
    <option value="Shelleng">Shelleng</option>
    <option value="Song">Song</option>
    <option value="Toungo">Toungo</option>
    <option value="Yola North">Yola North</option>    
    <option value="Yola South">Yola South</option> 
     </optgroup>

<optgroup label="Akwa Ibom">
    <option value="Abak">Abak</option>
    <option value="Eastern Obolo">Eastern Obolo</option>
    <option value="Eket">Eket</option>
    <option value="Esit-Eket">Esit-Eket</option>
    <option value="Essien Udim">Essien Udim</option>
    <option value="Etim-Ekpo">Etim-Ekpo</option>
    <option value="Etinan">Etinan</option>
    <option value="Ibeno">Ibeno</option>
    <option value="Ibesikpo-Asutan">Ibesikpo-Asutan</option>
    <option value="Ibiono-Ibom">Ibiono-Ibom</option>
    <option value="Ika">Ika</option>    
    <option value="ikono">ikono</option>
    <option value="Ikot Abasi">Ikot Abasi</option>
    <option value="Ikot Ekpene">Ikot Ekpene</option>
    <option value="Ini">Ini</option>
    <option value="Mbo">Mbo</option>
    <option value="Mkpat-Enin">Mkpat-Enin</option>
    <option value="Nsit_Atai">Nsit_Atai</option>
    <option value="Nsit-Ibom">Nsit-Ibom</option>
    <option value="Nsit-Ubium">Nsit-Ubium</option>    
    <option value="Obot-Akara">Obot-Akara</option> 
    <option value="Okobo">Okobo</option>    
    <option value="Onna">Onna</option>
    <option value="Oron">Oron</option>
    <option value="Oruk Anam">Oruk Anam</option>
    <option value="Ukanafun">Ukanafun</option>
    <option value="Udung-Uko">Udung-Uko</option>
    <option value="Uruan">Uruan</option>
    <option value="Urue_Offong/Oruko">Urue_Offong/Oruko</option>
    <option value="Uyo">Oyo</option>
    <option value="Itu">Itu</option>    
    </optgroup>

<optgroup label="Anambra">
    <option value="Aguata">Aguata</option>
    <option value="Awka North">Awka North</option>
    <option value="Awka South">Awka South</option>
    <option value="Anambra East">Anambra East</option>
    <option value="Anambra West">Anambra West</option>
    <option value="Anaocha">Anaocha</option>
    <option value="Ayamelum">Ayamelum</option>
    <option value="Dunukofia">Dunukofia</option>
    <option value="Ekwusigo">Ekwusigo</option>
    <option value="Idemili North">Idemili North</option>
    <option value="Idemili South">Idemili South</option>    
    <option value="ihiala">ihiala</option>
    <option value="Njikoka">Njikoka</option>
    <option value="Nnewi North">Nnewi North</option>
    <option value="Nnewi South">Nnewi South</option>
    <option value="Ogbaru">Ogbaru</option>
    <option value="Onitsha North">Onitsha North</option>
    <option value="Onitsha South">Onitsha South</option>
    <option value="Orumba North">Orumba North</option>
    <option value="Orumba South">Orumba South</option>    
    <option value="Oyi">Oyi</option> 
  </optgroup>


<optgroup label="Bauchi">
    <option value="Bauchi">Bauchi</option>
    <option value="Tafawa Balewa">Tafawa Balewa</option>
    <option value="Dass">Dass</option>
    <option value="Toro">Toro</option>
    <option value="Bogoro">Bogoro</option>
    <option value="Ningi">Ningi</option>
    <option value="Warji">Warji</option>
    <option value="Ganjuwa">Ganjuwa</option>
    <option value="Kirfi">Kirfi</option>
    <option value="Alkaleri">Alkaleri</option>
    <option value="Darazo">Darazo</option>    
    <option value="Misau">Misau</option>
    <option value="Giade">Giade</option>
    <option value="Shira">Shira</option>
    <option value="Jama'are">Jama'are</option>
    <option value="Katagum">Katagum</option>
    <option value="Itas/Gadau">Itas/Gadau</option>
    <option value="Zaki">Zaki</option>
    <option value="Gamawa">Gamawa</option>
    <option value="Damban">Damban</option>    
      </optgroup>

<optgroup label="Bayelsa">
    <option value="Brass">Brass</option>
    <option value="Ekeremor">Ekeremor</option>
    <option value="Kolokuma">Kolokuma</option>
    <option value="Nembe">Nembe</option>
    <option value="Ogbia">Ogbia</option>
    <option value="Sagbama">Sagbama</option>
    <option value="Southern Ijaw">Southern Ijaw</option>
    <option value="Yenagoa">Yenagoa</option>
  </optgroup>

<optgroup label="Benue">
    <option value="Ado">Ado</option>
    <option value="Agatu">Agatu</option>
    <option value="Apa">Apa</option>
    <option value="Buruku">Buruku</option>
    <option value="Gboko">Gboko</option>
    <option value="Guma">Guma</option>
    <option value="Gwer East">Gwer East</option>
    <option value="Gwer west">Gwer west</option>
    <option value="Katsina-Ala">Katsina-Ala</option>
    <option value="Konshisha">Konshisha</option>
    <option value="Kwande">Kwande</option>    
    <option value="logo">logo</option>
    <option value="Makurdi">Makurdi</option>
    <option value="Obi">Obi</option>
    <option value="Ogbadibo">Ogbadibo</option>
    <option value="Ohimini">Ohimini</option>
    <option value="oju">oju</option>
    <option value="Okpokwu">Okpokwu</option>
    <option value="Otukpo">Otukpo</option>
    <option value="Tarka">Tarka</option>    
    <option value="Ukum">Ukum</option> 
    <option value="Ushongo">Ushongo</option>
    <option value="Vandeikya">Vandeikya</option>
  </optgroup>

<optgroup label="Borno">
    <option value="Maiduuri">Maiduuri</option>
    <option value="Ngala">Ngala</option>
    <option value="Kala/Balge">Kala/Balge</option>
    <option value="Mafa">Mafa</option>
    <option value="Konduga">Konduga</option>
    <option value="Bama">Bama/Toru</option>
    <option value="jere">jere</option>
    <option value="Dikwa">Dikwa</option>
    <option value="Askira/Uba">Askira/Uba</option>
    <option value="Bayo">Bayo</option>
    <option value="Biu">Biu</option>    
    <option value="Chibok">Chibok</option>
    <option value="Damboa">Damboa</option>
    <option value="Gwoza">Gwoza</option>
    <option value="Hawul">Hawul</option>
    <option value="Kwayan Kusar">Kwayan Kusar</option>
    <option value="Shani">Shani</option>
    <option value="Abadam">Abadam</option>
    <option value="Gubio">Gubio</option>
    <option value="Guzamala">Guzamala</option>    
    <option value="Kaga">Kaga</option> 
    <option value="Kukawa">Kukawa</option>
    <option value="Magumeri">Magumeri</option>
    <option value="Marte">Marte</option>    
    <option value="Mobbar">Mobbar</option> 
    <option value="Monguno">Monguno</option>
    <option value="Nganzai">Nganzai</option>
  </optgroup>


<optgroup label="Cross River">
    <option value="Abi">Abi</option>
    <option value="Akamkpa">Akamkpa</option>
    <option value="Akpabuyo">Akpabuyo</option>
    <option value="Bekwarra">Bekwarra</option>
    <option value="Bakassi">Bakassi</option>
    <option value="Biase">Biase</option>
    <option value="Boki">Boki</option>
    <option value="Calabar Municipal">Calabar Municipal</option>
    <option value="Calabar South">Calabar South</option>
    <option value="Etung">Etung</option>
    <option value="Ikom">Ikom</option>    
    <option value="Obanliku">Obanliku</option>
    <option value="Obubra">Obubra</option>
    <option value="Obudu">Obudu</option>
    <option value="Odukpani">Odukpani</option>
    <option value="Ogoja">Ogoja</option>
    <option value="Yakuur">Yakuur</option>
    <option value="Yala">Yala</option>
  </optgroup>


<optgroup label="Delta">
    <option value="Ethiope East">Ethiope East</option>
    <option value="Ethiope west">Ethiope west</option>
    <option value="Okpe">Okpe</option>
    <option value="Sapele">Sapele</option>
    <option value="Udu">Udu</option>
    <option value="Ughelli North">Ughelli North</option>
    <option value="Ughelli South">Ughelli South</option>
    <option value="Uvwie">Uvwie</option>
    <option value="Aniocha North">Aniocha North</option>
    <option value="Aniocha South">Aniocha South</option>
    <option value="Ika North East">Ika North East</option>    
    <option value="Ika south">Ika south</option>
    <option value="Ndokwa East">Ndokwa East</option>
    <option value="Ndokwa west">Ndokwa west</option>
    <option value="Oshimili North">Oshimili North</option>
    <option value="Oshimili South">Oshimili South</option>
    <option value="Bomadi">Bomadi</option>
    <option value="Burutu">Burutu</option>
    <option value="Isoko North">Isoko North</option>
    <option value="Isoko south">Isoko South</option>    
    <option value="Patani">Patani</option> 
    <option value="Warri North">Warri North</option>
    <option value="Warri south">Warri South</option>
    <option value="Warri south West">Warri South West</option>
    <option value="Ukwuani">Ukwuani</option>
  </optgroup>


<optgroup label="Ebonyi">
    <option value="Abakaliki">Abakaliki</option>
    <option value="Afikpo North">Afikpo North</option>
    <option value="Afikpo South">Afikpo South</option>
    <option value="Ebonyi">Ebonyi</option>
    <option value="Ezza North">Ezza North</option>
    <option value="Ezza South">Ezza South</option>
    <option value="Ikwo">Ikwo</option>
    <option value="Ishielu">Ishielu</option>
    <option value="Ivo">Ivo</option>
    <option value="Izzi">Izzi</option>
    <option value="Ohaozara">Ohaozara</option>    
    <option value="Ohaukwu">Ohaukwu</option>
    <option value="Onicha">Onicha</option>
  </optgroup>


<optgroup label="Edo">
    <option value="Akoko-Edo">Akoko-Edo</option>
    <option value="Egor">Egor</option>
    <option value="Esan Central">Esan Central</option>
    <option value="Esan North-East">Esan North-East</option>
    <option value="Esan South-East">Esan South-East</option>
    <option value="Esan West">Esan West</option>
    <option value="Etsako Central">Etsako Central</option>
    <option value="Etsako East">Etsako East</option>
    <option value="Etsako West">Etsako West</option>
    <option value="Igueben">Igueben</option>
    <option value="Ikpoba-Okha">Ikpoba-Okha</option>    
    <option value="Oredo">Oredo</option>
    <option value="Orhionmwon">Orhionmwon</option>
    <option value="Ovia North-East">Ovia North-East</option>
    <option value="Ovia North-west">Ovia North-west</option>
    <option value="Owan East">Owan East</option>
    <option value="Owan West">Owan West</option>
    <option value="Uhunmwonde">Uhunmwonde</option>
  </optgroup>
<optgroup label="Ekiti">
    <option value="Ado-Ekiti">Ado-Ekiti</option>
    <option value="Ikere">Ikere</option>
    <option value="Oye">Oye</option>
    <option value="Aiyekire">Aiyekire</option>
    <option value="Efon">Efon</option>
    <option value="Ekiti East">Ekiti East</option>
    <option value="Ekiti South-West">Ekiti South-West</option>
    <option value="Ekiti-West">Ekiti-West</option>
    <option value="Emure">Emure</option>
    <option value="Ido-Osi">Ido-Osi</option>
    <option value="Ijero">Ijero</option>    
    <option value="Ikole">Ikole</option>
    <option value="Ilejemeje">Ilejemeje</option>
    <option value="Irepodun/Ifelodun">Irepodun/Ifelodun</option>
    <option value="Ise/Orun">Ise/Orun</option>
    <option value="Moba">Moba</option>
  </optgroup>
<optgroup label="Ondo">
    <option value="Akoko North-East">Akoko North-East</option>
    <option value="Akoko North-West">Akoko North-West</option>
    <option value="Akoko South-East">Akoko South-East</option>
    <option value="Akoko South-West">Akoko South-West</option>
    <option value="Akure North">Akure North</option>
    <option value="Akure South">Akure South</option>
    <option value="Ese Odo">Ese Odo</option>
    <option value="Idanre">Idanre</option>
    <option value="Ifedore">Ifedore</option>
    <option value="Ilaje">Ilaje</option>
    <option value="Ile Oluji/Okeigbo">Ile Oluji/Okeigbo</option>    
    <option value="Irele">Irele</option>
    <option value="Odigbo">Odigbo</option>
    <option value="Okitipupa">Okitipupa</option>
    <option value="Ondo East">Ondo East</option>
    <option value="Ondo West">Ondo West</option>    
    <option value="Ose">Ose</option>
    <option value="Owo">Owo</option>
  </optgroup>


<optgroup label="Enugu">
    <option value="Aninri">Aninri</option>
    <option value="Awgu">Awgu</option>
    <option value="Enugu East">Enugu East</option>
    <option value="Enugu North">Enugu North</option>
    <option value="Enugu South">Enugu South</option>
    <option value="Ezeagu">Ezeagu</option>
    <option value="Igbo Etiti">Igbo Etiti</option>
    <option value="Igbo Eze North">Igbo Eze North</option>
    <option value="Igbo Eze South">Igbo Eze South</option>
    <option value="Isi Uzo">Isi Uzo</option>
    <option value="Nkanu East">Nkanu East</option>    
    <option value="Nkanu West">Nkanu West</option>
    <option value="Nsukka">Nsukka</option>
    <option value="Oji River">Oji River</option>
    <option value="Udenu">Udenu</option>
    <option value="Udi">Udi</option>
    <option value="Uzo-Uwani">Uzo-Uwani</option>
  </optgroup>

<optgroup label="Rivers">
    <option value="Abua/Odual">Abua/Odual</option>
    <option value="Ahoada East">Ahoada East</option>
    <option value="Ahoada West">Ahoada West</option>
    <option value="Akuku Toru">Akuku Toru</option>
    <option value="Andoni">Andoni</option>
    <option value="Asari-Toru">Asari/Toru</option>
    <option value="Bonny">Bonny, Rivers</option>
    <option value="Degema">Degema, Rivers</option>
    <option value="Eleme">Eleme, Rivers</option>
    <option value="Emohua">Emohua</option>
    <option value="Etche">Etche</option>    
    <option value="Gokana">Gokana, Rivers</option>
    <option value="Ikwerre">Ikwerre, Rivers</option>
    <option value="Khana">Khana, Rivers</option>
    <option value="Obio/Akpor">Obio/Akpor</option>
    <option value="Ogba/Egbema/Ndoni">Ogba/Egbema/Ndoni</option>
    <option value="Ogu/Bolo">Ogu/Bolo</option>
    <option value="Okrika">Okrika</option>
    <option value="Omuma">Omuma</option>
    <option value="Opobo/Nkoro">Opobo/Nkoro</option>    
    <option value="Oyigbo">Oyigbo</option> 
    <option value="Port Harcourt">Port Harcourt</option>
    <option value="Tai">Tai</option>
  </optgroup>
</select></div></div>
</div>
  <div class="col-md-12">
  <b> <font color="black">Principal/Headmaster Personal Information </font> </b>
    <hr/>    
  </div>       
  <div class="col-md-6">
    <label for="exampleInputPassword1"><font color="black"><b>Full Name:</b></font></label>
    <input type="text" name="principalname" class="form-control" id="firstname" placeholder="First Name & Surname">
  </div>
  <div class="col-md-6">
    <label for="exampleInputPassword1"><font color="black"><b>Email:</b></font></label>
    <input type="text" name="principalemail"  class="form-control" id="principalemail" placeholder="Email">
  </div>

  <div class="col-md-6">
    <label for="inputAddress2" class="form-label"><font color="black"><b>School Address</b></font></label>
    <input type="text" class="form-control" id="street3" placeholder="" name="schooladdress" >
  </div>
  <div class="col-md-6">
    <label for="inputAddress2" class="form-label"><font color="black"><b>Sex</b></font></label>
    <select name="gender" class="form-control" id="exampleFormControlSelect1301">
      <option value="Male">Male</option>
    <option value="Female">Female</option>
   
    </select>
  </div>

  <div class="row">
  <div class="col-md-12">

    <b> <font color="black">Next Of KIN Information</font>   </b>
  <hr/>    
 </div> </div>
 <div class="row">
  <label for="inputAddress2" class="form-label"><font color="black"><b>Emergency Contact:</b></font></label>
  <input type="text" name="nextofkin"  class="form-control" id="nextofkin" placeholder="Next of Kin">

</div>
<div class="row">
  <label for="exampleInputPassword1"><font color="black"><b>Relationship:</b></font></label>
	<input type="text" name="relationship"  class="form-control" id="relationship" placeholder="Relationship">
</div>
  </div>
  <div class="row">
    <div class="col-md-6">
      <label for="exampleInputPassword1"><font color="black"><b>Phone No:</b></font></label>
      <input type="text" name="phonenumber"  class="form-control" id="phonenumber" placeholder="Phone">
    </div>
  <div class="col-md-6">
    <div class="form-group">
      <label for="exampleInputPassword1"><font color="black"><b>School Logo:</b></font></label>
      <html:file  property="passport"  />
    </div>  
  </div>
    </div>
	 


 <div class="row">
<div class="form-group col-md-12" > 


    
                         
                         <div class="form-group col-md-12" >
    

  <div>      
    <div class="row">
      <div class="col-md-12">
  <b> <font color="black">Applicaton Portal Access Information </font> </b>
  <hr/>    </div>
 </div>
      <div class="row">
	 <div class="col-md-6">   <div class="form-group">
    <label for="exampleInputPassword1"><font color="black"><b>Username:</b></font></label>
	<html:text styleClass="form-control" property="username" styleId="username1" />
  </div></div>
    <div class="col-auto">   <div class="form-group">
    <label for="exampleInputPassword1"></label>
  </div></div> 
  </div>
   <div class="row">
	 <div class="col-md-6">   
    <label for="exampleInputPassword1"><font color="black"><b>Password:</b></font></label>
    <div class="seeeye "><html:password styleClass="form-passwordx form-control"  property="password" styleId="form-passwordx" /><i class="far fa-eye passvisible" id="togglePassword"></i></div>
  </div>
    <div class="col-md-6">   </div> 
  </div>
   <div class="row">
	 <div class="col-md-6">  
    <label for="exampleInputPassword1"><font color="black"><b>Password:</b></font></label>
	<html:password styleClass="form-control" property="passwordAgain" styleId="passwordAgain" />
  </div>
    <div class="col-auto">   <div class="form-group">
    <label for="exampleInputPassword1"></label>
  </div></div> 
  </div>       


<div class="form-group" >
 <div align="center"> <a href="https://oes.com.ng/privacy1"  target="_blank" ><font color="black"><b>Read Agreement</b></font></a><br/><br/>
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
						<li class="list-inline-item"><a href="oes.com.ng"><i class="fa fa-bank"></i>Home</a></li>
						<li class="list-inline-item"><a href="https://applications.oes.com.ng/OESWebApp/"><i class="fa fa-user"></i>Login</a></li>

					</ul>
				</div>
				</hr>
			</div>	


			<div>
				<div class="col-xs-12 col-sm-12 col-md-12 mt-2 xt-black">
					<p align="center">&copy All right Reversed.<a class="ml-2" href="" target="_blank">OES Education </a>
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
        <![endif]
    <script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyApT44oapjCsR26DAiLx_yEN9J_W9csJFs&callback=initMap" defer></script>-->
<script language="javascript">
populateCountries("country", "state");
 </script>

<script>

  const togglePassword = document.querySelector('#togglePassword');
  const password = document.querySelector('#form-passwordx');
  togglePassword.addEventListener('click', function (e) {
      // toggle the type attribute
      const type = password.getAttribute('id') === 'form-passwordx' ? 'text' : 'password';
      password.setAttribute('type', type);
      // toggle the eye slash icon
      this.classList.toggle('fa-eye-slash'); 
  });
    
    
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





$('#codeschool8').focusout(function(){

 var codeschool = document.getElementById('codeschool8').value;

if(!isNaN(codeschool)){
document.querySelector('#codeschool8').value = '';
 alert("Ensure the Acronym or Code is not a a number. E.g Lagos High School can be LHS");

}else{
$.ajax({
        type: "POST",
        url: "checkschoolup.do",
        data: {codeschool: codeschool},
        dataType: 'json',
       success: function (data, status) {
               

                                   if(data){
                                   alert("You cannot use this Code. It is available on the system. " );
                                   document.querySelector('#codeschool8').value = '';

                                     }else{
                                   alert("Thanks! You can continue using this acronym. Thank you." );

                                   }


         
                      }, 
		  error: function (xhr, desc, err) {
  		  console.log(xhr);
                  console.warn(xhr.responseText);
		  console.log("Desc: " + desc + "\nErr:" + err);
 		 }
   	 });    
	

}
});




$('#username1').focusout(function(){

 var username = document.getElementById('username1').value;
//alert("the username: "+username);

$.ajax({
        type: "POST",
        url: "checkuserup.do",
        data: {username: username},
        dataType: 'json',
       success: function (data, status) {
             

                                   if(data){

                                   alert("You cannot use this Username. It is available on the system. Please, try to start or end your username with a number and capital case. Avoid empty username and password. " );
                                     document.querySelector('#codeschool8').value = '';

                                     }else{
                                   alert("Thanks! You can continue using this username and password. Please try to avoid empty space. If you don't your username and password may behave irrationally. Thank you." );

                                   }


         
                      }, 
		  error: function (xhr, desc, err) {
  		  console.log(xhr);
                  console.warn(xhr.responseText);
		  console.log("Desc: " + desc + "\nErr:" + err);
 		 }
   	 });    
	});

</script>

 


 

  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</html>
