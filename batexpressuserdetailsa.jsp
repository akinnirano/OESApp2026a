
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
<title>BAT OES Registration Page</title>

<!-- Latest compiled and minified CSS -->
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css" integrity="sha384-BVYiiSIFeK1dGmJRAkycuHAHRg32OmUcww7on3RYdg4Va+PmSTsz/K68vbdEjh4u" crossorigin="anonymous">

<!-- Optional theme -->
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap-theme.min.css" integrity="sha384-rHyoN1iRsVXV4nD0JutlnGaslCJuC7uwjduW9SVrLvRYooPp2bWYgmgJQIXwl/Sp" crossorigin="anonymous">

<!-- Latest compiled and minified JavaScript -->
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js" integrity="sha384-Tc5IQib027qvyjSMfHjOMaLkfuWVxZxUPnCJA7l2mCWNIpG9mGCD8wGNIcPD7Txa" crossorigin="anonymous"></script>
 
<!-- CSS -->
        <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto:400,100,300,500">
  <!-- CSS -->
        <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto:400,100,300,500">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/assets/bootstrap/css/bootstrap.min.css">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/assets/font-awesome/css/font-awesome.min.css">
		<link rel="stylesheet" href="<%=request.getContextPath() %>/assets/css/form-elements.css">
        <link rel="stylesheet" href="<%=request.getContextPath() %>/assets/css/style.css">

        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.13.0/css/all.min.css">

        <link rel="manifest" href="<%=request.getContextPath() %>/common/manifest/manifest.webmanifest">

        <!-- HTML5 Shim and Respond.js IE8 support of HTML5 elements and media queries -->
        <!-- WARNING: Respond.js doesn't work if you view the page via file:// -->
        <!--[if lt IE 9]>
            <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
            <script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
        <![endif]-->

   <script src="<%= request.getContextPath() %>/common/1289124521.js" type="text/javascript"></script>
 <script src="https://www.google.com/recaptcha/api.js"></script>

<script   src="https://code.jquery.com/jquery-3.5.0.min.js"   integrity="sha256-xNzN2a4ltkB44Mc/Jz3pT4iU1cmeR0FkXs4pru/JxaQ="   crossorigin="anonymous"></script>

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
<script>
 function processStateChange2() {
			if (req.readyState == 4) { // Complete
					// alert("I am IE Browser 7"+ req.status);
			if (req.status == 200) { // OK response
					document.getElementById("model").innerHTML = req.responseText;
					// alert("I am IE Browser 4");
			} else {
				 alert("Problem: " + req.statusText);
					// alert("I am IE Browser 5");
			 }
		 }
	  }
 

 function getGenderFromIDNumber(idNumber) { 
    var identification= document.getElementById ("identification").value;
  if(isNaN(identification)){
   alert("Please enter a number. A number is needed. Must be 13 digits.");
}else{
  var mysex = ""+identification;
   var numb = mysex.length;;
    //alert(numb);

    if(numb == 13){
    var myvalue = mysex.substring( 6, 7 );
   if (parseInt(myvalue) < parseInt("5")){
    //alert(myvalue);

	document.getElementById("sext").value = "Female";
     }else{
	document.getElementById("sext").value = "Male";
    }
   }else{

   alert("The number is incorrect. You have less than 13 digits. Try again.");
 }
}


}




