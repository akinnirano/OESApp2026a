<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="/WEB-INF/struts-html-el"  prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>


<%@ page language="java" %>
<%@ page contentType="text/html; charset=utf-8" language="java" import="java.sql.*" errorPage="" %>
<head>
<title>Members Registration</title>

<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />

<link href="../../common/default.css" rel="stylesheet" type="text/css">
<style type="text/css">
<!--
.style1 {color: #FF0000}
.style2 {color: #000099}
.style3 {
	font-family: "Comic Sans MS";
	color: #FFCC00;
}
.style4 {color: #660000}
.style5 {
	font-family: "Comic Sans MS";
	color: #009933;
}
.style6 {color: #FFFFFF}
-->
</style>
<link href="../../common/style.css" rel="stylesheet" type="text/css">
<script language="JavaScript">
	function submitForm()
	{
          
	 document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/usera?method=execute"
           document.forms[0].submit();
	}
 </script>

<script>

function validateFormOnSubmit(theForm) {
var reason = "";
var username= document.getElementById ("username");
var password= document.getElementById ("password");
var phone= document.getElementById ("phone");

var passwordAgain= document.getElementById ("passwordAgain");
var schoolClass= document.getElementById ("schoolClass"); 
var emailAddress= document.getElementById ("emailAddress");
var lastName= document.getElementById ("lastName"); 
var firstName= document.getElementById ("firstName");

var firstName= document.getElementById ("firstName"); if(firstName.value  == "" )  { alert('Please enter your first name ');  return false;    }   

            var lastName= document.getElementById ("lastName"); if(lastName.value  == "" ){ alert('Please enter your Last name. '); return false; }  
	
	var emailAddress= document.getElementById ("emailAddress"); if(emailAddress.value  == "" )  { alert('Please enter your parent email address');  return false;    }   
 
      var schoolClass= document.getElementById ("schoolClass"); if(schoolClass.value  == "" )  { alert('Please enter your school class ');  return false;    }   

            var username= document.getElementById ("username"); if(username.value  == "" ){ alert('Please enter your username. '); return false; }  
	
	var password= document.getElementById ("password"); if(password.value  == "" )  { alert('Please enter your password');  return false;    }   
 
		var passwordAgain= document.getElementById ("passwordAgain"); if(passwordAgain.value  == "" )  { alert('Please enter your password again');  return false;    }
		 if(passwordAgain.value  != password.value )  { alert('Please enter your password again, the password is not the same.');  return false;    }


  reason += validateEmail(emailAddress);
  reason += validatePhone(phone);
      
  if (reason != "") { 
    alert("Some fields need correction:\n" + reason);
    return false;
  }
if(password.value  != passwordAgain.value  )  { alert('Please enter the same password ');  return false;    } 

document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/usera?method=execute&username=username&password=password&email=emailAddress&phone=phone"
document.forms[0].submit();

  return true;
}




function validatePhone(fld) {
    var error = "";
    var stripped = fld.value.replace(/[\(\)\.\-\ ]/g, '');     

   if (fld.value == "") {
        error = "You didn't enter a phone number.\n";
        fld.style.background = 'Yellow';
    } else if (isNaN(parseInt(stripped))) {
        error = "The phone number contains illegal characters.\n";
        fld.style.background = 'Yellow';
    } else if (!(stripped.length == 13)) {
        error = "The phone number is the wrong length. Make sure you included an area code.\n";
        fld.style.background = 'Yellow';
    } 
    return error;
}

function trim(s)
{
  return s.replace(/^\s+|\s+$/, '');
} 

function validateEmail(fld) {
    var error="";
    var tfld = trim(fld.value);                        // value of field with whitespace trimmed off
    var emailFilter = /^[^@]+@[^@.]+\.[^@]*\w\w$/ ;
    var illegalChars= /[\(\)\<\>\,\;\:\\\"\[\]]/ ;
    
    if (fld.value == "") {
        fld.style.background = 'Yellow';
        error = "You didn't enter an email address.\n";
    } else if (!emailFilter.test(tfld)) {              //test email for illegal characters
        fld.style.background = 'Yellow';
        error = "Please enter a valid email address.\n";
    } else if (fld.value.match(illegalChars)) {
        fld.style.background = 'Yellow';
        error = "The email address contains illegal characters.\n";
    } else {
        fld.style.background = 'White';
    }
    return error;
}

function validatePassword(fld) {
    var error = "";
    var illegalChars = /[\W_]/; // allow only letters and numbers 
 
    if (fld.value == "") {
        fld.style.background = 'Yellow';
        error = "You didn't enter a password.\n";
    } else if ((fld.value.length < 7) || (fld.value.length > 15)) {
        error = "The password is the wrong length. \n";
        fld.style.background = 'Yellow';
    } else if (illegalChars.test(fld.value)) {
        error = "The password contains illegal characters.\n";
        fld.style.background = 'Yellow';
    } else if (!((fld.value.search(/(a-z)+/)) && (fld.value.search(/(0-9)+/)))) {
        error = "The password must contain at least one numeral.\n";
        fld.style.background = 'Yellow';
    } else {
        fld.style.background = 'White';
    }
   return error;
}  
</script>




</head>

<body>

<c:if test="${pins == 'false'}">
    <c:redirect url="http://naijaexamsecrets.com/web/simulation/Jamb" />
  </c:if>
<c:if test="${pins == 'true'}">

<div class="outer-container" align="center">

<div class="inner-container">

	
    <div class="header">
		
	</div>

	<div><img src="<%= request.getContextPath() %>/html/images/naijauser.jpg"/></div>

	<div class="main">

	 	  </div>
      <div align="right"><tr><td><tr>
    <td width="100%" ><div align="center"><h2><font>User Information </font></h2></div></td>
    </tr></td>
			</tr>
		  </div>
			</p>
			<div align="left">
		        <table align="center" width="810">
		          <tr align="right"><td width="800"><div align="center">
                  <html:form action ="newcgfnspostutme/usera" method ="Post" enctype="multipart/form-data" onsubmit="return validateFormOnSubmit(this);">
                            <table border="0"cellpadding="3" cellspacing="" bgcolor='' focus="username">
                          <tr>
                            <td width="421" align="right"><bean:message key ="app.hrem.firstname" /></td>
                            <td width="353" align="left"><html:text styleClass="teamNoticeBox" property="firstName" styleId="firstName" /></td>
                          </tr>
                          <tr>
                            <td align="right" class=""> <bean:message key ="app.hrem.lastname" />:</td>
                            <td align="left"><html:text styleClass="teamNoticeBox" property="lastName" styleId="lastName" /> <td width="4">
                          </tr>
                          
                          <tr>
                            <td align="right"><bean:message key ="app.hrem.emailaddress" />:</td>
                            <td align="left"><html:text styleClass="teamNoticeBox" property="emailAddress" styleId="emailAddress" /></td>
                          </tr>
                          
                          <tr>
                            <td align="right">Student Class:</td>
                            <td align="left"><html:text styleClass="teamNoticeBox" property="schoolClass" styleId="schoolClass" /></td>
                          </tr>
                          <tr>
                            <td align="right">School Name:</td>
							<td align="left"><html:text styleClass="teamNoticeBox" property="schoolName"/> </td>
                          </tr>
                           <tr>
                            <td align="right"><sup><font color="red">**</font></sup>Instructor Email:</td>
                            <td align="left"><html:text styleClass="teamNoticeBox" property="instructor" styleId="parent"/> </td>
                          </tr>
                          <tr>
                            <td align="right">
                            <sup><font color="red">**</font></sup>Parent Email:</td>
                            <td align="left"><html:text styleClass="teamNoticeBox" property="parent" styleId="parent"/></td>
                          </tr>
                          <tr>
                            <td align="right">Birth Day Month:</td> 
							<td align="left"><html:select styleClass="teamNoticeBox" property="dateOfBirth">
                                             <html:option value="Jaunary">Jaunary</html:option>
                                             <html:option value="Feburary">Feburary</html:option>
                                             <html:option value="March">March</html:option>
                                             <html:option value="April">April</html:option>
                                             <html:option value="May">May</html:option>
                                             <html:option value="June">June</html:option>
                                             <html:option value="July">July</html:option>
                                             <html:option value="August">August</html:option>
                                             <html:option value="September">September</html:option>
                                             <html:option value="October">October</html:option>
                                             <html:option value="November">November</html:option>
                                             <html:option value="December">December</html:option>
                
                                             </html:select> </td>
                          </tr>
                          
                           
                          
                          <tr>
                            <td align="right">Age:</td>
                            <td align="left"><html:text styleClass="teamNoticeBox" property="age"/>
<html:hidden styleClass="teamNoticeBox" property="method" value="execute" styleId="execute"/></td>
                          </tr>
                          
                          <tr>
                            <td align="right" class=""> Sex</td>
                            <td><html:select styleClass="teamNoticeBox" property="sex">
                                <html:option value="Male">Male</html:option>
                                <html:option value="Female">Female</html:option>
                                </html:select></td>
                          </tr>
                          
                          
          
                          <tr>
                              <td align="right"><bean:message key ="app.hrem.hobbies" /></td>
                              <td align="left"><html:text property = "hobby" styleClass="teamNoticeBox"/></td>
                         </tr>
                      
					      <tr>
                          <td align="right">Telephone Number:</td>
                          <td align="left"><html:text property = "phone" styleClass="teamNoticeBox"  styleId="phone"/></td>
                          </tr>
      
                         <tr>
                         <td align="right"><bean:message key ="app.hrem.state" /></td>
                         <td align="left"><html:select property="stateName">
		                                  <html:option  value="">-Select a State-</html:option>

                                          <html:optionsCollection styleClass="teamNoticeBox"  property="stateInfo" label="stateName" value="id" />
                                          </html:select></td>
                         </tr>
      
                          <tr>
                          <td align="right"><bean:message key ="app.hrem.country" /></td>
                          <td align="left"><html:select property="countryName">
		                                   <html:option  value="">-Select a Country-</html:option>

                                           <html:optionsCollection styleClass="teamNoticeBox"  property="countryInfo" label="countryName" value="countryName" />
                                           </html:select><br/></td>
                         </tr>
      
            
                         <tr>
                         <td colspan="2">&nbsp;</td>
                         </tr>
	
	
          
                         <tr>
                         <td align="right"><bean:message key ="app.hrem.username" /></td>
                         <td align="left"><html:text styleClass="teamNoticeBox" property="username" styleId="username" /> </td>
                         </tr>
                         <tr>
                         <td align="right"><bean:message key ="app.hrem.password" /></td>
                         <td align="left"><html:password styleClass="teamNoticeBox"  property="password" styleId="password" /></td>
                         </tr>
                         <tr>
                         <td align="right"><bean:message key ="app.hrem.reenterpassword" /></td>
                         <td align="left"><html:password styleClass="teamNoticeBox" property="passwordAgain" styleId="passwordAgain" /></td>
                        </tr>
      
                          
                          <%-- html:submit property ="operation" styleId="submit">
                                <bean:message key="app.hrem.login"/>
                            </html:submit --%>
                          <tr>
                            <td height="20"></td>
                            <td><a href="javascript:validateFormOnSubmit(this);" ><img src="<%= request.getContextPath() %>/html/images/regbutton.jpg" /></a></td>
                          </tr>
                        </table>
                    </html:form></div></td>
				  </tr>
			  </table>
		  </div> 
          <div class="footer"> <span class="dateFormat">&copy; 2012. Powered By: <a href="http://www.hremsoft.com">Hremsoft Nigeria Limited (HNL)</a></span>
	      </div>

            </div>



	
</div> 

</div>

</c:if>



  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>

</html>


