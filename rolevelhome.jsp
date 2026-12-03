<%@ taglib uri="http://portals.apache.org/bridges/struts/tags-portlet-html" prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core"%>
<%@ page language="java" %>
<%@ page contentType="text/html; charset=utf-8" language="java" import="java.sql.*" errorPage="" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator,
com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.FrameworkLoginLogic10,
com.hremsoft.cgfns.ejb.entity.framework.users.*" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, 
com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.*, com.hremsoft.cgfns.ejb.entity.hosipital.nurse.question.*, com.hremsoft.cgfns.ejb.entity.hr.deductions.*,
com.hremsoft.cgfns.ejb.entity.framework.lessons.*, com.hremsoft.cgfns.ejb.entity.framework.users.*" %>
<%@ page import="java.util.*, java.util.Date, javax.mail.*, javax.mail.internet.*, com.hremsoft.cgfns.ejb.service.hremsoftservice.HREMSOFTCgfnsServiceLocal, com.hremsoft.cgfns.ejb.service.hremsoftservice.HREMSOFTCgfnsServiceLocalHome" %>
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

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Module Home</title>
<style type="text/css">
<!--
.style13 {color: #006600}
-->
</style>


<head> 

<!--Start of Zopim Live Chat Script-->
<script type="text/javascript">
window.$zopim||(function(d,s){var z=$zopim=function(c){z._.push(c)},$=z.s=
d.createElement(s),e=d.getElementsByTagName(s)[0];z.set=function(o){z.set.
_.push(o)};z._=[];z.set._=[];$.async=!0;$.setAttribute("charset","utf-8");
$.src="//v2.zopim.com/?1jDeRCB3D0Z1h0I6MmiPt5vsVFt0gcqM";z.t=+new Date;$.
type="text/javascript";e.parentNode.insertBefore($,e)})(document,"script");
</script>
<!--End of Zopim Live Chat Script-->

<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Registration Accepted</title>

<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />
 
<link href="../../common/default.css" rel="stylesheet" type="text/css">
<script>  
function validateFormOnSubmit(theForm) {

document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions?method=execute"
document.forms[0].submit();

  return true;
} 


function copySub1() {


                    if (document.getElementById ("umesubject").value  == ""){
                         alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[1].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions1?method=execute"
document.forms[1].submit(); 
}
return true;
}

function copySub2() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[2].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions2?method=execute"
document.forms[2].submit(); 
}
return true;
}function copySub3() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[3].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions3?method=execute"
document.forms[3].submit(); 
}
return true;
}function copySub4() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[4].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions4?method=execute"
document.forms[4].submit(); 
}
return true;
}function copySub5() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[5].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions5?method=execute"
document.forms[5].submit(); 
}
return true;
}function copySub6() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[6].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions6?method=execute"
document.forms[6].submit(); 
}
return true;
}function copySub7() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[7].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions7?method=execute"
document.forms[7].submit(); 
}
return true;
}function copySub8() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[8].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions8?method=execute"
document.forms[8].submit(); 
}
return true;
}function copySub9() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[9].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions9?method=execute"
document.forms[9].submit(); 
}
return true;
}function copySub10() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[10].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions10?method=execute"
document.forms[10].submit(); 
}
return true;
}function copySub11() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[11].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions11?method=execute"
document.forms[11].submit(); 
}
return true;
}function copySub12() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[12].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions12?method=execute"
document.forms[12].submit(); 
}
return true;
}

function copySub13() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[13].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions13?method=execute"
document.forms[13].submit(); 
}
return true;
}

function copySub15() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject3").value= document.getElementById ("umesubject").value;
                    
document.forms[15].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/sortquestions?method=execute"
document.forms[15].submit(); 
}return true;
}

function copySub14() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[14].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions14?method=execute"
document.forms[14].submit(); 
}
return true;
}

</script>
<script>  


</script>

<script src="<%= request.getContextPath() %>/html/portlet/hremsoftcgfns/Scripts/AC_RunActiveContent.js" type="text/javascript"></script>
<link href="../../common/style.css" rel="stylesheet" type="text/css">
</head>

<body>
<c:if test="${empty users.lastName}">
    <c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/gview" />
  </c:if>

<c:if test="${!empty users.lastName}">

<%
  HttpSession session2 = request.getSession();
 
  HttpSession session1 = request.getSession();
 String user = (String)session1.getAttribute("USER"); 
  String module = (String)session1.getAttribute("bundle");
 HREMSOFTCgfnsServiceLocalHome hremLocalHome;
 HREMSOFTCgfnsServiceLocal hremLocal;
  Integer daysleft= (Integer)session1.getAttribute("daysleft");

int[] lscore = new int[11];
int[] tScore = new int[11];
int[] aScore = new int[11]; 
  Iterator it = null;
    Iterator it1 = null;
    Iterator it2 = null;
    Iterator it3 = null;
    Iterator it4 = null;
    Iterator it24 = null;
    Iterator it31 = null;

    Iterator it5 = null;
    Iterator it6 = null;
    Iterator it7 = null;
    Iterator it8 = null;
    Iterator it9 = null; 
    Iterator it11 = null;
    Iterator it12 = null;
    Iterator it13 = null;
    Iterator it14 = null;

   FrameworkLoginLogic12 report22 = new FrameworkLoginLogic12();

   FrameworkLoginLogicUTME123 report2 = new FrameworkLoginLogicUTME123();
   //Collection all5Users = report2.getAllWaecLessons();
   Collection allEquation = report2.getAllWaecMathematicsLessons();
   Collection allEnglish = report2.getAllWaecEnglishLessons();
   Collection allChemistry = report2.getAllWaecChemistryLessons();
   Collection allPhysics1 = report2.getAllWaecPhysicsLessons1();
   Collection allBiology = report2.getAllWaecBiologyLessons();
   Collection allGeography = report2.getAllWaecGeographyLessons();
   Collection allHistory = report2.getAllWaecHistoryLessons();
   Collection allBible = report2.getAllWaecBibleLessons();
   Collection allEconomics = report2.getAllWaecEconomicsLessons();
   Collection allGovernment = report2.getAllWaecGovernmentLessons();
   Collection allCommerce = report2.getAllWaecCommerceLessons();
   Collection allLiterature = report2.getAllWaecLiteratureLessons();
   Collection allAccount = report2.getAllWaecAccountLessons();
   Collection allAgric = report2.getAllWaecAgricultureLessons();



  

    System.out.println("the value of collection is "+ allEquation );
       
        if (null != allEquation){
             it1 = allEquation.iterator();
       }
      if (null != allEnglish){
             it2 = allEnglish.iterator();
       }

      if (null != allPhysics1 ){
             it4 = allPhysics1.iterator();
it24 = it4; 
       }
      if (null != allChemistry){
             it3 = allChemistry.iterator();
       }
      if (null != allBiology){ 
             it5 = allBiology.iterator();
       }
     if (null != allGeography){
             it6 = allGeography.iterator();
       }
      if (null != allHistory){
             it7 = allHistory.iterator();
       }
      if (null != allBible){
             it8 = allBible.iterator();
       }

