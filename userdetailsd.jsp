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

<script>
function validation() {  

	var firstName= document.getElementById ("firstName"); if(firstName.value  == "" )  { alert('Please enter your first name ');  return false;    }   

            var lastName= document.getElementById ("lastName"); if(lastName.value  == "" ){ alert('Please enter your Last name. '); return false; }  
	
	var emailAddress= document.getElementById ("emailAddress"); if(emailAddress.value  == "" )  { alert('Please enter your parent email address');  return false;    }   
 
      var schoolClass= document.getElementById ("phone"); if(phone.value  == "" )  { alert('Please enter your phone number ');  return false;    }   

            var username= document.getElementById ("organisationName"); if(organisationName.value  == "" ){ alert('Please enter your company name. '); return false; }  
	
	 return true; } 
</script>

</head>

<body>

<c:if test="${pins == 'false'}">
    <c:redirect url="http://applications.oes.com.ng/" />
  </c:if>
<c:if test="${pins == 'true'}">

<div class="outer-container" align="center">

<div class="inner-container">

	<span class="sitename"><a href="index.html"></a></span>
    <div class="header"><div class="title" align="center">
		      <div class="slogan">
			    <div align="center">
			      <h2 class="style6"></h2>
			    </div>
        </div>

	  </div>
		
	</div>

	<div><%-- script type="text/javascript">
AC_FL_RunContent( 'codebase','http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=9,0,28,0','width','524','height','132','src','<%= request.getContextPath() %>/html/portlet/hremsoftcgfns/BibleCorresponding','quality','high','pluginspage','http://www.adobe.com/shockwave/download/download.cgi?P1_Prod_Version=ShockwaveFlash','movie','<%= request.getContextPath() %>/html/portlet/hremsoftcgfns/BibleCorresponding' ); //end AC code
                          </script --%></div>

	<div class="main">

	 	  </div>
      <div align="right"><tr><td><tr>
    <td width="100%" ><div align="center"><h2><font color="#0000CC">Subscriber User Information </font></h2></div></td>
    </tr></td>
			</tr>
		  </div>
			</p>
			<div align="left">
		        <table align="center">
		          <tr align="right"><td width="528"><div align="center">
                  <html:form action ="newcgfnspostutme/usera" method ="Post" enctype="multipart/form-data" onsubmit="return validation();">
                        <div><table width="" style="background-image:url(/html/images/K-Time-pix2.bmp); background-position:center;                               background-repeat:no-repeat" height="74" border="0" cellpadding="3" cellspacing="" bgcolor='' focus=                           "username" class="myArea">
                          <tr>
                            <td align="right">
                                <bean:message key ="app.hrem.firstname" />:&nbsp;&nbsp;
                               </td>
                            <td align="left">
                                  <html:text styleClass="teamNoticeBox" property="firstName" styleId="firstName" />
                                         </td>
                          </tr>
                          <tr>
                            <td align="right" class="">          <bean:message key ="app.hrem.lastname" />:
 &nbsp;&nbsp;                           </td>
                            <td align="left"><html:text styleClass="teamNoticeBox" property="lastName" styleId="lastName" />                            </td>
                          </tr>
                          
                          <tr>
                            <td align="right">
                                <bean:message key ="app.hrem.emailaddress" />:&nbsp;&nbsp;
                            </td>
                            <td align="left">
                                  <html:text styleClass="teamNoticeBox" property="emailAddress" styleId="emailAddress" />
                            </td>
                          </tr>
                          
                                                    
                           
                          
                        
                          
                          <tr>
                            <td align="right" class=""> 
          Sex
        </div></td>
        <td><html:select styleClass="teamNoticeBox" property="sex">
                <html:option value="Male">Male</html:option>
                <html:option value="Female">Female</html:option>
            </html:select>
            </td>
                          </tr>
                          
                          
          

      <tr>
        <td align="right">Telephone Number: &nbsp;</td>
        <td align="left"><html:text property = "phone" styleClass="teamNoticeBox" styleId="phone" /></td>
      </tr>
      

      
      <tr>
        <td align="right"><bean:message key ="app.hrem.country" /></td>
        <td align="left"><html:select property="countryName">
		            <html:option  value="">-Select a Country-</html:option>

                <html:optionsCollection styleClass="teamNoticeBox"  property="countryInfo" label="countryName" value="countryName" />
            </html:select><br/></td>
      </tr>
<tr>
        <td align="right">Company Name: &nbsp;</td>
        <td align="left"><html:text property = "organisationName" styleClass="teamNoticeBox" styleId="organisationName"/></td>
      </tr>
      
            
	  <br/>
        <tr >
          <td colspan="2">&nbsp;</td>
        </tr>
		 <%-- tr >
          <td colspan="2"><bean:message key ="app.hremsoft.passport" /></td>
        </tr>
        <tr >
          <td colspan="2">&nbsp;</td>
        </tr>
          <td><div align="right" class="lastView"><bean:message key ="app.hremsoft.userpassport" /></div></td>
          <td><html:file property = "passport" /></td>
        </tr --%>
          
          
          
         
      
                          
                          
                          <tr>
                            <td height="20"></td>
                            <td><html:submit property ="operation" >
                                <bean:message key="app.hrem.login"/>
                            </html:submit></td>
                          </tr>
                        </table>
                      </html:form></div></td>
				  </tr>
			  </table>
		  </div> 
          <div class="footer"> <span class="dateFormat">&copy; 2012.    

		Powered By: <a href="http://www.hremsoft.com">Hremsoft Nigeria Limited (HNL)</a>	      </span>
            <div class="clearer"></div>
	</div>

    </div>



	
</div>

</div>

</c:if>



  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>

</html>


