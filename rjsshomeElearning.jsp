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



 <!DOCTYPE html>
  <html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
 <!--Import Google Icon Font-->
 <link href="http://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
 <!--Import materialize.css-->
 <link type="text/css" rel="stylesheet" href="<%= request.getContextPath() %>/html/common/css/materialize.min.css"  media="screen,projection"/>

 <!--Let browser know website is optimized for mobile-->
 <meta name="viewport" content="width=device-width, initial-scale=1.0"/>


<title>Module Home</title>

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



<script src="<%= request.getContextPath() %>/html/portlet/hremsoftcgfns/Scripts/AC_RunActiveContent.js" type="text/javascript"></script>
<link href="../../common/style.css" rel="stylesheet" type="text/css">



</head>

<body>
<c:if test="${empty users.lastName}">
    <c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/gview" />
  </c:if>

<c:if test="${!empty users.lastName}">
<div style="position:absolute; z-index:-1;">
<object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=8,0,0,0" width="1450" height="700" align="left">



<param name="movie" value="http://applications.oes.com.ng/flash/background.swf" />
<param name="quality" value="high" />
<param name="wmode" value="transparent">
<embed src="http://applications.oes.com.ng/flash/background.swf" quality="high" type="application/x-shockwave-flash" width="1350" height="700" wmode="transparent" pluginspage="http://www.macromedia.com/go/getflashplayer" />
</object>
</div>
<br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/><br/>
 
<%
  HttpSession session2 = request.getSession();
HREMSOFTCgfnsServiceLocalHome hremLocalHome;
 HREMSOFTCgfnsServiceLocal hremLocal;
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
    Iterator it10 = null;

    Iterator it11 = null;
    Iterator it12 = null;
    Iterator it13 = null;
    Iterator it14 = null;
    Iterator it15 = null;
    Iterator it16 = null;
    Iterator it17 = null;
    Iterator it18 = null;

    Iterator it19 = null;
    Iterator it20 = null;
    Iterator it21 = null;
    Iterator it22 = null; 
   Iterator it23 = null;
    Iterator it24 = null;
    Iterator it25 = null;
    Iterator it26 = null;
    Iterator it27 = null;
    Iterator it28 = null;
   Iterator it29 = null;
    Iterator it30 = null;
    Iterator it31 = null;
    Iterator it32 = null;
    Iterator it33 = null;



   FrameworkGeneralLearningLoginLogic123 report2 = new FrameworkGeneralLearningLoginLogic123();

Collection allJEng1 = report2.getAllJSSEnglishLanguageLessons();
Collection allJEng2 = report2.getAllJSSEnglishLanguage2Lessons();
Collection allJEng3 = report2.getAllJSSEnglishLanguage3Lessons();

Collection allJBS1 = report2.getAllJSSIntergratedScienceLessons();
Collection allJBS2 = report2.getAllJSSIntergratedScience2Lessons();
Collection allJBS3 = report2.getAllJSSIntergratedScience3Lessons();

Collection allJMt1 = report2.getAllJSSMathematicsLessons();
Collection allJMt2 = report2.getAllJSSMathematics2Lessons();
Collection allJMt3 = report2.getAllJSSMathematics3Lessons();

Collection allJPE1 = report2.getAllJSSPhysicalEducationLessons();
Collection allJPE2 = report2.getAllJSSPhysicalEducation2Lessons();
Collection allJPE3 = report2.getAllJSSPhysicalEducation3Lessons();


Collection allJCE1 = report2.getAllJSSCivilEducationLessons();
Collection allJCE2 = report2.getAllJSSCivilEducation2Lessons();
Collection allJCE3 = report2.getAllJSSCivilEducation3Lessons();


Collection allJCS1 = report2.getAllJSSComputerScienceLessons();
Collection allJCS2 = report2.getAllJSSComputerScience2Lessons();
Collection allJCS3 = report2.getAllJSSComputerScience3Lessons();

Collection allJBT1 = report2.getAllJSSIntroductoryTechLessons();
Collection allJBT2 = report2.getAllJSSIntroductoryTech2Lessons();
Collection allJBT3 = report2.getAllJSSIntroductoryTech3Lessons();

Collection allJSS1 = report2.getAllJSSSocialStudiesLessons();
Collection allJSS2 = report2.getAllJSSSocialStudies2Lessons();
Collection allJSS3 = report2.getAllJSSSocialStudies3Lessons();

Collection allJES1 = report2.getAllJSSHomeEconomicsLessons();
Collection allJES2 = report2.getAllJSSHomeEconomics2Lessons();
Collection allJES3 = report2.getAllJSSHomeEconomics3Lessons();

Collection allJAS1 = report2.getAllJSSAgriculturalScienceLessons();
Collection allJAS2 = report2.getAllJSSAgriculturalScience2Lessons();
Collection allJAS3 = report2.getAllJSSAgriculturalScience3Lessons();

Collection allJBS11 = report2.getAllJSSBusinessStudiesLessons();
Collection allJBS22 = report2.getAllJSSBusinessStudies2Lessons();
Collection allJBS33 = report2.getAllJSSBusinessStudies3Lessons();


 
  

    
if (null != allJES1){
             it1 = allJES1.iterator();
       }
     if (null != allJES2){
             it2 = allJES2.iterator();
       }
      if (null != allJES3){
             it3 = allJES3.iterator();
       } 
 

if (null != allJAS1){
             it4 = allJAS1.iterator();
       }
     if (null != allJAS2){
             it29 = allJAS2.iterator();
       }
      if (null != allJAS3){
             it30 = allJAS3.iterator();
       } 


    if (null != allJEng1){
             it5 = allJEng1.iterator();
       }
     if (null != allJEng2){
             it6 = allJEng2.iterator();
       }
      if (null != allJEng3){
             it7 = allJEng3.iterator();
       }

 if (null != allJBS1){
             it8 = allJBS1.iterator();
       }
     if (null != allJBS2){
             it9 = allJBS2.iterator();
       }
      if (null != allJBS3){
             it10 = allJBS3.iterator();
       }


 if (null != allJMt1){
             it11 = allJMt1.iterator();
       }
     if (null != allJMt2){
             it12 = allJMt2.iterator();
       }
      if (null != allJMt3){
             it13 = allJMt3.iterator();
       }

if (null != allJPE1){
             it14 = allJPE1.iterator();
       }
     if (null != allJPE2){
             it15 = allJPE2.iterator();
       }
      if (null != allJPE3){
             it16 = allJPE3.iterator();
       }


 if (null != allJCE1){
             it17 = allJCE1.iterator();
       }
     if (null != allJCE2){
             it18 = allJCE2.iterator();
       }
      if (null != allJCE3){
             it19 = allJCE3.iterator();
       }

   if (null != allJCS1){
             it20 = allJCS1.iterator();
       }
     if (null != allJCS2){
             it21 = allJCS2.iterator();
       }
      if (null != allJCS3){
             it22 = allJCS3.iterator();
       } 

 if (null != allJBT1){
             it23 = allJBT1.iterator();
       }
     if (null != allJBT2){
             it24 = allJBT2.iterator();
       }
      if (null != allJBT3){
             it25 = allJBT3.iterator();
       } 

 if (null != allJSS1){
             it26 = allJSS1.iterator();
       }
     if (null != allJSS2){
             it27 = allJSS2.iterator();
       }
      if (null != allJSS3){
             it28 = allJSS3.iterator();
       } 


         session1.setAttribute("hometype", "Jss");

    UsersTO userP = (UsersTO)session1.getAttribute("pk");

%>







<div class="outer-container" align="center">

<div class="inner-container">


 

	

	
	

		       <table width="100%"><tr align="left"><td width="100%" valign="top"><br/><br/><br/><div align="left" ><table width="100%" border="0" ><tr>
		          <td width="40%"><table  border="1" >
 <% if (userP.getSex().equals("Female")){%>
  <tr>
    <td><img src="<%= request.getContextPath() %>/html/images/ssceimages.jpg" width="70" class="circle responsive-img" /></td>
  </tr>
 <%}%> 
<% if (userP.getSex().equals("Male")){%>
  <tr>
    <td><img src="<%= request.getContextPath() %>/html/images/imagesmale.jpg" width="70" class="circle responsive-img"/></td>
  </tr>
 <%}%>
</table></td> 
<td colspan="3" align="left"> <div >Welcome <strong>
		            <c:out value ="${pk.fullName}"/></strong>.</div>    </td>
		 
		          <td>&nbsp;</td>
		          <td><div align="right"><a href="out" class="btn waves-effect waves-light z-depth-3 orange" type="submit" name="action">Logout Profile
      </a> </div></td>
		          <td width="1%">&nbsp;</td>
		        </tr>
		                
		                  

		                  <tr>
		                    <td><h3 align="left" class="style13">Module Selection. </h3></td>
		                    <td colspan="6"></td>
                            <td>&nbsp;</td>
                  </tr>
		            
		         
		      </table>		               
                 </td></tr>

		                <table width="100%" border="0" class="responsive-table card orange-grey lighten-4">
                         
  <tr>
                            <td width="4%">&nbsp;</td>
                            <td width="56%">
        Welcome to Universal Basic Education (UBE) Study Screen for Junior Secondary School Module Home . </td> <td width="40%">&nbsp;</td>
                          </tr></table></td>
                      
                          </tr>


       

                          <tr  align="left">
                            <td width="2%" align="left">  <a class="waves-effect waves-light btn modal-trigger white" href="#modal3"><font color="orange">Game Room</font></a>
</td>
                          <td><span></span></td>
                            <td width="98%" colnspan="3"> </td></tr>
                         
                  
                                                   <div>

		                   </tr>
		              
		    <tr>
                            <td colspan="3"><!-- Modal Trigger -->

  <!-- Modal Structure -->
  <div id="modal3" class="modal">
    <div class="modal-content">
      <h4>Game Room For Children. </h4>
      <p>Ensure you have studied before playing the games. Each section you spent online is recorded.</p>
<table width="986" border="0" style="border:dashed; border-bottom-color:#000099;" class="responsive-table card transparent lighten-4">
  <tr>
    <td><a href="http://www.primarygames.com/mobile/game/thanksgivingturnpuzzle/tablet.php"><font color="purple">Thanksgiving Turn Puzzle</font></a></td>
    <td><a href="http://www.primarygames.com/mobile/game/carrotquest/tablet.php"><font color="yellow">Carrot Quest</font></a></td>
    <td><a href="http://www.prongo.com/lemon/game.html"><font color="red">Buy Lemonade</font></a></td>
  </tr>
  <tr>
    <td><a href="http://www.primarygames.com/mobile/game/thanksgivingmixpuzzle/tablet.php"><font color="purple">Thanksgiving Mix Puzzle</font></a></td>
    <td><a href="http://www.primarygames.com/mobile/game/snailbob2/tablet.php"><font color="yellow">snail bob</font></a></td>
    <td><a href="http://www.turtlediary.com/bin/connect-the-dots/bin/index.swf?rand=17.61"><font color="red">Connecting The Numbers...</font></a></td>
  </tr>
  <tr>
    <td><a href="http://www.primarygames.com/mobile/game/candygalaxy/tablet.php"><font color="purple">Candy Galaxy</font></a></td>
    <td><a href="http://www.primarygames.com/mobile/game/catchthecheese/tablet.php"><font color="yellow">Catch The Cheese</font></a></td>
    <td><a href="http://www.practicalmoneyskills.com/games/peterpigs/Pig.html"><font color="red">Peter Pig Money</font></a></td>
  </tr>
</table>
    </div>
    
  </div></td>
    
                                                       
                          </tr>

      
		      </table>
		                </td></tr>
                          <tr>
                             <td colspan="3"> <div align="center">
   
  </div> 
                                                           <div>

               <table align="left" class="responsive-table card orange-grey lighten-4">
		          <td width="970"><tr align="right"><td width="985"><div align="center">
                        <html:form action="newcgfnspostutme/specifyquestions"><table width="973" align="center" >

<table width="100%" border="0" class="responsive-table card orange-grey lighten-4" >

    <td><a href="javascript:show('Jss1');hide('Jss2');hide('Jss3');"><img src="<%= request.getContextPath() %>/html/images/jss1.gif"  width="250" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:hide('Jss1');show('Jss2');hide('Jss3');"><img src="<%= request.getContextPath() %>/html/images/jss2.gif" width="250" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:hide('Jss1');hide('Jss2');show('Jss3');"><img src="<%= request.getContextPath() %>/html/images/jss3.png" width="250" /></a></td>
  </tr> 
</table>
<%-- table width="943"  align="left" class="responsive-table card orange-grey lighten-4"> 
                          <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Class Level </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umeclass" onclick="showDiv2()" >
                                                  <html:option value="">--Choose a class--</html:option>
                                                  <html:option value="Jss1">Junior Secondary School Class 1</html:option>
                                                  <html:option value="Jss2">Junior Secondary School Class 2</html:option>
                                                  <html:option value="Jss3">Junior Secondary School Class 3</html:option>
                                                 

                                                 

                                                  
                            </html:select></td>
                        </tr></table --%>

         <div id="Jss1" style="DISPLAY:none"> <table width="943"  align="left" class="responsive-table card orange-grey lighten-4"> 
                          <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum Subject </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject1" onclick="showClass1()" >
                                                   <html:option value="">--Choose a Subject For Jss 1--</html:option>
                                                   <html:option value="English1">English Language</html:option>
                                                  <html:option value="Mathematics1">General Mathematics</html:option>
                                                   <html:option value="Chemistry1">Basic Science</html:option>
                                                  <html:option value="Physics1">Basic Technology</html:option>
                                                  <html:option value="Biology1">Civic Education</html:option>
                                                   <html:option value="Economics1">Information Technology</html:option>
                                                  <html:option value="Commerce1">Physical Education</html:option>
                                                  <html:option value="History1">Social Studies</html:option>
                                                   <html:option value="Home1">Home Economics</html:option>
                                                  <html:option value="Agric1">Agricultural Science</html:option>
                                                 

                                                  
                            </html:select></td>
                        </tr> </table></div>
<div>&nbsp;</div>
  <div>&nbsp;</div>
                          
	  <div id="Jss2" style="DISPLAY:none">
                        <table width="943"  align="left" class="responsive-table card orange-grey lighten-4">    <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum  Subject </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject4" onclick="showClass2()" >
                                                   <html:option value="">--Choose a Subject--</html:option>
                                                  <html:option value="English2">English Language</html:option>
                                                  <html:option value="Mathematics2">General Mathematics</html:option>
                                                   <html:option value="Chemistry2">Basic Science</html:option>
                                                  <html:option value="Physics2">Basic Technology</html:option>
                                                  <html:option value="Biology2">Civic Education</html:option>
                                                   <html:option value="Economics2">Information Technology</html:option>
                                                  <html:option value="Commerce2">Physical Education</html:option>
                                                  <html:option value="History2">Social Studies</html:option>
                                                   <html:option value="Home2">Home Economics</html:option>
                                                  <html:option value="Agric2">Agricultural Science</html:option>

                                                 

                                                  
                            </html:select></td>
                        </tr></table> </div>
<div>&nbsp;</div>
  <div>&nbsp;</div>

	  <div id="Jss3" style="DISPLAY:none">
                        <table width="943"  align="left" class="responsive-table card orange-grey lighten-4">    <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum Subject </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject3" onclick="showClass3()" >
                                                  <html:option value="">--Choose a Subject--</html:option>
                                                <html:option value="English3">English Language</html:option>
                                                  <html:option value="Mathematics3">General Mathematics</html:option>
                                                   <html:option value="Chemistry3">Basic Science</html:option>
                                                  <html:option value="Physics3">Basic Technology</html:option>
                                                  <html:option value="Biology3">Civic Education</html:option>
                                                   <html:option value="Economics3">Information Technology</html:option>
                                                  <html:option value="Commerce3">Physical Education</html:option>
                                                  <html:option value="History3">Social Studies</html:option>
                                                   <html:option value="Home3">Home Economics</html:option>
                                                  <html:option value="Agric3">Agricultural Science</html:option>

                                                 

                                                  
                             </html:select></td>
                        </tr></table> </div> 
