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
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, 
com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.*, 

com.hremsoft.cgfns.ejb.entity.framework.lessons.*, com.hremsoft.cgfns.ejb.entity.framework.users.*, com.hremsoft.question.controller.FrameworkQuestionLogic" %>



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

<%
  HttpSession session2 = request.getSession();

  HttpSession session1 = request.getSession();
 String user = (String)session1.getAttribute("USER"); 
  String module = (String)session1.getAttribute("bundle");

  Integer daysleft= (Integer)session1.getAttribute("daysleft");

   Iterator it = null;
    Iterator it1 = null;
    Iterator it2 = null;
    Iterator it3 = null;
    Iterator it4 = null;
    Iterator it5 = null;
    Iterator it6 = null;
    Iterator it7 = null;
    Iterator it8 = null;
    Iterator it9 = null;
    Iterator it11 = null;
    Iterator it12 = null;
    Iterator it13 = null;
    Iterator it14 = null;






   FrameworkLoginLogicUTME12 report2 = new FrameworkLoginLogicUTME12();
   Collection allEquation = report2.getAllNCEMathsLessons();
   Collection allEnglish = report2.getAllNCEEnglishLessons();
   Collection allSocialStudies = report2.getAllNCESocialStudiesLessons();
   Collection allVerbalAptitude = report2.getAllNCEVerbalAptitudeLessons();
   Collection allGeneralScience = report2.getAllNCEGeneralScienceLessons();
   Collection allEnglish2 = report2.getAllNCEEnglish2Lessons();
   Collection allQuantitativeAptitude = report2.getAllNCEQuantitativeAptitudeLessons();

   FrameworkQuestionLogic report = new FrameworkQuestionLogic();

   Collection school3 = report.getAllLessons();                 
			Iterator it10 = school3.iterator(); 
  

      

 if (null != allEquation){
             it1 = allEquation.iterator();
       }
      if (null != allEnglish){
             it2 = allEnglish.iterator();
       }

      if (null != allSocialStudies){
             it3 = allSocialStudies.iterator();
       }
      if (null != allVerbalAptitude){
             it4 = allVerbalAptitude.iterator();
       }
      if (null != allGeneralScience){
             it5 = allGeneralScience.iterator();
       }
     if (null != allEnglish2){
             it6 = allEnglish2.iterator();
       }
      if (null != allQuantitativeAptitude){
             it7 = allQuantitativeAptitude.iterator();
       }
     
  
            session1.setAttribute("hometype", "ube");

  

%>


<head>


<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Registration Accepted</title>

<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />
 
<link href="../../common/default.css" rel="stylesheet" type="text/css">
<script>

function validateFormOnSubmit(theForm) {

document.forms[0].action = "/alexotti/portlet_action/alexotti/specifyquestions?method=execute"
document.forms[0].submit();

  return true;
} 
</script>

<script src="<%= request.getContextPath() %>/html/portlet/hremsoftcgfns/Scripts/AC_RunActiveContent.js" type="text/javascript"></script>
<link href="../../common/style.css" rel="stylesheet" type="text/css">
</head>

<body>
<c:if test="${empty users.lastName}">
    <c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/gview" />
  </c:if>

<c:if test="${!empty users.lastName}">
<div class="outer-container" align="center">