function validateFormOnSubmit(theForm) {
var reason = "";
var username= document.getElementById ("username");
var password= document.getElementById ("password");
var phone= document.getElementById ("phone");

var passwordAgain= document.getElementById ("passwordAgain");
var schoolClass= document.getElementById ("schoolClass"); 
var schoolName= document.getElementById ("schoolName"); 
var country= document.getElementById ("country"); 

var emailAddress= document.getElementById ("emailAddress");
var lastName= document.getElementById ("lastName"); 
var firstName= document.getElementById ("firstName");
var notValid= "";

var firstName= document.getElementById ("firstName"); if(firstName.value  == "" )  { alert('Please enter your first name '); return false;   }   

            var lastName= document.getElementById ("lastName"); if(lastName.value  == "" ){ alert('Please enter your Last name. '); return false; }  
            var schoolName= document.getElementById ("schoolName"); if(schoolName.value  == "" ){ alert('Please enter your Formal or Present School Name. '); return false; }  

            var country= document.getElementById ("country"); if(country.value  == "" ){ alert('Please enter your country. '); return false; }  

            var state= document.getElementById ("state"); if(state.value  == "" ){ alert('Please enter your state. '); return false; }  

 
	
	//var emailAddress= document.getElementById ("emailAddress"); if(emailAddress.value  == "" )  { alert('Please enter the Student email address'); return false;   }   
 
	//var instructor= document.getElementById ("instructor"); if(instructor.value  == "" )  { alert('Please enter the Instructor email address');  return false;    }   
	//var parent= document.getElementById ("parent"); if(parent.value  == "" )  { alert('Please enter the Parent email address');  return false;    }   

            var username= document.getElementById ("username"); if(username.value  == "" ){ alert('Please enter your username. ');  return false;  }  
	
	var password= document.getElementById ("password"); if(password.value  == "" )  { alert('Please enter your password');  return false;      }   
         if(!(password.match(/^\s+$/) === null)) {
    alert("The password string contains only empty space, please remove it and try again.");
                }

             
		var passwordAgain= document.getElementById ("passwordAgain"); if(passwordAgain.value  == "" || passwordAgain )  { alert('Please enter your password again');  notValid = 'notValid';   }
		 if(passwordAgain.value  != password.value )  { alert('Please enter your password again, the password is not the same.');   notValid = 'notValid'; }
if(password.value  != passwordAgain.value  )  { alert('Please enter the same password ');   notValid = 'notValid'; } 


  reason += validatePhone(phone);
  reason += notValid;

      
  if (reason != "") { 
    alert("Some fields need correction:\n" + reason); return false;
  }else{



   // document.forms[0].action = "usera1.do?method=execute"
    document.forms[0].action = "usera.do?method=execute"
document.forms[0].submit();

}


}