<div>&nbsp;</div>
  <div>&nbsp;</div>

               
                          <tr>
                            <td colspan="3" align="left" valign="top"><table width="948" border="0">
                             
                              <tr>
                                <td><span id="demo"></span></td>
                                <td><!-- input type="radio" name="group1" value="Year"  onclick="hide('optiondrop');show('year');return true; " id="y" >  Solve by Year --> </td>
                                <td><div id="year" style="DISPLAY: none"> <table width="100%" border="0" >
                                  <tr><html:hidden property="section" value="Jss" styleId="section" />
                                     <html:hidden property="queryType"  styleId="queryType" value="" />

                                    <td><div align="right">Select Examination Year </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="umeyear" styleId="umeyear">
                                                  <html:option value="">--Now Activated.--</html:option>
 

                                                  <html:option value="2010">2010</html:option>
		                                     <html:option value="2011">2011</html:option>

                                                  <html:option value="2012">2012</html:option>
                                                  <html:option value="B2012">2012 B Option</html:option>

                                                  <html:option value="2013">2013</html:option>
                                                  <html:option value="B2013">2013 B Option</html:option>
                                                   <html:option value="2014">2014</html:option>
                                                  <html:option value="B2014">2014 B Option</html:option>
                                                     <html:option value="2015">2015</html:option>
                                                  <html:option value="B2015">2015 B Option</html:option>

                                                    </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:validateFormOnSubmit(this);" >
					        <img src="<%=request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                                </table></div></td>
                              </tr></html:form>

                       <tr>                                <td>&nbsp;</td>

                                <td colspan="3"><br/><strong>The topic by topic module was designed to encourage the students with the traditional teaching style adopted in schools . The year module version will be open very soon. <font color="blue">This is good when exams period is close.</font></strong><br/></td>
                                
                              </tr>


                              <tr>
                                <td>&nbsp;</td>
                                <td><input type="radio" name="group1" value="Topics" selected  onclick=" hide('year');show('optiondrop');javascript:showDiv1();return true;" id="t"> Solve by Topics </td>
                                  <td><div id="optiondrop" style="DISPLAY:">
                           

   
  <div id="English1" style="DISPLAY:none"> 
