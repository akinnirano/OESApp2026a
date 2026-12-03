<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="http://portals.apache.org/bridges/struts/tags-portlet-html" prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core"%>
<%@ page language="java" %>
<%@ page contentType="text/html; charset=utf-8" language="java" import="java.sql.*" errorPage="" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator,
com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.FrameworkLoginLogic10, com.hremsoft.cgfns.controller.formbean.*,

com.hremsoft.cgfns.ejb.entity.framework.users.*, com.hremsoft.cgfns.ejb.entity.framework.lessons.*" %>

<!DOCTYPE html>
  <html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
 <!--Import Google Icon Font-->
 <link href="http://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
 <!--Import materialize.css-->
 <link type="text/css" rel="stylesheet" href="<%= request.getContextPath() %>/html/common/css/materialize.min.css"  media="screen,projection"/>

 <!--Let browser know website is optimized for mobile-->
 <meta name="viewport" content="width=device-width, initial-scale=1.0"/><meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Instructions</title>

<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />

<link href="../../common/default.css" rel="stylesheet" type="text/css">
<style type="text/css">
<!--
.style1 {
	color: #FF0000;
	font-family: "Comic Sans MS";
}
.style5 {	font-family: "Comic Sans MS";
	color: #009933;
}
.style6 {
	font-family: "Comic Sans MS";
	font-weight: bold;
	color: #006600;
}
.style7 {font-family: "Comic Sans MS"}
.style8 {
	color: #003399;
	font-size: 1.5em;
}
.style10 {
	font-size: 1.5em;
	color: #FF0000;
}
.style11 {color: #0000FF}
.style12 {
	color: #003300
}
-->
</style>
<script src="<%= request.getContextPath() %>/html/portlet/hremsoftcgfns/Scripts/AC_RunActiveContent.js" type="text/javascript"></script>
<link href="../../common/style.css" rel="stylesheet" type="text/css">
</head>
<%
  HttpSession session1 = request.getSession();
 String user = (String)session1.getAttribute("USER");
QuestionGeneralSubmitPin answerquestion1= (QuestionGeneralSubmitPin)session1.getAttribute("answerquestion1");
%>

<%

Collection question = (Collection)request.getSession().getAttribute("question");
//String time = (String)request.getSession().getAttribute("time");
//String d = (String)request.getSession().getAttribute("d");
LessonsTO lesson = (LessonsTO )request.getSession().getAttribute("lesson");
String idvaluenow = (String)request.getSession().getAttribute("iddd");
Integer daysleft= (Integer)session1.getAttribute("daysleft");


%>

<body>
<div style="position:absolute; z-index:-1;">
<object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=8,0,0,0" width="1350" height="700">
<param name="movie" value="http://applications.oes.com.ng/flash/backfinal4.swf" />
<param name="quality" value="high" />
<param name="wmode" value="transparent">
<embed src="http://applications.oes.com.ng/flash/backfinal4.swf" quality="high" type="application/x-shockwave-flash" width="1350" height="700" wmode="transparent" pluginspage="http://www.macromedia.com/go/getflashplayer" />
</object>
</div>
<div class="outer-container" align="center">
 <table width="100%" border="0">
  
  <tr>
    <td colspan="3" align="right"><div align="right"><img src="http://applications.oes.com.ng/flash/gtlogo.png" /></div></td>
  </tr>
</table>

<c:if test="${empty users.lastName}">
    <c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/gview" />
  </c:if>

<c:if test="${!empty users.lastName}"> 
<div class="outer-container" align="center">

<div class="container">

	<table width="100%" border="0">
  <tr>
    <td width="986"><div class="header">

	</div>
</td>
  </tr>
  <tr>
    <td>&nbsp;<table width="100%" border="0" class="responsive-table card orange-grey lighten-4">
  <tr>
    <td width="1%">&nbsp;</td>
    <td colspan="1"><div align="left">Welcome <strong>
      <c:out value ="${pk.fullName}"/>
    </strong>.</div></td>
    <td></td>
    <td>&nbsp;</td>
    <td><div align="left"><a href="/newcgfnspostutme/portlet_action/newcgfnspostutme/out"> <font color="#0000CC">Logout</font></a> </div></td>
    <td width="1%">&nbsp;</td>
  </tr>

  <tr>
    <td width="11%" >&nbsp;</td>
    <td width="11%" >&nbsp;</td>
    <% String daymessage="Your account balance will be calculated when you login again, thank you.";  %>
    <td width="31%" >&nbsp;</td>
    <% if (null != daysleft){%>
    <td width="9%" >You have <strong> <%=daysleft%> </strong> days left. </td>
    <td width="7%" ><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/onlinepurchase">Top up my account</a> </td>
    <%}%>
    <% if (null == daysleft){%>
    <td width="14%" ><div align="left"><strong> <%=daymessage%> </strong><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/onlinepurchase">Top up my account</a></div></td>
    <%}%>
  </tr>
 
  <tr>
    
  
 
 
</table><div class="main">
	  <div class="content">
	    <h3 align="left">&nbsp;</h3>
		

	    </p>
<div align="left">
    
</div>
<div>  
  <div align="center">
    <h2>Instructions on Exams Module To  Practise on</h2><table width="100%" border="0" class="responsive-table card orange-grey lighten-4">
  <tr>
    <td width="4%">&nbsp;</td>
    <td colspan="2">&nbsp;</td>
    <td width="3%">&nbsp;</td>
  </tr>  
  <tr>
    <td>&nbsp;</td>
    <td colspan="2">Welcome to Online Exams Simulation Screen. Based on <strong><%=lesson.getLessonTitle()%> Topic Selected</strong>, questions will be simulated for you and it is expected you get a good score because contiunous practise makes perfection. <br/><br/>As soon as you click start simulation, you will be timed on a count down timer from 60 mins. You are expected to finish your questions within this timing.<br/><br/> <strong><c:out value ="${pk.fullName}"/></strong>
, your test is ready. The exam has <strong><%=question.size()%> questions</strong> which you have to answer with specified minutes. Calculators are permitted for this test, and it is recommended you have some rough paper to work on.

You will have to work quickly and accurately to perform well in this test.<br/><br/> If you do not know the answer to a question, leave it and come back to it if you have time. Each question will have four possible option answers, one of which is correct answer. You need to scroll down to answer the test and you can skip questions if you do not know it.

You can submit your test at any time. If the time limit is up before you click submit button the test will automatically be submitted while marking the answer you have selected. It is recommended to keep working until the time limit is up.

Click on Start Simulation button when you are ready to begin. The screen is self timed.  </td>
    <td>&nbsp;</td>
  </tr>

<tr>
    <td>&nbsp;</td>
    <td colspan="2"><div align="left"><h3>For Objective Questions (Active)</h3></div></td>
    <td>&nbsp;</td>
  </tr>

<%-- tr>
    <td>&nbsp;</td>
    <td colspan="2"><div align="left"><input type="radio" name="sty" value="onequestion" id=""  onclick="myFunction1();hide('all');show('some');return true; " id="y" />See One Question Per Page (Work in Progress...)</div></td>
    <td>&nbsp;</td>
  </tr --%> 
<tr>
    <td>&nbsp;</td>
    <td colspan="2"><div align="left"><input name="sty" type="radio" id="r1" value="allquestions" checked="checked"  onclick="myFunction();hide('some');show('all');return true; " />

    <label for="r1">See All Questions At Once</label>
</div></td>
    <td>&nbsp;</td>
  </tr>

  <tr>
    <td>&nbsp;</td>
    <td width="40%" valign="top"><div id="all" style="DISPLAY:">
<a href="aboutquerynow12?iddd=<c:out value="${iddd}"/>&type=Radio" class="btn waves-effect waves-light z-depth-3 orange" type="submit" name="action">Start Simulation
      </a>
<%-- a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow12?iddd=<c:out value="${iddd}"/>&type=Radio'>
<img src="<%= request.getContextPath() %>/html/images/startbutton.gif"  /></a --%></div><div id="some" style="DISPLAY:none">
<a href="aboutquerynow19?iddd=<c:out value="${iddd}"/>&type=Radio" class="btn waves-effect waves-light z-depth-3 orange" type="submit" name="action">Start Simulation
      </a>
<%-- a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow19?iddd=<c:out value="${iddd}"/>&type=Radio'>
<img src="<%= request.getContextPath() %>/html/images/startbutton.gif"  /></a --%></div></td>
    <td width="53%" rowspan="3" valign="top"><table width="100%" border="0">
      <tr>
        <td><% if (lesson.getLessonTitle().endsWith("Number Bases and Numeration")){%><iframe width="420" height="290" src="//www.youtube.com/embed/fAQoud1nDLw" frameborder="0" allowfullscreen></iframe> <%}%>
<% if (lesson.getLessonTitle().endsWith("Number Bases and Numeration")){%><iframe width="420" height="290" src="//www.youtube.com/embed/FP23OULGIDM" frameborder="0" allowfullscreen></iframe> <%}%>
<% if (lesson.getLessonTitle().endsWith("Number Bases and Numeration")){%><iframe width="420" height="290" src="//www.youtube.com/embed/REdmNYAfMkU" frameborder="0" allowfullscreen></iframe> <%}%></td>
 <% if (lesson.getLessonTitle().endsWith("Number Bases and Numeration")){%><iframe width="420" height="290" src="//www.youtube.com/embed/tQhZlG47LhQ" frameborder="0" allowfullscreen></iframe> <%}%>
<% if (lesson.getLessonTitle().endsWith("Number Bases and Numeration")){%><iframe width="420" height="290" src="//www.youtube.com/embed/jgl5lkZVAiM" frameborder="0" allowfullscreen></iframe> <%}%>
<% if (lesson.getLessonTitle().endsWith("Number Bases and Numeration")){%><iframe width="420" height="290" src="//www.youtube.com/embed/jpk-76h9o2o" frameborder="0" allowfullscreen></iframe>  <%}%>
<% if (lesson.getLessonTitle().endsWith("Number Bases and Numeration")){%><iframe width="420" height="290" src="//www.youtube.com/embed/O_U51DcDJ4c" frameborder="0" allowfullscreen></iframe>  <%}%>
<% if (lesson.getLessonTitle().endsWith("Number Bases and Numeration")){%><iframe width="420" height="290" src="//www.youtube.com/embed/ohZs6vnUuDc" frameborder="0" allowfullscreen></iframe> <%}%>
<% if (lesson.getLessonTitle().endsWith("Number Bases and Numeration")){%><iframe width="420" height="290" src="//www.youtube.com/embed/FCph_6r704Y" frameborder="0" allowfullscreen></iframe> <%}%>

<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Number Base")){%><iframe width="420" height="290" src="//www.youtube.com/embed/fAQoud1nDLw" frameborder="0" allowfullscreen></iframe> <%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Number Base")){%><iframe width="420" height="290" src="//www.youtube.com/embed/FP23OULGIDM" frameborder="0" allowfullscreen></iframe> <%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Number Base")){%><iframe width="420" height="290" src="//www.youtube.com/embed/REdmNYAfMkU" frameborder="0" allowfullscreen></iframe> <%}%></td>
 <% if (lesson.getLessonTitle().startsWith("UPE - Maths: Number Base")){%><iframe width="420" height="290" src="//www.youtube.com/embed/tQhZlG47LhQ" frameborder="0" allowfullscreen></iframe> <%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Number Base")){%><iframe width="420" height="290" src="//www.youtube.com/embed/jgl5lkZVAiM" frameborder="0" allowfullscreen></iframe> <%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Number Base")){%><iframe width="420" height="290" src="//www.youtube.com/embed/jpk-76h9o2o" frameborder="0" allowfullscreen></iframe>  <%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Number Base")){%><iframe width="420" height="290" src="//www.youtube.com/embed/O_U51DcDJ4c" frameborder="0" allowfullscreen></iframe>  <%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Number Base")){%><iframe width="420" height="290" src="//www.youtube.com/embed/ohZs6vnUuDc" frameborder="0" allowfullscreen></iframe> <%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Number Base")){%><iframe width="420" height="290" src="//www.youtube.com/embed/FCph_6r704Y" frameborder="0" allowfullscreen></iframe> <%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Indices")){%><iframe width="420" height="290" src="//www.youtube.com/embed/Bb6n3jkx-wg" frameborder="0" allowfullscreen></iframe><%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Indices")){%><iframe width="420" height="290" src="//www.youtube.com/embed/CkBM60e9v_8" frameborder="0" allowfullscreen></iframe><%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Trigonometry")){%><iframe width="420" height="290" src="//www.youtube.com/embed/y3XCqkFAB9o" frameborder="0" allowfullscreen></iframe><%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Trigonometry")){%><iframe width="420" height="290" src="//www.youtube.com/embed/KUIFwiVQ6qU" frameborder="0" allowfullscreen></iframe><%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Trigonometry")){%><iframe width="420" height="290" src="//www.youtube.com/embed/TXF0VzQesno" frameborder="0" allowfullscreen></iframe><%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Trigonometry")){%><iframe width="420" height="290" src="//www.youtube.com/embed/-0kO0TKJpMo" frameborder="0" allowfullscreen></iframe><%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Trigonometry")){%><iframe width="420" height="290" src="//www.youtube.com/embed/mAZ_CmD4k28" frameborder="0" allowfullscreen></iframe><%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Matrices and Determinant")){%><iframe width="420" height="290" src="//www.youtube.com/embed/xyAuNHPsq-g" frameborder="0" allowfullscreen></iframe><%}%>

<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Matrices and Determinant")){%><iframe width="420" height="290" src="//www.youtube.com/embed/lMtXsLpiOxk" frameborder="0" allowfullscreen></iframe><%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Matrices and Determinant")){%><iframe width="420" height="290" src="//www.youtube.com/embed/jZhfve_9vPs" frameborder="0" allowfullscreen></iframe><%}%>
<% if (lesson.getLessonTitle().startsWith("UPE - Maths: Matrices and Determinant")){%><iframe width="420" height="290" src="//www.youtube.com/embed/aKhhYguY0DQ" frameborder="0" allowfullscreen></iframe><%}%>


</td>
      
 </tr>
    </table></td>
    <td>&nbsp;</td>
  </tr>
<tr>
    <td>&nbsp;</td>
    <td><%-- div align="left"><h3>OR: For Theory Questions (Not Active)</h3></div --%></td>
    <td>&nbsp;</td>
  </tr>
<tr>
    <td>&nbsp;</td>
    <td valign="top"><div align="left"><%-- a href='#'>
<img src="<%= request.getContextPath() %>/html/images/startbutton.gif"  /></a --%></div></td>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <td colspan="4">&nbsp;</td>
  </tr>
</table>

  </div>
</div> 
          <div>
               <table>
		          <tr align="right"><td width="986"><div class="footer" >

		<span class="left"> 

		&copy; 2012-2015.</span>

		<span class="right">Powered By: <a href="http://hremsoft.com">Hremsoft OES Limited </a>		</span>

		<div class="clearer"></div>


	</div>

</c:if>
<script type="text/javascript" src="https://code.jquery.com/jquery-2.1.1.min.js"></script>
<script type="text/javascript" src="<%= request.getContextPath() %>/html/common/js/materialize.min.js"></script>


  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>

</html>



<script type="text/JavaScript">  
 
<!--  
function show(id)  
{  
     if (document.getElementById(id).style.display == 'none')  
     {  
          document.getElementById(id).style.display = '';  

     }  
}
function checkoption(y)  
{  
		  document.getElementById('y').checked = true;
    
}
function dcheckoption(y)  
{  
		  document.getElementById('y').checked = false;
    
}  

//-->  
  
<!--  
function hide(id)  
{  
          document.getElementById(id).style.display = 'none';  

  
}  
</script>
<script>
function myFunction() {
    alert("All The Question Will Be Shown Once On A Page");
}
function myFunction1() {
    alert("The Question Will Be Shown One Per Page");
}
</script>