<div class="inner-container">

	<span class="sitename"><a href="index.html"></a></span>
    <div class="header">

	</div>

	

	<div class="main">
	
		        <table width="100%"><tr align="left"><td width="100%" valign="top"><div align="left" ><table width="100%" border="0"><tr>
		          <td width="2%">&nbsp;</td>
		          <td colspan="3"> <div align="left">Welcome <strong>
		            <c:out value ="${pk.fullName}"/></strong>.</div>    </td>
		          <td> <div align="right"></td>
		          <td>&nbsp;</td>
		          <td><div align="left"><a href="/newcgfnspostutme/portlet_action/newcgfnspostutme/out"> <font color="#0000CC">Logout<img src="<%= request.getContextPath() %>/html/images/logout.jpg"/></font></a> </div></td>
		          <td width="1%">&nbsp;</td>
		        </tr>
		                  <tr>
		                    <td rowspan="3">&nbsp;</td>
		                    <td colspan="6" bgcolor="#CCCCCC">&nbsp;</td>
                            <td rowspan="3">&nbsp;</td>
                  </tr>
		                  <tr>
		                    <td width="16%" >&nbsp;</td>
                            <td width="16%" >&nbsp;</td>
                       <% String daymessage="Your account balance will be calculated when you login again, thank you.";  %>
                            <td width="23%" >&nbsp;</td>
							<% if (null != daysleft){%>
                            <td width="12%" >You have <strong> <%=daysleft%> </strong> days left. </td>
                            <td width="14%" ><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/onlinepurchase">Top up my account</a> </td>
							<%}%>
							<% if (null == daysleft){%>
                            <td width="40%" ><div align="left"><strong> <%=daymessage%> </strong></div></td>
                            <td width="14%" ><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/onlinepurchase">Top up my account</a> </td>
							<%}%>  </tr>
		              
		                  <tr>
		                    <td colspan="6" bgcolor="#CCCCCC">&nbsp;</td>
                  </tr>
		                  <tr>
		                    <td colspan="8">&nbsp;</td>
                  </tr>
		                  
		      </table>
		                <table width="100%" border="0">
                          <tr>
                            <td width="4%">&nbsp;</td>
                            <td width="56%">Welcome to Universal Basic Education (UBE) Examination Simulation Home Module. Change Examination Module </td>
                            <td width="40%">&nbsp;</td>
                          </tr>
                           
                          <tr>
                            <td>&nbsp;</td>
                            <td>&nbsp;</td>
                            <td>&nbsp;</td>
                          </tr>
                          <tr>
                            <td colspan="3"> <div align="center">
    <h3>&nbsp;</h3>
  </div> 
                              <div>                              </div>                              <div>
              <html:form action="newcgfnspostutme/specifyquestions"> <table align="left">
		          <tr align="right"><td width="985"><div align="center">
                        <table width="973" height="171" align="center" >


                          <tr> 
                            <td width="13" rowspan="2">&nbsp;</td> 
                            <td width="143" align="left"><div align="left"><strong>Please Select Subject </strong></div></td>
                            <td width="641" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject">
                                                        <html:option value="">--Choose a Subject--</html:option>
                                                  <html:option value="Mathematics">Mathematics</html:option>
                                                  <html:option value="English">English</html:option>
                                                  <html:option value="Verbal Aptitude">Verbal Aptitude</html:option>
                                                  <html:option value="Quantitative Aptitude">Quantitative Aptitude</html:option>
                                                  <html:option value="Social Studies">Social Studies</html:option>
                                                  <html:option value="Computer">Computer Studies</html:option>


                                                  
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
                                <td><%-- input type="radio" name="group1" value="Year"  onclick="hide('topics');show('year');return true; " id="y" Solve by Year --%>   </td>
                                <td><div id="year" style="DISPLAY: none"> <table width="100%" border="0" >
                                  <tr><html:hidden property="section" value="UBE" styleId="section" />
                                    <td><div align="right">Select Examination Year </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="umeyear" styleId="umeyear">
                                                  <html:option value="">--Not Activated now. Use the Topic--</html:option>
		                                    <html:option value="2011">2011</html:option>
                                                  <html:option value="2012">2012</html:option>
                                                    </html:select></td>
                                     <td align="left"><a href="javascript:validateFormOnSubmit(this);" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                                </table></div></td>
                              </tr>
                              <tr>
                                <td>&nbsp;</td>
                                <td><input type="radio" name="group1" value="Topics"   onclick=" hide('year');show('topics');return true;" id="t"> Solve by Topics </td>
                                <td><div id="topics" style="DISPLAY:none"><table width="100%" border="0" >
          <tr><td><table width="808" style="border-style:dotted; ">