if (null != allEconomics){
             it9 = allEconomics.iterator();
       }
      if (null != allGovernment){
             it11 = allGovernment.iterator();
       }
     if (null != allCommerce){
             it12 = allCommerce.iterator();
       }
      if (null != allLiterature){
             it13 = allLiterature.iterator();
       }
      if (null != allAccount){
             it14 = allAccount.iterator();
       }

if (null != allAgric){
             it31 = allAgric.iterator();
       }

           session1.setAttribute("hometype", "olevel");
UsersTO user2 = (UsersTO)request.getSession().getAttribute("users");


%>


<div class="outer-container" align="center">

<div class="inner-container">

	<span class="sitename"><a href="index.html"></a></span>
    <div class="header">

	</div>

	

	<div class="main">
	
		<table width="100%"><tr align="left"><td width="100%" valign="top"><div align="left" ><table width="100%" border="0"><tr>
		          <td colspan="4"> <div align="left">Welcome <strong>
	              <c:out value ="${pk.fullName}"/></strong>.</div></td>
		          <td> <div align="right"></td>
		          <td>&nbsp;</td>
		          <td colspan="2"><div align="right"><a href="/newcgfnspostutme/portlet_action/newcgfnspostutme/out"> <font color="#0000CC">Logout<img src="<%= request.getContextPath() %>/html/images/logout.jpg"/></font></a> </div></td>
		          </tr>
		                  <tr>
		                    <td colspan="9" bgcolor="#CCCCCC">&nbsp;</td>
                  </tr>
		                  <tr><td colspan="8">
						  <table width="100%" border="0">
    <td width="5%">&nbsp;</td>
		                    <td width="4%" >&nbsp;</td>
                            <td width="4%" >&nbsp;</td>
                        <% String daymessage="Your account balance will be calculated when you login again, thank you.";  %>
                            <td width="38%" >&nbsp;</td>
							<% if (null != daysleft){%>
                            <td width="15%" >You have <strong> <%=daysleft%> </strong> days left. </td>
                            <td width="9%" ><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/onlinepurchase">Top up my account</a> </td>
							<%}%>
							<% if (null == daysleft){%>
          <td width="9%" ><div align="left"><strong> <%=daymessage%> </strong></div></td>
          <td width="16%" ><div align="right"><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/onlinepurchase">Top up my account</a> </div></td>
							<%}%>
 
</table></td>
		                   </tr>
        <tr>
		                    <td colspan="9" bgcolor="#CCCCCC">&nbsp;</td>
                  </tr>
		                  <tr>
		                  <td colspan="9" bgcolor=""><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/oesolevelperformance"><img src="http://applications.oes.com.ng/flash/performance.jpg" width="300"/></td>
                  </tr>
		                 
		      </table>
		                </td></tr>


                          <tr>
                            <td colspan="3"> <div align="center">
    <h3>&nbsp;</h3>
  </div> 
                              <div>                              </div>                              <div>
               <table align="left">
		          <td width="970"><tr align="right"><td width="985"><div align="center">
                        <html:form action="newcgfnspostutme/specifyquestions"><table width="973" height="171" align="center" >


                          <tr> 
                            <td width="13" rowspan="2">&nbsp;</td> 
                            <td width="143" align="left"><div align="left"><strong>Please Select Subject </strong></div></td>
                            <td width="641" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject" onclick="showDiv1()" >
                                                  <html:option value="">--Choose a Subject--</html:option>
                                                  <html:option value="Mathematics">Mathematics</html:option>
                                                  <html:option value="English">English</html:option>
                                                  <html:option value="Literature">Literature in English</html:option>
                                                  <html:option value="Chemistry">Chemistry</html:option>
                                                  <html:option value="Economics">Economics</html:option>
                                                  <html:option value="Commerce">Commerce</html:option>

                                                  <html:option value="Physics">Physics</html:option>
                                                  <html:option value="Geography">Geography</html:option>
                                                  <html:option value="History">History</html:option>
                                                  <html:option value="Biology">Biology</html:option>
                                                  <html:option value="Government">Government</html:option>
                                                  <html:option value="Account">Accounting</html:option>
                                                  <html:option value="Agriculture">Agriculture</html:option>
                                       

                                                  
                            </html:select></td>
                            <td width="156" align="left">&nbsp;</td>
                        </tr>
                          <tr>
                            <td colspan="3" align="left" valign="top"><table width="948" border="0">
                              <tr>
                                <td>&nbsp;</td>
                                <td width="102">&nbsp;</td>
                                <td width="814">&nbsp;</td>
                              </tr>
                              <tr>
                                <td width="18">&nbsp;</td>
                                <td colspan="2"><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/nhome" ></a></td>
                              </tr>
                              <tr>
                                <td>&nbsp;</td>
                                <td><input type="radio" name="group1" value="Year"  onclick="hide('optiondrop');show('year');return true; " id="y" >  Solve by Year </td>
                                <td><div id="year" style="DISPLAY: none"> <table width="100%" border="0" >
                                <% String olevelvalue= "OLevel"; %>
                                  <tr><html:hidden property="section" value="<%=olevelvalue%>" styleId="section" />
                                     <html:hidden property="queryType"  styleId="queryType" value="" />

                                    <td><div align="right">Select Examination Year </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="umeyear" styleId="umeyear">
                                                  <html:option value="">--Not Yet Activated--</html:option>
 		                                    <html:option value="2009">2009</html:option>
 		                                    <html:option value="20091">2009 Extension applicable to English Only</html:option>

                                               
 		                                    <html:option value="2010">2010</html:option>
                                               
		                                    <html:option value="2011">2011</html:option>
                                                  <html:option value="2012">2012</html:option>
                                                  <html:option value="2013">2013</html:option>
                                                  <html:option value="2014">2014</html:option>
                                                  <html:option value="2015">2015</html:option>
                                                  <html:option value="2016">2016</html:option>
                                                    </html:select></td>
                                     <td align="left"><a href="javascript:validateFormOnSubmit(this);" >
					        <img src="<%=request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                                </table></div></td>
                              </tr></html:form>
<tr>                                <td>&nbsp;</td>

                                <td colspan="3"><br/><strong>The topic by topic module was designed to encourage the students with the traditional teaching style adopted in schools . The year module version will be open very soon. <font color="blue">Year module version is good when exams period is close.</font></strong><br/></td>
                                
                              </tr>
                              <tr>
                                <td>&nbsp;</td>
                                <td><input type="radio" name="group1" value="Topics" selected  onclick=" hide('year');show('optiondrop');javascript:showDiv1();return true;" id="t"> Solve by Topics </td>
                                 <td><div id="optiondrop" style="DISPLAY:">
                           

    <div id="Mathematics" style="DISPLAY:none"> 
									    
