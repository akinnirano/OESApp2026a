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
          
	 document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/euser?method=execute"
           document.forms[0].submit();
	}
 </script>

<script src="<%= request.getContextPath() %>/html/common/1289124521.js" type="text/javascript"></script>


</head>
<body>

<c:if test="${pins == 'false'}">
    <c:redirect url="http://applications.oes.com.ng/" />
  </c:if>
<c:if test="${pins == 'true'}">
<%
  HttpSession session1 = request.getSession();

  String module = (String)session1.getAttribute("bundle");

%>

<div class="outer-container" align="center">

<div class="inner-container">

	
    <div class="header">
		 
	</div>

	<div>
	  <div align="center"><img src="<%= request.getContextPath() %>/html/images/naijauser.jpg"/></div>
	</div>

	<div class="main">

	 	  </div>
      <div align="right"><tr><td><tr>
    <td width="100%" ><div align="center"><h2><font>Update User Information </font></h2></div></td>
    </tr></td>
			</tr>
		  </div>
			</p>
		       <div align="center">
				  
                  <html:form action ="newcgfnspostutme/euser" method ="Post" enctype="multipart/form-data" onsubmit="return validateFormOnSubmit(this);">
                            <table border="0"cellpadding="3" cellspacing="" bgcolor='' focus="username">
<%-- tr>
                            <td width="336" align="left" colspan="2"> <a href="/newcgfnspostutme/portlet_action/newcgfnspostutme/bio">Do you want to keep your score securely? Be more secure. Secure Biometrically, Click here.</a> <br/><br/></td>
                          </tr --%>

	<tr>
                           <td colspan="3" align="right"><div align="left">All Information on this Interface is important. However, you can choose to leave out your parent and instructor email address.</div></td>
                           </tr>
                          <tr>
							<tr>
                           <td colspan="3" align="right" bgcolor="#CCCCCC"><div align="left">All Information on this Interface is important.</div></td>
                           </tr>
                          <tr>
                            <td width="336" align="right"><bean:message key ="app.hrem.firstname" /></td>
                            <td colspan="2" align="left"><html:text styleClass="teamNoticeBox" property="firstName" styleId="firstName" /></td>
                          </tr>
                          <tr>
                            <td align="right" class=""> <bean:message key ="app.hrem.lastname" />:</td>
                            <td colspan="3" align="left"><html:text styleClass="teamNoticeBox" property="lastName" styleId="lastName" />                          </tr>
                          
                          <tr>
                            <td align="right">Student Email:</td>
                            <td colspan="2" align="left"><html:text styleClass="teamNoticeBox" property="emailAddress" styleId="emailAddress" /></td>
                          </tr>
                           <tr>
                            <td align="right"><sup><font color="red"></font></sup>Instructor Email:</td>
                            <td colspan="2" align="left"><html:text styleClass="teamNoticeBox" property="instructor" styleId="instructor"/> </td>
                          </tr>
                          <tr>
                            <td align="right">
                            <sup><font color="red"></font></sup>Parent Email:</td>
                            <td colspan="2" align="left"><html:text styleClass="teamNoticeBox" property="parent" styleId="parent"/></td>
                          </tr>
                          
                          <tr>
                            <td align="right" class=""> Sex</td>
                            <td colspan="2"><html:select styleClass="teamNoticeBox" property="sex">
                                <html:option value="Male">Male</html:option>
                                <html:option value="Female">Female</html:option>
                                </html:select></td>
                          </tr>
					      <tr>
                          <td align="right">Telephone Number:</td>
                          <td width="72" align="left"><html:text property = "phone" styleClass="teamNoticeBox"  styleId="phone"/></td>
                          <td width="370" align="left">International Phone Format e.g (2348023238832) without + </td>
					      </tr>
                        <tr>
                           <td colspan="3" align="right" bgcolor="#CCCCCC"><div align="left">Demography Details: It is important for better support on education reports. The more you select an area the more focus administrators attach to that area.  </div></td>
                           </tr>  
                          <tr>
                            <td align="right">Student Class:</td>
                            <td align="left"><html:text styleClass="teamNoticeBox" property="schoolClass" styleId="schoolClass" /></td>
                          </tr>
                          <tr>
                            <td align="right">School Name:</td>
							<td align="left"><html:text styleClass="teamNoticeBox" property="schoolName" styleId="schoolName"/> </td>
                          </tr>
                          <tr>
                            <td align="right" class=""> Bundle Type Selected: (Important for proper analysis)</td>
                            <td colspan="2"><html:text styleClass="teamNoticeBox" property="sector" value="<%=module%>" />
                               </td>
                          </tr>
          
                          <tr>
                              <td colspan="3" align="right">&nbsp;</td>
                              </tr>
                      
					     

                     <tr>
                          <td align="right"> Select Country (with states):</td>
                          <td width="72" align="left"> <html:select property ="countryName" styleId="country" value="Nigeria" ></html:select>
