<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="http://portals.apache.org/bridges/struts/tags-portlet-html" prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core"%>
<%@ page language="java" %>
<%@ page contentType="text/html; charset=utf-8" language="java" import="java.sql.*" errorPage="" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator,
com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.FrameworkLoginLogic10,
com.hremsoft.cgfns.ejb.entity.framework.users.*" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Successful Registration</title>
<%
  HttpSession session1 = request.getSession();
 String user = (String)session1.getAttribute("USER"); 
  String module = (String)session1.getAttribute("bundle");
Integer daysleft= (Integer)session1.getAttribute("daysleft");

%>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Registration Accepted</title>

<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />

<link href="../../common/default.css" rel="stylesheet" type="text/css">
<script>

function validateFormOnSubmit(theForm) {

document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/pinnumbera?method=execute"
document.forms[0].submit();

  return true;
} 
</script>
<script src="<%= request.getContextPath() %>/html/portlet/hremsoftcgfns/Scripts/AC_RunActiveContent.js" type="text/javascript"></script>
<link href="../../common/style.css" rel="stylesheet" type="text/css">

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

<div class="outer-container" align="center"> 

<div class="inner-container">

	<span class="sitename"><a href="index.html"></a></span>
    <div class="header">

	</div>

	 

	<div class="main">
	
		        <table width="100%"><tr align="left"><td width="100%" valign="top"><div align="left" >
		            <table width="100%" border="0">
                          <tr>
                            <td colspan="3" valign="top"><a href="http://applications.applications.oes.com.ng"><img src="http://applications.applications.oes.com.ng/flash/oeshome.gif" width="120" /></a>&nbsp;&nbsp;</td>
                          </tr>
                          <tr>
                            <td colspan="3"><div align="center">
                              <h2><strong>To Buy Online Pins </strong></h2>
                            </div></td>
                          </tr>
                           
                          <tr>
                            <td colspan="3"><div align="center"><img src="http://applications.applications.oes.com.ng/flash/instruction.gif" width="946" height="456" /></div></td>
                          </tr>
                          <tr>
                            <td colspan="3"> <div align="center">
    <table width="100%" border="0">
      <tr>
        <td width="39%" valign="top"><table width="100%">
        <tr>
            <td><div align="center"><a href="http://naijaexamsecrets.com/contactswebpay200/portlet_action/contactswebpay200/view"><img src="<%= request.getContextPath() %>/html/images/200.png" width="200" /></a></div></td>
            <td><div align="center"><a href="http://naijaexamsecrets.com/contactswebpay4000/portlet_action/contactswebpay4000/view"></a></div></td>
            <td><div align="center"><a href="http://naijaexamsecrets.com/contactswebpay5000/portlet_action/contactswebpay5000/view"></a></div></td>
          </tr>
<tr>
            <td colspan="3">&nbsp;</td>
          </tr>
          <tr>
            <td><div align="center"><a href="http://naijaexamsecrets.com/contactswebpay/portlet_action/contactswebpay/view"><img src="http://applications.oes.com.ng/flash/5001.gif" width="200"  /></a></div></td>
            <td><div align="center"><a href="http://naijaexamsecrets.com/contactswebpay700/portlet_action/contactswebpay700/view"><img src="http://applications.oes.com.ng/flash/700.gif" width="200" /></a></div></td>
            <td><div align="center"><a href="http://naijaexamsecrets.com/contactswebpay1000/portlet_action/contactswebpay1000/view"><img src="http://applications.oes.com.ng/flash/1000.gif" width="200" /></a></div></td>
          </tr>
          <tr>
            <td colspan="3">&nbsp;</td>
          </tr>
          <tr>
            <td><div align="center"><a href="http://naijaexamsecrets.com/contactswebpay2000/portlet_action/contactswebpay2000/view"><img src="http://applications.oes.com.ng/flash/2000.gif" width="200" /></a></div></td>
            <td><div align="center"><a href="http://naijaexamsecrets.com/contactswebpay4000/portlet_action/contactswebpay4000/view"><img src="http://applications.oes.com.ng/flash/4000.gif" width="200" /></a></div></td>
            <td><div align="center"><a href="http://naijaexamsecrets.com/contactswebpay5000/portlet_action/contactswebpay5000/view"><img src="http://applications.oes.com.ng/flash/5000.gif" width="200" /></a></div></td>
          </tr>
 
          <tr>
            <td colspan="3">&nbsp;</td>
          </tr>
          <tr>
            <td colspan="3">&nbsp;</td>
          </tr>
          <tr>
            <td colspan="3">&nbsp;</td>
          </tr>
        </table></td>
      </tr>
    </table> 
  </div> </td>
                          </tr>
                          <tr>
                            <td colspan="3">&nbsp;</td>
                          </tr>
                          <tr>
                            <td colspan="3" align="left"><div>  
 
</div> 
          <div>
               <table width="100%" align="center">
		          <tr align="right"><td width="100%"><div align="center">
		            <table width="100%" border="0">
                          <tr>
                            <td><div align="center"><img src="http://applications.applications.oes.com.ng/flash/security.jpg" width="420" height="53" /></div></td>
                          </tr>
                    </table>
        </td>
                 </tr>
                          <tr>
                            <td colspan="3"><div class="footer" width="980">

		                      <div align="center"><span class="left"> &copy; 2013.</span>
		                        
		                                                <span class="right">Powered By: <a href="http://hremsoft.com">Hremsoft Online Examination Simulation </a> </span>
		                        
	                                                </div>
		                      <div class="clearer"></div>

	</div></td>
                          </tr>
            </table>
		        </div></td>
		            </tr>
                          <tr>
                            <td colspan="3"></td>
                          </tr>
		      </table>
	  <div class="content">
	
		<div class="descr"></div>

	    <div align="right"><tr>
		      <td>
	          </td>
			</tr>
	    </div>
			</p>
	 
<div>  </td></tr>
  
<div>
               <table>
		        
        
                  



  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>

</html>



</html>
