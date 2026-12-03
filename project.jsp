<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="/WEB-INF/struts-html-el"  prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>


<%@ page language="java" %>
<%@ page contentType="text/html; charset=utf-8" language="java" import="java.sql.*,  javax.servlet.http.HttpSession" errorPage="" %>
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
          
	 document.forms[0].action = "/leadership/portlet_action/leadership/usera?method=execute"
           document.forms[0].submit();
	}
 </script>

<script src="<%= request.getContextPath() %>/html/common/1289124521.js" type="text/javascript"></script>


</head>

<body>
<%
HttpSession session1 = request.getSession(true);

 String user = (String)session1.getAttribute("USER"); 
 String username = (String)session1.getAttribute("username");
 String sex = (String)session1.getAttribute("sex"); 
 String email = (String)session1.getAttribute("email");
 String userbirthday = (String)session1.getAttribute("userbirthday");
 String ids = (String)session1.getAttribute("ids");

%>
<c:if test="${pins == 'false'}">
    <c:redirect url="http://ibhsoba.org/" />
  </c:if>
<c:if test="${pins == 'true'}">

<div class="outer-container" align="center">

<div class="inner-container">

	
    <div class="header">
		 
	</div>

	

	<div class="main">

	 	  </div>
      <div align="right"><tr><td><c:out value ="${USER}"/><tr>
    <td width="100%" ><div align="center"><h2><font>User Event / Project Information </font></h2></div></td>
    </tr></td>
			</tr>
		  </div>
			</p>
		       <div align="center">
				  
                  <html:form action ="newcgfnspostutme/projs" method ="Post"  >
                            <table border="0"cellpadding="3" cellspacing="" bgcolor='' focus="eventname">




						<tr>
                           <td colspan="3" align="right" bgcolor="#CCCCCC"><div align="left">All Information on this Interface is important.</div></td>
                           </tr>
                          
                          <tr>
                            <td align="right" class=""> <sup><font color="red"><strong>*</strong></font></sup>Project name:</td>
                            <td colspan="3" align="left"><input style="teamNoticeBox"  name="projectname" id= "eventTag" />                         </tr>
                          
                          <tr>
                            <td align="right">Project Description:</td>
                            <td colspan="1" align="left"><textarea  name="projectdescrp" > </textarea></td>
                            <td align="left"><div class="monthCalBodyDayItem">Please Describe The Event Project.<div></td>
          
                          </tr>
                          <tr>
                            <td align="right" class=""> Project Type:</td>
                            <td colspan="2"><select name="ptype" >
                                <option value="Project - Long term">Project - Long term</option>

                                </select></td>
                          </tr>
                        
                          
                          <tr>
                            <td align="right" class=""> Status:</td>
                            <td colspan="2"><select name="status" >
                                <option value="NotShared">Not Shared</option>
								<option value="Shared">Please Share</option>

                                </select></td>
                          </tr>
					     <tr>
                            <td height="20"></td>
                            <td colspan="2"><html:submit  styleId="submit">
                                Create Project
                            </html:submit></td>
                          </tr>
                          
                          
                        
                        </table>
                 </html:form></div>
		  
          <div class="footer"> <span class="dateFormat">&copy; 2015. Powered By: <a href="http://www.hremsoft.com"> Hremsoft OES Limited (HOES)</a></span>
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

var firstName= document.getElementById ("picturetag"); if(picturetag.value  == "" )  { alert('Please enter your PassPort Information');    }   





document.forms[0].action = "/leadership/portlet_action/leadership/picture?method=execute"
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





