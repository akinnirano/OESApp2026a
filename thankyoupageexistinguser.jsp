<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%> 
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean" %>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<%@ taglib uri="http://struts.apache.org/tags-logic" prefix="logic" %>

<%@ page language="java" %>
<%@ page contentType="text/html" %>
<%@ page pageEncoding="utf-8" %>
<%@ page errorPage="" %>


<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, com.hremsoft.frameworkbusinesslogic.frameworkaction.nurse.*,
 com.hremsoft.cgfns.controller.formbean.*,
com.hremsoft.oes.*" %>
<%@ page import="java.util.*, java.util.Collections, java.util.Date, javax.mail.*, javax.mail.internet.*" %>
 <%@ page  import="java.awt.*, java.text.SimpleDateFormat" %> 
<%@ page  import="java.io.*" %>
<%@ page  import="org.jfree.chart.*" %>
<%@ page  import="org.jfree.chart.axis.*" %>
<%@ page  import="org.jfree.chart.entity.*" %>
<%@ page  import="org.jfree.chart.labels.*" %> 
<%@ page  import="org.jfree.chart.plot.*" %>
<%@ page  import="org.jfree.chart.renderer.category.*" %>
<%@ page  import="org.jfree.chart.urls.*" %>
<%@ page  import="org.jfree.data.category.*" %>
<%@ page  import="org.jfree.data.general.*" %>
<html>
<head>
<!-- TemplateBeginEditable name="doctitle" -->
<title>Thank You Page</title>
<!-- TemplateEndEditable -->
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<!-- TemplateBeginEditable name="head" -->
<!-- TemplateEndEditable -->
   <link href="<html:rewrite page="/style.css" />" rel="stylesheet" type="text/css" />

   <link href="../../style.css" rel="stylesheet" type="text/css">

    <html:base/>
	<script language="javascript">
function googleSearch(){var pathurl1; var test1 = document.search.choice.value; var query1 = document.search.searchcateria.value; 
pathurl1="http://www.google.com/search?hl=en&lr=&q=" + query1; win_New1 = window.open(pathurl1,"win_New1","toolbar=yes, menubar=yes, resizable=yes, 
width=800,height=500,top=0,left=0,scrollbars=yes" ); win_New1.focus(); }
function expeditorSearch(){var pathurl; var test = document.search.choice.value; var query = document.search.searchcateria.value; 
pathurl="http://www.expeditors.com:8080/EXPD_Search/search.jsp?query=" + query; win_New = window.open(pathurl,"win_New","toolbar=yes, menubar=yes, 
resizable=yes, width=800,height=500,top=0,left=0,scrollbars=yes" ); win_New.focus(); }
//}w.google.com/search?hl=en&lr=&q=" + query;
</script>

<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />

<style type="text/css">
<!--
.style1 {color: #3366FF}
-->
</style>
</head>

<body>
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

<table width="100%" height="100%"  border="0" cellpadding="3" cellspacing="0" >
  <tr>
    <td height="91" colspan="5" valign="top"><table width="764" height="100%" border="0" align="center" cellpadding="0" cellspacing="0" 
style="background-color:#FFFFFF">
      <tr>
        <td height="34" colspan="3" >
          <div align="center"></div></td>
      </tr>
      <tr>
        <td height="17" colspan="3"></td>
      </tr>
      <tr>
        <td height="4" colspan="3"><hr></td>
        </tr>
      <tr>
        <td height="4" colspan="3">&nbsp;</td>
      </tr>
      <tr>
        <td height="8" colspan="3" class="listViewCalConflictAppt">&nbsp;</td>
      </tr>
      <tr>
        <td width="4" height="9">&nbsp;</td>
        <td width="4">&nbsp;</td>
        <td width="756"><table width="" border="0" align="left">
                       <tr>
                         <td><div align="left">
                           Thank you for using this login interface, but, we are sorry, the username is already in existence, ensure you change your username and then register again. Else, please kindly feel free to re-register. We need you to 
register because we want to satisfy you by knowing more about you.
                           <a href="http://applications.oes.com.ng" ><font color="blue">Click here to Continue</font></a></div></td>
                       </tr>
                       
              </table></td>
      </tr></table>
      <table width="761" height="100%" border="0" align="center" cellpadding="0" cellspacing="0" >
      <tr>
        <td width="761" colspan="3"><hr>          <div align="center">2012, Online Exams Simulation, Nigeria. </div></td>
      </tr>
    </table></td>
  </tr>
</table>
<div class="navigation">


			
	  </div>

		<div class="clearer">&nbsp;</div>

	</div>

	<div class="footer"><span class="left">

		&copy; 2012</span>

		<span class="right">Powered By: <a href="http://hremsoft.com">Hremsoft Nigeria Limited </a>		</span>

	    <div class="clearer"></div>

	</div>

</div>

</div>