<html:form action ="newcgfnspostutme/specifyquestions1" method ="Post" enctype="multipart/form-data" onsubmit="return copySub1();">
											  <table width="808" style="border-style:dotted; "> 
                    <tr><td colspan="3"><br/><h2><font color="blue">All Simulated Practice Past </font><font color="red">Questions on Mathematics</font> <font color="blue">in OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>
 
                                    
                   <tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                     <td width="127"><div align="left">Select A Topic </div></td>
                                     <td width="268" align="left"><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it1.hasNext(); ){    
                                    
                                    LessonsTO lessonsEquationTO11 = (LessonsTO)it1.next();
                                    if (lessonsEquationTO11.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsEquationTO11);
                                            String st = lessonsEquationTO11.getLessonTitle();
                                            String id = lessonsEquationTO11.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                     </html:select></td>
                                      <td width="391" align="left"><a href="javascript:copySub1();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
  </tr>


                   <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Mathematics Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="hide('week2tag1') ;hide('week2tag123456') ;hide('week2tag12345') ;hide('week2tag1234') ;hide('week2tag123') ;hide('week2tag12') ;hide('introductiontag1');hide('introductiontag');show('introductionvideo');return true;""><font color="blue">1. Quadratic Equations, Algebraic Processes </font> </a><br/>
<a href="#" onClick="hide('week2tag1') ;hide('week2tag123456') ;hide('week2tag12345') ;hide('week2tag1234') ;hide('week2tag123') ;hide('week2tag12') ;hide('introductiontag1');show('introductiontag');hide('introductionvideo');return true;""><font color="blue">2. Matrices and Determinant </font> </a><br/>
<a href="#" onClick="hide('week2tag1') ;hide('week2tag123456') ;hide('week2tag12345') ;hide('week2tag1234') ;hide('week2tag123') ;hide('week2tag12') ;show('introductiontag1');hide('introductiontag');hide('introductionvideo');return true;""><font color="blue">3. Trigonometry </font> </a><br/>
<a href="#" onClick="hide('week2tag1') ;hide('week2tag123456') ;hide('week2tag12345') ;hide('week2tag1234') ;hide('week2tag123') ;show('week2tag12') ;hide('introductiontag1');hide('introductiontag');hide('introductionvideo');return true;""><font color="blue">4. Indices </font> </a><br/>
                                              <a href="#"><font color="blue">5. Inequality, Probability and Statistics </font> </a><br/>
                                              <a href="#"><font color="blue">6. Bearing </font> </a><br/>
                                              <a href="#"><font color="blue">7. Mensuration </font> </a><br/>
                                              <a href="#"><font color="blue">8. Algebra </font> </a><br/>
                                              <a href="#"><font color="blue">9. Simultaneous Equation </font> </a><br/>
                                              <a href="#"><font color="blue">10. Number Numeration, Logarithms, Sets, Indices and Fraction </font> </a><br/>
                                              <a href="#"><font color="blue">11. Polynomials </font> </a><br/>


</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="introductionvideo" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/jgl5lkZVAiM" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/jpk-76h9o2o" frameborder="0" allowfullscreen></iframe></td>
           </tr>
            <tr>
             <td></td> 
             <td>&nbsp;</td> 
             <td></td>
           </tr>
            <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/O_U51DcDJ4c" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/ohZs6vnUuDc" frameborder="0" allowfullscreen></iframe></td>
           </tr>
         </table></div>
<div id="introductiontag" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="http://www.youtube.com/embed/lMtXsLpiOxk" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="http://www.youtube.com/embed/jZhfve_9vPs" frameborder="0" allowfullscreen></iframe></td>
           </tr> 
  <tr>
             <td></td> 
             <td>&nbsp;</td> 
             <td></td>
           </tr>
            <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/aKhhYguY0DQ" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="introductiontag1" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/y3XCqkFAB9o" frameborder="0" allowfullscreen></iframe>
</td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/KUIFwiVQ6qU" frameborder="0" allowfullscreen></iframe></td>
           </tr>
 
             <tr>
             <td></td> 
             <td>&nbsp;</td> 
             <td></td>
           </tr>
            <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/TXF0VzQesno" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/-0kO0TKJpMo" frameborder="0" allowfullscreen></iframe></td>
           </tr>
             <tr>
             <td></td> 
             <td>&nbsp;</td> 
             <td></td>
           </tr> 
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/mAZ_CmD4k28" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="" frameborder="0" allowfullscreen></iframe></td>
           </tr>

         </table></div>
<div id="week2tag12" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/Bb6n3jkx-wg" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/CkBM60e9v_8" frameborder="0" allowfullscreen></iframe></td>
           </tr>
         </table></div>
<div id="week2tag1" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="week2tag123" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/REZ4r6cQBpo" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="week2tag1234" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/PjSAI0mOobg" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/V0V1AGlGN38" frameborder="0" allowfullscreen></iframe>
</td>
           </tr>
         </table></div>
<div id="week2tag12345" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/tmEn-Cb_lLw" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/nf9YCrmya9k" frameborder="0" allowfullscreen></iframe></td>
           </tr>
         </table></div>

<div id="week2tag123456" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/0UI2vbvaeOo" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
        </tr>


                </table></html:form></div>
                 <div id="English" style="DISPLAY:none"> 
<html:form action ="newcgfnspostutme/specifyquestions2" method ="Post" enctype="multipart/form-data" onsubmit="return copySub2();">

											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it2.hasNext(); ){    
                                    
                                    LessonsTO lessons2 = (LessonsTO)it2.next();
                                    if (lessons2.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessons2 );
                                            String st = lessons2.getLessonTitle();
                                            String id = lessons2.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub2();" >
		 			        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>

<div id="Chemistry" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions3" method ="Post" enctype="multipart/form-data" onsubmit="return copySub3();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it3.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO3 = (LessonsTO)it3.next();
                                    if (lessonsTO3.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO3);
                                            String st = lessonsTO3.getLessonTitle();
                                            String id = lessonsTO3.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub3();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                          
                             		  
								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Chemistry Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="http://www.rsc.org/learn-chemistry/resource/res00001534/chemical-tests#!cmpid=CMP00005894">More About O'Level Chemistry. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="hide('week2tag1c'); hide('week2tag12345678c'); hide('week2tag1234567c') ;hide('week2tag123456c') ;hide('week2tag12345c') ;hide('week2tag1234c') ;hide('week2tag123c') ;hide('week2tag12c') ;hide('introductiontag1c');hide('introductiontagc');show('introductionvideoc');return true;""><font color="blue">1. Chemistry Lesson - 1 - What is Chemistry </font> </a><br/>
<a href="#" onClick="hide('week2tag1c'); hide('week2tag1234567c'); hide('week2tag12345678c'); hide('week2tag123456c') ;hide('week2tag12345c') ;hide('week2tag1234c') ;hide('week2tag123c') ;hide('week2tag12c') ;hide('introductiontag1c');show('introductiontagc');hide('introductionvideoc');return true;""><font color="blue">2. Chemistry Lesson - 2 - Matter Changing States</font> </a><br/>
<a href="#" onClick="hide('week2tag1c'); hide('week2tag1234567c'); hide('week2tag12345678c'); hide('week2tag123456c') ;hide('week2tag12345c') ;hide('week2tag1234c') ;hide('week2tag123c') ;hide('week2tag12c') ;show('introductiontag1c');hide('introductiontagc');hide('introductionvideoc');return true;""><font color="blue">3. Chemistry Lesson - 3 - Classifying Matter, Again! </font> </a><br/>
<a href="#" onClick="hide('week2tag1c'); hide('week2tag12345678c');  hide('week2tag1234567c') ;hide('week2tag123456c') ;hide('week2tag12345c') ;hide('week2tag1234c') ;hide('week2tag123c') ;show('week2tag12c') ;hide('introductiontag1c');hide('introductiontagc');hide('introductionvideoc');return true;""><font color="blue">4. Chemistry Lesson - 4 - Pure Substances </font> </a><br/>
                                          <a href="#" onClick="show('week2tag1c'); hide('week2tag12345678c'); hide('week2tag1234567c') ;hide('week2tag123456c') ;hide('week2tag12345c') ;hide('week2tag1234c') ;hide('week2tag123c') ;hide('week2tag12c') ;hide('introductiontag1c');hide('introductiontagc');hide('introductionvideoc');return true;""><font color="blue">4. Chemistry Lesson - 5 - Energy </font> </a><br/>
										  
										      <a href="#" onClick="hide('week2tag1c');  hide('week2tag12345678c'); hide('week2tag1234567c') ;hide('week2tag123456c') ;hide('week2tag12345c') ;hide('week2tag1234c') ;show('week2tag123c') ;hide('week2tag12c') ;hide('introductiontag1c');hide('introductiontagc');hide('introductionvideoc');return true;""><font color="blue">5. Chemistry Lesson - 6 - The Atom (not Adam) </font> </a><br/>
											  
											  <a href="#" onClick="hide('week2tag1c'); hide('week2tag12345678c'); hide('week2tag1234567c') ;hide('week2tag123456c') ;hide('week2tag12345c') ;show('week2tag1234c') ;hide('week2tag123c') ;hide('week2tag12c') ;hide('introductiontag1c');hide('introductiontagc');hide('introductionvideoc');return true;""><font color="blue">6. Chemistry Lesson - 7 - Ionic Bonds </font> </a><br/>
											  
											  <a href="#" onClick="hide('week2tag1c'); hide('week2tag12345678c'); hide('week2tag1234567c') ;hide('week2tag123456c') ;show('week2tag12345c') ;hide('week2tag1234c') ;hide('week2tag123c') ;hide('week2tag12c') ;hide('introductiontag1c');hide('introductiontagc');hide('introductionvideoc');return true;""><font color="blue">7. Chemistry Lesson - 8 - Covalent Bonds </font> </a><br/>
											  
		  <a href="#" onClick="hide('week2tag1c'); hide('week2tag12345678c'); hide('week2tag1234567c'); show('week2tag123456c'); hide('week2tag12345c'); hide('week2tag1234c') ; hide('week2tag123c') ; hide('week2tag12c') ; hide('introductiontag1c'); hide('introductiontagc'); hide('introductionvideoc'); return true;""> <font color="blue">9. Chemistry Lesson - 9 - Different Types of Chemical Bonds  </font> </a><br/>

                                              <a href="#" onClick="hide('week2tag1c'); hide('week2tag12345678c'); hide('week2tag123456c'); show('week2tag1234567c') ;hide('week2tag12345c') ;hide('week2tag1234c') ;hide('week2tag123c') ;hide('week2tag12c') ;hide('introductiontag1c');hide('introductiontagc');hide('introductionvideoc');return true;"">10. Chemistry Lesson - 10 - Chemical Reactions </font> </a><br/>
											  
                                             <a href="#" onClick="hide('week2tag1c'); hide('week2tag123456c'); show('week2tag12345678c');  hide('week2tag1234567c') ;hide('week2tag12345c') ;hide('week2tag1234c') ;hide('week2tag123c') ;hide('week2tag12c') ;hide('introductiontag1c');hide('introductiontagc');hide('introductionvideoc');return true;""><font color="blue">11. Converting Between Grams and Moles </font> </a><br/>


</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="introductionvideoc" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/d8VWbv4I_js" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
          
         </table></div>
<div id="introductiontagc" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/Gj6weMW6Dfc" frameborder="0" allowfullscreen></iframe>

             <td>&nbsp;</td>
             <td></td>
           </tr> 
  <tr>
             <td></td> 
             <td>&nbsp;</td> 
             <td></td>
           </tr>
            <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="introductiontag1c" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/Sy-sMp8jdPk" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 
             <tr>
             <td></td> 
             <td>&nbsp;</td> 
             <td></td>
           </tr>
            <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
             <tr>
             <td></td> 
             <td>&nbsp;</td> 
             <td></td>
           </tr> 
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>

         </table></div>
<div id="week2tag12c" style="display:none"><table width="100%" border="0">           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/ciVCBeqpiyw" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="week2tag1c" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/8U33HKEZ6jk" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="week2tag123c" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/CRNhJn4XIbk" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/STCrjxxRf-g" frameborder="0" allowfullscreen></iframe></td>
           </tr>
         </table></div>
<div id="week2tag1234c" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/CRNhJn4XIbk" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td>
</td>
           </tr>
         </table></div>
<div id="week2tag12345c" style="display:none"><table width="100%" border="0" controls="controls">
           <tr>
             <td> <iframe width="280" height="180" src="https://www.youtube.com/embed/SbaFYIhWm0c" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
         </table></div>

<div id="week2tag123456c" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/qE2jH5HtB-s" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 <div id="week2tag1234567c" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/spdE3oxklIg" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 	 <div id="week2tag12345678c" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/aAWcCQB75d0" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/9DL4-m8IMr8" frameborder="0" allowfullscreen></iframe></td>
           </tr>
         </table></div>
		 
</td><td width="47%"><font color="blue">For Collaboration and Contribution To Class, Kindly Tweet Here.</font> <br/><a class="twitter-timeline" href="https://twitter.com/hremsoft" data-widget-id="622907680483614720">Tweets by @hremsoft</a>
<script>!function(d,s,id){var js,fjs=d.getElementsByTagName(s)[0],p=/^http:/.test(d.location)?'http':'https';if(!d.getElementById(id)){js=d.createElement(s);js.id=id;js.src=p+"://platform.twitter.com/widgets.js";fjs.parentNode.insertBefore(js,fjs);}}(document,"script","twitter-wjs");</script>

</td>        </tr>
                </table></html:form></div>




<div id="Physics" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions4" method ="Post" enctype="multipart/form-data" onsubmit="return copySub4();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />
 

                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it24.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO4 = (LessonsTO)it24.next();
                                    if (lessonsTO4.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO4);
                                            String st = lessonsTO4.getLessonTitle();
                                            String id = lessonsTO4.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                      <td align="left"><a href="javascript:copySub4();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>

<div id="Biology" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions5" method ="Post" enctype="multipart/form-data" onsubmit="return copySub5();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it5.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO5 = (LessonsTO)it5.next();
                                    if (lessonsTO5.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO5);
                                            String st = lessonsTO5.getLessonTitle();
                                            String id = lessonsTO5.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub5();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
                  </table></html:form></div>



<div id="Geography" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions6" method ="Post" enctype="multipart/form-data" onsubmit="return copySub6();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it6.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO6 = (LessonsTO)it6.next();
                                    if (lessonsTO6.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO6);
                                            String st = lessonsTO6.getLessonTitle();
                                            String id = lessonsTO6.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub6();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>

<div id="History" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions7" method ="Post" enctype="multipart/form-data" onsubmit="return copySub7();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it7.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it7.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub7();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>


<div id="Bible" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions8" method ="Post" enctype="multipart/form-data" onsubmit="return copySub8();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it8.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it8.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub8();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>

<div id="Economics" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions9" method ="Post" enctype="multipart/form-data" onsubmit="return copySub9();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it9.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO8 = (LessonsTO)it9.next();
                                    if (lessonsTO8.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO8);
                                            String st = lessonsTO8.getLessonTitle();
                                            String id = lessonsTO8.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub9();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>


<div id="Commerce" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions10" method ="Post" enctype="multipart/form-data" onsubmit="return copySub10();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it12.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO9 = (LessonsTO)it12.next();
                                    if (lessonsTO9.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO9);
                                            String st = lessonsTO9.getLessonTitle();
                                            String id = lessonsTO9.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub10();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>



<div id="Government" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions11" method ="Post" enctype="multipart/form-data" onsubmit="return copySub11();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it11.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO13 = (LessonsTO)it11.next();
                                    if (lessonsTO13.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO13);
                                            String st = lessonsTO13.getLessonTitle();
                                            String id = lessonsTO13.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub11();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>
<div id="Account" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions12" method ="Post" enctype="multipart/form-data" onsubmit="return copySub12();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it14.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO13 = (LessonsTO)it14.next();
                                    if (lessonsTO13.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO13);
                                            String st = lessonsTO13.getLessonTitle();
                                            String id = lessonsTO13.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub12();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>

<div id="Agriculture" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions13" method ="Post" enctype="multipart/form-data" onsubmit="return copySub13();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it31.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO31 = (LessonsTO)it31.next();
                                    if (lessonsTO31.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub13();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>

                        

<div id="Literature" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions13" method ="Post" enctype="multipart/form-data" onsubmit="return copySub13();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it13.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO31 = (LessonsTO)it13.next();
                                    if (lessonsTO31.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub14();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>

                            <html:form action ="newcgfnspostutme/sortquestions" method ="Post" enctype="multipart/form-data" onsubmit="return copySub15();"> <tr><td></td>
                                <td width=""><strong>Please Click Here To Simulate Likely Questions For 2017 Examination</strong><html:hidden property="umesubject"  styleId="umesubject3" /><html:hidden property="section" value="OLevel" styleId="section" /></td>
                                <td colspan="2"><a href="javascript:copySub15();" ><img src="<%=request.getContextPath() %>/html/images/buttonlike1.jpg"  /></a></td>
                              </tr></html:form>



</div>

          </td>
                                <td><div id="topics" style="DISPLAY:none"><table width="100%" border="0" >
          <tr><td><table width="808" style="border-style:dotted; ">
<tr><td colspan="2">&nbsp;</td></tr>
              <tr>
                 <td width="475"><h3>Subjects Available: Click here to see Syllabus Topics (University Entrance Examination (O'level))</h3><br/><br/>
                                                 <a href="#" onclick="javascript:hide('econ');javascript:hide('agri');javascript:hide('acco');javascript:hide('gove');javascript:hide('biol');javascript:hide('geog');javascript:hide('hist');javascript:hide('bibl');javascript:hide('engl');javascript:hide('phys');javascript:hide('chem');javascript:show('maths');return false;" >Mathematics</a><br/>
                                                  <a href="#" onclick="javascript:hide('econ');javascript:hide('agri');javascript:hide('acco');javascript:hide('gove');javascript:hide('biol');javascript:hide('geog');javascript:hide('hist');javascript:hide('bibl');javascript:show('engl');javascript:hide('phys');javascript:hide('chem');javascript:hide('maths');return false;">English & Literature in English</a><br/>
                                                  <a href="#" onclick="javascript:hide('econ');javascript:hide('agri');javascript:hide('acco');javascript:hide('gove');javascript:hide('biol');javascript:hide('geog');javascript:hide('hist');javascript:hide('bibl');javascript:hide('engl');javascript:hide('phys');javascript:show('chem');javascript:hide('maths');return false;">Chemistry</a><br/>
                                                  <a href="#" onclick="javascript:show('econ');javascript:hide('agri');javascript:hide('acco');javascript:hide('gove');javascript:hide('biol');javascript:hide('geog');javascript:hide('hist');javascript:hide('bibl');javascript:hide('engl');javascript:hide('phys');javascript:hide('chem');javascript:hide('maths');return false;">Economics</a><br/>
                                                  <a href="#" onclick="javascript:hide('econ');javascript:hide('agri');javascript:hide('acco');javascript:hide('gove');javascript:hide('biol');javascript:hide('geog');javascript:hide('hist');javascript:hide('bibl');javascript:hide('engl');javascript:show('phys');javascript:hide('chem');javascript:hide('maths');return false;">Physics</a><br/>
                                                  <a href="#" onclick="javascript:hide('econ');javascript:hide('agri');javascript:hide('acco');javascript:hide('gove');javascript:hide('biol');javascript:show('geog');javascript:hide('hist');javascript:hide('bibl');javascript:hide('engl');javascript:hide('phys');javascript:hide('chem');javascript:hide('maths');return false;">Geography</a><br/>
                                                  <a href="#" onclick="javascript:hide('econ');javascript:hide('agri');javascript:hide('acco');javascript:hide('gove');javascript:hide('biol');javascript:hide('geog');javascript:show('hist');javascript:hide('bibl');javascript:hide('engl');javascript:hide('phys');javascript:hide('chem');javascript:hide('maths');return false;">History</a><br/>
                                                  <a href="#" onclick="javascript:hide('econ');javascript:hide('agri');javascript:hide('acco');javascript:hide('gove');javascript:hide('biol');javascript:hide('geog');javascript:hide('hist');javascript:show('bibl');javascript:hide('engl');javascript:hide('phys');javascript:hide('chem');javascript:hide('maths');return false;">Bible</a> <br/>
                                                  <a href="#" onclick="javascript:hide('econ');javascript:hide('agri');javascript:hide('acco');javascript:hide('gove');javascript:show('biol');javascript:hide('geog');javascript:hide('hist');javascript:hide('bibl');javascript:hide('engl');javascript:hide('phys');javascript:hide('chem');javascript:hide('maths');return false;">Biology</a><br/>
                                                  <a href="#" onclick="javascript:hide('econ');javascript:hide('agri');javascript:hide('acco');javascript:show('gove');javascript:hide('biol');javascript:hide('geog');javascript:hide('hist');javascript:hide('bibl');javascript:hide('engl');javascript:hide('phys');javascript:hide('chem');javascript:hide('maths');return false;">Government</a><br/>
                                                  <a href="#" onclick="javascript:hide('econ');javascript:hide('agri');javascript:show('acco');javascript:hide('gove');javascript:hide('biol');javascript:hide('geog');javascript:hide('hist');javascript:hide('bibl');javascript:hide('engl');javascript:hide('phys');javascript:hide('chem');javascript:hide('maths');return false;">Accounting</a><br/>
                                        <a href="#" onclick="javascript:hide('econ');javascript:show('agri');javascript:hide('acco');javascript:hide('gove');javascript:hide('biol');javascript:hide('geog');javascript:hide('hist');javascript:hide('bibl');javascript:hide('engl');javascript:hide('phys');javascript:hide('chem');javascript:hide('maths');return false;">Agriculture</a></td>
                <td width="315"></td>
              </tr>
                </table></div>
          </td></tr>
         <tr>
    <td width="4%"><div id ="maths" style="DISPLAY:none ">
      <table width="100%">
        <tr align="right" class="dailyCalBodyTime">
          <td colspan="2" ><div align="left" class="breadcrumbs style14 style15">Mathematics Syllabus Topics </div></td>
        </tr>
        <% for (; it1.hasNext(); ){    
                                    
                                    LessonsTO lessonsEquationTO11 = (LessonsTO)it1.next();
                                    if (lessonsEquationTO11.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsEquationTO11);
                                           

                                    %>
        <tr align="right">
          <td width="50%"  valign="top" class="style16"><div align="left" class="descr" id= "Mathematics"><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<%=lessonsEquationTO11.getId()%>' onmouseover="javascript:show('mathsDes');" onmouseout="javascript:hide('mathsDes');"><font color="blue"> <%=lessonsEquationTO11.getLessonTitle()%> </font></a></div></td>
          <td width="50%"><div id ="mathsDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0"  style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><%=lessonsEquationTO11.getLessonDescription()%></td>
                </tr>
              </table> 
          </div></td>
        </tr>
        <%}}%>
      </table>
    </div>
    <div id ="engl" style="DISPLAY:none"><table width="100%">
                      <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">English Syllabus Topics </div></td>
			  </tr>
                    	                
                          <% //int number = 0; %>
                              <% for (; it2.hasNext(); ){  
                                    
                                    LessonsTO lessonsTO2 = (LessonsTO)it2.next();
                                    if (lessonsTO2.getTheQuestionTOs().length != 0){

                                    session2.setAttribute("english", lessonsTO2);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "English"><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<c:out value="${english.id}"/>' onmouseover="javascript:show('englDes');" onmouseout="javascript:hide('englDes');"><font color="blue"><%=lessonsTO2.getLessonTitle()%></font></a></div></td> 
                   <td width="50%"><div id ="englDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><%=lessonsTO2.getLessonDescription()%></td>
                </tr>
              </table> 
          </div></td> </tr>

   <%}}%>
                    </table></div>
<div id ="chem" style="DISPLAY:none"><table width="100%">
                   
                    	   <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Chemistry Syllabus Topics </div></td>
			  </tr>                
                          <% //int number = 0; %>
                              <% for (; it3.hasNext(); ){  
                                    
                                   LessonsTO lessonsTO3 = (LessonsTO)it3.next();
                                    if (lessonsTO3.getTheQuestionTOs().length != 0){

                                    session2.setAttribute("chemistry", lessonsTO3);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Chemistry"><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<c:out value="${chemistry.id}"/>' onmouseover="javascript:show('chemDes');" onmouseout="javascript:hide('chemDes');"><font color="blue"><%=lessonsTO3.getLessonTitle()%></font></a></div></td> 
                    <td width="50%"><div id ="chemDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><%=lessonsTO3.getLessonDescription()%></td>
                </tr>
              </table> 
          </div></td></tr>
                    
                        
                    <%}}%>
                    </table></div><div id ="phys" style="DISPLAY:none"><table width="100%">
                      <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Physics Syllabus Topics </div></td>
			  </tr>
                    	                
                          <% //int number = 0; %>
                              <% for (; it4.hasNext(); ){  
                                    
                                     LessonsTO lessonsTO4 = (LessonsTO)it4.next();
                                    if (lessonsTO4.getTheQuestionTOs().length != 0){

                                    session2.setAttribute("physics", lessonsTO4);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Physics"><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<c:out value="${physics.id}"/>' onmouseover="javascript:show('physDes');" onmouseout="javascript:hide('physDes');"><font color="blue"><c:out value="${physics.lessonTitle}" /></font></a></div></td> 
                      <td width="50%"><div id ="physDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${physics.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td></tr>
                    
                        
                    <%}}%>
                    </table></div><div id ="biol" style="DISPLAY:none"><table width="100%">
                     <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Biology Syllabus Topics </div></td>
			  </tr>
                    	                
                          <% //int number = 0; %>
                              <% for (; it5.hasNext(); ){  
                                    
                                      LessonsTO lessonsTO5 = (LessonsTO)it5.next();
                                    if (lessonsTO5.getTheQuestionTOs().length != 0){

                                    session2.setAttribute("biology", lessonsTO5);
                                 
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Biology"><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<c:out value="${biology.id}"/>' onmouseover="javascript:show('biolDes');" onmouseout="javascript:hide('biolDes');"><font color="blue"><c:out value="${biology.lessonTitle}" /></font></a></div></td> 
                      <td width="50%"><div id ="biolDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${biology.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td></tr>
                    
                        
                    <%}}%>
                    </table></div><div id ="geog" style="DISPLAY:none"><table width="100%">
                    <tr align="right" class="dailyCalBodyTime">
              <td colspan="2" ><div align="left" class="breadcrumbs style14 style15">Geography Syllabus Topics </div></td>
			  </tr>
                    	                
                          <% //int number = 0; %>
                              <% for (; it6.hasNext(); ){  
                                    
                                     LessonsTO lessonsTO6= (LessonsTO)it6.next();
                                    if (lessonsTO6.getTheQuestionTOs().length != 0){

                                    session2.setAttribute("geography", lessonsTO6);
                                   
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Geography"><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<c:out value="${geography.id}"/>' onmouseover="javascript:show('geogDes');" onmouseout="javascript:hide('geogDes');"><font color="blue"><c:out value="${geography.lessonTitle}" /></font></a></div></td> 
                      <td width="50%"><div id ="geogDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${geography.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td></tr>
                    
                        
                    <%}}%>
                    </table></div><div id ="hist" style="DISPLAY:none"><table width="100%">
                   
                    	 <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">History Syllabus Topics </div></td>
			  </tr>                
                          <% //int number = 0; %>
                              <% for (; it7.hasNext(); ){  
                                    
                                     
                                    LessonsTO lessonsTO7= (LessonsTO)it7.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){

                                    session2.setAttribute("history", lessonsTO7);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "History"><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<c:out value="${history.id}"/>' onmouseover="javascript:show('histDes');" onmouseout="javascript:hide('histDes');"><font color="pink"><c:out value="${history.lessonTitle}" /></font></a></div></td> 
                      <td width="50%"><div id ="histDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${history.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td></tr>
                    
                        
                    <%}}%>
                    </table></div><div id ="bibl" style="DISPLAY:none"><table width="100%">
                  <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">C.R.K Syllabus Topics </div></td>
			  </tr>  
                    	                
                          <% //int number = 0; %>
                              <% for (; it8.hasNext(); ){  
                                    
                                    LessonsTO lessonsTO8 = (LessonsTO)it8.next();
                                    if (lessonsTO8.getTheQuestionTOs().length != 0){

                                    session2.setAttribute("bible", lessonsTO8);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Bible"><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<c:out value="${bible.id}"/>' onmouseover="javascript:show('biblDes');" onmouseout="javascript:hide('biblDes');"><font color="red"><c:out value="${bible.lessonTitle}" /></font></a></div></td> 
                      <td width="50%"><div id ="biblDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${bible.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td></tr>
                    
                        
                    <%}}%>
                    </table></div><div id ="econ" style="DISPLAY:none"><table width="100%">
                   
                    	      <tr align="right" class="dailyCalBodyTime">
              <td colspan="2" ><div align="left" class="breadcrumbs style14 style15">Economics Syllabus Topics </div></td>
			  </tr>          
                          <% //int number = 0; %>
                              <% for (; it12.hasNext(); ){  
                                    
                                    LessonsTO lessonsEconomicsTO = (LessonsTO)it12.next();
                                    if (lessonsEconomicsTO.getTheQuestionTOs().length != 0){

                                    session2.setAttribute("economics", lessonsEconomicsTO );
                           
                                      System.out.println("the value of collection is "+ lessonsEconomicsTO);

                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Economics"><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<c:out value="${economics.id}"/>' onmouseover="javascript:show('econDes');" onmouseout="javascript:hide('econDes');"><font color="blue">
                        <c:out value="${economics.lessonTitle}" />
                        </font></a></div></td> 
                      <td width="50%"><div id ="econDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${economics.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td></tr>
                    
                        
                    <%}}%>
                    </table></div><div id ="comm" style="DISPLAY:none"><table width="100%">
                    <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Commerce Syllabus Topics </div></td>
			  </tr>
                    	                
                          <% //int number = 0; %>
                              <% for (; it11.hasNext(); ){  
                                    
                                    LessonsTO lessonsTO11 = (LessonsTO)it11.next();
                                    if (lessonsTO11.getTheQuestionTOs().length != 0){

                                    session2.setAttribute("commerce1", lessonsTO11);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Literature"><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<c:out value="${commerce1.id}"/>' onmouseover="javascript:show('commDes');" onmouseout="javascript:hide('commDes');"><c:out value="${commerce1.lessonTitle}" /></a></div></td> 
                     <td width="50%"><div id ="commDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${commerce1.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td> </tr>
                    
                        
                    <%}}%>
                    </table></div><div id="gove" style="DISPLAY:none"><table width="100%">
                    <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Government Syllabus Topics </div></td>
			  </tr>
                    	                
                          <% //int number = 0; %>
                              <% for (; it9.hasNext(); ){  
                                    
                                    LessonsTO lessonsTO13 = (LessonsTO)it9.next();
                                    if (lessonsTO13.getTheQuestionTOs().length != 0){

                                    session2.setAttribute("government", lessonsTO13);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Government"><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<c:out value="${government.id}"/>' onmouseover="javascript:show('goveDes');" onmouseout="javascript:hide('goveDes');"><font color="violet"><c:out value="${government.lessonTitle}" /></font></a></div></td> 
                     <td width="50%"><div id ="goveDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${government.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td> </tr>
                    
                        
                    <%}}%>
                    </table></div><div id="acco" style="DISPLAY:none"><table width="100%">
                    <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Accounting Syllabus Topics </div></td>
			  </tr>
                    	                
                          <% //int number = 0; %>
                              <% for (; it13.hasNext(); ){  
                                    
                                    LessonsTO lessonsTO14 = (LessonsTO)it13.next();
                                    if (lessonsTO14.getTheQuestionTOs().length != 0){

                                    session2.setAttribute("accounting", lessonsTO14);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Financial"><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<c:out value="${accounting.id}"/>' onmouseover="javascript:show('accoDes');" onmouseout="javascript:hide('accoDes');><font color="cyan"><c:out value="${accounting.lessonTitle}" /></font></a></div></td> 
                     <td width="50%"><div id ="accoDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${accounting.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td> </tr>
                    
                        
                    <%}}%>
                    </table></div><div id="agri" style="DISPLAY:none">No Syllabus Content Yet</div></td>
  </tr>
</table>
�</td>
                              </tr>
                              <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                              </tr>
                              <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                              </tr>
                              
                                                        </table></td>
                          </tr>

                
                    </table>
                        <table width="100%" border="0">
                          <tr>
                            <td>&nbsp;</td>
                          </tr>
                        </table>
        </td>
                 </tr>
                          <tr>
                            <td colspan="3"><div class="footer" width="980">

		<span class="left">

		&copy; 2016.</span>

		<span class="right">Powered By: <a href="http://hremsoft.com">Hremsoft OES Limited </a>		</span>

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
		        
        
         </c:if>         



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

function showDiv1(){

var subj = document.getElementById('umesubject').value;

if(subj == 'Mathematics'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');



}

if(subj == 'English'){

show(subj);hide('Literature');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');



}

if(subj == 'Chemistry'){

show(subj);hide('Literature');hide('English');hide('Mathematics');hide('Physics');hide('Biology');hide('Geography');hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');



}

if(subj == 'Physics'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Mathematics');hide('Biology');hide('Geography');hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');



}

if(subj == 'Biology'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Mathematics');hide('Geography');hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');



}

if(subj == 'Geography'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Mathematics');hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');


}
if(subj == 'History'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');hide('Mathematics');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');


}
if(subj == 'Bible'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');hide('Mathematics');hide('History');hide('Economics');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');



}

