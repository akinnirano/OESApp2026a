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
<title>Interface Selection -  User.</title>
<style type="text/css">
<!--
.style13 {color: #006600}
-->
</style>

<%
  HttpSession session1 = request.getSession();
 String user = (String)session1.getAttribute("USER"); 
 String trialPin = (String)session1.getAttribute("trialpin"); 

%>



<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />

<link href="../../common/default.css" rel="stylesheet" type="text/css">
<script>

function validateFormOnSubmit(theForm) {
var pinnumberTest= document.getElementById ("pinnumberTest");
var ube= document.getElementById ("bundle1");
var upe= document.getElementById ("bundle2");

var mee= document.getElementById ("bundle3");

      var pinnumberTest= document.getElementById ("pinnumberTest"); if(pinnumberTest.value  == "" ){ alert('Please enter your pin. '); return false; }  

       if((mee.checked == false)  && (upe.checked == false) && (ube.checked == false) ){ alert('Please select a bundle type. '); return false; }  


document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/pinnumbera2?method=execute"
document.forms[0].submit();

  return true;
} 
</script>
<script src="<%= request.getContextPath() %>/html/portlet/hremsoftcgfns/Scripts/AC_RunActiveContent.js" type="text/javascript"></script>
<link href="../../common/style.css" rel="stylesheet" type="text/css">
</head>

<body>

<div class="outer-container" align="center">

<div class="inner-container">

	<span class="sitename"><a href="index.html"></a></span>
    <div class="header">

	</div>

	

	<div class="main">
	
		        <table width="986">
				   <tr>
		                    <td colspan="4"><h3 align="center" class="style13">&nbsp;</h3></td>
                  </tr><tr align="left"><td width="100%" valign="top"><div align="left" ><table width="100%" border="0"><tr>
		          <td width="2%">&nbsp;</td>
		          <td width="48%">       <div align="left">Thanks <c:out value ="${pk.fullName}"/>, you are welcome.</div>    </td>
		          <td width="49%" valign="top"> <div>
		            <div align="right"><a href="/newcgfnspostutme/portlet_action/newcgfnspostutme/out"> <font color="#0000CC">Logout</font></a> </div></td>
		          <td width="1%">&nbsp;</td>
		        </tr>
		      </table>
		                <table width="100%" border="0">
                     
                          <tr>
                            <td height="20" colspan="5" align="left"><div align="center">
                              <h3><strong>Interface Selection</strong></h3>
                            </div></td>
                          </tr> 
                       
                          <tr>
                            <td colspan="3"><div align="center"></div></td>
                          </tr>
                          <tr> 
                            <td colspan="3" align="center"> 
    <h3 align="center">Click the Interface you want. Note, there is still work in progress in the New Interface. </h3>  </td>
                          </tr>
                          <tr>
                            <td colspan="3">&nbsp;</td>
                          </tr>
                          <tr>
                            <td colspan="3"><div align="left">
                        <div align="left">
                        <table width="986" align="center">
                          <tr>
                            <td width="498"> <div align="center"><strong><a href="choosestyle"><img src="<%= request.getContextPath() %>/html/images/oldinferface.png" width="250" /></a><br/>
                            <br/>
                               
                            Old OES Interface </strong></div></td>
                            <td width="472" align="left"><div align="center"><strong><a href="dashboard"><img src="<%= request.getContextPath() %>/html/images/newinterface.png" width="250" /></a><br/>
                            <br/>
                            
                            New OES Interface </strong></div> <div align="left"></div></td>
                          </tr>
                        </table>
                     </div>
                      
        </div></td><td></td>
                          </tr>
                          <tr>
                            <td colspan="3"><div class="footer">

		                      <div align="center"><span class="left"> &copy; 2017.</span>
		                        
		                                                <span class="right">Powered By: <a href="http://hremsoft.com">Hremsoft OES Limited </a> </span>	                                                </div>
		                      <div class="clearer"></div>

	</div></td>
                          </tr>
                        </table>
		        </div></td>
		            </tr>
		      </table>
	  </td></tr>
  
<div>
              
        
                  



  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>

</html>