$('#username1').focusout(function(){

 var username = document.getElementById('username1').value;
alert("the username: "+username);

$.ajax({
        type: "POST",
        url: "checkuserup.do",
        data: {username: username},
        dataType: 'json',
       success: function (data, status) {
             

                                   if(data){
                                   alert("You cannot use this Username. It is available on the system. Please, try to start or end your username with a number and capital case. Avoid empty username and password. " );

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


<script src='https://www.google.com/recaptcha/api.js?hl=en'></script>


<!--End of Tawk.to Script-->

<script
  src="https://code.jquery.com/jquery-3.5.1.min.js"
  integrity="sha256-9/aliU8dGd2tb6OSsuzixeV4y/faTqgFtohetphbbj0="
  crossorigin="anonymous"></script>

</head>
<%
 DBFrameworkGeneralLogin report3 = new DBFrameworkGeneralLogin();

Collection allSchool = report3.getAllSchoolForExams();
 Iterator it4=null;
if (null != allSchool ){
             it4 = allSchool.iterator();
       }


%>

<body>

        	
            <div class="inner-bg">
                <div class="container">
                     
                    <div class="row">
                       <div class="form-top">
                        		<div class="form-top-left">
                         			<h3><img src="<%=request.getContextPath() %>/images/logo.png"  width="60" /><br/></p>
                        		</div>

                        		<div class="form-top-right" >
                        			<a href="bat.do">  <img src="<%=request.getContextPath() %>/images/ar/batlogo.jpeg"  width="60" /><br/></a>
                        		</div>

                      </div>
 <div class="form-bottom">
			                    
           	  <div align="right" style="overflow-x:auto;">
    <td width="100%" ><div align="center"><h2><font> User Registration </font></h2></div></td>
    </tr></td>
			</tr>
		  </div>
			</p>
		       <div align="center" style="overflow-x:auto;">
				  
                  <html:form action ="usera.do" method ="Post" enctype="multipart/form-data" onsubmit="return validateFormOnSubmit(this);" styleId="myfor" style="overflow-x:auto;">
                            <table border="0"cellpadding="3" cellspacing="" bgcolor='' style="overflow-x:auto;">


                           <div align="left">Fill all the information.</div>

                           <div class="col-md-6">
                            <label for="exampleInputPassword1"><font color="black"><b>First Name:</b></font></label>
                            <input type="text" name="firstName" id="firstName" class="form-control" placeholder="">
                          </div>                            
                          <div class="col-md-6">
                            <label for="exampleInputPassword1"><font color="black"><b>Last Name:</b></font></label>
                            <input type="text"  name="lastName" id="lastName" class="form-control" placeholder="">
                          </div> 
                          
                          <div class="col-md-12">
                            <label for="exampleInputPassword1"><font color="black"><b>Email:</b></font></label>
                            <input type="text"  name="emailAddress" id="emailAddress" class="form-control" placeholder="">
                          </div> 
                          
                          <input type="hidden"  name="schoolacro" id="parentName1" value="BAT">
                          <div class="col-md-6">
                            <label for="exampleInputPassword1"><font color="black"><b>Class in School:</b></font></label>
                            <div><select class="form-control" name="schoolClass" id="schoolClass">
                               <option value="Pre-School">Nursery</option>
  
                                <option value="Primary1">Pry 1 / Basic 1</option>
                                <option value="Primary2">Pry 2 / Basic 2</option>
                                <option value="Primary3">Pry 3 / Basic 3</option>
  
                                <option value="Primary4">Pry 4 / Basic 4</option>
                                <option value="Primary5">Pry 5 / Basic 5</option>
                                <option value="Primary6">Pry 6 / Basic 6</option>
                                <option value="JSS1">JSS 1 / Basic 7</option>
                                <option value="JSS2">JSS 2 / Basic 8</option>
                                <option value="JSS3">JSS 3 / Basic 9</option>
                                <option value="SS1">SSS 1 </option>
                                <option value="SS2">SSS 2 </option>
                                <option value="SS3">SSS 3 </option>
                                <option value="UTME">UTME Prep. Class</option>
                                <option value="Post-UTME">Post-UTME Prep. Class</option> 
                                <option value="Coaching">Out of School Prep Coaching Class</option>
  
                                </select></div>
                          </div> 
                         
                         <br/>
                      
                          <%-- /tr>
                           <tr>
                            <td align="right"><sup><font color="red"></font></sup>Instructor Email:</td>
                            <td colspan="2" align="left"><html:text styleClass="teamNoticeBox" property="instructor" styleId="instructor"/> </td>
                          </tr>
                          <tr>
                            <td align="right">
                            <sup><font color="red"></font></sup>Parent Email:</td>
                            <td colspan="2" align="left"><input class="teamNoticeBox" name="parent" id="parent"/></td>
                          </tr>
                            <tr>
                          <td align="right"> <sup><font color="red"><strong>*</strong></font></sup>Select Country (with states):</td>
                          <td width="72" align="left"> <html:select property ="countryName" styleId="country" ></html:select>


                            </td>
                          <td width="370" align="left"></td>
					      </tr> 
                         
					      <tr>
                          <td align="right"><sup><font color="red"><strong>*</strong></font></sup>Telephone Number:</td>
                          <td width="72" align="left"><html:text property = "phone" styleClass="teamNoticeBox"  styleId="phone"/></td>
                          <td width="370" align="left" class="monthCalBodyDayItem">Phone Format e.g (2348023238832) without + </td>
					      </tr>
                           <tr id="ident"  style="display:none;><div align="center"><div id="error"></div>
                            <td align="right"><sup><font color="red"></font></sup>National identification No:</td>
                            <td colspan="2" align="left"><p><input class="teamNoticeBox" name="identification" id="idnumber"  /><button type="button" id="btnSubmit">Check</button></p> </td>
                         </div> </tr>
                      <tr id="senxv" style="display:none;"><div align="center">
                            <td align="right" class=""> Sex:</td>
                            <td colspan="2"><html:select styleClass="teamNoticeBox" property="sex" >
                                <html:option value="Male">Male</html:option>
                                <html:option value="Female">Female</html:option>
                                </html:select></td>
                         </div> </tr --%> 



 
                     <tr id="sexv" colspan="3" bgcolor="white"> <td><div align="center" id="result">
                        
                         </div>  </td></tr>
                        <tr>
                           <td colspan="3" align="right" bgcolor="#CCCCCC"><div align="left">Demography Details: It is important for better support on education reports. The more you select an area the more focus administrators attach to that area.  </div></td>
                           </tr>  
                          
                        
                          <%-- tr>
                            <td align="right"><sup><font color="red"><strong>*</strong></font></sup>School Name:</td>
				<td align="left">
<html:text styleClass="teamNoticeBox" property="schoolName" styleId="schoolName"/> <div class="form-line">
                                    <select  property="schoolName" id="parentName1">
                                  <% for (; it4.hasNext(); ){    
                                    
                                    SchoolDetails lessonsEquationTO11 = (SchoolDetails)it4.next();
                                            String st = lessonsEquationTO11.getSchoolName();
                                            String acro = lessonsEquationTO11.getCodeSchool();
 
                                     %>
                                               
                                                   <option value="<%=acro%>"><%=st%></option>
                                              <%}%>                                                         
                                             </select>          </div>
 </td>
                          </tr>

          
                          <tr>
                              <td colspan="3" align="right">&nbsp;</td>
                              </tr>
                      
					     

                   
<tr>
                          <td align="right"><sup><font color="red"><strong>*</strong></font></sup> Select State (with Local Government):</td>
                          <td width="72" align="left"><html:select property ="stateName" styleId="state" onchange="retrieveURL('showlocal.do?id=' + this.value);"></html:select>
 <script language="javascript">
populateCountries("country", "state");
 </script></td>
                          <td width="370" align="left"></td>
					      </tr>
                         <tr><td align="left"></td>
                          <td align="center" colnspan="2">
                          <div align="center"><span id="model"></span>                   </div>
                         </td>
					      </tr  --%>

                        
      

      
                         <tr>
                         <td colspan="3">&nbsp;</td>
                         </tr>
	 
	  <%-- tr>
                            <td align="right">Upload Picture:</td>
                            <td colspan="1" align="left"><html:file  property="passPortData" styleId="pics"/></td>
                            <td align="left"><div class="monthCalBodyDayItem">Please upload your picture.<div></td>
          
                          </tr>
                       <tr>
                         <td align="right"><sup><font color="red"><strong>***</strong></font></sup>Referral OES-No </td>
                         <td colspan="2" align="left"><input class="teamNoticeBox" name="channel" id="channel" value="OES-D20120" /> <span>If you don't have, use this: <b>OES-D20120</b></span></td>
                         </tr --%> <input hidden class="teamNoticeBox" name="channel" id="channel" value="OES-D20120" />
                         <input hidden class="teamNoticeBox" name="rolename" id="rolename" value="Student" />
                         <div align="left">Please ensure username & password has no spaces. </div>
                         <div class="col-md-6">
                          <label for="exampleInputPassword1"><font color="black"><b>Username:</b></font></label>
                          <input type="text"  name="username" id="username1" class="form-control" placeholder="">
                        </div> 
                        <div class="col-md-6">
                          <label for="exampleInputPassword1"><font color="black"><b>Password:</b></font></label>
                          <!-- input type="password"  name="password" id="password1" class="form-control" placeholder="" -->
                          <div class="seeeye"><input name="password" type="password"  class="form-password form-control" id="form-password" /> <i class="far fa-eye passvisible" id="togglePassword"></i></div>

                        </div> 
                        <div class="col-md-6">
                          <label for="exampleInputPassword1"><font color="black"><b>Confirm Password:</b></font></label>
                          <input type="password"  name="passwordAgain" id="passwordAgain" class="form-control" placeholder="">
                        </div> 
                   
                        <div class="col-md-6">
                          <label for="exampleInputPassword1"><font color="black"><b>Agreement:</b></font></label> <a href="https://oes.com.ng/index.php/privacy"/>Read Agreement</a>
                          <br/><input type="radio" name="agreement"    id="form-agree1" />Disagree <br/>
                          <input type="radio" name="agreement"    id="form-agree0" />Agree
                             </div>



                             <div class="col-md-6">           
                                 <div class="g-recaptcha" data-sitekey="6Ld5GwcUAAAAAAZL8kRk8vo95RuX27HJ3deJaeFF"></div><br/>
                            </div>
 <tr>
                            <td height="20"></td>
                            <td colspan="1"><a href="javascript:validateFormOnSubmit(this);" > <button type="submit" class="btn">Create User</button> </a>
</td>
                          </tr>


                        </table>  </html:form>
		                    </div>
                           
                        </div>
                    </div>
                  
                </div>
         <div align="center" >  Bola Ahmed Tinubu Free Education </div>

            </div>
            
      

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
  

 <!-- Javascript -->
        <script src="<%= request.getContextPath() %>/assets/bootstrap/js/bootstrap.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/js/jquery.backstretch.min.js"></script>
        <script src="<%= request.getContextPath() %>/assets/js/scripts.js"></script>
        
        <!--[if lt IE 10]>
            <script src="assets/js/placeholder.js"></script>
        <![endif]-->

<script>

$(document).ready(function() {
    $("#btnSubmit").click(function(){
        Validate();
    }); 
});


 function Validate() {
    // first clear any left over error messages
    $('#error p').remove();

    // store the error div, to save typing
    var error = $('#error');

    var idNumber = $('#idnumber').val();


    // assume everything is correct and if it later turns out not to be, just set this to false
    var correct = true;

    //Ref: http://www.sadev.co.za/content/what-south-african-id-number-made
    // SA ID Number have to be 13 digits, so check the length
    if (idNumber.length != 13 || !isNumber(idNumber)) {
        error.append('ID number does not appear to be authentic - input not a valid number');
        correct = false;
    }

    // get first 6 digits as a valid date
    var tempDate = new Date(idNumber.substring(0, 2), idNumber.substring(2, 4) - 1, idNumber.substring(4, 6));

    var id_date = tempDate.getDate();
    var id_month = tempDate.getMonth();
    var id_year = tempDate.getFullYear();

    var fullDate = id_date + "-" + (id_month + 1) + "-" + id_year;

    if (!((tempDate.getYear() == idNumber.substring(0, 2)) && (id_month == idNumber.substring(2, 4) - 1) && (id_date == idNumber.substring(4, 6)))) {
        error.append('<p>ID number does not appear to be authentic - date part not valid</p>');
        correct = false;
    }

    // get the gender
    var genderCode = idNumber.substring(6, 10);
    var gender = parseInt(genderCode) < 5000 ? "Female" : "Male";

    // get country ID for citzenship
    var citzenship = parseInt(idNumber.substring(10, 11)) == 0 ? "Yes" : "No";

    // apply Luhn formula for check-digits
    var tempTotal = 0;
    var checkSum = 0;
    var multiplier = 1;
    for (var i = 0; i < 13; ++i) {
        tempTotal = parseInt(idNumber.charAt(i)) * multiplier;
        if (tempTotal > 9) {
            tempTotal = parseInt(tempTotal.toString().charAt(0)) + parseInt(tempTotal.toString().charAt(1));
        }
        checkSum = checkSum + tempTotal;
        multiplier = (multiplier % 2 == 0) ? 1 : 2;
    }
    if ((checkSum % 10) != 0) {
        error.append('<p>ID number does not appear to be authentic - check digit is not valid</p>');
        correct = false;
    };


    // if no error found, hide the error message
    if (correct) {
        error.css('display', 'none');

        // clear the result div
        $('#result').empty();
        // and put together a result message
        $('#result').append('<p>South African ID Number:   ' + idNumber + '</p><p>Birth Date:   ' + fullDate + '</p><p>Gender:  ' + gender + '</p><p>SA Citizen:  ' + citzenship + '</p>');
    }
    // otherwise, show the error
    else {
        error.css('display', 'block');
    }
}

var isNumber = function isNumber(value) 
{
   return typeof value === 'number' && isFinite(value);
}
</script>

  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</html>