if(subj == 'Economics'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');


}

if(subj == 'Government'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Economics');hide('Commerce');hide('Account');hide('Agriculture');

}

if(subj == 'Commerce'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Economics');hide('Government');hide('Account');hide('Agriculture');


}



if(subj == 'Account'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Economics');hide('Government');hide('Agriculture');hide('Commerce');

}

if(subj == 'Agriculture'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Economics');hide('Government');hide('Account');hide('Commerce');


}

if(subj == 'Literature'){

show(subj);hide('Agriculture');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Economics');hide('Government');hide('Account');hide('Commerce');


}

}




//-->  
</script>  
<script type="text/JavaScript">  


function selectValue(){


  document.getElementById("maths").style.display = '';
 
			    document.getElementById("chem").style.display = 'none';
				  document.getElementById("phys").style.display = 'none';
				    document.getElementById("Engl").style.display = 'none';
					  document.getElementById("hist").style.display = 'none';
	  document.getElementById("bibl").style.display = 'none';
	    document.getElementById("acco").style.display = 'none';
		  document.getElementById("comm").style.display = 'none';
		    document.getElementById("geog").style.display = 'none';
			  document.getElementById("biol").style.display = 'none'
return true;
 }
  function selectValue2(){
  document.getElementById("Engl").style.display = '';
  document.getElementById("maths").style.display = 'none';
    document.getElementById("hist").style.display = 'none';
	  document.getElementById("bibl").style.display = 'none';
	    document.getElementById("acco").style.display = 'none';
		  document.getElementById("comm").style.display = 'none';
		    document.getElementById("geog").style.display = 'none';
			  document.getElementById("biol").style.display = 'none';
			    document.getElementById("chem").style.display = 'none';
				  document.getElementById("phys").style.display = 'none';

 } 