</td>
                          <td width="370" align="left"></td>
					      </tr> 
<tr>
                          <td align="right"> Select State (with Local Government):</td>
                          <td width="72" align="left"><html:select property ="stateName" styleId="state" onchange="retrieveURL('/newcgfnspostutme/portlet_action/newcgfnspostutme/showlocal?id=' + this.value);"></html:select>
 <script language="javascript">
populateCountries("country", "state");
 </script></td>
                          <td width="370" align="left"></td>
					      </tr>
                         <tr><td align="left"></td>
                          <td align="center" colnspan="2">
                          <div align="center"><span id="model"></span>                   </div>
                         </td>
					      </tr>

                         <tr>
                           <td colspan="3" align="right" bgcolor="#CCCCCC"><div align="left">Login Details: Login Details: Your username & password should not have space in it. Please note this. In case you forget your username and password, kindly check your mail. </div></td>
                           </tr>
      

      
                         <tr>
                         <td colspan="3">&nbsp;</td>
                         </tr>
	
	
          
                         <tr>
                         <td align="right"><bean:message key ="app.hrem.username" /></td>
                         <td colspan="2" align="left"><html:text styleClass="teamNoticeBox" property="username" styleId="username" /> </td>
                         </tr>
                         <tr>
                         <td align="right"><bean:message key ="app.hrem.password" /></td>
                         <td colspan="2" align="left"><html:password styleClass="teamNoticeBox"  property="password" styleId="password" /></td>
                         </tr>
                         <tr>
                         <td align="right"><bean:message key ="app.hrem.reenterpassword" /></td>
                         <td colspan="2" align="left"><html:password styleClass="teamNoticeBox" property="passwordAgain" styleId="passwordAgain" /></td>
                        </tr>
      
                          
                          <%-- html:submit property ="operation" styleId="submit">
                                <bean:message key="app.hrem.login"/>
                            </html:submit --%>
                          <tr>
                            <td height="20"></td>
                            <td colspan="2"><a href="javascript:validateFormOnSubmit(this);" ><img src="<%= request.getContextPath() %>/html/images/regbutton.jpg" /></a></td>
                          </tr>
                        </table>
                 </html:form></div>
		  
          <div class="footer"> <span class="dateFormat">&copy; 2014. Powered By: <a href="http://www.hremsoft.com"> Hremsoft Nigeria Limited (HNL)</a></span>
	      </div>

            </div>



	
</div> 

</div>

</c:if>



  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>

</html>

<script>

function validateFormOnSubmit(theForm) {
var reason = "";

var notValid= "";


            

	
	

            var username= document.getElementById ("username"); if(username.value  == "" ){ alert('Please enter your username. '); }  
	
	var password= document.getElementById ("password"); if(password.value  == "" )  { alert('Please enter your password');      }   
 
		var passwordAgain= document.getElementById ("passwordAgain"); if(passwordAgain.value  == "" )  { alert('Please enter your password again');  notValid = 'notValid';   }
		 if(passwordAgain.value  != password.value )  { alert('Please enter your password again, the password is not the same.');   notValid = 'notValid'; }
if(password.value  != passwordAgain.value  )  { alert('Please enter the same password ');   notValid = 'notValid'; } 

 // reason += validateEmail(instructor);
 // reason += validateEmail(parent);

 // reason += validateEmail(emailAddress);
  reason += validatePhone(phone);
  reason += notValid;

      
  if (reason != "") { 
    alert("Some fields need correction:\n" + reason);
  }else{



document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/euser?method=execute"
document.forms[0].submit();

}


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