<html:form action ="newcgfnspostutme/specifyquestions2" method ="Post" enctype="multipart/form-data" onsubmit="return copySub2();">

											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it5.hasNext(); ){    
                                    
                                    LessonsTO lessons2 = (LessonsTO)it5.next();
                                    if (lessons2.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessons2 );
                                            String st = lessons2.getLessonTitle();
                                            String id = lessons2.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub2();" >
		 			        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
							  
							  
	
 <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr><td>

<a href="#" onClick="show('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">1. Letter Writting </font> </a><br/>
						 
 <a href="#" onClick="hide('eng0001') ;show('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">2. Part of Speech </font> </a><br/>

 <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;show('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">3. Adverbials and Tenses </font> </a><br/>

 <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;show('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">4. Active and Passive Verbs</font> </a><br/>

 <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;show('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">5. Introduction to Literature </font> </a><br/>

  <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;show('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">6. Poetry Types and features </font> </a><br/>
    <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;show('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue"> 7.  JSS-CUR -English:Writing:  Letter Writing: Features of Informal and Formal Letters   </font></a> <br/>

              <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;show('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">8.  JSS-CUR -English: Grammatical Accuracy: Parts of Speech: Nouns, Verbs and Adjectives </font></a><br/>  
         
             <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;show('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">9.  JSS-CUR -English: Grammatical Accuracy: Parts of Speech: Adverbs, Conjunctions and Prepositions </font></a><br/>  
         
            <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');show('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue"> 10.  JSS-CUR -English: Grammatical Accuracy: Adverbials and Tenses</font></a><br/>   
         
              <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');show('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue"> 11.  JSS-CUR -English: Grammatical Accuracy:Active and Passive Verbs</font></a><br/>   
         
              <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');show('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">12.  JSS-CUR -English: Literature:Introduction to Literature</font></a><br/>  
         
             <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;show('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue"> 13.  JSS-CUR -English: Literature:Introduction to Folktales</font></a><br/>   
         
             <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;show('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue"> 14.  JSS-CUR -English: Literature:IIntroduction to myths and legends</font></a><br/>   
         
              <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;show('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue"> 15. JSS-CUR -English: Literature :Prose: Types and features</font></a><br/>  
         
           <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;show('eng00016') ;hide('eng00017');return true;"><font color="blue">16. JSS-CUR -English: Literature Poetry Types and features</font></a><br/>  
         
             <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;show('eng00017');return true;"><font color="blue">17.           JSS-CUR -English: Literature: Drama: Types and Features</font></a><br/> 

</td>
                       </tr>
                     </table>
  </td></tr>

  <tr><td>
<table width="100%"> <tr><td colspan="1">
<br/><div id="eng0001" style="display:none">
<div class="youtube" id="07z3QApcums" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div><br/>
<div class="youtube" id="2_pZWdF7ujA" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div><br/>
<div class="youtube" id="opQzSGDNqhw" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div><br/>
<div class="youtube" id="_8I2Y-i7Qq4" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div></div>


<div id="eng0002" style="display:none">
<div class="youtube" id="pDJ7lqxBBXo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div>
<div class="youtube" id="pjHrKnKXdqQ" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div>
</div>

<div id="eng0003" style="display:none">
<div class="youtube" id="47y_2tEZMEE" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div>
</div>
<div id="eng0004" style="display:none">
      <div class="youtube" id="BlaZS7eUAgo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div></div>
<div id="eng0005" style="display:none">
          <div class="youtube" id="HuQExU-1SrA" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div></div>

<div id="eng0006" style="display:none">
          <div class="youtube" id=" " data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div></div>
<div id="eng0007" style="display:none"> 
          <div class="youtube" id="BlaZS7eUAgo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div></div>
<div id="eng0008" style="display:none">
           <div class="youtube" id="BlaZS7eUAgo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div></div>

<div id="eng0009" style="display:none">
          <div class="youtube" id="BlaZS7eUAgo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div></div>
		 <div id="eng00010" style="display:none">
           <div class="youtube" id="BlaZS7eUAgo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div></div>
		 </div><div id="eng00011" style="display:none">
          <div class="youtube" id="BlaZS7eUAgo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div></div>
<div id="eng00012" style="display:none">
          <div class="youtube" id="BlaZS7eUAgo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div></div>
<div id="eng00013" style="display:none">
           <div class="youtube" id="BlaZS7eUAgo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div></div>
<div id="eng00014" style="display:none">
          <div class="youtube" id="BlaZS7eUAgo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div></div>
<div id="eng00015" style="display:none">
          <div class="youtube" id="BlaZS7eUAgo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div></div>
<div id="eng00016" style="display:none">
           <div class="youtube" id="BlaZS7eUAgo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div></div>
<div id="eng00017" style="display:none">
          <div class="youtube" id="BlaZS7eUAgo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 320px; height: 181px;"></div>

</div>  

  </td></tr></table>
</td>        </tr>

</table>




                </html:form></div>

  	
 <div id="Mathematics1" style="DISPLAY:none"> 
									    
<html:form action ="newcgfnspostutme/specifyquestions1" method ="Post" enctype="multipart/form-data" onsubmit="return copySub1();">
											  <table width="808" style="border-style:dotted; " class="responsive-table card orange-grey lighten-4"> 
                    <tr><td colspan="3"><br/><h2><font color="blue">All Simulated Practice Past </font><font color="red">Questions on Mathematics</font> <font color="blue">in OES For JSS</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>
 
                                    
                   <tr><html:hidden property="section" value="Jss" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />
 

                     <td width="127"><div align="left">Select A Topic </div></td>
                                     <td width="268" align="left"><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it11.hasNext(); ){    
                                    
                                    LessonsTO lessonsEquationTO11 = (LessonsTO)it11.next();
                                    if (lessonsEquationTO11.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsEquationTO11);
                                            String st = lessonsEquationTO11.getLessonTitle();
                                            String id = lessonsEquationTO11.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                     </html:select></td>
                                      <td width="391" align="left"><a href="#"  onClick="javascript:copySub1();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
  </tr>


                   <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>


 <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Mathematics Classrooms on OES For JSS 1</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="show('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">1.  JSS-CUR -Mathematics: Number And Numeration: Whole Numbers</a><br/>

<a href="#"  onClick="hide('mth001');show('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">2.  JSS-CUR -Mathematics: Number And Numeration: LCM & HCF </a><br/>


          <a href="#"  onClick="hide('mth001');hide('mth002');show('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">3.  JSS-CUR -Mathematics: Counting in Base 2</a><br/>
             			 
			<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');show('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">4.  JSS-CUR -Mathematics: Number And Numeration:Counting in Base 2</a><br/>
             
			<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');show('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">5.  JSS-CUR -Mathematics: Number And Numeration:Conversion of base 10 numerals to binary numbers</a><br/>
             
	<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');show('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">6.  JSS-CUR -Mathematics: Number And Numeration:Fractions</a><br/>
            <a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');show('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">7.  JSS-CUR -Mathematics: Basic Operations:Addition and subtraction</a><br/>
   <a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');show('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">8.  JSS-CUR -Mathematics: Basic Operations:Addition and subtraction of fractions</a><br/>
      <a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');show('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">9.  JSS-CUR -Mathematics: Basic Operations:Multiplications and Divisions of fractions</a><br/>
             
		<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');show('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">10.  JSS-CUR -Mathematics: Basic Operations:Estimation</a><br/>
             
<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');show('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">11.  JSS-CUR -Mathematics: Basic Operations:Approximation</a><br/>
             
		<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');show('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">12.  JSS-CUR -Mathematics: Basic Operations:Addition of numbers in base 2 numerals </a><br/>
             
		<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');show('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">13.  JSS-CUR -Mathematics: Basic Operations: Subtraction of numbers in base 2 numerals</a><br/>
      <a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');show('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">14.  JSS-CUR -Mathematics: Basic Operations: Multiplication of numbers in base 2 numerals</a><br/>
      <a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');show('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">15.  JSS-CUR -Mathematics: Algebra Processes: Use of Symbols</a><br/>
             
		<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');show('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">16.  JSS-CUR -Mathematics: Algebra Processes: Simplification of algebraic expressions</a><br/>
             
<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');show('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">17.  JSS-CUR -Mathematics: Algebra Processes: Simple equations </a><br/>
             
			<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');show('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">18.  JSS-CUR -Mathematics: Mensurtion And Geometry: Plain Shapes</a><br/>
             
	<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');show('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">19.  JSS-CUR -Mathematics: Mensurtion And Geometry: Three dimensional figures</a><br/>
             
			<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');show('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">20.  JSS-CUR -Mathematics: Mensurtion And Geometry: Construction</a><br/>
             
			<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');show('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">21.  JSS-CUR -Mathematics: Mensurtion And Geometry: Angles</a><br/>
          <a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');show('mth0022');hide('mth0023');hide('mth0024');">22.  JSS-CUR -Mathematics: Everyday Statistics: Need for statistic</a><br/>
             
<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');show('mth0023');hide('mth0024');">23.  JSS-CUR -Mathematics: Everyday Statistics: Data collection</a><br/>

<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');show('mth0024');">24.  JSS-CUR -Mathematics: Everyday Statistics:  Data presentation</a><br/>			 
			 

</td>                       </tr>
                     </table>
  </td>
 </tr>
    <tr>
         <td colspan="2">
		 <table width="100%"> <tr><td colspan="1">
<br/>
        <div id="mth001" style="display:none">
           <div class="youtube" id="bEHmdOCf1KI" style="width:300px; height: 151px;"></div>
           <div class="youtube" id="S9LJknZTyos"  style="width: 320px; height: 181px;"></div>
        </div>
 <div id="mth002" style="display:none"><div class="youtube" id="0qjEkh3P9RE" style="width:300px; height: 151px;"></div></div>         
  <div id="mth003" style="display:none"><div class="youtube" id="xBz81ivCQC4" style="width:300px; height: 151px;"></div></div>
  <div id="mth004" style="display:none"><div class="youtube" id="DDSzAgR0BEQ" style="width:300px; height: 151px;"></div></div>
  <div id="mth005" style="display:none"><div class="youtube" id="MUVC3llPw_w" style="width:300px; height: 151px;"></div></div>
  <div id="mth006" style="display:none"><div class="youtube" id="0qjEkh3P9RE" style="width:300px; height: 151px;"></div></div>
  <div id="mth007" style="display:none"><div class="youtube" id="xBJuf6Yvm3I" style="width:300px; height: 151px;"></div></div>
  <div id="mth008" style="display:none"><div class="youtube" id="52ZlXsFJULI" style="width:300px; height: 151px;"></div></div>
  <div id="mth009" style="display:none"><div class="youtube" id="OM5KkKk1dvE" style="width:300px; height: 151px;"></div></div>
  <div id="mth0010" style="display:none"><div class="youtube" id="OM5KkKk1dvE" style="width:300px; height: 151px;"></div></div>
  <div id="mth0011" style="display:none"><div class="youtube" id="OM5KkKk1dvE" style="width:300px; height: 151px;"></div></div>
  <div id="mth0012" style="display:none"><div class="youtube" id="OM5KkKk1dvE" style="width:300px; height: 151px;"></div></div>
  <div id="mth0013" style="display:none"><div class="youtube" id="OM5KkKk1dvE" style="width:300px; height: 151px;"></div></div>
  <div id="mth0014" style="display:none"><div class="youtube" id="OM5KkKk1dvE" style="width:300px; height: 151px;"></div></div>
  <div id="mth0015" style="display:none"><div class="youtube" id="OM5KkKk1dvE" style="width:300px; height: 151px;"></div></div>
  <div id="mth0016" style="display:none"><div class="youtube" id="OM5KkKk1dvE" style="width:300px; height: 151px;"></div></div>
  <div id="mth0017" style="display:none"><div class="youtube" id="OM5KkKk1dvE" style="width:300px; height: 151px;"></div></div>
  <div id="mth0018" style="display:none"><div class="youtube" id="OM5KkKk1dvE" style="width:300px; height: 151px;"></div></div>
  <div id="mth0019" style="display:none"><div class="youtube" id="k6TILMtV10" style="width:300px; height: 151px;"></div></div>
  <div id="mth0020" style="display:none"><div class="youtube" id="UZjevRGLjTM" style="width:300px; height: 151px;"></div></div>
  <div id="mth0021" style="display:none"><div class="youtube" id="0pIBTgUeZF4" style="width:300px; height: 151px;"></div></div>
  <div id="mth0022" style="display:none"><div class="youtube" id="o7nxaqFWIsM" style="width:300px; height: 151px;"></div></div>
  <div id="mth0023" style="display:none"><div class="youtube" id="YJ-YX_AcomU" style="width:300px; height: 151px;"></div></div>
  <div id="mth0024" style="display:none"><div class="youtube" id="HvgwXn7EEz4" style="width:300px; height: 151px;"></div></div>




</td>
                       </tr>
      

                </table></td>
                       </tr>
      

                </table></html:form></div>
	
				<div id="Chemistry1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions3" method ="Post" enctype="multipart/form-data" onsubmit="return copySub3();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it8.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO8 = (LessonsTO)it8.next();
                                    if (lessonsTO8.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO8);
                                            String st = lessonsTO8.getLessonTitle();
                                            String id = lessonsTO8.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub3();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

	  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
 <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic Science Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('basic001');hide('basic002');hide('basic003');hide('basic004');hide('basic005');javascript:hide('basic006');javascript:hide('basic007');javascript:hide('basic008');javascript:hide('basic009');">Enviroment: Our Family</a><br/>
             
			<a href="#"  onClick="javascript:hide('basic001');show('basic002');hide('basic003');hide('basic004');hide('basic005');javascript:hide('basic006');javascript:hide('basic007');javascript:hide('basic008');javascript:hide('basic009');">Our Environment:Environmental Pollution </a><br/>
           
		<a href="#"  onClick="javascript:hide('basic001');hide('basic002');show('basic003');hide('basic004');hide('basic005');javascript:hide('basic006');javascript:hide('basic007');javascript:hide('basic008');javascript:hide('basic009');">JSS-CUR -Basic Science:Learning About Our Environment: Living and Non - Living Things </a><br/>
           
		   <a href="#"  onClick="javascript:hide('basic001');hide('basic002');hide('basic003');show('basic004');hide('basic005');javascript:hide('basic006');javascript:hide('basic007');javascript:hide('basic008');javascript:hide('basic009');">JSS-CUR -Basic Science:You And Energy: Energy </a><br/>
           
		  <a href="#"  onClick="javascript:hide('basic001');hide('basic002');hide('basic003');hide('basic004');show('basic005');javascript:hide('basic006');javascript:hide('basic007');javascript:hide('basic008');javascript:hide('basic009');"> JSS-CUR -Basic Science:You And Energy: Renewable and Non-Renewable Energy </a><br/>
            
			<a href="#"  onClick="javascript:hide('basic001');hide('basic002');hide('basic003');hide('basic004');hide('basic005');javascript:show('basic006');javascript:hide('basic007');javascript:hide('basic008');javascript:hide('basic009');">JSS-CUR -Basic Science:Learning About Our Environment:Environmental Pollution    </a><br/>
  
 <a href="#"  onClick="javascript:hide('basic001');hide('basic002');hide('basic003');hide('basic004');hide('basic005');javascript:hide('basic006');javascript:show('basic007');javascript:hide('basic008');javascript:hide('basic009');">JSS-CUR -Basic Science:Learning About Our Environment:Family Health  </a><br/>
  
 <a href="#"  onClick="javascript:hide('basic001');hide('basic002');hide('basic003');hide('basic004');hide('basic005');javascript:hide('basic006');javascript:hide('basic007');javascript:show('basic008');javascript:show('basic009');">JSS-CUR -Basic Science:You And Energy: Forces  </a><br/>
  
  <a href="#"  onClick="javascript:hide('basic001');hide('basic002');hide('basic003');hide('basic004');hide('basic005');javascript:hide('basic006');javascript:hide('basic007');javascript:hide('basic008');javascript:show('basic009');"> JSS-CUR -Basic Science:Science And Development: Science and development</a><br/>         
  
</td>
                       </tr>
                     </table>
  </td>
 </tr>
    <tr>
         <td colspan="2">
		 <table width="100%"> <tr><td colspan="1">
         <div id="basic001" style="display:none">
         <div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div><br/>
         <div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></div>
<div id="basic002" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></div>
<div id="basic003" style="display:none"><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></div>
<div id="basic004" style="display:none"><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></div>
<div id="basic005" style="display:none"><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div> </div>
<div id="basic006" style="display:none"><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></div>
<div id="basic007" style="display:none"><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></div>

<div id="basic008" style="display:none"><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></div>

<div id="basic009" style="display:none"><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></div>

</td>
        </tr>

                </table>

</td>
        </tr>

                </table>
</html:form></div>
				
				


<div id="Physics1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions4" method ="Post" enctype="multipart/form-data" onsubmit="return copySub4();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it23.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it23.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub4();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic Technology Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('btech001');hide('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');">Enviroment: Our Family</a><br/>
             
			<a href="#"  onClick="javascript:hide('btech001');show('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');">Our Environment:Environmental Pollution </a><br/>
           
		<a href="#"  onClick="javascript:hide('btech001');hide('btech002');show('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');">JSS-CUR -btech Science:Learning About Our Environment: Living and Non - Living Things </a><br/>
           
		   <a href="#"  onClick="javascript:hide('btech001');hide('btech002');hide('btech003');show('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');">JSS-CUR -btech Science:You And Energy: Energy </a><br/>
           
		  <a href="#"  onClick="javascript:hide('btech001');hide('btech002');hide('btech003');hide('btech004');show('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');"> JSS-CUR -btech Science:You And Energy: Renewable and Non-Renewable Energy </a><br/>
            
			<a href="#"  onClick="javascript:hide('btech001');hide('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:show('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');">JSS-CUR -btech Science:Learning About Our Environment:Environmental Pollution    </a><br/>
  
 <a href="#"  onClick="javascript:hide('btech001');hide('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:show('btech007');javascript:hide('btech008');javascript:hide('btech009');">JSS-CUR -btech Science:Learning About Our Environment:Family Health  </a><br/>
  
 <a href="#"  onClick="javascript:hide('btech001');hide('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:show('btech008');javascript:hide('btech009');">JSS-CUR -btech Science:You And Energy: Forces  </a><br/>
  
  <a href="#"  onClick="javascript:hide('btech001');hide('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:show('btech009');"> JSS-CUR -btech Science:Science And Development: Science and development</a><br/>         
  
</td>                       </tr>
                     </table>
  </td>
 </tr>
    <tr>
         <td colspan="2">
		 <table width="100%"> <tr><td colspan="1">
		 <div id="btech001" style="display:none">
		 <div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div>
		 <div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div>
		 </div>
<div id="btech002" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="btech003" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></div>
<div id="btech004" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="btech005" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></div>
<div id="btech006" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></div>
<div id="btech007" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="btech008" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="btech009" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
</td>
        </tr>

                </table>
	</td>
        </tr>

                </table></html:form></div>


<div id="Biology1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions5" method ="Post" enctype="multipart/form-data" onsubmit="return copySub5();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it17.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO17 = (LessonsTO)it17.next();
                                    if (lessonsTO17.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO17);
                                            String st = lessonsTO17.getLessonTitle();
                                            String id = lessonsTO17.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub5();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Civic Education Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="javascript:show('cedu001');hide('cedu002');hide('cedu003');hide('cedu004');hide('cedu005');hide('cedu006');hide('cedu007');">JSS-CUR -Civic Education:Our values:National Values</a><br/>
             
	<a href="javascript:hide('cedu001');show('cedu002');hide('cedu003');hide('cedu004');hide('cedu005');hide('cedu006');hide('cedu007');">JSS-CUR -Civic Education:Our values:National Values: Honesty </a><br/>
         <a href="javascript:hide('cedu001');hide('cedu002');show('cedu003');hide('cedu004');hide('cedu005');hide('cedu006');hide('cedu007');">JSS-CUR -Civic Education:Our values:National Values: Cooperation</a><br/>
           <a href="javascript:hide('cedu001');hide('cedu002');hide('cedu003');show('cedu004');hide('cedu005');hide('cedu006');hide('cedu007');">JSS-CUR -Civic Education:Our values:National Values: Self Reliance</a><br/>
         <a href="javascript:hide('cedu001');hide('cedu002');hide('cedu003');hide('cedu004');show('cedu005');hide('cedu006');hide('cedu007');">JSS-CUR -Civic Education:Citizenship: Citizenship</a><br/>
            <a href="javascript:hide('cedu001');hide('cedu002');hide('cedu003');hide('cedu004');hide('cedu005');show('cedu006');hide('cedu007');">JSS-CUR -Civic Education:Citizenship: Rights and Duties of Citizens</a><br/>
          <a href="javascript:hide('cedu001');hide('cedu002');hide('cedu003');hide('cedu004');hide('cedu005');hide('cedu006');show('cedu007');">JSS-CUR -Civic Education:National Consciousness And Identity: Objects for National Consciousness</a><br/>
        </td>                       </tr>
                     </table>
  </td>
 </tr>
    <tr>
         <td colspan="2">
		 <table width="100%"> <tr><td colspan="1">
		 <div id="cedu001" style="display:none">
		 <div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div>
		 <div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div>
		 </div>
<div id="cedu002" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>

<div id="cedu003" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>

<div id="cedu004" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>

<div id="cedu005" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>

<div id="cedu006" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>

<div id="cedu007" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>

</td>
        </tr>

                </table>
				
	</td>
        </tr>

                </table></html:form></div>
				
				
<div id="Economics1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions6" method ="Post" enctype="multipart/form-data" onsubmit="return copySub6();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it20.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO20 = (LessonsTO)it20.next();
                                    if (lessonsTO20.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO20);
                                            String st = lessonsTO20.getLessonTitle();
                                            String id = lessonsTO20.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub6();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Computer Studies on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('IT001');hide('IT002');hide('IT003');hide('IT004');hide('IT005');">JSS-CUR -Information Technology:Basic Computer Operations And Concepts: Historical Development of Computers </a><br/>
				  
				  
  <a href="#"  onClick="javascript:hide('IT001');show('IT002');hide('IT003');hide('IT004');hide('IT005');">JSS-CUR -Information Technology:Basic Computer Operations And Concepts: Data Processing </a><br/>
  
  
  <a href="#" onClick="javascript:hide('IT001');hide('IT002');show('IT003');hide('IT004');hide('IT005');">JSS-CUR -Information Technology:Basic Computer Operations And Concepts: Computer Ethics</a><br/>
  
  
 <a href="#" onClick="javascript:hide('IT001');hide('IT002');hide('IT003');show('IT004');hide('IT005');">JSS-CUR -Information Technology:Basic Knowledge Of Information Technology : Applications of IT in Everyday Life</a><br/>
  
  
  <a href="#"  onClick="javascript:hide('IT001');hide('IT002');hide('IT003');hide('IT004');show('IT005');">JSS-CUR -Information Technology:Basic Knowledge Of Information Technology : Information Transmission</a><br/>           
</td>                       </tr>
                     </table>
  </td>
 </tr>
    <tr>
         <td colspan="2">
		 <table width="100%"> <tr><td colspan="1">
		 <div id="IT001" style="display:none">
		 <div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div>
		 <div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div>
		 </div>
<div id="IT002" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="IT003" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="IT004" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="IT005" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
   </div>     </td>   </tr>
 
         </table>
     </td>   </tr>	  
								  
                </table></html:form></div>

<div id="Commerce1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions7" method ="Post" enctype="multipart/form-data" onsubmit="return copySub7();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it14.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO14 = (LessonsTO)it14.next();
                                    if (lessonsTO14.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation14", lessonsTO14);
                                            String st = lessonsTO14.getLessonTitle();
                                            String id = lessonsTO14.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub7();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Physical & Health Education Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('phe001');hide('phe002');hide('phe003');hide('phe004');hide('phe005');hide('phe006');hide('phe007')hide('phe008');">JSS-CUR -Physical and Health Education:Basic Human Movement: Physical Fitness and Body Conditioning Programme </a><br/>
				  
				  
	<a href="#"  onClick="javascript:hide('phe001');show('phe002');hide('phe003');hide('phe004');hide('phe005');hide('phe006');hide('phe007');hide('phe008');hide('phe009');">JSS-CUR -Physical and Health Education:Basic Human Movement: Recreation, Leisure and Dance Activities </a><br/>
	
	
				  
  <a href="#"  onClick="javascript:hide('phe001');hide('phe002');show('phe003');hide('phe004');hide('phe005');hide('phe006');hide('phe007');hide('phe008');">JSS-CUR -Physical and Health Education:Athletics (Track and Field)</a><br/>
  
  
<a href="#"  onClick="javascript:hide('phe001');hide('phe002');hide('phe003');show('phe004');hide('phe005');hide('phe006');hide('phe007');hide('phe008');">JSS-CUR -Physical and Health Education:Ball games - Soccer - Volleyball</a><br/>



  <a href="#"  onClick="javascript:hide('phe001');hide('phe002');hide('phe003');hide('phe004');show('phe005');hide('phe006');hide('phe007');hide('phe008');">JJSS-CUR -Physical and Health Education:Sports And Games:Contact and Non-Contact Sports</a><br/>
  
  
  
  <a href="#"  onClick="javascript:hide('phe001');hide('phe002');hide('phe003');hide('phe004');hide('phe005');show('phe006');hide('phe007');hide('phe008');">JSS-CUR -Physical and Health Education:Health Education:Personal, school and community health</a><br/>
  
  
  
  <a href="#"  onClick="javascript:hide('phe001');hide('phe002');hide('phe003');hide('phe004');hide('phe005');hide('phe006');show('phe007');hide('phe008');">JSS-CUR -Physical and Health Education:Health Education:Food, Nutrition and Health</a><br/>
  
  
  
  <a href="#"  onClick="javascript:hide('phe001');hide('phe002');hide('phe003');hide('phe004');hide('phe005');hide('phe006');hide('phe007');show('phe008');">JSS-CUR -Physical and Health Education:Health Education:Pathogens, Diseases and their prevention </a><br/>
</td>                       </tr>
                     </table>
  </td>
 </tr>
    <tr>
         <td colspan="2">
		 <table width="100%"> <tr><td colspan="1">
		 
		 <div id="phe001" style="display:none">
		 <div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div>
		 <div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div>
		 </div>
<div id="phe002" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="phe003" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="phe004" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="phe005" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="phe006" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="phe007" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="phe008" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>

</td>
        </tr>
								 
                </table>
				
				</td>
        </tr>
								 
                </table></html:form></div>
				
				
				<div id="History1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions8" method ="Post" enctype="multipart/form-data" onsubmit="return copySub8();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it26.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it26.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub8();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
	<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Social Studies Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('sos001');hide('sos002');hide('sos003');hide('sos004');hide('sos005');hide('sos006');hide('sos007');hide('sos008');hide('sos009');hide('sos010');">JSS-CUR -Social Studies:History of Nigerian Social Studies Education</a><br/>
				  
				  
	
<a href="#"  onClick="javascript:hide('sos001');show('sos002');hide('sos003');hide('sos004');hide('sos005');hide('sos006');hide('sos007');hide('sos008');hide('sos009');hide('sos010');">JSS-CUR -Social Studies:Family As The Basic Unit Of Society:Family as A Primary Social Group</a><br/>

<a href="#"  onClick="javascript:hide('sos001');hide('sos002');show('sos003');hide('sos004');hide('sos005');hide('sos006');hide('sos007');hide('sos008');hide('sos009');hide('sos010');">JSS-CUR -Social Studies:Family As The Basic Unit Of Society:The Consequences of Large/Small Family Size</a><br/>

<a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');show('sos004');hide('sos005');hide('sos006');hide('sos007');hide('sos008');hide('sos009');hide('sos010');">JSS-CUR -Social Studies:Culture And Social Values:Meaning and Characteristics of Culture</a><br/>

<a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');hide('sos004');show('sos005');hide('sos006');hide('sos007');hide('sos008');hide('sos009');hide('sos010');">JSS-CUR -Social Studies:Culture And Social Values:Similarities and Differences among Cultures in Nigeria</a><br/>

<a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');hide('sos004');hide('sos005');show('sos006');hide('sos007');hide('sos008');hide('sos009');hide('sos010');">JSS-CUR -Social Studies:Culture And Social Values:Agents and Processes of Socialization</a><br/>

<a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');hide('sos004');hide('sos005');hide('sos006');show('sos007');hide('sos008');hide('sos009');hide('sos010');"> JSS-CUR -Social Studies:Culture And Social Values:Road Safety Club as an Agent of Socialization</a><br/>

<a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');hide('sos004');hide('sos005');hide('sos006');hide('sos007');show('sos008');hide('sos009');hide('sos010');">JSS-CUR -Social Studies:Social And Health Issues:Common Social Problems in Nigeria</a><br/>
<a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');hide('sos004');hide('sos005');hide('sos006');hide('sos007');hide('sos008');show('sos009');hide('sos010');">JSS-CUR -Social Studies:Social And Health Issues:Ways of Solving the Common Social Problems in Nigeria</a><br/>

<a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');hide('sos004');hide('sos005');hide('sos006');hide('sos007');hide('sos008');hide('sos009');show('sos010');">JSS-CUR -Social Studies:Social And Health Issues:Our Roles in Promoting Safety in Our Community</a><br/>
</td>                       </tr>
                     </table>
  </td>
 </tr>
    <tr>
         <td colspan="2">
		 <table width="100%"> <tr><td colspan="1">
		 <div id="sos001" style="display:none">
		 <div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div>
		 <div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div>
		 </div>
<div id="sos002" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="sos003" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="sos004" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="sos005" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="sos006" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="sos007" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>

<div id="sos008" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="sos009" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>

<div id="sos0010" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
</td>
        </tr>			  
								  
                </table>
				</td>
        </tr>			  
								  
                </table></html:form></div>

		
		
		<div id="Home1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions9" method ="Post" enctype="multipart/form-data" onsubmit="return copySub9();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it1.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it1.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub9();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
	<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Home Economics Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('hoe001');hide('hoe002');hide('hoe003');hide('hoe004');hide('hoe005');">JSS-CUR -Home Economics: Family Living And Resource Management: Puberty, Adolescence, Sexually Transmitted Infections (STIs), HIV/AIDS and Human Rights</a><br/>
				  
		<a href="#"  onClick="javascript:hide('hoe001');show('hoe002');hide('hoe003');hide('hoe004');hide('hoe005');">JSS-CUR -Home Economics: Family Living And Resource Management: Family Needs, Goals and Standards</a><br/>
				  
				  <a href="#"  onClick="javascript:hide('hoe001');hide('hoe002');show('hoe003');hide('hoe004');hide('hoe005');">JSS-CUR -Home Economics: Clothing And Textile: Production of Clothing and Household Articles/Crafts</a><br/>
				  
				  <a href="#"  onClick="javascript:hide('hoe001');hide('hoe002');hide('hoe003');show('hoe004');hide('hoe005');">JSS-CUR -Home Economics:Home Management: Production of Cleaning Agents, Deodorants and Cosmetics</a><br/>
				  
				  <a href="#"  onClick="javascript:hide('hoe001');hide('hoe002');hide('hoe003');hide('hoe004');show('hoe005');">JSS-CUR -Home Economics:Food And Nutrition: Healthy Feeding and Eating Practices</a><br/>
	</td>                       </tr>
                     </table>
  </td>
 </tr>
    <tr>
         <td colspan="2">
		 <table width="100%"> <tr><td colspan="1">
		 <div id="hoe001" style="display:none">
		 <div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div>
		 <div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div>
		 </div>
<div id="hoe002" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="hoe003" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="hoe004" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="hoe005" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>

</td>
        </tr>	  
								  
								  
                </table>
				
				</td>
        </tr>	  
								  
								  
                </table></html:form></div>



			<div id="Agric1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions10" method ="Post" enctype="multipart/form-data" onsubmit="return copySub10();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it4.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it4.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub10();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
	<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('ags001');hide('ags002');hide('ags003');hide('ags004');hide('ags005');">JSS-CUR -Agriculture:Concept And Medium Of Agricultural Production:Importance and Forms of Agriculture</a><br/>
				  
		<a href="#"  onClick="javascript:hide('ags001');show('ags002');hide('ags003');hide('ags004');hide('ags005');">JSS-CUR -Agriculture:Concept And Medium Of Agricultural Production:Classes and Uses of Crops</a><br/>
				  
				  <a href="#"  onClick="javascript:hide('ags001');hide('ags002');show('ags003');hide('ags004');hide('ags005');">JSS-CUR -Agriculture:Concept And Medium Of Agricultural Production:Classes and Uses of Farm Animals</a><br/>
				  
				  <a href="#"  onClick="javascript:hide('ags001');hide('ags002');hide('ags003');show('ags004');hide('ags005');">JSS-CUR -Agriculture:Concept And Medium Of Agricultural Production:Methods of Weed and Pests Control</a><br/>
				  
				  <a href="#"  onClick="javascript:hide('ags001');hide('ags002');hide('ags003');hide('ags004');show('ags005');">JSS-CUR -Agriculture:Concept And Medium Of Agricultural Production:Factors of Agricultural Production </a><br/>
	</td>                       </tr>
                     </table>
  </td>
 </tr>
    <tr>
         <td colspan="2">
		 <table width="100%"> <tr><td colspan="1">
		 <div id="ags001" style="display:none">
		 <div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div>
		 <div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div>
		 </div>
<div id="ags002" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="ags003" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="ags004" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>
<div id="ags005" style="display:none">
<div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div>
<div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div>
</div>

</td>
        </tr>
						  
                </table>
</td>
        </tr>
						  
                </table>
								
				</html:form></div>	
				
<div id="Mathematics2" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions11" method ="Post" enctype="multipart/form-data" onsubmit="return copySub11();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it12.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO12 = (LessonsTO)it12.next();
                                    if (lessonsTO12.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation12", lessonsTO12);
                                            String st = lessonsTO12.getLessonTitle();
                                            String id = lessonsTO12.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub11();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
				<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Mathematics Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Numbers And Numeration: Whole numbers</a><br/>
				  
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Numbers And Numeration: Fractions</a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Basic Operations: Transactions in the homes and offices</a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JJSS-CUR - Mathematics:Basic Operations: Approximation</a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Basic Operations: Multiplication and division of directed numbers</a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Algebraic Processes: Algebraic expressions</a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JJSS-CUR - Mathematics:Algebraic Processes: Simple equations</a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Algebraic Processes: Linear inequalities </a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Algebraic Processes: Graphs</a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');"> JSS-CUR - Mathematics:Mensuration And Geometry: Plane figures/ Shapes</a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Mensuration And Geometry: Plane figures/ Shapes</a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Mensuration And Geometry:. Bearing</a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Mensuration And Geometry: Construction</a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Everyday Statistics: Data presentation</a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Everyday Statistics: Probability</a><br/>
		</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="setmaths01" style="display:none">
           <table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="setmaths02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="setmaths03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="setmaths04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="setmaths05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="setmaths06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="setmaths07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

<div id="setmaths08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="setmaths09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="setmaths10" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

<div id="setmaths11" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="setmaths12" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="setmaths13" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="setmaths14" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="setmaths15" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>			  
                </table></html:form></div>
				
				
<div id="English2" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions12" method ="Post" enctype="multipart/form-data" onsubmit="return copySub12();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it6.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO6 = (LessonsTO)it6.next();
                                    if (lessonsTO6.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation6", lessonsTO6);
                                            String st = lessonsTO6.getLessonTitle();
                                            String id = lessonsTO6.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub12();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
			<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('seteng01');hide('seteng02');hide('seteng03');hide('seteng04');hide('seteng05');hide('seteng06');hide('seteng07');hide('seteng08');hide('seteng09');hide('seteng10');hide('seteng11');hide('seteng12');">JSS-CUR - English:Grammatical Accuracy:Parts of Speech: Nouns, Pronouns, Verbs and Adjectives</a><br/>
				  
<a href="#"  onClick="javascript:hide('seteng01');show('seteng02');hide('seteng03');hide('seteng04');hide('seteng05');hide('seteng06');hide('seteng07');hide('seteng08');hide('seteng09');hide('seteng10');hide('seteng11');hide('seteng12');">JSS-CUR - English:Grammatical Accuracy:Parts of Speech: Nouns, Pronouns, Verbs and Adjectives</a><br/>
				  
<a href="#"  onClick="javascript:hide('seteng01');hide('seteng02');show('seteng03');hide('seteng04');hide('seteng05');hide('seteng06');hide('seteng07');hide('seteng08');hide('seteng09');hide('seteng10');hide('seteng11');hide('seteng12');">JSS-CUR - English:Grammatical Accuracy:arts of Speech: Adverbs, Conjunctions and Prepositions </a><br/>
<a href="#"  onClick="javascript:hide('seteng01');hide('seteng02');hide('seteng03');show('seteng04');hide('seteng05');hide('seteng06');hide('seteng07');hide('seteng08');hide('seteng09');hide('seteng10');hide('seteng11');hide('seteng12');">JSS-CUR - English:Grammatical Accuracy:arts of Speech: Adverbials and Tenses</a><br/>

<a href="#"  onClick="javascript:hide('seteng01');hide('seteng02');hide('seteng03');hide('seteng04');show('seteng05');hide('seteng06');hide('seteng07');hide('seteng08');hide('seteng09');hide('seteng10');hide('seteng11');hide('seteng12');">JSS-CUR - English:Grammatical Accuracy:Active and Passive Verbs</a><br/>

<a href=
"javascript:hide('seteng01');hide('seteng02');hide('seteng03');hide('seteng04');hide('seteng05');show('seteng06');hide('seteng07');hide('seteng08');hide('seteng09');hide('seteng10');hide('seteng11');hide('seteng12');">JSS-CUR - English:Grammatical Accuracy:Direct and Indirect Speech</a><br/>

<a href="#"  onClick="javascript:hide('seteng01');hide('seteng02');hide('seteng03');hide('seteng04');hide('seteng05');hide('seteng06');show('seteng07');hide('seteng08');hide('seteng09');hide('seteng10');hide('seteng11');hide('seteng12');">JSS-CUR - English:Literature:Prose: Short Stories and Novelettes</a><br/>

<a href="#"  onClick="javascript:hide('seteng01');hide('seteng02');hide('seteng03');hide('seteng04');hide('seteng05');hide('seteng06');hide('seteng07');show('seteng08');show('seteng09');hide('seteng10');hide('seteng11');hide('seteng12');">JSS-CUR - English:Literature:Nigerian and African Folktales</a><br/>

<a href="#"  onClick="javascript:hide('seteng01');hide('seteng02');hide('seteng03');hide('seteng04');hide('seteng05');hide('seteng06');hide('seteng07');hide('seteng08');hide('seteng09');show('seteng10');hide('seteng11');hide('seteng12');">JSS-CUR - English:LiteraturePopular Myths/ Legends</a><br/>

				  		
<a href="#"  onClick="javascript:hide('seteng01');hide('seteng02');hide('seteng03');hide('seteng04');hide('seteng05');hide('seteng06');hide('seteng07');hide('seteng08');hide('seteng09');hide('seteng10');hide('seteng11');hide('seteng12');">JSS-CUR - English:Literature:Poetry (Written)</a><br/>

<a href="#"  onClick="javascript:hide('seteng01');hide('seteng02');hide('seteng03');hide('seteng04');hide('seteng05');hide('seteng06');hide('seteng07');hide('seteng08');hide('seteng09');hide('seteng10');show('seteng11');hide('seteng12');">JSS-CUR - English:Literature:Drama: Kinds and Features</a><br/>
				  		

<a href="#"  onClick="javascript:hide('seteng01');hide('seteng02');hide('seteng03');hide('seteng04');hide('seteng05');hide('seteng06');hide('seteng07');hide('seteng08');hide('seteng09');hide('seteng10');hide('seteng11');show('seteng12');">JSS-CUR - English:Literature:More on Figures of Speech: Irony and Hyperbole</a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="seteng01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="seteng02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="seteng03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

<div id="seteng04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

<div id="seteng05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

<div id="seteng06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

<div id="seteng07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

<div id="seteng08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

<div id="seteng09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

<div id="seteng10" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

<div id="seteng11" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

<div id="seteng12" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
 


</td>
        </tr>	  
	           </table></html:form></div>



				<div id="Chemistry2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions13" method ="Post" enctype="multipart/form-data" onsubmit="return copySub13();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic: Basic Tech: </div></td>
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
                                     <td align="left"><a href="#"  onClick="javascript:copySub13();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                              <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('setbasicscience01');hide('setbasicscience02');hide('setbasicscience03');hide('setbasicscience04');hide('setbasicscience05');hide('setbasicscience06');"> JSS-CUR -Basic Science:Learning About Our Environment:Living Things</a><br/>
				  
<a href="#"  onClick="javascript:hide('setbasicscience01');show('setbasicscience02');hide('setbasicscience03');hide('setbasicscience04');hide('setbasicscience05');hide('setbasicscience06');"> JSS-CUR -Basic Science:Learning About Our Environment:Chemicals</a><br/>

<a href="#"  onClick="javascript:hide('setbasicscience01');hide('setbasicscience02');show('setbasicscience03');hide('setbasicscience04');hide('setbasicscience05');hide('setbasicscience06');"> JSS-CUR -Basic Science:You And Energy:Work, Energy and Power</a><br/>

<a href="#"  onClick="javascript:hide('setbasicscience01');hide('setbasicscience02');hide('setbasicscience03');show('setbasicscience04');hide('setbasicscience05');hide('setbasicscience06');">JSS-CUR -Basic Science:You And Energy:Types of Energy </a><br/>

<a href="#"  onClick="javascript:hide('setbasicscience01');hide('setbasicscience02');hide('setbasicscience03');hide('setbasicscience04');show('setbasicscience05');hide('setbasicscience06');">JSS-CUR -Basic Science:You And Energy:Thermal Energy </a><br/>

<a href="#"  onClick="javascript:hide('setbasicscience01');hide('setbasicscience02');hide('setbasicscience03');hide('setbasicscience04');hide('setbasicscience05');show('setbasicscience06');"> JSS-CUR -Basic Science:Science And Development:Crude oil and Petrochemicals</a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="setbasicscience01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="setbasicscience02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="setbasicscience03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="setbasicscience04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="setbasicscience05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="setbasicscience06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>		  
                </table></html:form></div>


			


<div id="Physics2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions14" method ="Post" enctype="multipart/form-data" onsubmit="return copySub14();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it24.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it24.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub14();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
			 <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('pbasictechnology001');hide('pbasictechnology002');hide('pbasictechnology003');hide('pbasictechnology004');hide('pbasictechnology005');hide('pbasictechnology006');hide('pbasictechnology007');hide('pbasictechnology008');"> JSS-CUR -Basic Technology:Safety:First Aid</a><br/>
				  
<a href="#"  onClick="javascript:hide('pbasictechnology001');show('pbasictechnology002');hide('pbasictechnology003');hide('pbasictechnology004');hide('pbasictechnology005');hide('pbasictechnology006');hide('pbasictechnology007');hide('pbasictechnology008');"> JSS-CUR -Basic Technology:Safety:Rescue Operations </a><br/>
				  

<a href="#"  onClick="javascript:hide('pbasictechnology001');hide('pbasictechnology002');show('pbasictechnology003');hide('pbasictechnology004');hide('pbasictechnology005');hide('pbasictechnology006');hide('pbasictechnology007');hide('pbasictechnology008');"> JSS-CUR -Basic Technology:Materials And Processing:Materials and their common uses </a><br/>
				  
<a href="#"  onClick="javascript:hide('pbasictechnology001');hide('pbasictechnology002');hide('pbasictechnology003');show('pbasictechnology004');hide('pbasictechnology005');hide('pbasictechnology006');hide('pbasictechnology007');hide('pbasictechnology008');"> JSS-CUR -Basic Technology:Tools, Machines And Processes:Woodwork Machines </a><br/>

<a href="#"  onClick="javascript:hide('pbasictechnology001');hide('pbasictechnology002');hide('pbasictechnology003');hide('pbasictechnology004');show('pbasictechnology005');hide('pbasictechnology006');hide('pbasictechnology007');hide('pbasictechnology008');"> JSS-CUR -Basic Technology:Tools, Machines And Processes:Metalwork Machines</a><br/>


<a href="#"  onClick="javascript:hide('pbasictechnology001');hide('pbasictechnology002');hide('pbasictechnology003');hide('pbasictechnology004');hide('pbasictechnology005');show('pbasictechnology006');hide('pbasictechnology007');hide('pbasictechnology008');"> JSS-CUR -Basic Technology:Tools, Machines And Processes:Belt and Chain Drives </a><br/>

<a href="#"  onClick="javascript:hide('pbasictechnology001');hide('pbasictechnology002');hide('pbasictechnology003');hide('pbasictechnology004');hide('pbasictechnology005');hide('pbasictechnology006');show('pbasictechnology007');hide('pbasictechnology008');"> JSS-CUR -Basic Technology:Tools, Machines And Processes:Hydraulic and Pneumatic Machines</a><br/>


<a href="#"  onClick="javascript:hide('pbasictechnology001');hide('pbasictechnology002');hide('pbasictechnology003');hide('pbasictechnology004');hide('pbasictechnology005');hide('pbasictechnology006');hide('pbasictechnology007');show('pbasictechnology008');"> JSS-CUR -Basic Technology:Tools, Machines And Processes:Gears</a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="pbasictechnology001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="pbasictechnology002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="pbasictechnology003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="pbasictechnology004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="pbasictechnology005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="pbasictechnology006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="pbasictechnology007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="pbasictechnology008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>		  
                </table></html:form></div>	


<div id="Biology2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions15" method ="Post" enctype="multipart/form-data" onsubmit="return copySub15();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it18.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO17 = (LessonsTO)it18.next();
                                    if (lessonsTO17.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO17);
                                            String st = lessonsTO17.getLessonTitle();
                                            String id = lessonsTO17.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub15();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
		<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('bsetciviceducation001');hide('bsetciviceducation002');hide('bsetciviceducation003');hide('bsetciviceducation004');hide('bsetciviceducation005');hide('bsetciviceducation006');hide('bsetciviceducation007');hide('bsetciviceducation008');hide('bsetciviceducation009');hide('bsetciviceducation0010');hide('bsetciviceducation0011');hide('bsetciviceducation0012');hide('bsetciviceducation0013');"> JSS-CUR - Civic Education:Our Values:. National Values: Integrity  </a><br/>
				  
<a href="#"  onClick="javascript:hide('bsetciviceducation001');show('bsetciviceducation002');hide('bsetciviceducation003');hide('bsetciviceducation004');hide('bsetciviceducation005');hide('bsetciviceducation006');hide('bsetciviceducation007');hide('bsetciviceducation008');hide('bsetciviceducation009');hide('bsetciviceducation0010');hide('bsetciviceducation0011');hide('bsetciviceducation0012');hide('bsetciviceducation0013');"> JSS-CUR - Civic Education:Our Values: National values: Contentment  </a><br/>
<a href="#"  onClick="javascript:hide('bsetciviceducation001');hide('bsetciviceducation002');show('bsetciviceducation003');hide('bsetciviceducation004');hide('bsetciviceducation005');hide('bsetciviceducation006');hide('bsetciviceducation007');hide('bsetciviceducation008');hide('bsetciviceducation009');hide('bsetciviceducation0010');hide('bsetciviceducation0011');hide('bsetciviceducation0012');hide('bsetciviceducation0013');"> JSS-CUR - Civic Education:Our Values: National Values: Discipline  </a><br/>
<a href="#"  onClick="javascript:hide('bsetciviceducation001');hide('bsetciviceducation002');hide('bsetciviceducation003');show('bsetciviceducation004');hide('bsetciviceducation005');hide('bsetciviceducation006');hide('bsetciviceducation007');hide('bsetciviceducation008');hide('bsetciviceducation009');hide('bsetciviceducation0010');hide('bsetciviceducation0011');hide('bsetciviceducation0012');hide('bsetciviceducation0013');"> JSS-CUR - Civic Education:Our Values: National Values:National Values: Courage</a><br/>
<a href="#"  onClick="javascript:hide('bsetciviceducation001');hide('bsetciviceducation002');hide('bsetciviceducation003');hide('bsetciviceducation004');show('bsetciviceducation005');hide('bsetciviceducation006');hide('bsetciviceducation007');hide('bsetciviceducation008');hide('bsetciviceducation009');hide('bsetciviceducation0010');hide('bsetciviceducation0011');hide('bsetciviceducation0012');hide('bsetciviceducation0013');"> JSS-CUR - Civic Education:Governance: Nigeria As a Federation </a><br/>
<a href="#"  onClick="javascript:hide('bsetciviceducation001');hide('bsetciviceducation002');hide('bsetciviceducation003');hide('bsetciviceducation004');hide('bsetciviceducation005');show('bsetciviceducation006');hide('bsetciviceducation007');hide('bsetciviceducation008');hide('bsetciviceducation009');hide('bsetciviceducation0010');hide('bsetciviceducation0011');hide('bsetciviceducation0012');hide('bsetciviceducation0013');"> JSS-CUR - Civic Education:Governance: Relationship between Federal, State and Local Governments     </a><br/>
<a href="#"  onClick="javascript:hide('bsetciviceducation001');hide('bsetciviceducation002');hide('bsetciviceducation003');hide('bsetciviceducation004');hide('bsetciviceducation005');hide('bsetciviceducation006');show('bsetciviceducation007');hide('bsetciviceducation008');hide('bsetciviceducation009');hide('bsetciviceducation0010');hide('bsetciviceducation0011');hide('bsetciviceducation0012');hide('bsetciviceducation0013');"> JSS-CUR - Civic Education:Human Rights And The Rule Of Law: The Rule of Law  </a><br/>
<a href="#"  onClick="javascript:hide('bsetciviceducation001');hide('bsetciviceducation002');hide('bsetciviceducation003');hide('bsetciviceducation004');hide('bsetciviceducation005');hide('bsetciviceducation006');hide('bsetciviceducation007');show('bsetciviceducation008');hide('bsetciviceducation009');hide('bsetciviceducation0010');hide('bsetciviceducation0011');hide('bsetciviceducation0012');hide('bsetciviceducation0013');"> JSS-CUR - Civic Education:Human Rights And The Rule Of Law: Protection of Human Rights and the Rule of Law  </a><br/>
<a href="#"  onClick="javascript:hide('bsetciviceducation001');hide('bsetciviceducation002');hide('bsetciviceducation003');hide('bsetciviceducation004');hide('bsetciviceducation005');hide('bsetciviceducation006');hide('bsetciviceducation007');hide('bsetciviceducation008');show('bsetciviceducation009');hide('bsetciviceducation0010');hide('bsetciviceducation0011');hide('bsetciviceducation0012');hide('bsetciviceducation0013');"> JSS-CUR - Civic Education:Human Rights And The Rule Of Law: Consumer Rights and Responsibilities    </a><br/>
<a href="#"  onClick="javascript:hide('bsetciviceducation001');hide('bsetciviceducation002');hide('bsetciviceducation003');hide('bsetciviceducation004');hide('bsetciviceducation005');hide('bsetciviceducation006');hide('bsetciviceducation007');hide('bsetciviceducation008');hide('bsetciviceducation009');show('bsetciviceducation0010');hide('bsetciviceducation0011');hide('bsetciviceducation0012');hide('bsetciviceducation0013');"> JSS-CUR - Civic Education:Democracy: Democracy  </a><br/>
<a href="#"  onClick="javascript:hide('bsetciviceducation001');hide('bsetciviceducation002');hide('bsetciviceducation003');hide('bsetciviceducation004');hide('bsetciviceducation005');hide('bsetciviceducation006');hide('bsetciviceducation007');hide('bsetciviceducation008');hide('bsetciviceducation009');hide('bsetciviceducation0010');show('bsetciviceducation0011');hide('bsetciviceducation0012');hide('bsetciviceducation0013');"> JSS-CUR - Civic Education:Democracy:  Pillars of Democracy  </a><br/>

<a href="#"  onClick="javascript:hide('bsetciviceducation001');hide('bsetciviceducation002');hide('bsetciviceducation003');hide('bsetciviceducation004');hide('bsetciviceducation005');hide('bsetciviceducation006');hide('bsetciviceducation007');hide('bsetciviceducation008');hide('bsetciviceducation009');hide('bsetciviceducation0010');hide('bsetciviceducation0011');show('bsetciviceducation0012');hide('bsetciviceducation0013');"> JSS-CUR - Civic Education:Democracy: Election and Voter Responsibilities  </a><br/>

<a href="#"  onClick="javascript:hide('bsetciviceducation001');hide('bsetciviceducation002');hide('bsetciviceducation003');hide('bsetciviceducation004');hide('bsetciviceducation005');hide('bsetciviceducation006');hide('bsetciviceducation007');hide('bsetciviceducation008');hide('bsetciviceducation009');hide('bsetciviceducation0010');hide('bsetciviceducation0011');hide('bsetciviceducation0012');show('bsetciviceducation0013');"> JSS-CUR - Civic Education:Democracy:  Electoral Malpractices </a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="bsetciviceducation001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="bsetciviceducation002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation0010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation0011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation0012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation0013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>
             
                </table></html:form></div>
				
				<div id="Economics2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions16" method ="Post" enctype="multipart/form-data" onsubmit="return copySub16();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it21.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO20 = (LessonsTO)it21.next();
                                    if (lessonsTO20.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO20);
                                            String st = lessonsTO20.getLessonTitle();
                                            String id = lessonsTO20.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub16();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr><tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('jsetinformation001');hide('jsetinformation002');hide('jsetinformation003');hide('jsetinformation004');hide('jsetinformation005');hide('jsetinformation006');hide('jsetinformation007');hide('jsetinformation008');hide('jsetinformation009');hide('jsetinformation0010');hide('jsetinformation0011');hide('jsetinformation0012');"> JSS-CUR - Information Technology:Basic Computer Operations And Concepts:Computer Software </a><br/>
				  
<a href="#"  onClick="javascript:hide('jsetinformation001');show('jsetinformation002');hide('jsetinformation003');hide('jsetinformation004');hide('jsetinformation005');hide('jsetinformation006');hide('jsetinformation007');hide('jsetinformation008');hide('jsetinformation009');hide('jsetinformation0010');hide('jsetinformation0011');hide('jsetinformation0012');"> JSS-CUR - Information Technology:Basic Computer Operations And Concepts:Operating Systems  </a><br/>
<a href="#"  onClick="javascript:hide('jsetinformation001');hide('jsetinformation002');show('jsetinformation003');hide('jsetinformation004');hide('jsetinformation005');hide('jsetinformation006');hide('jsetinformation007');hide('jsetinformation008');hide('jsetinformation009');hide('jsetinformation0010');hide('jsetinformation0011');hide('jsetinformation0012');"> JSS-CUR - Information Technology:Basic Computer Operations And Concepts:Units of Storage in Computer</a><br/>
<a href="#"  onClick="javascript:hide('jsetinformation001');hide('jsetinformation002');hide('jsetinformation003');show('jsetinformation004');hide('jsetinformation005');hide('jsetinformation006');hide('jsetinformation007');hide('jsetinformation008');hide('jsetinformation009');hide('jsetinformation0010');hide('jsetinformation0011');hide('jsetinformation0012');"> JSS-CUR - Information Technology:Basic Computer Operations And Concepts:Computer Problem Solving Skills </a><br/>
<a href="#"  onClick="javascript:hide('jsetinformation001');hide('jsetinformation002');hide('jsetinformation003');hide('jsetinformation004');show('jsetinformation005');hide('jsetinformation006');hide('jsetinformation007');hide('jsetinformation008');hide('jsetinformation009');hide('jsetinformation0010');hide('jsetinformation0011');hide('jsetinformation0012');"> JSS-CUR - Information Technology:Basic Computer Operations And Concepts:Basic Programme </a><br/>
<a href="#"  onClick="javascript:hide('jsetinformation001');hide('jsetinformation002');hide('jsetinformation003');hide('jsetinformation004');hide('jsetinformation005');show('jsetinformation006');hide('jsetinformation007');hide('jsetinformation008');hide('jsetinformation009');hide('jsetinformation0010');hide('jsetinformation0011');hide('jsetinformation0012');"> JSS-CUR - Information Technology:Basic Computer Operations And Concepts:Computer Ethics </a><br/>
<a href="#"  onClick="javascript:hide('jsetinformation001');hide('jsetinformation002');hide('jsetinformation003');hide('jsetinformation004');hide('jsetinformation005');hide('jsetinformation006');show('jsetinformation007');hide('jsetinformation008');hide('jsetinformation009');hide('jsetinformation0010');hide('jsetinformation0011');hide('jsetinformation0012');"> JSS-CUR - Information Technology:Basic Computer Operations And Concepts:Safety Measures    </a><br/>
<a href="#"  onClick="javascript:hide('jsetinformation001');hide('jsetinformation002');hide('jsetinformation003');hide('jsetinformation004');hide('jsetinformation005');hide('jsetinformation006');hide('jsetinformation007');show('jsetinformation008');hide('jsetinformation009');hide('jsetinformation0010');hide('jsetinformation0011');hide('jsetinformation0012');"> JSS-CUR - Information Technology:Computer Application Packages:Paint Environment   </a><br/>

<a href="#"  onClick="javascript:hide('jsetinformation001');hide('jsetinformation002');hide('jsetinformation003');hide('jsetinformation004');hide('jsetinformation005');hide('jsetinformation006');hide('jsetinformation007');hide('jsetinformation008');show('jsetinformation009');hide('jsetinformation0010');hide('jsetinformation0011');hide('jsetinformation0012');"> JSS-CUR - Information Technology:Basic Knowledge Of Information Technology:IT as a Transformational Tool    </a><br/>
<a href="#"  onClick="javascript:hide('jsetinformation001');hide('jsetinformation002');hide('jsetinformation003');hide('jsetinformation004');hide('jsetinformation005');hide('jsetinformation006');hide('jsetinformation007');hide('jsetinformation008');hide('jsetinformation009');show('jsetinformation0010');hide('jsetinformation0011');hide('jsetinformation0012');"> JSS-CUR - Information Technology:Basic Knowledge Of Information Technology: IT Gadgets  </a><br/>

<a href="#"  onClick="javascript:hide('jsetinformation001');hide('jsetinformation002');hide('jsetinformation003');hide('jsetinformation004');hide('jsetinformation005');hide('jsetinformation006');hide('jsetinformation007');hide('jsetinformation008');hide('jsetinformation009');hide('jsetinformation0010');show('jsetinformation0011');hide('jsetinformation0012');"> JSS-CUR - Information Technology:Basic Knowledge Of Information Technology:Internet </a><br/>

<a href="#"  onClick="javascript:hide('jsetinformation001');hide('jsetinformation002');hide('jsetinformation003');hide('jsetinformation004');hide('jsetinformation005');hide('jsetinformation006');hide('jsetinformation007');hide('jsetinformation008');hide('jsetinformation009');hide('jsetinformation0010');hide('jsetinformation0011');show('jsetinformation0012');"> JSS-CUR - Information Technology:Basic Knowledge Of Information Technology:Internet Environment </a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="jsetinformation001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="jsetinformation002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation0010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation0011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation0012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>	
							  
                </table></html:form></div>

<div id="Commerce2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions17" method ="Post" enctype="multipart/form-data" onsubmit="return copySub17();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it27.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO14 = (LessonsTO)it27.next();
                                    if (lessonsTO14.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation14", lessonsTO14);
                                            String st = lessonsTO14.getLessonTitle();
                                            String id = lessonsTO14.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub17();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('cphysicaledu001');hide('cphysicaledu002');hide('cphysicaledu003');hide('cphysicaledu004');hide('cphysicaledu005');hide('cphysicaledu006');hide('cphysicaledu007');"> JSS-CUR - Physical and Health Education:Basic Human Movement:Posture and postural defects </a><br/>
				  
<a href="#"  onClick="javascript:hide('cphysicaledu001');show('cphysicaledu002');hide('cphysicaledu003');hide('cphysicaledu004');hide('cphysicaledu005');hide('cphysicaledu006');hide('cphysicaledu007');"> JSS-CUR - Physical and Health Education:Basic Human Movement:Issues and challenges in physical and health education  </a><br/>

<a href="#"  onClick="javascript:hide('cphysicaledu001');hide('cphysicaledu002');show('cphysicaledu003');hide('cphysicaledu004');hide('cphysicaledu005');hide('cphysicaledu006');hide('cphysicaledu007');"> JSS-CUR - Physical and Health Education:Basic Human Movement:Recreation, leisure and dance activities </a><br/>


<a href="#"  onClick="javascript:hide('cphysicaledu001');hide('cphysicaledu002');hide('cphysicaledu003');show('cphysicaledu004');hide('cphysicaledu005');hide('cphysicaledu006');hide('cphysicaledu007');"> JSS-CUR - Physical and Health Education:Basic Human Movement:The striking games (table tennis and tennis) </a><br/>


<a href="#"  onClick="javascript:hide('cphysicaledu001');hide('cphysicaledu002');hide('cphysicaledu003');hide('cphysicaledu004');show('cphysicaledu005');hide('cphysicaledu006');hide('cphysicaledu007');"> JSS-CUR - Physical and Health Education:First aid and safety education  </a><br/>
	
<a href="#"  onClick="javascript:hide('cphysicaledu001');hide('cphysicaledu002');hide('cphysicaledu003');hide('cphysicaledu004');hide('cphysicaledu005');show('cphysicaledu006');hide('cphysicaledu007');"> JSS-CUR - Physical and Health Education:Personal, school and community health </a><br/>

<a href="#"  onClick="javascript:hide('cphysicaledu001');hide('cphysicaledu002');hide('cphysicaledu003');hide('cphysicaledu004');hide('cphysicaledu005');hide('cphysicaledu006');show('cphysicaledu007');"> JSS-CUR - Physical and Health Education:Non-communicable diseases and their prevention </a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="cphysicaledu001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="cphysicaledu002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cphysicaledu003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cphysicaledu004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cphysicaledu005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cphysicaledu006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cphysicaledu007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>
								  
                </table></html:form></div>

<div id="History2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions18" method ="Post" enctype="multipart/form-data" onsubmit="return copySub18();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it27.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it27.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub18();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('hsocials001');hide('hsocials002');hide('hsocials003');hide('hsocials004');hide('hsocials005');hide('hsocials006');hide('hsocials007');"> JSS-CUR - Social Studies:Fundamentals Of Social Studies:Objectives of Social Studies</a><br/>
				  
<a href="#"  onClick="javascript:hide('hsocials001');show('hsocials002');hide('hsocials003');hide('hsocials004');hide('hsocials005');hide('hsocials006');hide('hsocials007');"> JSS-CUR - Social Studies:Family As The Basic Unit Of Society:Family Bond and Living Together as one Family </a><br/>

<a href="#"  onClick="javascript:hide('hsocials001');hide('hsocials002');show('hsocials003');hide('hsocials004');hide('hsocials005');hide('hsocials006');hide('hsocials007');"> JSS-CUR - Social Studies:Culture And Social Values:Purposes of Marriage </a><br/>


<a href="#"  onClick="javascript:hide('hsocials001');hide('hsocials002');hide('hsocials003');show('hsocials004');hide('hsocials005');hide('hsocials006');hide('hsocials007');"> JSS-CUR - Social Studies:Culture And Social Values:Readiness in Marriage  </a><br/>


<a href="#"  onClick="javascript:hide('hsocials001');hide('hsocials002');hide('hsocials003');hide('hsocials004');show('hsocials005');hide('hsocials006');hide('hsocials007');"> JSS-CUR - Social Studies:Culture And Social Values:Positive Group Behaviours  </a><br/>
	
<a href="#"  onClick="javascript:hide('hsocials001');hide('hsocials002');hide('hsocials003');hide('hsocials004');hide('hsocials005');show('hsocials006');hide('hsocials007');"> JSS-CUR - Social Studies:Social And Health Issues:Meaning and Consequences of Drug Abuse and Harmful Substances </a><br/>

<a href="#"  onClick="javascript:hide('hsocials001');hide('hsocials002');hide('hsocials003');hide('hsocials004');hide('hsocials005');hide('hsocials006');show('hsocials007');"> JSS-CUR - Physical and Health Education:Non-communicable diseases and their prevention </a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="hsocials001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="hsocials002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="hsocials003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="hsocials004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="hsocials005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="hsocials006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="hsocials007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
</td>
        </tr>
              </table></html:form></div>
				
			
<div id="Home2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions19" method ="Post" enctype="multipart/form-data" onsubmit="return copySub19();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it2.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it2.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub19();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
	<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('jhomee001');hide('jhomee002');hide('jhomee003');hide('jhomee004');"> JSS-CUR - Home Economics:Family Living And Resource Management: Resources and Decision Making </a><br/>
				  

<a href="#"  onClick="javascript:hide('jhomee001');show('jhomee002');hide('jhomee003');hide('jhomee004');"> JSS-CUR - Home Economics:Clothing And Textile:Care of Family Clothing and Household Linen</a><br/>


<a href="#"  onClick="javascript:hide('jhomee001');hide('jhomee002');show('jhomee003');hide('jhomee004');"> JSS-CUR - Home Economics:Clothing And Textile:Basic Pattern Drafting Techniques and Fashion Designing</a><br/>


<a href="#"  onClick="javascript:hide('jhomee001');hide('jhomee002');hide('jhomee003');show('jhomee004');"> JSS-CUR - Home Economics:Food And Nutrition:Food Purchasing, Processing, Preservation and Safety</a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="jhomee001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="jhomee002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jhomee003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

<div id="jhomee004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
</td>
        </tr> 
								  
                </table></html:form></div>	
				
				<div id="Agric2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions20" method ="Post" enctype="multipart/form-data" onsubmit="return copySub20();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />

                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it4.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it4.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub20();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                      <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Agriculture Science Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('jagsc001');hide('jagsc002');hide('jagsc003');hide('jagsc004');hide('jagsc005');hide('jagsc006');hide('jagsc007');"> JJSS-CUR -Agriculture:Processes Of Agricultural Production:Farm Structures and Buildings  </a><br/>
				  

<a href="#"  onClick="javascript:hide('jagsc001');show('jagsc002');hide('jagsc003');hide('jagsc004');hide('jagsc005');hide('jagsc006');hide('jagsc007')"> JSS-CUR -Agriculture:Processes Of Agricultural Production:Crop Propagation and Cultural Practices  </a><br/>


<a href="#"  onClick="javascript:hide('jagsc001');hide('jagsc002');show('jagsc003');hide('jagsc004');hide('jagsc005');hide('jagsc006');hide('jagsc007')"> JSS-CUR -Agriculture:Processes Of Agricultural Production:Agricultural Practices  </a><br/>


<a href="#"  onClick="javascript:hide('jagsc001');hide('jagsc002');hide('jagsc003');show('jagsc004');hide('jagsc005');hide('jagsc006');hide('jagsc007')"> JSS-CUR -Agriculture:Processes Of Agricultural Production:Animal Feeds and Feeding </a><br/>


<a href="#"  onClick="javascript:hide('jagsc001');hide('jagsc002');hide('jagsc003');hide('jagsc004');show('jagsc005');hide('jagsc006');hide('jagsc007')"> JSS-CUR -Agriculture:Processes Of Agricultural Production:Animal Pests and Disease Control </a><br/>

<a href="#"  onClick="javascript:hide('jagsc001');hide('jagsc002');hide('jagsc003');hide('jagsc004');hide('jagsc005');show('jagsc006');hide('jagsc007')"> JSS-CUR -Agriculture:Processes Of Agricultural Production:Fishery  </a><br/>

<a href="#"  onClick="javascript:hide('jagsc001');hide('jagsc002');hide('jagsc003');hide('jagsc004');hide('jagsc005');hide('jagsc006');show('jagsc007')"> JSS-CUR -Agriculture:Processes Of Agricultural Production: Forests and Forest Uses</a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="jagsc001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="jagsc002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 

 
<div id="jagsc003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
<div id="jagsc004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
<div id="jagsc005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
<div id="jagsc006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
<div id="jagsc007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 

         </table></div></td>
        </tr>
								  
                </table></html:form></div>
				
<div id="Mathematics3" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions21" method ="Post" enctype="multipart/form-data" onsubmit="return copySub21();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it13.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO13 = (LessonsTO)it13.next();
                                    if (lessonsTO13.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO13);
                                            String st = lessonsTO13.getLessonTitle();
                                            String id = lessonsTO13.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub21();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
							
                                  </tr>
								  
								  
	<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('jgeneralmat0001');hide('jgeneralmat0002');hide('jgeneralmat0003');hide('jgeneralmat0004');hide('jgeneralmat0005');hide('jgeneralmat0006');hide('jgeneralmat0007');hide('jgeneralmat0008');hide('jgeneralmat0009');hide('jgeneralmat00010');hide('jgeneralmat00011');hide('jgeneralmat00012');hide('jgeneralmat00013');hide('jgeneralmat00014');hide('jgeneralmat00015');"> JSS-CUR - Mathematics-Numbers And Numeration:Whole numbers  </a><br/>
				  
<a href="#"  onClick="javascript:hide('jgeneralmat0001');show('jgeneralmat0002');hide('jgeneralmat0003');hide('jgeneralmat0004');hide('jgeneralmat0005');hide('jgeneralmat0006');hide('jgeneralmat0007');hide('jgeneralmat0008');hide('jgeneralmat0009');hide('jgeneralmat00010');hide('jgeneralmat00011');hide('jgeneralmat00012');hide('jgeneralmat00013');hide('jgeneralmat00014');hide('jgeneralmat00015');"> JSS-CUR - Mathematics-Numbers And Numeration:Rational and non-rational numbers  </a><br/>


<a href="#"  onClick="javascript:hide('jgeneralmat0001');hide('jgeneralmat0002');show('jgeneralmat0003');hide('jgeneralmat0004');hide('jgeneralmat0005');hide('jgeneralmat0006');hide('jgeneralmat0007');hide('jgeneralmat0008');hide('jgeneralmat0009');hide('jgeneralmat00010');hide('jgeneralmat00011');hide('jgeneralmat00012');hide('jgeneralmat00013');hide('jgeneralmat00014');hide('jgeneralmat00015');"> JSS-CUR - Mathematics-Basic Operations:Addition of numbers in base 2 numerals  </a><br/>


<a href="#"  onClick="javascript:hide('jgeneralmat0001');hide('jgeneralmat0002');hide('jgeneralmat0003');show('jgeneralmat0004');hide('jgeneralmat0005');hide('jgeneralmat0006');hide('jgeneralmat0007');hide('jgeneralmat0008');hide('jgeneralmat0009');hide('jgeneralmat00010');hide('jgeneralmat00011');hide('jgeneralmat00012');hide('jgeneralmat00013');hide('jgeneralmat00014');hide('jgeneralmat00015');"> JSS-CUR - Mathematics-Basic Operations: Subtraction of numbers in base 2 numerals   </a><br/>


<a href="#"  onClick="javascript:hide('jgeneralmat0001');hide('jgeneralmat0002');hide('jgeneralmat0003');hide('jgeneralmat0004');show('jgeneralmat0005');hide('jgeneralmat0006');hide('jgeneralmat0007');hide('jgeneralmat0008');hide('jgeneralmat0009');hide('jgeneralmat00010');hide('jgeneralmat00011');hide('jgeneralmat00012');hide('jgeneralmat00013');hide('jgeneralmat00014');hide('jgeneralmat00015');"> JSS-CUR - Mathematics-Basic Operations:Multiplication of numbers in bases 2 numerals  </a><br/>

<a href="#"  onClick="javascript:hide('jgeneralmat0001');hide('jgeneralmat0002');hide('jgeneralmat0003');hide('jgeneralmat0004');hide('jgeneralmat0005');show('jgeneralmat0006');hide('jgeneralmat0007');hide('jgeneralmat0008');hide('jgeneralmat0009');hide('jgeneralmat00010');hide('jgeneralmat00011');hide('jgeneralmat00012');hide('jgeneralmat00013');hide('jgeneralmat00014');hide('jgeneralmat00015');"> JSS-CUR - Mathematics-Basic Operations:Division of numbers in base 2 numerals  </a><br/>

<a href="#"  onClick="javascript:hide('jgeneralmat0001');hide('jgeneralmat0002');hide('jgeneralmat0003');hide('jgeneralmat0004');hide('jgeneralmat0005');hide('jgeneralmat0006');show('jgeneralmat0007');hide('jgeneralmat0008');hide('jgeneralmat0009');hide('jgeneralmat00010');hide('jgeneralmat00011');hide('jgeneralmat00012');hide('jgeneralmat00013');hide('jgeneralmat00014');hide('jgeneralmat00015');">  JSS-CUR - Mathematics-Algebraic Processes: Factorization    </a><br/>


<a href="#"  onClick="javascript:hide('jgeneralmat0001');hide('jgeneralmat0002');hide('jgeneralmat0003');hide('jgeneralmat0004');hide('jgeneralmat0005');hide('jgeneralmat0006');hide('jgeneralmat0007');show('jgeneralmat0008');hide('jgeneralmat0009');hide('jgeneralmat00010');hide('jgeneralmat00011');hide('jgeneralmat00012');hide('jgeneralmat00013');hide('jgeneralmat00014');hide('jgeneralmat00015');"> JSS-CUR - Mathematics-Algebraic Processes: Simple equations involving fractions  </a><br/>


<a href="#"  onClick="javascript:hide('jgeneralmat0001');hide('jgeneralmat0002');hide('jgeneralmat0003');hide('jgeneralmat0004');hide('jgeneralmat0005');hide('jgeneralmat0006');hide('jgeneralmat0007');hide('jgeneralmat0008');show('jgeneralmat0009');hide('jgeneralmat00010');hide('jgeneralmat00011');hide('jgeneralmat00012');hide('jgeneralmat00013');hide('jgeneralmat00014');hide('jgeneralmat00015');"> JSS-CUR - Mathematics-Algebraic Processes: Simultaneous linear equations</a><br/>

<a href="#"  onClick="javascript:hide('jgeneralmat0001');hide('jgeneralmat0002');hide('jgeneralmat0003');hide('jgeneralmat0004');hide('jgeneralmat0005');hide('jgeneralmat0006');hide('jgeneralmat0007');hide('jgeneralmat0008');hide('jgeneralmat0009');show('jgeneralmat00010');hide('jgeneralmat00011');hide('jgeneralmat00012');hide('jgeneralmat00013');hide('jgeneralmat00014');hide('jgeneralmat00015');"> JSS-CUR - Mathematics-Mensuration And Geometry: Similar Shapes </a><br/>
	
	
	<a href="#"  onClick="javascript:hide('jgeneralmat0001');hide('jgeneralmat0002');hide('jgeneralmat0003');hide('jgeneralmat0004');hide('jgeneralmat0005');hide('jgeneralmat0006');hide('jgeneralmat0007');hide('jgeneralmat0008');hide('jgeneralmat0009');hide('jgeneralmat00010');show('jgeneralmat00011');hide('jgeneralmat00012');hide('jgeneralmat00013');hide('jgeneralmat00014');hide('jgeneralmat00015');"> JSS-CUR - Mathematics-Mensuration And Geometry:  Trigonometry  </a><br/>
				  

<a href="#"  onClick="javascript:hide('jgeneralmat0001');hide('jgeneralmat0002');hide('jgeneralmat0003');hide('jgeneralmat0004');hide('jgeneralmat0005');hide('jgeneralmat0006');hide('jgeneralmat0007');hide('jgeneralmat0008');hide('jgeneralmat0009');hide('jgeneralmat00010');hide('jgeneralmat00011');show('jgeneralmat00012');hide('jgeneralmat00013');hide('jgeneralmat00014');hide('jgeneralmat00015');"> JSS-CUR - Mathematics-Mensuration And Geometry:Area of plane figures  </a><br/>
				  
				  

<a href="#"  onClick="javascript:hide('jgeneralmat0001');hide('jgeneralmat0002');hide('jgeneralmat0003');hide('jgeneralmat0004');hide('jgeneralmat0005');hide('jgeneralmat0006');hide('jgeneralmat0007');hide('jgeneralmat0008');hide('jgeneralmat0009');hide('jgeneralmat00010');hide('jgeneralmat00011');hide('jgeneralmat00012');show('jgeneralmat00013');hide('jgeneralmat00014');hide('jgeneralmat00015');"> JSS-CUR - Mathematics-Mensuration And Geometry: Construction  </a><br/>
				  
				  
<a href="#"  onClick="javascript:hide('jgeneralmat0001');hide('jgeneralmat0002');hide('jgeneralmat0003');hide('jgeneralmat0004');hide('jgeneralmat0005');hide('jgeneralmat0006');hide('jgeneralmat0007');hide('jgeneralmat0008');hide('jgeneralmat0009');hide('jgeneralmat00010');hide('jgeneralmat00011');hide('jgeneralmat00012');hide('jgeneralmat00013');show('jgeneralmat00014');hide('jgeneralmat00015');"> JSS-CUR - Mathematics-Everyday Statistics: Measure of central tendency  </a><br/>
				  
				  
				  
<a href="#"  onClick="javascript:hide('jgeneralmat0001');hide('jgeneralmat0002');hide('jgeneralmat0003');hide('jgeneralmat0004');hide('jgeneralmat0005');hide('jgeneralmat0006');hide('jgeneralmat0007');hide('jgeneralmat0008');hide('jgeneralmat0009');hide('jgeneralmat00010');hide('jgeneralmat00011');hide('jgeneralmat00012');hide('jgeneralmat00013');hide('jgeneralmat00014');show('jgeneralmat00015');"> JSS-CUR - Mathematics-Everyday Statistics:Data presentation</a><br/>
				  </td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="jgeneralmat0001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="jgeneralmat0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat0006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat0007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat0008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat0009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat00010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat00011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat00012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat00013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat00014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat00015" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
</td>
        </tr>		  
								  
								  
                </table></html:form></div>
				
<div id="English3" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions22" method ="Post" enctype="multipart/form-data" onsubmit="return copySub22();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it7.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it7.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation7", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub22();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                       <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('eengjjj0001');hide('eengjjj0002');hide('eengjjj0003');"> JSS-CUR - English-Grammatical Accuracy:Adverbials and Tenses  </a><br/>
				  

<a href="#"  onClick="javascript:hide('eengjjj0001');show('eengjjj0002');hide('eengjjj0003');"> JSS-CUR - English-Grammatical Accuracy:Adverbs, Conjunctions and Prepositions    </a><br/>

<a href="#"  onClick="javascript:hide('eengjjj0001');hide('eengjjj0002');show('eengjjj0003');"> JSS-CUR - English-Grammatical Accuracy:Active and Passive Verbs  </a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="eengjjj0001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="eengjjj0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="eengjjj0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
</td>
        </tr>	  							  
					  
                </table></html:form></div>


<div id="Chemistry3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions23" method ="Post" enctype="multipart/form-data" onsubmit="return copySub23();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it10.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO8 = (LessonsTO)it10.next();
                                    if (lessonsTO8.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO8);
                                            String st = lessonsTO8.getLessonTitle();
                                            String id = lessonsTO8.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub23();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('cbasicjjj0001');hide('cbasicjjj0002');hide('cbasicjjj0003');hide('cbasicjjj0004');hide('cbasicjjj0005');hide('cbasicjjj0006');hide('cbasicjjj0007');hide('cbasicjjj0008');hide('cbasicjjj0009');hide('cbasicjjj00010');hide('cbasicjjj00011');hide('cbasicjjj00012');"> JSS-CUR - Basic Science:Learning About Our Environment:Family Traits </a><br/>
				  
<a href="#"  onClick="javascript:hide('cbasicjjj0001');show('cbasicjjj0002');hide('cbasicjjj0003');hide('cbasicjjj0004');hide('cbasicjjj0005');hide('cbasicjjj0006');hide('cbasicjjj0007');hide('cbasicjjj0008');hide('cbasicjjj0009');hide('cbasicjjj00010');hide('cbasicjjj00011');hide('cbasicjjj00012');"> JSS-CUR - Basic Science:Learning About Our Environment:Environmental Hazards I </a><br/>

<a href="#"  onClick="javascript:hide('cbasicjjj0001');hide('cbasicjjj0002');show('cbasicjjj0003');hide('cbasicjjj0004');hide('cbasicjjj0005');hide('cbasicjjj0006');hide('cbasicjjj0007');hide('cbasicjjj0008');hide('cbasicjjj0009');hide('cbasicjjj00010');hide('cbasicjjj00011');hide('cbasicjjj00012');"> JSS-CUR - Basic Science:Learning About Our Environment:Drug and substance abuse  </a><br/>

<a href="#"  onClick="javascript:hide('cbasicjjj0001');hide('cbasicjjj0002');hide('cbasicjjj0003');show('cbasicjjj0004');hide('cbasicjjj0005');hide('cbasicjjj0006');hide('cbasicjjj0007');hide('cbasicjjj0008');hide('cbasicjjj0009');hide('cbasicjjj00010');hide('cbasicjjj00011');hide('cbasicjjj00012');"> JSS-CUR - Basic Science:Learning About Our Environment:Resources from living things  </a><br/>

<a href="#"  onClick="javascript:hide('cbasicjjj0001');hide('cbasicjjj0002');hide('cbasicjjj0003');hide('cbasicjjj0004');show('cbasicjjj0005');hide('cbasicjjj0006');hide('cbasicjjj0007');hide('cbasicjjj0008');hide('cbasicjjj0009');hide('cbasicjjj00010');hide('cbasicjjj00011');hide('cbasicjjj00012');"> JSS-CUR - Basic Science:Learning About Our Environment:Resources from non-living things </a><br/>

<a href="#"  onClick="javascript:hide('cbasicjjj0001');hide('cbasicjjj0002');hide('cbasicjjj0003');hide('cbasicjjj0004');hide('cbasicjjj0005');show('cbasicjjj0006');hide('cbasicjjj0007');hide('cbasicjjj0008');hide('cbasicjjj0009');hide('cbasicjjj00010');hide('cbasicjjj00011');hide('cbasicjjj00012');"> JSS-CUR - Basic Science:You And Energy:Light Energy </a><br/>

<a href="#"  onClick="javascript:hide('cbasicjjj0001');hide('cbasicjjj0002');hide('cbasicjjj0003');hide('cbasicjjj0004');hide('cbasicjjj0005');hide('cbasicjjj0006');show('cbasicjjj0007');hide('cbasicjjj0008');hide('cbasicjjj0009');hide('cbasicjjj00010');hide('cbasicjjj00011');hide('cbasicjjj00012');"> JSS-CUR - Basic Science:You And Energy:Sound Energy  </a><br/>

<a href="#"  onClick="javascript:hide('cbasicjjj0001');hide('cbasicjjj0002');hide('cbasicjjj0003');hide('cbasicjjj0004');hide('cbasicjjj0005');hide('cbasicjjj0006');hide('cbasicjjj0007');show('cbasicjjj0008');hide('cbasicjjj0009');hide('cbasicjjj00010');hide('cbasicjjj00011');hide('cbasicjjj00012');"> JSS-CUR - Basic Science:You And Energy:Magnetism </a><br/>

<a href="#"  onClick="javascript:hide('cbasicjjj0001');hide('cbasicjjj0002');hide('cbasicjjj0003');hide('cbasicjjj0004');hide('cbasicjjj0005');hide('cbasicjjj0006');hide('cbasicjjj0007');hide('cbasicjjj0008');show('cbasicjjj0009');hide('cbasicjjj00010');hide('cbasicjjj00011');hide('cbasicjjj00012');"> JSS-CUR - Basic Science:You And Energy: Electrical Energy  </a><br/>

<a href="#"  onClick="javascript:hide('cbasicjjj0001');hide('cbasicjjj0002');hide('cbasicjjj0003');hide('cbasicjjj0004');hide('cbasicjjj0005');hide('cbasicjjj0006');hide('cbasicjjj0007');hide('cbasicjjj0008');hide('cbasicjjj0009');show('cbasicjjj00010');hide('cbasicjjj00011');hide('cbasicjjj00012');"> JSS-CUR - Basic Science:You And Energy:  Electrical Energy </a><br/>

<a href="#"  onClick="javascript:hide('cbasicjjj0001');hide('cbasicjjj0002');hide('cbasicjjj0003');hide('cbasicjjj0004');hide('cbasicjjj0005');hide('cbasicjjj0006');hide('cbasicjjj0007');hide('cbasicjjj0008');hide('cbasicjjj0009');hide('cbasicjjj00010');show('cbasicjjj00011');hide('cbasicjjj00012');"> JSS-CUR - Basic Science:Science And Development:Skill Acquisition </a><br/>

<a href="#"  onClick="javascript:hide('cbasicjjj0001');hide('cbasicjjj0002');hide('cbasicjjj0003');hide('cbasicjjj0004');hide('cbasicjjj0005');hide('cbasicjjj0006');hide('cbasicjjj0007');hide('cbasicjjj0008');hide('cbasicjjj0009');hide('cbasicjjj00010');hide('cbasicjjj00011');show('cbasicjjj00012');"> JSS-CUR - Basic Science:Science And Development:Ethical issues in Science and Development   </a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="cbasicjjj0001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="cbasicjjj0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj0006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj0007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj0008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj0009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj00010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj00011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj00012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
</td>
        </tr>		  
                </table></html:form></div>



<div id="Physics3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions24" method ="Post" enctype="multipart/form-data" onsubmit="return copySub24();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it25.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it25.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub24();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
		<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic Technology Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('ptechjjj0001');"> JSS-CUR - Basic Technology: Materials And Processing:Processing of Materials:Timber, Clay,Plastics,Rubber, Ceramics and Gla</a><br/>
				  
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="ptechjjj0001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
</td>
        </tr>		  
								  
                </table></html:form></div>



<div id="Biology3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions25" method ="Post" enctype="multipart/form-data" onsubmit="return copySub25();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it19.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO17 = (LessonsTO)it19.next();
                                    if (lessonsTO17.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO17);
                                            String st = lessonsTO17.getLessonTitle();
                                            String id = lessonsTO17.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub25();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('bcivejjj0001');hide('bcivejjj0002');hide('bcivejjj0003');hide('bcivejjj0004');hide('bcivejjj0005');hide('bcivejjj0006');hide('bcivejjj0007');"> JSS-CUR - Civic Education:Citizenship:The Constitution</a><br/>
				  

<a href="#"  onClick="javascript:hide('bcivejjj0001');show('bcivejjj0002');hide('bcivejjj0003');hide('bcivejjj0004');hide('bcivejjj0005');hide('bcivejjj0006');hide('bcivejjj0007');"> JSS-CUR - Civic Education:Citizenship:Supremacy of the Constitution   </a><br/>

<a href="#"  onClick="javascript:hide('bcivejjj0001');hide('bcivejjj0002');show('bcivejjj0003');hide('bcivejjj0004');hide('bcivejjj0005');hide('bcivejjj0006');hide('bcivejjj0007');"> JSS-CUR - Civic Education:Our Values: Right Attitude to Work  </a><br/>

<a href="#"  onClick="javascript:hide('bcivejjj0001');hide('bcivejjj0002');hide('bcivejjj0003');show('bcivejjj0004');hide('bcivejjj0005');hide('bcivejjj0006');hide('bcivejjj0007');"> JSS-CUR - Civic Education:Our Values: Negative Behaviour</a><br/>

<a href="#"  onClick="javascript:hide('bcivejjj0001');hide('bcivejjj0002');hide('bcivejjj0003');hide('bcivejjj0004');show('bcivejjj0005');hide('bcivejjj0006');hide('bcivejjj0007');"> JSS-CUR - Civic Education:Our Values:Negative Behaviour</a><br/>

<a href="#"  onClick="javascript:hide('bcivejjj0001');hide('bcivejjj0002');hide('bcivejjj0003');hide('bcivejjj0004');hide('bcivejjj0005');show('bcivejjj0006');hide('bcivejjj0007');"> JSS-CUR - Civic Education:Democracy: Elections and Electoral Bodies in Nigeria</a><br/>

<a href="#"  onClick="javascript:hide('bcivejjj0001');hide('bcivejjj0002');hide('bcivejjj0003');hide('bcivejjj0004');hide('bcivejjj0005');hide('bcivejjj0006');show('bcivejjj0007');"> JSS-CUR - Civic Education:Democracy:Democratic Process  </a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="bcivejjj0001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="bcivejjj0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="bcivejjj0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="bcivejjj0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="bcivejjj0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="bcivejjj0006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="bcivejjj0007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
</td>
        </tr>				  							  
				  
                </table></html:form></div>


							  
								  
				

<div id="Economics3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions26" method ="Post" enctype="multipart/form-data" onsubmit="return copySub26();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it22.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO20 = (LessonsTO)it22.next();
                                    if (lessonsTO20.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO20);
                                            String st = lessonsTO20.getLessonTitle();
                                            String id = lessonsTO20.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub26();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
	<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('einfotechjjj0001');hide('einfotechjjj0002');hide('einfotechjjj0003');hide('einfotechjjj0004');hide('einfotechjjj0005');hide('einfotechjjj0006');hide('einfotechjjj0007');hide('einfotechjjj0008');"> JSS-CUR - Information Technology-Basic Computer Operations And Concepts:Computer carrier Opportunities </a><br/>
				  

<a href="#"  onClick="javascript:hide('einfotechjjj0001');show('einfotechjjj0002');hide('einfotechjjj0003');hide('einfotechjjj0004');hide('einfotechjjj0005');hide('einfotechjjj0006');hide('einfotechjjj0007');hide('einfotechjjj0008');"> JSS-CUR - Information Technology-Basic Computer Operations And Concepts:Computer Viruses  </a><br/>
				  

<a href="#"  onClick="javascript:hide('einfotechjjj0001');hide('einfotechjjj0002');show('einfotechjjj0003');hide('einfotechjjj0004');hide('einfotechjjj0005');hide('einfotechjjj0006');hide('einfotechjjj0007');hide('einfotechjjj0008');"> JSS-CUR - Information Technology-Basic Knowledge Of Information Technology: Internet </a><br/>
				  
				  
<a href="#"  onClick="javascript:hide('einfotechjjj0001');hide('einfotechjjj0002');hide('einfotechjjj0003');show('einfotechjjj0004');hide('einfotechjjj0005');hide('einfotechjjj0006');hide('einfotechjjj0007');hide('einfotechjjj0008');"> JSS-CUR - Information Technology-Basic Knowledge Of Information Technology: Digital Divide    </a><br/>


<a href="#"  onClick="javascript:hide('einfotechjjj0001');hide('einfotechjjj0002');hide('einfotechjjj0003');hide('einfotechjjj0004');show('einfotechjjj0005');hide('einfotechjjj0006');hide('einfotechjjj0007');hide('einfotechjjj0008');"> JSS-CUR - Information Technology-Computer Application Packages: Database </a><br/>
				  

<a href="#"  onClick="javascript:hide('einfotechjjj0001');hide('einfotechjjj0002');hide('einfotechjjj0003');hide('einfotechjjj0004');hide('einfotechjjj0005');show('einfotechjjj0006');hide('einfotechjjj0007');hide('einfotechjjj0008');">  JSS-CUR - Information Technology-Computer Application Packages:  Spreadsheet Packages  </a><br/>
				  
				  
<a href="#"  onClick="javascript:hide('einfotechjjj0001');hide('einfotechjjj0002');hide('einfotechjjj0003');hide('einfotechjjj0004');hide('einfotechjjj0005');hide('einfotechjjj0006');show('einfotechjjj0007');hide('einfotechjjj0008');"> JSS-CUR - Information Technology-Computer Application Packages: Worksheets   </a><br/>
				  

<a href="#"  onClick="javascript:hide('einfotechjjj0001');hide('einfotechjjj0002');hide('einfotechjjj0003');hide('einfotechjjj0004');hide('einfotechjjj0005');hide('einfotechjjj0006');hide('einfotechjjj0007');show('einfotechjjj0008');"> JSS-CUR - Information Technology-Computer Application Packages:Graphs  </a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="einfotechjjj0001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="einfotechjjj0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="einfotechjjj0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="einfotechjjj0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="einfotechjjj0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="einfotechjjj0006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="einfotechjjj0007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="einfotechjjj0008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>	  
                </table></html:form></div>





<div id="Commerce3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions27" method ="Post" enctype="multipart/form-data" onsubmit="return copySub27();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it16.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO14 = (LessonsTO)it16.next();
                                    if (lessonsTO14.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation14", lessonsTO14);
                                            String st = lessonsTO14.getLessonTitle();
                                            String id = lessonsTO14.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub27();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Physical & Health Education Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('cpejjj0001');hide('cpejjj0002');hide('cpejjj0003');hide('cpejjj0004');hide('cpejjj0005');hide('cpejjj0006');hide('cpejjj0007');hide('cpejjj0008');hide('cpejjj0009');hide('cpejjj00010');"> JSS-CUR - Physical and Health Education-Moving Our Body Parts:Physical fitness and body conditioning programme</a><br/>
				  

<a href="#"  onClick="javascript:hide('cpejjj0001');show('cpejjj0002');hide('cpejjj0003');hide('cpejjj0004');hide('cpejjj0005');hide('cpejjj0006');hide('cpejjj0007');hide('cpejjj0008');hide('cpejjj0009');hide('cpejjj00010');"> JSS-CUR - Physical and Health Education-Athletics: Track and Field</a><br/>
				  
				  
<a href="#"  onClick="javascript:hide('cpejjj0001');hide('cpejjj0002');show('cpejjj0003');hide('cpejjj0004');hide('cpejjj0005');hide('cpejjj0006');hide('cpejjj0007');hide('cpejjj0008');hide('cpejjj0009');hide('cpejjj00010');"> JSS-CUR - Physical and Health Education-Athletics: Ball Games </a><br/>
				  
				  
<a href="#"  onClick="javascript:hide('cpejjj0001');hide('cpejjj0002');hide('cpejjj0003');show('cpejjj0004');hide('cpejjj0005');hide('cpejjj0006');hide('cpejjj0007');hide('cpejjj0008');hide('cpejjj0009');hide('cpejjj00010');"> JSS-CUR - Physical and Health Education-Athletics:  Group/ Combined Events </a><br/>
				  
				  
<a href="#"  onClick="javascript:hide('cpejjj0001');hide('cpejjj0002');hide('cpejjj0003');hide('cpejjj0004');show('cpejjj0005');hide('cpejjj0006');hide('cpejjj0007');hide('cpejjj0008');hide('cpejjj0009');hide('cpejjj00010');"> JSS-CUR - Physical and Health Education-Athletics:Nigerian Sports Heroes </a><br/>
				  
				  
<a href="#"  onClick="javascript:shide('cpejjj0001');hide('cpejjj0002');hide('cpejjj0003');hide('cpejjj0004');hide('cpejjj0005');show('cpejjj0006');hide('cpejjj0007');hide('cpejjj0008');hide('cpejjj0009');hide('cpejjj00010');"> JSS-CUR - Physical and Health Education-Contact And Non Contact Games:Contact Games </a><br/>
				  
<a href="#"  onClick="javascript:hide('cpejjj0001');hide('cpejjj0002');hide('cpejjj0003');hide('cpejjj0004');hide('cpejjj0005');hide('cpejjj0006');show('cpejjj0007');hide('cpejjj0008');hide('cpejjj0009');hide('cpejjj00010');"> JSS-CUR - Physical and Health Education-Contact And Non Contact Games: Non-Contact Games  </a><br/>
				  
<a href="#"  onClick="javascript:hide('cpejjj0001');hide('cpejjj0002');hide('cpejjj0003');hide('cpejjj0004');hide('cpejjj0005');hide('cpejjj0006');hide('cpejjj0007');show('cpejjj0008');hide('cpejjj0009');hide('cpejjj00010');"> JSS-CUR - Physical and Health Education-Health Education:Personal, School and Community Health </a><br/>
				  
<a href="#"  onClick="javascript:hide('cpejjj0001');hide('cpejjj0002');hide('cpejjj0003');hide('cpejjj0004');hide('cpejjj0005');hide('cpejjj0006');hide('cpejjj0007');hide('cpejjj0008');show('cpejjj0009');hide('cpejjj00010');"> JSS-CUR - Physical and Health Education-Health Education: Pathogens, diseases and their prevention</a><br/>

				  
<a href="#"  onClick="javascript:hide('cpejjj0001');hide('cpejjj0002');hide('cpejjj0003');hide('cpejjj0004');hide('cpejjj0005');hide('cpejjj0006');hide('cpejjj0007');hide('cpejjj0008');hide('cpejjj0009');show('cpejjj00010');"> JSS-CUR - Physical and Health Education-Health Education: Family Health</a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="cpejjj0001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="cpejjj0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cpejjj0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cpejjj0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cpejjj0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cpejjj0006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cpejjj0007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cpejjj0008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cpejjj0009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="cpejjj00010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>			  							  							  
	
                </table></html:form> </div>



<div id="History3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions28" method ="Post" enctype="multipart/form-data" onsubmit="return copySub28();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it28.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it28.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub28();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
	<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('jjjsos0001');hide('jjjsos0002');hide('jjjsos0003');hide('jjjsos0004');hide('jjjsos0005');hide('jjjsos0006');hide('jjjsos0007');hide('jjjsos0008');hide('jjjsos0009');hide('jjjsos00010');"> JSS-CUR - Social Studies:Fundamental Ofsocial Studies: Contents of Social Studies </a><br/>
				  

<a href="#"  onClick="javascript:hide('jjjsos0001');show('jjjsos0002');hide('jjjsos0003');hide('jjjsos0004');hide('jjjsos0005');hide('jjjsos0006');hide('jjjsos0007');hide('jjjsos0008');hide('jjjsos0009');hide('jjjsos00010');"> JSS-CUR - Social StudiesFamily As The Basic Unit Of Society:  Roles of Extended Family Members in Child Development</a><br/>
				  
				  
<a href="#"  onClick="javascript:hide('jjjsos0001');hide('jjjsos0002');show('jjjsos0003');hide('jjjsos0004');hide('jjjsos0005');hide('jjjsos0006');hide('jjjsos0007');hide('jjjsos0008');hide('jjjsos0009');hide('jjjsos00010');"> JSS-CUR - Social Studies:Culture And Social Values:  Human Trafficking  </a><br/>
				  
				  
<a href="#"  onClick="javascript:hide('jjjsos0001');hide('jjjsos0002');hide('jjjsos0003');show('jjjsos0004');hide('jjjsos0005');hide('jjjsos0006');hide('jjjsos0007');hide('jjjsos0008');hide('jjjsos0009');hide('jjjsos00010');"> JSS-CUR - Social Studies:Culture And Social Values:Preventing Human Trafficking   </a><br/>
				  
				  
<a href="#"  onClick="javascript:hide('cpejjj0001');hide('jjjsos0002');hide('jjjsos0003');hide('jjjsos0004');show('jjjsos0005');hide('jjjsos0006');hide('jjjsos0007');hide('jjjsos0008');hide('jjjsos0009');hide('jjjsos00010');"> JSS-CUR - Social Studies:Culture And Social Values:Harmful Traditional Practices </a><br/>
				  
				  
<a href="#"  onClick="javascript:hide('jjjsos0001');hide('jjjsos0002');hide('jjjsos0003');hide('jjjsos0004');hide('jjjsos0005');show('jjjsos0006');hide('jjjsos0007');hide('jjjsos0008');hide('jjjsos0009');hide('jjjsos00010');"> JSS-CUR - Social Studies:Culture And Social Values: Promoting Peaceful Living in our Society </a><br/>
				  
<a href="#"  onClick="javascript:hide('jjjsos0001');hide('jjjsos0002');hide('jjjsos0003');hide('jjjsos0004');hide('jjjsos0005');hide('jjjsos0006');show('jjjsos0007');hide('jjjsos0008');hide('jjjsos0009');hide('jjjsos00010');"> JSS-CUR - Social Studies:Social And Health Issues:  Social Conflicts  </a><br/>
				  
<a href="#"  onClick="javascript:hide('jjjsos0001');hide('jjjsos0002');hide('jjjsos0003');hide('jjjsos0004');hide('jjjsos0005');hide('jjjsos0006');hide('jjjsos0007');show('jjjsos0008');hide('jjjsos0009');hide('jjjsos00010');"> JSS-CUR - Social Studies:Social And Health Issues:Managing and Resolving</a><br/>
				  
<a href="#"  onClick="javascript:hide('jjjsos0001');hide('jjjsos0002');hide('jjjsos0003');hide('jjjsos0004');hide('jjjsos0005');hide('jjjsos0006');hide('jjjsos0007');hide('jjjsos0008');show('jjjsos0009');hide('jjjsos00010');"> JSS-CUR - Social Studies:Social And Health Issues:Controlling Cultism in our Society</a><br/>

				  
<a href="#"  onClick="javascript:hide('jjjsos0001');hide('jjjsos0002');hide('jjjsos0003');hide('jjjsos0004');hide('jjjsos0005');hide('jjjsos0006');hide('jjjsos0007');hide('jjjsos0008');hide('jjjsos0009');show('jjjsos00010');"> JSS-CUR - Social Studies:Social And Health Issues:Preventing Drug Trafficking</a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="jjjsos0001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>

<div id="jjjsos0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jjjsos0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jjjsos0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jjjsos0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jjjsos0006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jjjsos0007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jjjsos0008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jjjsos0009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jjjsos00010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
</td>
        </tr>			  							  
							  
                </table></html:form></div>



<div id="Home3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions29" method ="Post" enctype="multipart/form-data" onsubmit="return copySub29();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it3.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it3.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub29();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('jjjhome0001');hide('jjjhome0002');hide('jjjhome0003');hide('jjjhome0004');hide('jjjhome0005');hide('jjjhome0006');hide('jjjhome0007');"> JSS-CUR - Home Economics-Family Living And Resource Management: Consumer Challenges and Rights</a><br/>
				  

<a href="#"  onClick="javascript:hide('jjjhome0001');show('jjjhome0002');hide('jjjhome0003');hide('jjjhome0004');hide('jjjhome0005');hide('jjjhome0006');hide('jjjhome0007');"> JSS-CUR - Home Economics-Family Living And Resource Management: Child Development and Care   </a><br/>
				  

<a href="#"  onClick="javascript:hide('jjjhome0001');hide('jjjhome0002');show('jjjhome0003');hide('jjjhome0004');hide('jjjhome0005');hide('jjjhome0006');hide('jjjhome0007');"> JSS-CUR - Home Economics-Clothing And Textile:Textiles: types, properties, production, uses and care  </a><br/>
				  
				  
<a href="#"  onClick="javascript:hide('jjjhome0001');hide('jjjhome0002');hide('jjjhome0003');show('jjjhome0004');hide('jjjhome0005');hide('jjjhome0006');hide('jjjhome0007');"> JSS-CUR - Home Economics-Clothing And Textile:Textiles:Sewing Machine and Garment Construction Processes     </a><br/>



<a href="#"  onClick="javascript:hide('jjjhome0001');hide('jjjhome0002');hide('jjjhome0003');hide('jjjhome0004');show('jjjhome0005');hide('jjjhome0006');hide('jjjhome0007');"> JSS-CUR - Home Economics-Food And Nutrition:Food Hygiene and Safety   </a><br/>
				  

<a href="#"  onClick="javascript:hide('jjjhome0001');hide('jjjhome0002');hide('jjjhome0003');hide('jjjhome0004');hide('jjjhome0005');show('jjjhome0006');hide('jjjhome0007');">  JSS-CUR - Home Economics-Food And Nutrition: Preparation, Packaging and Marketing of Food Items   </a><br/>
				  
				  
<a href="#"  onClick="javascript:hide('jjjhome0001');hide('jjjhome0002');hide('jjjhome0003');hide('jjjhome0004');hide('jjjhome0005');hide('jjjhome0006');show('jjjhome0007');"> JSS-CUR - Home Economics-Food And Nutrition:  Responsible Food Management    </a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="jjjhome0001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="jjjhome0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jjjhome0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

<div id="jjjhome0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

<div id="jjjhome0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

<div id="jjjhome0006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jjjhome0007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>			  
								  
                </table></html:form></div>



<div id="Agric3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions30" method ="Post" enctype="multipart/form-data" onsubmit="return copySub30();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it30.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it30.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub30();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Agriculture Science Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:show('jjjagric0001');hide('jjjagric0002');hide('jjjagric0003');hide('jjjagric0004');hide('jjjagric0005');"> JSS-CUR - Agriculture:Produce Packaging And Marketing:Packaging Criteria</a><br/>
				  


<a href="#"  onClick="javascript:show('jjjagric0001');show('jjjagric0002');hide('jjjagric0003');hide('jjjagric0004');hide('jjjagric0005');"> JSS-CUR - Agriculture:Produce Packaging And Marketing:Pricing and Advertising</a><br/>


<a href="#"  onClick="javascript:show('jjjagric0001');hide('jjjagric0002');show('jjjagric0003');hide('jjjagric0004');hide('jjjagric0005');"> JSS-CUR - Agriculture:Produce Packaging And Marketing:Records and Book Keeping</a><br/>


<a href="#"  onClick="javascript:show('jjjagric0001');hide('jjjagric0002');hide('jjjagric0003');show('jjjagric0004');hide('jjjagric0005');"> JSS-CUR - Agriculture:Produce Packaging And Marketing:Agriculture in Stock Exchange</a><br/>


 
 <a href="#"  onClick="javascript:show('jjjagric0001');hide('jjjagric0002');hide('jjjagric0003');hide('jjjagric0004');show('jjjagric0005');"> JSS-CUR - Agriculture:Produce Packaging And Marketing:Export Promotion in Agriculture </a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="jjjagric0001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="jjjagric0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jjjagric0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jjjagric0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="jjjagric0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
</td>
        </tr>
								  
                </table></html:form></div>




 
</div>
          </td>
                     
                              
                                                        </table></td>
                          </tr>

                
                    </table>
                        
        </td>
                 </tr>
                          <tr>
                            <td colspan="3"><div class="footer" width="980">

		<span class="left">

		&copy; 2016.</span>

		<span class="right">Powered By: <a href="#"  onClick="http://hremsoft.com">Hremsoft Online Exams Simulation Limited </a>		</span>

		<div class="clearer"></div>


	</div></td>
                          </tr>
            </table>
		                      </div></td>
                          </tr>
                        
		      </table>
	
	
		

	   
			</p>
	 
</td></tr>
  

               <table>
		        
        
         </c:if>         


<script type="text/javascript" src="https://code.jquery.com/jquery-2.1.1.min.js"></script>
<script type="text/javascript" src="<%= request.getContextPath() %>/html/common/js/materialize.min.js"></script>
<script type="text/javascript" src="<%= request.getContextPath() %>/html/common/oesjavascript3.js"></script>



  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>

</html>

                   