function selectValue3(){
  document.getElementById("phys").style.display = '';
 document.getElementById("Engl").style.display = 'none';
  document.getElementById("maths").style.display = 'none';
    document.getElementById("hist").style.display = 'none';
	  document.getElementById("bibl").style.display = 'none';
	    document.getElementById("acco").style.display = 'none';
		  document.getElementById("comm").style.display = 'none';
		    document.getElementById("geog").style.display = 'none';
			  document.getElementById("biol").style.display = 'none';
			    document.getElementById("chem").style.display = 'none';

 } 
function selectValue4(){
  document.getElementById("chem").style.display = '';
   document.getElementById("phys").style.display = 'none';
  document.getElementById("Engl").style.display = 'none';
  document.getElementById("maths").style.display = 'none';
    document.getElementById("hist").style.display = 'none';
	  document.getElementById("bibl").style.display = 'none';
	    document.getElementById("acco").style.display = 'none';
		  document.getElementById("comm").style.display = 'none';
		    document.getElementById("geog").style.display = 'none';
			  document.getElementById("biol").style.display = 'none';

 } 
function selectValue5(){
  document.getElementById("biol").style.display = '';
   document.getElementById("chem").style.display = 'none';
  document.getElementById("phys").style.display = 'none';
  document.getElementById("Engl").style.display = 'none';
  document.getElementById("maths").style.display = 'none';
    document.getElementById("hist").style.display = 'none';
	  document.getElementById("bibl").style.display = 'none';
	    document.getElementById("acco").style.display = 'none';
		  document.getElementById("comm").style.display = 'none';
		    document.getElementById("geog").style.display = 'none';

 } 