<tr><td colspan="2">&nbsp;</td></tr>
              <tr>
                <td width="475"><h3>Subjects Available: Click here to see Syllabus Topics on (Universal Basic Examination: UBE)</h3>
                  <br/><br/>
                                                 <a href="#" onclick="javascript:hide('econ');javascript:hide('geog');javascript:hide('hist');javascript:hide('engl');javascript:hide('phys');javascript:hide('chem');javascript:show('maths');return false;" >Mathematics</a><br/>
                                                  <a href="#" onclick="javascript:hide('econ');javascript:hide('geog');javascript:hide('hist');javascript:show('engl');javascript:hide('phys');javascript:hide('chem');javascript:hide('maths');return false;" >English </a><br/>
                                                
                                          
                                                 
                                                  <a href="#" onclick="javascript:hide('econ');javascript:hide('gove');javascript:hide('geog');javascript:hide('hist');javascript:hide('engl');javascript:show('phys');javascript:hide('chem');javascript:hide('maths');return false;" >Verbal Aptitude</a><br/>
                                                  <!-- a href="#" onclick="javascript:hide('econ');javascript:hide('gove');javascript:hide('geog');javascript:show('hist');javascript:hide('engl');javascript:hide('phys');javascript:hide('chem');javascript:hide('maths');return false;" >General Papers </a><br/ -->
                                                 
           
                                                  <a href="#" onclick="javascript:hide('econ');javascript:hide('gove');javascript:hide('geog');javascript:hide('hist');javascript:hide('engl');javascript:hide('phys');javascript:show('chem');javascript:hide('maths');return false;" >Social Studies</a><br/>
                                                  <a href="#" onclick="javascript:show('econ');javascript:hide('gove');javascript:hide('geog');javascript:hide('hist');javascript:hide('engl');javascript:hide('phys');javascript:hide('chem');javascript:hide('maths');return false;" >Quantitative Studies</a><br/>
                <td width="315"></td>
              </tr>
                </table>
          <br/>
              Click the syllabus topic below to review questions on the topic.<br/><br/> Please note that the CEE denotes Common Entrance Examination. Another name for the Mathematics is Numeracy.</td></tr>
         <tr>
    <td width="4%"><div id ="maths" style="DISPLAY:none ">
      <table width="100%">
        <tr align="right" class="dailyCalBodyTime">
          <td><div align="left" class="breadcrumbs style14 style15">Mathematics Syllabus Topics </div></td>
          <td><div align="left" class="breadcrumbs style14 style15">Video Teachings on Mathematics Syllabus Topics </div></td>

        </tr>
        
        <tr align="right">
          <td width="50%"  valign="top" class="style16"><% for (; it1.hasNext(); ){    
                                    
                                 LessonsTO lessonsEquationTO = (LessonsTO)it1.next();
                                    if (lessonsEquationTO.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation", lessonsEquationTO);
                                           
                                      System.out.println("the value of collection is "+ lessonsEquationTO );

                                    %><div align="left" class="descr" id= "Mathematics"><a href="<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/daboutquerynow?idd=<%=lessonsEquationTO.getId()%>" >
					        <img src="<%= request.getContextPath() %>/html/images/quesbutton1.gif" width="60" /></a><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<%=lessonsEquationTO.getId()%>'><font color="blue"> <%=lessonsEquationTO.getLessonTitle()%> </font></a></div>  <%}}%></td>
          <td width="50%">
            <table width="100%" border="0"  style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td valign="top"><table width="100%"> <tr>
                  <td width="100%"  valign="top" class="style16"><a href="javascript:show('mathsDes');javascript:hide('dfraction');javascript:hide('dfraction1');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:hide('add');javascript:hide('div');javascript:hide('ldiv');">Roman Numerals Numbers </a><br/>
             <a href="javascript:show('dMult1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:hide('add');javascript:hide('div');javascript:hide('ldiv');">Multiplication (Part 1) </a><br/>
           <a href="javascript:show('dfraction1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:hide('add');javascript:hide('div');javascript:hide('ldiv');">Decimals and fractions (Part 1) </a><br/>
           <a href="javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dMult1');javascript:show('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:hide('add');javascript:hide('div');javascript:hide('ldiv');">Subtraction (Part 1) </a><br/>
           <a href="javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dMult1');javascript:hide('dSub1');javascript:show('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:hide('add');javascript:hide('div');javascript:hide('ldiv');">Addition and Subtraction  </a><br/>
           <a href="javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:show('ord');javascript:hide('fac');javascript:hide('add');javascript:hide('div');javascript:hide('ldiv');">Order of Operations  </a><br/>
           <a href="javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:show('fac');javascript:hide('add');javascript:hide('div');javascript:hide('ldiv');">Factoring in Mathematics  </a><br/>
           <a href="javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:show('add');javascript:hide('div');javascript:hide('ldiv');">Elementary Addition  </a><br/>
           <a href="javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:hide('add');javascript:show('div');javascript:hide('ldiv');">Division  </a><br/>
           <a href="javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:hide('add');javascript:hide('div');javascript:show('ldiv');">Long Division  </a><br/>

           <a href="javascript:show('dfraction');javascript:hide('mathsDes');javascript:hide('dfraction1');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:hide('add');javascript:hide('div');javascript:hide('ldiv');">Decimals and fractions (Part 2) </a></td></tr><tr><td>
<br/><div id ="mathsDes" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/UlJMW-0VuV8" frameborder="0" allowfullscreen></iframe></div>
<div id ="dfraction" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/ejs_tRqnGLs" frameborder="0" allowfullscreen></iframe></div>
<div id ="dfraction1" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/do_IbHId2Os" frameborder="0" allowfullscreen></iframe></div>
<div id ="dMult1" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/RVYwunbpMHA" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="dSub1" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/Y6M89-6106I" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="AddSub" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/5juto2ze8Lg" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="ord" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/dAgfnK528RA" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="fac" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/3zTS3SOcr5U" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="add" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/mAvuom42NyY" frameborder="0" allowfullscreen></iframe></div></td>
 <div id ="div" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/KGMf314LUc0" frameborder="0" allowfullscreen></iframe>   </div></td>  
 <div id ="ldiv" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/LGqBQrUYua4" frameborder="0" allowfullscreen></iframe> </div></td> 
 </tr>
      
      </table></td>
                </tr>
              </table> 
          </td>
        </tr>
      
      </table>
    </div>
    <div id ="engl" style="DISPLAY:none"><table width="100%">
                      <tr align="right" class="dailyCalBodyTime">
              <td><div align="left" class="breadcrumbs style14 style15">English Syllabus Topics </div></td>
          <td><div align="left" class="breadcrumbs style14 style15">Video Teachings on English Syllabus Topics </div></td>

			  </tr>
                    	                
                             
                    <tr align="right">
                        <td width="50%" valign="top" class="style16"> <% for (; it2.hasNext(); ){  
                                    
                                    
                                    LessonsTO lessonsTO2 = (LessonsTO)it2.next();
                                    if (lessonsTO2.getTheQuestionTOs().length != 0){

                                    session2.setAttribute("english", lessonsTO2);
                                  
                                    %><div align="left" class="descr" id= "English"><a href="<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/daboutquerynow?idd=<%=lessonsTO2.getId()%>" >
					        <img src="<%= request.getContextPath() %>/html/images/quesbutton1.gif" width="60" /></a><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<c:out value="${english.id}"/>' onmouseover="javascript:show('englDes');" onmouseout="javascript:hide('englDes');"><font color="blue"><%=lessonsTO2.getLessonTitle()%></font></a></div> <%}}%></td> 
                   <td width="50%"><div id ="englDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td></td>
                </tr>
              </table> 
          </div></td> </tr>
                    
                        
                   
                    </table></div>
<div id ="chem" style="DISPLAY:none"><table width="100%">
                   
                    	   <tr align="right" class="dailyCalBodyTime">
              <td><div align="left" class="breadcrumbs style14 style15">Social Studies Syllabus Topics </div></td>
          <td><div align="left" class="breadcrumbs style14 style15">Video Teachings on Social Studies Syllabus Topics </div></td>

			  </tr>                
                             
                    <tr align="right">
                        <td width="50%" valign="top" class="style16"> <% for (; it3.hasNext(); ){  
                                    
                                   LessonsTO lessonsTO3 = (LessonsTO)it3.next();
                                    if (lessonsTO3.getTheQuestionTOs().length != 0){

                                    session2.setAttribute("chemistry", lessonsTO3);
                                  
                                    %><div align="left" class="descr" id= "Chemistry"><a href="<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/daboutquerynow?idd=<%=lessonsTO3.getId()%>" >
					        <img src="<%= request.getContextPath() %>/html/images/quesbutton1.gif" width="60" /></a><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<c:out value="${chemistry.id}"/>' onmouseover="javascript:show('chemDes');" onmouseout="javascript:hide('chemDes');"><font color="blue"><%=lessonsTO3.getLessonTitle()%></font></a></div> <%}}%></td> 
                    <td width="50%"><div id ="chemDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td></td>
                </tr>
              </table> 
          </div></td></tr>
                    
                        
                   
                    </table></div><div id ="phys" style="DISPLAY:none"><table width="100%">
                      <tr align="right" class="dailyCalBodyTime">
              <td><div align="left" class="breadcrumbs style14 style15">Verbal Aptitude Exams Topics </div></td>
          <td><div align="left" class="breadcrumbs style14 style15">Video Teachings on Verbal Aptitude Exams </div></td>

			  </tr>
                    	                
                          <% //int number = 0; %>
                              <% for (; it4.hasNext(); ){  
                                    
                                     LessonsTO lessonsTO4 = (LessonsTO)it4.next();
                                    if (lessonsTO4.getTheQuestionTOs().length != 0){

                                    session2.setAttribute("physics", lessonsTO4);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" valign="top" class="style16"><div align="left" class="descr" id= "Physics"><a href="<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/daboutquerynow?idd=<%=lessonsTO4.getId()%>" >
					        <img src="<%= request.getContextPath() %>/html/images/quesbutton1.gif" width="60" /></a><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<c:out value="${physics.id}"/>' onmouseover="javascript:show('physDes');" onmouseout="javascript:hide('physDes');"><font color="blue"><c:out value="${physics.lessonTitle}" /></font></a></div></td> 
                      <td width="50%"><div id ="physDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td></td>
                </tr>
              </table> 
          </div></td></tr>
                    
                        
                    <%}}%>
                    </table></div><div id ="econ" style="DISPLAY:none"><table width="100%">
                   
                    	 <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">General Science Examination Topics </div></td>
			  </tr>                
                          <% //int number = 0; %>
                              <% for (; it7.hasNext(); ){  
                                    
                                     
                                    LessonsTO lessonsTO7= (LessonsTO)it7.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){

                                    session2.setAttribute("science", lessonsTO7);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "History"><a href="<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/daboutquerynow?idd=<%=lessonsTO7.getId()%>" >
					        <img src="<%= request.getContextPath() %>/html/images/quesbutton1.gif" width="60" /></a><a href='<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/aboutquerynow?idd=<c:out value="${science.id}"/>' onmouseover="javascript:show('econDes');" onmouseout="javascript:hide('econDes');"><font color="red"><c:out value="${science.lessonTitle}" /></font></a></div></td> 
                      <td width="50%"><div id ="econDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${science.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td></tr>
                    
                        
                    <%}}%>
                    </table></div><div id ="geog" style="DISPLAY:none"><table width="100%">
                    <tr align="right" class="dailyCalBodyTime">
              <td colspan="2" ><div align="left" class="breadcrumbs style14 style15">English Language (Version 2) Examination Topics </div></td>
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
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Quantitative Analysis Examination Topics </div></td>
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
                    </table></div><div id="gove" style="DISPLAY:none"><table width="100%">
                    <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Computer Studies Examination Topics </div></td>
			  </tr>
                    	                
                         
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Government"><font color="violet">No Content Yet</font></div></td> 
                     <td width="50%"><div id ="goveDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td></td>
                </tr>
              </table> 
          </div></td> </tr>
                    
                        
                    
                    </table></div></td>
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

                
                    </table></html:form>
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

		&copy; 2012.</span>

		<span class="right">Powered By: <a href="http://hremsoft.com">Hremsoft Nigeria Limited </a>		</span>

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