function selectValue6(){
  document.getElementById("geog").style.display = '';
    document.getElementById("biol").style.display = 'none';
  document.getElementById("chem").style.display = 'none';
  document.getElementById("phys").style.display = 'none';
  document.getElementById("Engl").style.display = 'none';
  document.getElementById("maths").style.display = 'none';
    document.getElementById("hist").style.display = 'none';
	  document.getElementById("bibl").style.display = 'none';
	    document.getElementById("acco").style.display = 'none';
		  document.getElementById("comm").style.display = 'none';
		  
 } 
function selectValue7(){
  document.getElementById("comm").style.display = '';
  document.getElementById("geog").style.display = 'none';
  document.getElementById("biol").style.display = 'none';
  document.getElementById("chem").style.display = 'none';
  document.getElementById("phys").style.display = 'none';
  document.getElementById("Engl").style.display = 'none';
  document.getElementById("maths").style.display = 'none';
    document.getElementById("hist").style.display = 'none';
	  document.getElementById("bibl").style.display = 'none';
	    document.getElementById("acco").style.display = 'none';

 } 
function selectValue8(){
  document.getElementById("Econ").style.display = '';
    document.getElementById("comm").style.display = 'none';
  document.getElementById("geog").style.display = 'none';
  document.getElementById("biol").style.display = 'none';
  document.getElementById("chem").style.display = 'none';
  document.getElementById("phys").style.display = 'none';
  document.getElementById("Engl").style.display = 'none';
  document.getElementById("maths").style.display = 'none';
    document.getElementById("hist").style.display = 'none';
	  document.getElementById("bibl").style.display = 'none';
	    document.getElementById("acco").style.display = 'none';

 }
function selectValue9(){{
  document.getElementById("acco").style.display = '';
  document.getElementById("econ").style.display = 'none';
  document.getElementById("comm").style.display = 'none';
  document.getElementById("geog").style.display = 'none';
  document.getElementById("biol").style.display = 'none';
  document.getElementById("chem").style.display = 'none';
  document.getElementById("phys").style.display = 'none';
  document.getElementById("Engl").style.display = 'none';
  document.getElementById("maths").style.display = 'none';
    document.getElementById("hist").style.display = 'none';
	  document.getElementById("bibl").style.display = 'none';


 }
function selectValue10(){
  document.getElementById("bibl").style.display = '';
  document.getElementById("acco").style.display = 'none';
  document.getElementById("econ").style.display = 'none';
  document.getElementById("comm").style.display = 'none';
  document.getElementById("geog").style.display = 'none';
  document.getElementById("biol").style.display = 'none';
  document.getElementById("chem").style.display = 'none';
  document.getElementById("phys").style.display = 'none';
  document.getElementById("Engl").style.display = 'none';
  document.getElementById("maths").style.display = 'none';
    document.getElementById("hist").style.display = 'none';

 }
  
function selectValue11(){
  document.getElementById("hist").style.display = '';
  document.getElementById("bibl").style.display = 'none';
  document.getElementById("acco").style.display = 'none';
  document.getElementById("econ").style.display = 'none';
  document.getElementById("comm").style.display = 'none';
  document.getElementById("geog").style.display = 'none';
  document.getElementById("biol").style.display = 'none';
  document.getElementById("chem").style.display = 'none';
  document.getElementById("phys").style.display = 'none';
  document.getElementById("Engl").style.display = 'none';
  document.getElementById("maths").style.display = 'none';
 


 }

</script>  



                   