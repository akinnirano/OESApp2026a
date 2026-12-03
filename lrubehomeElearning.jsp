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
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.*,
 com.hremsoft.cgfns.ejb.entity.hosipital.nurse.question.*,
com.hremsoft.cgfns.ejb.entity.framework.lessons.*, com.hremsoft.cgfns.ejb.entity.framework.users.*" %>
<%@ page import="java.util.*, java.util.Date, javax.mail.*, javax.mail.internet.*" %>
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
  <html><%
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





   FrameworkGeneralLearningLoginLogic123 report2 = new FrameworkGeneralLearningLoginLogic123();
   Collection allNurseryLang = report2.getAllNurseryLanguageLessons();
   Collection allSensorial = report2.getAllNurserySensorialLessons();
   Collection allTodMath = report2.getAllNurseryMathLessons();
   Collection allToCultural = report2.getAllNurseryCulturalLessons();

Collection allPriEng1 = report2.getAllEnglish1Lessons();
Collection allPriEng2 = report2.getAllEnglish2Lessons();
Collection allPriEng3 = report2.getAllEnglish3Lessons();

Collection allPriBS1 = report2.getAllBasicScience1Lessons();
Collection allPriBS2 = report2.getAllBasicScience2Lessons();
Collection allPriBS3 = report2.getAllBasicScience3Lessons();

Collection allPriMt1 = report2.getAllGeneralMathematics1Lessons();
Collection allPriMt2 = report2.getAllGeneralMathematics2Lessons();
Collection allPriMt3 = report2.getAllGeneralMathematics3Lessons();

Collection allPriPE1 = report2.getAllPRIPhysicalEducation1Lessons();
Collection allPriPE2 = report2.getAllPRIPhysicalEducation2Lessons();
Collection allPriPE3 = report2.getAllPRIPhysicalEducation3Lessons();


Collection allPriCE1 = report2.getAllPRICivilEducation1Lessons();
Collection allPriCE2 = report2.getAllPRICivilEducation2Lessons();
Collection allPriCE3 = report2.getAllPRICivilEducation3Lessons();


Collection allPriCS1 = report2.getAllPRIComputerScience1Lessons();
Collection allPriCS2 = report2.getAllPRIComputerScience2Lessons();
Collection allPriCS3 = report2.getAllPRIComputerScience3Lessons();

Collection allPriBT1 = report2.getAllPRIBasicTech1Lessons();
Collection allPriBT2 = report2.getAllPRIBasicTech2Lessons();
Collection allPriBT3 = report2.getAllPRIBasicTech3Lessons();

Collection allPriSS1 = report2.getAllPRISocialStudies1Lessons();
Collection allPriSS2 = report2.getAllPRISocialStudies2Lessons();
Collection allPriSS3 = report2.getAllPRISocialStudies3Lessons();
  

      

 if (null != allTodMath){
             it1 = allTodMath.iterator();
       }
      if (null != allNurseryLang){
             it2 = allNurseryLang.iterator();
       }

      if (null != allSensorial){
             it3 = allSensorial.iterator();
       }
      if (null != allToCultural){
             it4 = allToCultural.iterator();
       }


      if (null != allPriEng1){
             it5 = allPriEng1.iterator();
       }
     if (null != allPriEng2){
             it6 = allPriEng2.iterator();
       }
      if (null != allPriEng3){
             it7 = allPriEng3.iterator();
       }

 if (null != allPriBS1){
             it8 = allPriBS1.iterator();
       }
     if (null != allPriBS2){
             it9 = allPriBS2.iterator();
       }
      if (null != allPriBS3){
             it10 = allPriBS3.iterator();
       }


 if (null != allPriMt1){
             it11 = allPriMt1.iterator();
       }
     if (null != allPriMt2){
             it12 = allPriMt2.iterator();
       }
      if (null != allPriMt3){
             it13 = allPriMt3.iterator();
       }

if (null != allPriPE1){
             it14 = allPriPE1.iterator();
       }
     if (null != allPriPE2){
             it15 = allPriPE2.iterator();
       }
      if (null != allPriPE3){
             it16 = allPriPE3.iterator();
       }


 if (null != allPriCE1){
             it17 = allPriCE1.iterator();
       }
     if (null != allPriCE2){
             it18 = allPriCE2.iterator();
       }
      if (null != allPriCE3){
             it19 = allPriCE3.iterator();
       }

   if (null != allPriCS1){
             it20 = allPriCS1.iterator();
       }
     if (null != allPriCS2){
             it21 = allPriCS2.iterator();
       }
      if (null != allPriCS3){
             it22 = allPriCS3.iterator();
       } 

 if (null != allPriBT1){
             it23 = allPriBT1.iterator();
       }
     if (null != allPriBT2){
             it24 = allPriBT2.iterator();
       }
      if (null != allPriBT3){
             it25 = allPriBT3.iterator();
       } 

 if (null != allPriSS1){
             it26 = allPriSS1.iterator();
       }
     if (null != allPriSS2){
             it27 = allPriSS2.iterator();
       }
      if (null != allPriSS3){
             it28 = allPriSS3.iterator();
       } 

       
            session1.setAttribute("hometype", "jube");

  UsersTO userP = (UsersTO)session1.getAttribute("pk");
 

%>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
 <!--Import Google Icon Font-->
 <link href="http://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
 <!--Import materialize.css-->

 <link type="text/css" rel="stylesheet" href="<%= request.getContextPath() %>/html/common/css/materialize.min.css"  media="screen,projection"/>

 <!--Let browser know website is optimized for mobile-->
 <meta name="viewport" content="width=device-width, initial-scale=1.0"/>


<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Module Interface</title>

<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
 
 
 
<script>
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


  
function hide(id)  
{  
          document.getElementById(id).style.display = 'none';  

  
}  

</script>



</head>

<body>
<c:if test="${empty users.lastName}">
    <c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/gview" />
</c:if>

<c:if test="${!empty users.lastName}">
<div style="position:absolute; z-index:-1;">
<object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=8,0,0,0" width="1350" height="700" align="left">
<param name="movie" value="http://applications.oes.com.ng/flash/background.swf" />
<param name="quality" value="high" />
<param name="wmode" value="transparent">
<embed src="http://applications.oes.com.ng/flash/background.swf" quality="high" type="application/x-shockwave-flash" width="1350" height="700" wmode="transparent" pluginspage="http://www.macromedia.com/go/getflashplayer" />
</object>
</div>

 <table width="100%" border="0" class="responsive-table">
  
  <tr>
    <td colspan="3" align="right"><div align="right"><img src="http://applications.oes.com.ng/flash/logo.png" /></div></td>
  </tr>
</table>



<div class="container">


<div class="outer-container">

<div class="inner-container">

   


		        <table width="100%" class="responsive-table"><tr align="left"><td width="100%" valign="top"><br/><br/><br/><div align="left" ><table width="100%" border="0" class="responsive-table card orange-grey lighten-4"><tr>
		          <td width="40%"><table  border="1" style="border:thick; border-color:#999999" >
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
		          <td colspan="3"> <div align="left">Welcome <strong>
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
                         
             
                                                       <div>
               <table width="100%" border="0" style="background-image: url();background-repeat: no-repeat; background-position: bottom right;">
                          <tr>
                            <td width="100%"><table width="100%" border="0" class="responsive-table card orange-grey lighten-4">
<tr>
                            <td width="4%">&nbsp;</td>
                            <td width="56%">
        Welcome to Universal Basic Education (UBE) Study Screen for Basic 1 - 3 Module Home . Change Examination Module 
 <td width="40%">&nbsp;</td>
                          </tr></table></td>
                       
                          </tr>  
                           
                          <tr>
                            <td colspan="3"><!-- Modal Trigger -->
  <a class="waves-effect waves-light btn modal-trigger white" href="#modal21"><font color="orange">Game Room</font></a>

  <!-- Modal Structure -->
  <div id="modal21" class="modal">
    <div class="modal-content">
      <h4>Game Room For Children. </h4>
      <p>Ensure you have studied before playing the games. Each section you spent online is recorded.</p>
<table width="986" border="0" style="border:dashed; border-bottom-color:#000099;" class="responsive-table card transparent lighten-4">
  <tr>
    <td><a href="http://www.primarygames.com/mobile/game/thanksgivingturnpuzzle/tablet.php"><font color="purple">Thanksgiving Turn Puzzle</font></a></td>
    <td><a href="http://www.turtlediary.com/embed/game/MTUzMw=="><font color="yellow">Tie Toe Game</font></a></td>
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
                         

                          <tr>
                         <div>                              </div>                              <div>
              <html:form action="newcgfnspostutme/specifyquestions"> <table align="left" >
		                               


<table width="100%" border="0" class="responsive-table card orange-grey lighten-4" >
  <tr>
    <td><a href="javascript:show('Nur');javascript:hide('Pri1');javascript:hide('Pri2');javascript:hide('Pri3');"><img src="<%= request.getContextPath() %>/html/images/preschool.gif" width="200" / ></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:show('Pri1');javascript:hide('Pri2');javascript:hide('Pri3');javascript:hide('Nur');"><img src="<%= request.getContextPath() %>/html/images/grade1.gif"  width="200" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:show('Pri2');javascript:hide('Pri1');javascript:hide('Pri3');javascript:hide('Nur');"><img src="<%= request.getContextPath() %>/html/images/grade2.gif" width="200" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:show('Pri3');javascript:hide('Pri2');javascript:hide('Pri1');javascript:hide('Nur');"><img src="<%= request.getContextPath() %>/html/images/grade3.gif" width="200" /></a></td>
  </tr> 
</table>

<div id="Nur" style="DISPLAY:none"> <table width="943"  align="left" style="border:dotted; border-bottom-color:#000099;" class="responsive-table card orange-grey lighten-4"> 
                          <%-- tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum Subject </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject" onclick="showDiv1()" >
                                                    <html:option value="">--Choose a Subject--</html:option>
                                                  <html:option value="Mathematics">Mathematics</html:option>
                                                  <html:option value="English">English</html:option>
                                                  <html:option value="Chemistry">Sensorial</html:option>
                                                  <html:option value="Physics">Cultural</html:option>

                                                  
                            </html:select></td>
                        </tr --%>


<tr>
    <td><a href="javascript:show('Mathematics');javascript:hide('English');javascript:hide('Chemistry');javascript:hide('Physics');"><div class="card">
    <div class="card-image waves-effect waves-block waves-light">
<img src="<%= request.getContextPath() %>/html/images/mathkk.jpg" width="200" class="activator" / >    </div>
    <div class="card-content">
      <span class="card-title activator grey-text text-darken-4">Mathematics<i class="material-icons right">more_vert</i></span>
      <p><a href="#" >                   <html:hidden property="umesubject"  styleId="umesubject" />
</a></p>
    </div>
    <div class="card-reveal">
      <span class="card-title grey-text text-darken-4">Course Objective(s)<i class="material-icons right">close</i></span>
      <p>This is the foundation of Mathematics. Helps with the Identification of Numbers and simple operations.</p>
    </div> 
  </div></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:hide('Mathematics');javascript:show('English');javascript:hide('Chemistry');javascript:hide('Physics');"><div class="card">
    <div class="card-image waves-effect waves-block waves-light">
<img src="<%= request.getContextPath() %>/html/images/english.png"  width="200" class="activator" /></div>
<div class="card-content">
      <span class="card-title activator grey-text text-darken-4"> English<i class="material-icons right">more_vert</i></span>
<p><a href="#"><html:hidden property="umesubject"  styleId="umesubject" /></a></p>
    </div>
    <div class="card-reveal">
      <span class="card-title grey-text text-darken-4">Course Objective(s)<i class="material-icons right">close</i></span>
      <p>This is the foundation of English. This lesson teaches child on how to identify, pronuouce and read words.</p>
    </div></div></a></td>
<td>&nbsp;</td>

    <td><a href="javascript:hide('Mathematics');javascript:hide('English');javascript:show('Chemistry');javascript:hide('Physics');"><div class="card">
    <div class="card-image waves-effect waves-block waves-light"><img src="<%= request.getContextPath() %>/html/images/sensorial.jpg" width="200" class="activator"/></div><div class="card-content">
      <span class="card-title activator grey-text text-darken-4">Sensorial<i class="material-icons right">more_vert</i></span><a href="#"></a></p>
    </div>
    <div class="card-reveal">
      <span class="card-title grey-text text-darken-4">Course Objective(s)<i class="material-icons right">close</i></span><p>The purpose and aim of Sensorial work is for the child to acquire clear, conscious, information and to be able to then make classifications in his environment.</p>
    </div></div><html:hidden property="umesubject"  styleId="umesubject" /></a></td>
<td>&nbsp;</td>

    <td><a href="javascript:hide('Mathematics');javascript:hide('English');javascript:hide('Chemistry');javascript:show('Physics');"><div class="card">
    <div class="card-image waves-effect waves-block waves-light"><img src="<%= request.getContextPath() %>/html/images/culture.jpg" width="210"  class="activator"/></div><div class="card-content">
      <span class="card-title activator grey-text text-darken-4"> Cultural<i class="material-icons right">more_vert</i></span><a href="#"></a></p>
    </div>
    <div class="card-reveal">
      <span class="card-title grey-text text-darken-4">Course Objective(s)<i class="material-icons right">close</i></span><p>The Cultural area of the Montessori classroom covers a variety of subjects. Geography, Science, Botany, Zoology, and History are included. Art and Music are also considered a part of the Cultural Area of the classroom.</p>
    </div></div><html:hidden property="umesubject"  styleId="umesubject" /></a></td>
  </tr>

 </table></div>
                         
 <div id="Pri1" style="DISPLAY:none"> <table width="943"  align="left" style="border:dotted; border-bottom-color:#000099;" class="responsive-table card orange-grey lighten-4"> 
                          <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum Subject </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject1" onclick="showClass1()" >
                                                    <html:option value="">--Choose a Subject in Primary 1--</html:option>
                                                 <html:option value="English1">English Language</html:option>
                                                  <html:option value="Mathematics1">General Mathematics</html:option>
                                                   <html:option value="Chemistry1">Basic Science</html:option>
                                                  <html:option value="Physics1">Basic Technology</html:option>
                                                  <html:option value="Biology1">Civic Education</html:option>
                                                   <html:option value="Economics1">Information Technology</html:option>
                                                  <html:option value="Commerce1">Physical Education</html:option>
                                                  <html:option value="History1">Social Studies</html:option>

                                                  
                            </html:select></td>
                        </tr> </table></div>

<div id="Pri2" style="DISPLAY:none">
                        <table width="943"  align="left" style="border:dotted; border-bottom-color:#000099;" class="responsive-table card orange-grey lighten-4">    <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum  Subject </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject4" onclick="showClass2()" >
                                              <html:option value="">--Choose a Subject in Primary 2--</html:option>
                                                  <html:option value="Mathematics2">General Mathematics</html:option>
                                                  <html:option value="English2">English Language</html:option>
                                                   <html:option value="Chemistry2">Basic Science</html:option>
                                                  <html:option value="Physics2">Basic Technology</html:option>
                                                  <html:option value="Biology2">Civic Education</html:option>
                                                   <html:option value="Economics2">Information Technology</html:option>
                                                  <html:option value="Commerce2">Physical Education</html:option>
                                                  <html:option value="History2">Social Studies</html:option>
 

                                                  
                            </html:select></td>
                        </tr></table> </div>


	  <div id="Pri3" style="DISPLAY:none" >
                        <table width="943"  align="left" style="border:dotted; border-bottom-color:#000099;" class="responsive-table card orange-grey lighten-4">    <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum Subject </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject3" onclick="showClass3()" >
                                                  <html:option value="">--Choose a Subject in Primary 3--</html:option>
                                                 <html:option value="Mathematics3">General Mathematics</html:option>
                                                  <html:option value="English3">English Language</html:option>
                                                   <html:option value="Chemistry3">Basic Science</html:option>
                                                  <html:option value="Physics3">Basic Technology</html:option>
                                                  <html:option value="Biology3">Civic Education</html:option>
                                                   <html:option value="Economics3">Information Technology</html:option>
                                                  <html:option value="Commerce3">Physical Education</html:option>
                                                  <html:option value="History3">Social Studies</html:option>
  

                                                  
                            </html:select></td>
                        </tr></table> </div>
                    
                          <tr>
                            <td colspan="3" align="left" valign="top"><table width="948" border="0"  class="responsive-table card orange-grey lighten-4">
                           
                             
                          
                             </html:form>
                              <tr>
                                <td>&nbsp;</td>

                                <td><input type="radio" name="group1" value="Topics" checked   id="t55"> Solve by Topics </td>
                                 <td><div id="optiondrop" style="DISPLAY:">
                           

    <div id="Mathematics" style="DISPLAY:none"> 
									    
<html:form action ="newcgfnspostutme/specifyquestions1" method ="Post" enctype="multipart/form-data" onsubmit="return copySub1();">
											  <table width="986" class="responsive-table card orange-grey lighten-4">  
                                    
                   <tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />

 
                                    <td><div align="left">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it1.hasNext(); ){    
                                    
                                    LessonsTO lessonsEquationTO11 = (LessonsTO)it1.next();
                                    if (lessonsEquationTO11.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsEquationTO11);
                                            String st = lessonsEquationTO11.getLessonTitle();
                                            String id = lessonsEquationTO11.getId().toString();
                                            String pri = lessonsEquationTO11.getLessonDescription().trim();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><a href="<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/daboutquerynow?idd=<%=lessonsEquationTO11.getId()%>" >
					        <img src="<%= request.getContextPath() %>/html/images/quesbutton1.gif" width="60" /></a><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub1();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

                        <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Nursery/Preschool Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr>
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3"><a href="javascript:show('mathsDes');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('facp');javascript:hide('AddSub');javascript:hide('fac');javascript:hide('add');javascript:hide('div');">Roman Numerals Numbers </a><br/>
             <a href="javascript:show('dMult1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dSub1');javascript:hide('facp');javascript:hide('AddSub');javascript:hide('fac');javascript:hide('add');javascript:hide('div');">Multiplication (Part 1) </a><br/>
           <a href="javascript:hide('mathsDes');javascript:hide('dMult1');javascript:show('dSub1');javascript:hide('AddSub');javascript:hide('facp');javascript:hide('add');javascript:hide('div');">Subtraction (Part 1) </a><br/>
           <a href="javascript:hide('mathsDes');javascript:hide('dMult1');javascript:hide('dSub1');javascript:show('AddSub');javascript:hide('facp');javascript:hide('add');javascript:hide('div');">Addition and Subtraction  </a><br/>
           <a href="javascript:hide('mathsDes');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:show('facp');javascript:hide('add');javascript:hide('div');">Shapes Songs   </a><br/>
           <a href="javascript:hide('mathsDes');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('facp');javascript:show('add');javascript:hide('div');">Elementary Addition  </a><br/>
          
</td>
<td></td>
</tr></table></td></tr>


<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="mathsDes" style="DISPLAY:none " align="left" ><div class="youtube" id="UlJMW-0VuV8" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="dMult1" style="DISPLAY:none " align="left" ><div class="youtube" id="7kb4FNRozCM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/><br/>
<div class="youtube" id="0UNunJOsIFM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div><br/><br/>
    <div class="youtube" id="RVYwunbpMHA" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/>
<div id ="dSub1" style="DISPLAY:none " align="left" ><div class="youtube" id="Y6M89-6106I" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="AddSub" style="DISPLAY:none " align="left" ><div class="youtube" id="5juto2ze8Lg" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="facp" style="DISPLAY:none " align="left" ><div class="youtube" id="qq-Ic7iAgPQ" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="add" style="DISPLAY:none " align="left" ><div class="youtube" id="mAvuom42NyY" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
 <div id ="div" style="DISPLAY:none " align="left"><div class="youtube" id="KGMf314LUc0" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>  </div>
</td> 
</tr></table><td></td></tr>

                </table></html:form></div>


                 <div id="English" style="DISPLAY:none"> 
<html:form action ="newcgfnspostutme/specifyquestions2" method ="Post" enctype="multipart/form-data" onsubmit="return copySub2();">

											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it2.hasNext(); ){    
                                    
                                    LessonsTO lessons2 = (LessonsTO)it2.next();
                                    if (lessons2.getTheQuestionTOs().length != 0 || lessons2.getTheQuestionTOs().length == 0 ){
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
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Nursery/Toddlers Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:show('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruitp');">Sounds of English </a><br/>
           <a href="javascript:hide('dMult11');javascript:show('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruitp');">3 Letter Words: Phonics </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:show('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruitp');">Blends </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:show('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruitp');">Digraphs - Consonant Diagraphs- Making Sounds </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:show('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruitp');">Digraphs - Consonant Diagraphs- Making Long Sounds </a><br/>
          
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:show('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruitp');">Making Music  </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:show('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruitp');">Long A Sounds  </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:show('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruitp');">Other Sounds  </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:show('bpart');javascript:hide('owords');javascript:hide('ofruitp');">Body Parts  </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:show('owords');javascript:hide('ofruitp');">Opposite Words  </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:show('ofruitp');">Fruits  </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruitp');"> </a><br/>

     </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="dMult11" style="DISPLAY:none " align="left" class="video-container"><div class="youtube" id="hq3yfQnllfQ" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="dSub11" style="DISPLAY:none " align="left" ><div class="youtube" id="LVabbIvDcc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="AddSub1" style="DISPLAY:none " align="left" ><div class="youtube" id="g0F1hYzX0qc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="ord1" style="DISPLAY:none " align="left" ><div class="youtube" id="XUoRQiZqI6E" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="ord12" style="DISPLAY:none " align="left"><div class="youtube" id="qRVUULcS_xU" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>

<div id ="fac1" style="DISPLAY:none " align="left" ><div class="youtube" id="q6LSxjSiu3w" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="add1" style="DISPLAY:none " align="left" ><div class="youtube" id="iRuoRzU0MPE" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
 <div id ="div1" style="DISPLAY:none " align="left" ><div class="youtube" id="DBIUeqkbCgI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/>
<div class="youtube" id="zAlX1V3lK5s" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"> </div></div>
<div id ="bpart" style="DISPLAY:none " align="left" ><div class="youtube" id="ot4mJ_qUNMY" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="owords" style="DISPLAY:none " align="left" ><div class="youtube" id="ZnKyhFaQxFw" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="ofruitp" style="DISPLAY:none " align="left" ><div class="youtube" id="QxujWhIOeMc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>

 </td> 

</tr></table><td></td></tr>



                </table></html:form></div>

  



<div id="Chemistry" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions3" method ="Post" enctype="multipart/form-data" onsubmit="return copySub3();">						 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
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
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Nursery/Toddlers Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr>
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:show('mathsDesSen');javascript:hide('dfractionSen');javascript:hide('dfraction1Sen');">Toddler Sensorial 1 - Shapes  </a><br/>
             <a href="javascript:show('dMult1Sen');javascript:hide('mathsDesSen');javascript:hide('dfractionSen');">Toddler Sensorial 2 - Black, White and Color </a><br/>
           <a href="javascript:show('dfraction1Sen');javascript:hide('mathsDesSen');javascript:hide('dfractionSen');">Toddler Sensorial 3 - Mathematics Rhymes Duck </a><br/>
</td>
<td></td>
</tr></table></td></tr>


<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="mathsDesSen" style="DISPLAY:none " align="left" class="video-container"><div class="youtube" id="rukga1_qOuo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/><br/>
<div class="youtube" id="rJ-QMgm65Yc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="dMult1Sen" style="DISPLAY:none " align="left" class="video-container"><div class="youtube" id="IL4nArNhU-0" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/>
<br/><div class="youtube" id="7dhn_Siqwxo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="dfraction1Sen" style="DISPLAY:none " align="left" class="video-container"><div class="youtube" id="tFoUuFq3vHw" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td> 
</tr></table><td></td></tr>



                </table></html:form></div>

<div id="Physics" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions4" method ="Post" enctype="multipart/form-data" onsubmit="return copySub4();">						 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it4.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO4 = (LessonsTO)it4.next();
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

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Nursery/Toddler Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr>
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:show('mathsDesSN');javascript:hide('dMult1SN');javascript:hide('dfraction1SN');javascript:hide('dAnimal1SN');javascript:hide('dPlanet1SN');javascript:hide('dOcean1SN');">Nursery / Toddler ABC & Numbers 1, 2, 3  </a><br/>
             <a href="javascript:show('dMult1SN');javascript:hide('mathsDesSen');javascript:hide('dfractionSN');javascript:hide('dAnimal1SN');javascript:hide('dPlanet1SN');javascript:hide('dOcean1SN');">Toddler Sensorial 2 - Black, White and Color </a><br/>
           <a href="javascript:show('dfraction1SN');javascript:hide('mathsDesSen');javascript:hide('dMult1SN');javascript:hide('dAnimal1SN');javascript:hide('dPlanet1SN');javascript:hide('dOcean1SN');">Toddler Sensorial 3 - Mathematics Rhymes Duck </a><br/>
           <a href="javascript:show('dAnimal1SN');javascript:hide('mathsDesSen');javascript:hide('dMult1SN');javascript:hide('dfraction1SN');javascript:hide('dPlanet1SN');javascript:hide('dOcean1SN');">Nursery Animals  - Sounds </a><br/>
           <a href="javascript:show('dPlanet1SN');javascript:hide('mathsDesSen');javascript:hide('dMult1SN');javascript:hide('dfraction1SN');javascript:hide('dAnimal1SN');javascript:hide('dOcean1SN');">Nursery Planet/ Land  - Sounds </a><br/>
           <a href="javascript:show('dOcean1SN');javascript:hide('mathsDesSen');javascript:hide('dMult1SN');javascript:hide('dfraction1SN');javascript:hide('dAnimal1SN');javascript:hide('dPlanet1SN');">Nursery Ocean </a><br/>

</td>
<td></td>
</tr></table></td></tr>


<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="mathsDesSN" style="DISPLAY:none " align="left"><div class="youtube" id="UQthLMdsQak" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;">
<br/><br/><div class="youtube" id="58y-gljBl3I" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"><br/>
<br/><div class="youtube" id="8XXQKi9Pj3I" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;">

</div></div>
<div id ="dMult1SN" style="DISPLAY:none " align="left"><div class="youtube" id="IL4nArNhU-0" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="dfraction1SN" style="DISPLAY:none " align="left"><div class="youtube" id="tFoUuFq3vHw" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>
<div id ="dAnimal1SN" style="DISPLAY:none " align="left"><div class="youtube" id="y5pSL83c1ck" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;">
<br/><br/><div class="youtube" id="0rKeFBQexbY" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;">

</div>
<div id ="dPlanet1SN" style="DISPLAY:none " align="left"><div class="youtube" id="RJ2bQWH6GCM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;">
<br/><br/><div class="youtube" id="gdl1qVTKQkU" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;">
<iframe width="500" height="300" src="//www.youtube.com/embed/" frameborder="0" allowfullscreen></iframe>

</div>
<div id ="dOcean1SN" style="DISPLAY:none " align="left"><div class="youtube" id="z1pxmcE3S8k" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;">
<br/><br/><div class="youtube" id="Ngnkky9V-Do" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>

</td> 
</tr></table><td></td></tr>




                </table></html:form></div>
 
<div id="Mathematics1" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions5" method ="Post" enctype="multipart/form-data" onsubmit="return copySub5();">						 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic - Primary 1 </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it11.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO5 = (LessonsTO)it11.next();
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

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Basic 1 Mathematics Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr>
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3"><a href="javascript:hide('dAlgebraPr1');hide('dStatisticsPr1');show('mathsDesPr1');javascript:hide('dfractionPr1Pr1');javascript:hide('dfraction1Pr1');javascript:hide('dMult1Pr1');javascript:hide('dSub1Pr1');">Numbers and Numeration - Whole Numbers, Additions and Subtraction </a><br/>
             <a href="javascript:hide('dAlgebraPr1');hide('dStatisticsPr1');show('dMult1Pr1');javascript:hide('mathsDesPr1');javascript:hide('dfractionPr1');javascript:hide('dfraction1Pr1');javascript:hide('mathsDesPr1');javascript:hide('dSub1Pr1');">Multiplication Table 2, 3, 4 </a><br/>
           <a href="javascript:hide('dAlgebraPr1');hide('dStatisticsPr1');show('dfraction1Pr1');javascript:hide('mathsDesPr1');javascript:hide('dfractionPr1');javascript:hide('dMult1Pr1');javascript:hide('dSub1Pr1');">Decimals and fractions (Part 1) </a><br/>
           <a href="javascript:hide('dAlgebraPr1');hide('dStatisticsPr1');hide('dfraction1Pr1');javascript:hide('mathsDesPr1');javascript:show('dfractionPr1');javascript:hide('dMult1Pr1');javascript:hide('dSub1Pr1');">Arithmetics  (Part 1) </a><br/>
           <a href="javascript:hide('dAlgebraPr1');hide('dStatisticsPr1');hide('dfraction1Pr1');javascript:hide('mathsDesPr1');javascript:hide('dfractionPr1');javascript:hide('dMult1Pr1');javascript:show('dSub1Pr1');">Mensuration and Geometry, Time  </a><br/>
            <a href="javascript:show('dAlgebraPr1');hide('dStatisticsPr1');hide('dfraction1Pr1');javascript:hide('mathsDesPr1');javascript:hide('dfractionPr1');javascript:hide('dMult1Pr1');javascript:hide('dSub1Pr1');">Algebraic Processes  </a><br/>
            <a href="javascript:show('dStatisticsPr1');hide('dAlgebraPr1');hide('dfraction1Pr1');javascript:hide('mathsDesPr1');javascript:hide('dfractionPr1');javascript:hide('dMult1Pr1');javascript:hide('dSub1Pr1');">Everyday Statistics  </a><br/>
       

</td>
<td></td>
</tr></table></td></tr>


<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="mathsDesPr1" style="DISPLAY:none " align="left"><div class="youtube" id="e0dJWfQHF8Y" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>
<br/><br/><div class="youtube" id="j7WhRMvlQwo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>
<br/><br/><div class="youtube" id="N0_TWQTrJ-k" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"><%-- iframe width="500" height="300" src="//www.youtube.com/embed/" frameborder="0" allowfullscreen></iframe --%>
<br/><br/><div class="youtube" id="5W47G-h7myY" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"><%-- iframe width="500" height="300" src="//www.youtube.com/embed/" frameborder="0" allowfullscreen></iframe --%></div>
<div id ="dfractionPr1" style="DISPLAY:none " align="left"><div class="youtube" id="z1pxmcE3S8k" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>
<div id ="dfraction1Pr1" style="DISPLAY:none " align="left"><div class="youtube" id="z1pxmcE3S8k" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>
<div id ="dMult1Pr1" style="DISPLAY:none " align="left"><div class="youtube" id="7kb4FNRozCM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/><br/><div class="youtube" id="0UNunJOsIFM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/><br/> <div class="youtube" id="RVYwunbpMHA" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>    </div></td>
<div id ="dSub1Pr1" style="DISPLAY:none " align="left"><div class="youtube" id="k5etrWdIY6o" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/><br/>
<br/><br/><div class="youtube" id="_n3KZR1DSEo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>
<br/><br/><div class="youtube" id="HrxZWNu72WI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>
</div></td>
<div id ="dAlgebraPr1" style="DISPLAY:none " align="left"><div class="youtube" id="NybHckSEQBI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="dStatisticsPr1" style="DISPLAY:none " align="left"><div class="youtube" id="5C9LBF3b65s" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>

</td> 
</tr></table><td></td></tr>


                </table></html:form></div>




<div id="English1" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions6" method ="Post" enctype="multipart/form-data" onsubmit="return copySub6();">						 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it5.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO5 = (LessonsTO)it5.next();
                                    if (lessonsTO5.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation5", lessonsTO5);
                                            String st = lessonsTO5.getLessonTitle();
                                            String id = lessonsTO5.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub6();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Primary 1 Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:show('dMult111');javascript:hide('dSub111');javascript:hide('AddSub11');javascript:hide('ord11');javascript:hide('ord121');javascript:hide('fac11');javascript:hide('add11');javascript:hide('div11');javascript:hide('bpart1');javascript:hide('owords1');javascript:hide('ofruit1');javascript:hide('eshapes1');javascript:hide('eshapesNoun1');">Sounds of English </a><br/>
           <a href="javascript:hide('dMult111');javascript:show('dSub111');javascript:hide('AddSub11');javascript:hide('ord11');javascript:hide('ord121');javascript:hide('fac11');javascript:hide('add11');javascript:hide('div11');javascript:hide('bpart1');javascript:hide('owords1');javascript:hide('ofruit1');javascript:hide('eshapes1');javascript:hide('eshapesNoun1');">3 Letter Words: Phonics </a><br/>
           <a href="javascript:hide('dMult111');javascript:hide('dSub111');javascript:show('AddSub11');javascript:hide('ord11');javascript:hide('ord121');javascript:hide('fac11');javascript:hide('add11');javascript:hide('div11');javascript:hide('bpart1');javascript:hide('owords1');javascript:hide('ofruit1');javascript:hide('eshapes1');javascript:hide('eshapesNoun1');">Blends </a><br/>
           <a href="javascript:hide('dMult111');javascript:hide('dSub111');javascript:hide('AddSub11');javascript:show('ord11');javascript:hide('ord121');javascript:hide('fac11');javascript:hide('add11');javascript:hide('div11');javascript:hide('bpart1');javascript:hide('owords1');javascript:hide('ofruit1');javascript:hide('eshapes1');javascript:hide('eshapesNoun1');">Digraphs - Consonant Diagraphs- Making Sounds </a><br/>
           <a href="javascript:hide('dMult111');javascript:hide('dSub111');javascript:hide('AddSub11');javascript:hide('ord11');javascript:show('ord121');javascript:hide('fac11');javascript:hide('add11');javascript:hide('div11');javascript:hide('bpart1');javascript:hide('owords1');javascript:hide('ofruit1');javascript:hide('eshapes1');javascript:hide('eshapesNoun1');">Digraphs - Consonant Diagraphs- Making Long Sounds </a><br/>
          
           <a href="javascript:hide('dMult111');javascript:hide('dSub111');javascript:hide('AddSub11');javascript:hide('ord11');javascript:hide('ord121');javascript:show('fac11');javascript:hide('add11');javascript:hide('div11');javascript:hide('bpart1');javascript:hide('owords1');javascript:hide('ofruit1');javascript:hide('eshapes1');javascript:hide('eshapesNoun1');">Making Music  </a><br/>
           <a href="javascript:hide('dMult111');javascript:hide('dSub111');javascript:hide('AddSub11');javascript:hide('ord11');javascript:hide('ord121');javascript:hide('fac11');javascript:show('add11');javascript:hide('div11');javascript:hide('bpart1');javascript:hide('owords1');javascript:hide('ofruit1');javascript:hide('eshapes1');javascript:hide('eshapesNoun1');">Long A Sounds  </a><br/>
           <a href="javascript:hide('dMult111');javascript:hide('dSub111');javascript:hide('AddSub11');javascript:hide('ord11');javascript:hide('ord121');javascript:hide('fac11');javascript:hide('add11');javascript:show('div11');javascript:hide('bpart1');javascript:hide('owords1');javascript:hide('ofruit1');javascript:hide('eshapes1');javascript:hide('eshapesNoun1');">Other Sounds  </a><br/>
           <a href="javascript:hide('dMult111');javascript:hide('dSub111');javascript:hide('AddSub11');javascript:hide('ord11');javascript:hide('ord121');javascript:hide('fac11');javascript:hide('add11');javascript:hide('div11');javascript:show('bpart1');javascript:hide('owords1');javascript:hide('ofruit1');javascript:hide('eshapes1');javascript:hide('eshapesNoun1');">Body Parts  </a><br/>
           <a href="javascript:hide('dMult111');javascript:hide('dSub111');javascript:hide('AddSub11');javascript:hide('ord11');javascript:hide('ord121');javascript:hide('fac11');javascript:hide('add11');javascript:hide('div11');javascript:hide('bpart1');javascript:show('owords1');javascript:hide('ofruit1');javascript:hide('eshapes1');javascript:hide('eshapesNoun1');">Opposite Words  </a><br/>
           <a href="javascript:hide('dMult111');javascript:hide('dSub111');javascript:hide('AddSub11');javascript:hide('ord11');javascript:hide('ord121');javascript:hide('fac11');javascript:hide('add11');javascript:hide('div11');javascript:hide('bpart1');javascript:hide('owords1');javascript:show('ofruit1');javascript:hide('eshapes1');javascript:hide('eshapesNoun1');">Fruits  </a><br/>
           <a href="javascript:hide('dMult111');javascript:hide('dSub111');javascript:hide('AddSub11');javascript:hide('ord11');javascript:hide('ord121');javascript:hide('fac11');javascript:hide('add11');javascript:hide('div11');javascript:hide('bpart1');javascript:hide('owords1');javascript:hide('ofruit1');javascript:show('eshapes1');javascript:hide('eshapesNoun1');">Shapes Songs  </a><br/>
           <a href="javascript:hide('dMult111');javascript:hide('dSub111');javascript:hide('AddSub11');javascript:hide('ord11');javascript:hide('ord121');javascript:hide('fac11');javascript:hide('add11');javascript:hide('div11');javascript:hide('bpart1');javascript:hide('owords1');javascript:hide('ofruit1');javascript:hide('eshapes1');javascript:show('eshapesNoun1');">Nouns  </a><br/>

     </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="dMult111" style="DISPLAY:none " align="left"><div class="youtube" id="NzHVmX1pnc8" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="dSub111" style="DISPLAY:none " align="left"><div class="youtube" id="LVabbIvDcc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="AddSub11" style="DISPLAY:none " align="left"><div class="youtube" id="R-3nQX8EE8o" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="ord11" style="DISPLAY:none " align="left"><div class="youtube" id="XUoRQiZqI6E" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="ord121" style="DISPLAY:none " align="left"><div class="youtube" id="qRVUULcS_xU" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>

<div id ="fac11" style="DISPLAY:none " align="left"><div class="youtube" id="q6LSxjSiu3w" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="add11" style="DISPLAY:none " align="left"><div class="youtube" id="iRuoRzU0MPE" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
 <div id ="div11" style="DISPLAY:none " align="left"><div class="youtube" id="DBIUeqkbCgI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/>
<div class="youtube" id="zAlX1V3lK5s" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>  </div>
<div id ="bpart1" style="DISPLAY:none " align="left"><div class="youtube" id="ot4mJ_qUNMY" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="owords1" style="DISPLAY:none " align="left"><div class="youtube" id="ZnKyhFaQxFw" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="ofruit1" style="DISPLAY:none " align="left"><div class="youtube" id="QxujWhIOeMc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="eshapes1" style="DISPLAY:none " align="left"><div class="youtube" id="qq-Ic7iAgPQ" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="eshapesNoun1" style="DISPLAY:none " align="left"><div class="youtube" id="c292_2_W-hc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>
<br/><br/><div class="youtube" id="GHWWQKUVqU4" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>  </div>
</div></td>

 </td> 

</tr></table><td></td></tr>
                </table></html:form></div>

<div id="Chemistry1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions7" method ="Post" enctype="multipart/form-data" onsubmit="return copySub7();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub7();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Primary 1 Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:show('dMultSci111');javascript:hide('dSubSci111');javascript:hide('AddSubSci11');javascript:hide('ordSci11');javascript:hide('ordSci121');">Learning About Our Environment:Water</a><br/>
           <a href="javascript:hide('dMultSci111');javascript:show('dSubSci111');javascript:hide('AddSubSci11');javascript:hide('ordSci11');javascript:hide('ordSci121');">Living And Non Living Things </a><br/>
           <a href="javascript:hide('dMultSci111');javascript:hide('dSubSci111');javascript:show('AddSubSci11');javascript:hide('ordSci11');javascript:hide('ordSci121');">Our Enviroments </a><br/>
            <a href="javascript:hide('dMultSci111');javascript:hide('dSubSci111');javascript:hide('AddSubSci11');javascript:show('ordSci11');javascript:hide('ordSci121');">Learning about our enviroment </a><br/>
           <a href="javascript:hide('dMultSci111');javascript:hide('dSubSci111');javascript:hide('AddSubSci11');javascript:hide('ordSci11');javascript:show('ordSci121');">Enviroment </a><br/>
          
        
  </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="dMultSci111" style="DISPLAY:none " align="left"><div class="youtube" id="gY9HG8zUgOE" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="dSubSci111" style="DISPLAY:none " align="left"><div class="youtube" id="p51FiPO2_kQ" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="AddSubSci11" style="DISPLAY:none " align="left"><div class="youtube" id="Z_eApyjB8sM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="ordSci11" style="DISPLAY:none " align="left"><div class="youtube" id="sW7fxGG9cEM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="ordSci121" style="DISPLAY:none " align="left"><div class="youtube" id="krKyo6eAk5E" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>

 </td> 

</tr></table><td></td></tr>

                </table></html:form></div>


<div id="Physics1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions8" method ="Post" enctype="multipart/form-data" onsubmit="return copySub8();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub8();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Primary 1 Basic Technogy Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:show('dMultTec111');javascript:hide('dSubTec111');">Basic Technology:Simple Machines</a><br/>
           <a href="javascript:hide('dMultTec111');javascript:show('dSubTec111');">Understanding Basic Technology:Energy </a><br/>
 </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="dMultTec111" style="DISPLAY:none " align="left"><div class="youtube" id="ByLXZCP4ixc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="dSubTec111" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
    </td> 

</tr></table><td></td></tr>       


                </table></html:form></div>

<!--    Civil Education   -->
<div id="Biology1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions9" method ="Post" enctype="multipart/form-data" onsubmit="return copySub9();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub9();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Primary 1 Civic Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:hide('dMultTec112civ');javascript:show('dMultTec111civ');javascript:hide('dSubTec111civ');">National Consciousness:People, places and objects to respect</a><br/>
           <a href="javascript:hide('dMultTec112civ');javascript:hide('dMultTec111civ');javascript:show('dSubTec111civ');">Good Social Behaviour :Rules and Regulations in the Society </a><br/>
		              <a href="javascript:show('dMultTec112civ');javascript:hide('dMultTec111civ');javascript:hide('dSubTec111civ');">Civic Education: Importance of Civic Education </a><br/>

 </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="dSubTec111civ" style="DISPLAY:none " align="left"><div class="youtube" id="ByLXZCP4ixc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="dMultTec111civ" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="dMultTec112civ" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>

    </td> 

</tr></table><td></td></tr>    
                </table></html:form></div>
				
<!--    Information Technology Education   -->

<div id="Economics1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions10" method ="Post" enctype="multipart/form-data" onsubmit="return copySub10();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub10();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Basic 1 Information Technology on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr>
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3"><a href="javascript:hide('dAlgebraPr1c');hide('dStatisticsPr1c');show('mathsDesPr1c');">Computer Basic 1 </a><br/>
             <a href="javascript:hide('dAlgebraPr1c');show('dStatisticsPr1c');javascript:hide('mathsDesPr1c');">Computer Usage </a><br/>
           <a href="javascript:show('dAlgebraPr1c');hide('dStatisticsPr1c');javascript:hide('mathsDesPr1c');">IT Devices  </a><br/>
          
</td>
<td></td>
</tr></table></td></tr>


<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="mathsDesPr1c" style="DISPLAY:none " align="left"><div class="youtube" id="HrbQ6XvtLFo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="dStatisticsPr1c" style="DISPLAY:none " align="left"><div class="youtube" id="UlvmhKaOtbM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="dAlgebraPr1c" style="DISPLAY:none " align="left"><div class="youtube" id="_bwmLfKXTsY" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/><br/><div class="youtube" id="0UNunJOsIFM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/><br/> <div class="youtube" id="RVYwunbpMHA" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>     </div></td>
</td> 
</tr></table><td></td></tr>

                </table></html:form></div>
				
				
				<!--    Physical Education   -->

<div id="Commerce1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions11" method ="Post" enctype="multipart/form-data" onsubmit="return copySub11();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub11();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h3><font color="blue">Primary 1 Physical Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:hide('dMultTec411phy');javascript:hide('dMultTec311phy');javascript:hide('dMultTec211phy');javascript:show('dMultTec111phy');javascript:hide('dSubTec111phy');">Basic Movements: Moving our body parts</a><br/>
           <a href="javascript:hide('dMultTec411phy');javascript:hide('dMultTec311phy');javascript:hide('dMultTec211phy');javascript:hide('dMultTec111phy');javascript:show('dSubTec111phy');">Sports and Games: Athletics </a><br/>
		              <a href="javascript:hide('dMultTec411phy');javascript:hide('dMultTec311phy');javascript:show('dMultTec211phy');javascript:hide('dMultTec111phy');javascript:hide('dSubTec111phy');">Sports and Games: Games </a><br/>
           <a href="javascript:hide('dMultTec411phy');javascript:show('dMultTec311phy');javascript:hide('dMultTec211phy');javascript:hide('dMultTec111phy');javascript:hide('dSubTec111phy');">Health Education: First Aid </a><br/>
		              <a href="javascript:show('dMultTec411phy');javascript:hide('dMultTec311phy');javascript:hide('dMultTec211phy');javascript:hide('dMultTec111phy');javascript:hide('dSubTec111phy');">Health Education: Health and Hygiene </a><br/>


 </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="dSubTec111phy" style="DISPLAY:none " align="left"><div class="youtube" id="ByLXZCP4ixc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="dMultTec111phy" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="dMultTec211phy" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="dMultTec311phy" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="dMultTec411phy" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>

    </td> 

</tr></table><td></td></tr> 
                </table></html:form></div>

<!--    Social Studies Education   -->

<div id="History1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions12" method ="Post" enctype="multipart/form-data" onsubmit="return copySub12();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub12();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  	  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h3><font color="blue">Primary 1 Physical Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:hide('dMultTec411ss');javascript:hide('dMultTec311ss');javascript:hide('dMultTec211ss');javascript:show('dMultTec111ss');javascript:hide('dSubTec111ss');">Family As The Basic Unit Of Society</a><br/>
           <a href="javascript:hide('dMultTec411ss');javascript:hide('dMultTec311ss');javascript:hide('dMultTec211ss');javascript:hide('dMultTec111ss');javascript:show('dSubTec111ss');">Family As The Basic Unit Of Society </a><br/>
		              <a href="javascript:hide('dMultTec411ss');javascript:hide('dMultTec311ss');javascript:show('dMultTec211ss');javascript:hide('dMultTec111ss');javascript:hide('dSubTec111ss');">Meaning and Types of Culture </a><br/>
           <a href="javascript:hide('dMultTec411ss');javascript:show('dMultTec311ss');javascript:hide('dMultTec211ss');javascript:hide('dMultTec111ss');javascript:hide('dSubTec111ss');">Culture And Social Values </a><br/>
		              <a href="javascript:show('dMultTec411ss');javascript:hide('dMultTec311ss');javascript:hide('dMultTec211ss');javascript:hide('dMultTec111ss');javascript:hide('dSubTec111ss');">Social And Health Issues:Reasons for Taking Substances into the Body </a><br/>


 </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="dMultTec111ss" style="DISPLAY:none " align="left"><div class="youtube" id="ByLXZCP4ixc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="dMultTec211ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="dMultTec311ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="dMultTec411ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="dSubTec111ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>

    </td> 

</tr></table><td></td></tr> 
                </table></html:form></div>

<div id="Mathematics2" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions13" method ="Post" enctype="multipart/form-data" onsubmit="return copySub13();">						 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub13();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h3><font color="blue">Basic 2 Mathematics Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr>
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3"><a href="javascript:hide('dAlgebraPr2');hide('dStatisticsPr2');show('mathsDesPr2');javascript:hide('dfractionPr2Pr2');javascript:hide('dfraction1Pr2');javascript:hide('dMult1Pr2');javascript:hide('dSub1Pr2');">Numbers and Numeration - Whole Numbers </a><br/>
             <a href="javascript:hide('dAlgebraPr2');hide('dStatisticsPr2');show('dMult1Pr2');javascript:hide('mathsDesPr2');javascript:hide('dfractionPr2');javascript:hide('dfraction1Pr2');javascript:hide('mathsDesPr2');javascript:hide('dSub1Pr2');">Multiplication Table 2, 3, 4 </a><br/>
           <a href="javascript:hide('dAlgebraPr2');hide('dStatisticsPr2');show('dfraction1Pr2');javascript:hide('mathsDesPr2');javascript:hide('dfractionPr2');javascript:hide('dMult1Pr2');javascript:hide('dSub1Pr2');">Decimals and fractions (Part 1) </a><br/>
           <a href="javascript:hide('dAlgebraPr2');hide('dStatisticsPr2');hide('dfraction1Pr2');javascript:hide('mathsDesPr2');javascript:show('dfractionPr2');javascript:hide('dMult1Pr2');javascript:hide('dSub1Pr2');">Arithmetics  (Part 1) </a><br/>
           <a href="javascript:hide('dAlgebraPr2');hide('dStatisticsPr2');hide('dfraction1Pr2');javascript:hide('mathsDesPr2');javascript:hide('dfractionPr2');javascript:hide('dMult1Pr2');javascript:show('dSub1Pr2');">Mensuration and Geometry  </a><br/>
            <a href="javascript:show('dAlgebraPr2');hide('dStatisticsPr2');hide('dfraction1Pr2');javascript:hide('mathsDesPr2');javascript:hide('dfractionPr2');javascript:hide('dMult1Pr2');javascript:hide('dSub1Pr2');">Algebraic Processes  </a><br/>
            <a href="javascript:show('dStatisticsPr2');hide('dAlgebraPr2');hide('dfraction1Pr2');javascript:hide('mathsDesPr2');javascript:hide('dfractionPr2');javascript:hide('dMult1Pr2');javascript:hide('dSub1Pr2');">Mean, Mode and Median... Every Day Statistics  </a><br/>
  

</td>
<td></td>
</tr></table></td></tr>


<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="mathsDesPr2" style="DISPLAY:none " align="left"><div class="youtube" id="e0dJWfQHF8Y" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/><br/><br/><br/></div>
<div id ="dfractionPr2" style="DISPLAY:none " align="left"><div class="youtube" id="e0dJWfQHF8Y" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="dfraction1Pr2" style="DISPLAY:none " align="left"><div class="youtube" id="do_IbHId2Os" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><%-- iframe width="500" height="300" src="//www.youtube.com/embed/do_IbHId2Os" frameborder="0" allowfullscreen></iframe --%></div>
<div id ="dMult1Pr2" style="DISPLAY:none " align="left"><div class="youtube" id="7kb4FNRozCM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/><br/><iframe width="500" height="300" src="//www.youtube.com/embed/0UNunJOsIFM" frameborder="0" allowfullscreen></iframe><br/><br/>  <div class="youtube" id="RVYwunbpMHA" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>  </div></td>
<div id ="dSub1Pr2" style="DISPLAY:none " align="left"><div class="youtube" id="k5etrWdIY6o" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><iframe width="500" height="300" src="//www.youtube.com/embed/k5etrWdIY6o" frameborder="0" allowfullscreen></iframe><br/><br/>
<br/><br/><div class="youtube" id="_n3KZR1DSEo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>
<br/><br/><div class="youtube" id="HrxZWNu72WI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>
<br/><br/><div class="youtube" id="AAY1bsazcgM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>


</div></td>
<div id ="dAlgebraPr2" style="DISPLAY:none " align="left"><div class="youtube" id="NybHckSEQBI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/><br/>
<div class="youtube" id="l3XzepN03KQ" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>
</div>
<div id ="dStatisticsPr2" style="DISPLAY:none " align="left"><div class="youtube" id="5C9LBF3b65s" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>

</td> 
</tr></table><td></td></tr>

                </table></html:form></div>


<div id="English2" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions14" method ="Post" enctype="multipart/form-data" onsubmit="return copySub14();">						 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub14();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h3><font color="blue">Primary 2 Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:show('dMult1113');javascript:hide('dSub1113');javascript:hide('AddSub113');javascript:hide('ord113');javascript:hide('ord1213');javascript:hide('fac113');javascript:hide('add113');javascript:hide('div113');javascript:hide('bpart13');javascript:hide('owords13');javascript:hide('ofruit13');javascript:hide('eshapes13');javascript:hide('eshapesNoun13');">Sounds of English </a><br/>
           <a href="javascript:hide('dMult1113');javascript:show('dSub1113');javascript:hide('AddSub113');javascript:hide('ord113');javascript:hide('ord1213');javascript:hide('fac113');javascript:hide('add113');javascript:hide('div113');javascript:hide('bpart13');javascript:hide('owords13');javascript:hide('ofruit13');javascript:hide('eshapes13');javascript:hide('eshapesNoun13');">3 Letter Words: Phonics </a><br/>
           <a href="javascript:hide('dMult1113');javascript:hide('dSub1113');javascript:show('AddSub113');javascript:hide('ord113');javascript:hide('ord1213');javascript:hide('fac113');javascript:hide('add113');javascript:hide('div113');javascript:hide('bpart13');javascript:hide('owords13');javascript:hide('ofruit13');javascript:hide('eshapes13');javascript:hide('eshapesNoun13');">Blends </a><br/>
           <a href="javascript:hide('dMult1113');javascript:hide('dSub1113');javascript:hide('AddSub113');javascript:show('ord113');javascript:hide('ord1213');javascript:hide('fac113');javascript:hide('add113');javascript:hide('div113');javascript:hide('bpart13');javascript:hide('owords13');javascript:hide('ofruit13');javascript:hide('eshapes13');javascript:hide('eshapesNoun13');">Digraphs - Consonant Diagraphs- Making Sounds </a><br/>
           <a href="javascript:hide('dMult1113');javascript:hide('dSub1113');javascript:hide('AddSub113');javascript:hide('ord113');javascript:show('ord1213');javascript:hide('fac113');javascript:hide('add113');javascript:hide('div113');javascript:hide('bpart13');javascript:hide('owords13');javascript:hide('ofruit13');javascript:hide('eshapes13');javascript:hide('eshapesNoun13');">Digraphs - Consonant Diagraphs- Making Long Sounds </a><br/>
          
           <a href="javascript:hide('dMult1113');javascript:hide('dSub1113');javascript:hide('AddSub113');javascript:hide('ord113');javascript:hide('ord1213');javascript:show('fac113');javascript:hide('add113');javascript:hide('div113');javascript:hide('bpart13');javascript:hide('owords13');javascript:hide('ofruit13');javascript:hide('eshapes13');javascript:hide('eshapesNoun13');">Making Music  </a><br/>
           <a href="javascript:hide('dMult1113');javascript:hide('dSub1113');javascript:hide('AddSub113');javascript:hide('ord113');javascript:hide('ord1213');javascript:hide('fac113');javascript:show('add113');javascript:hide('div113');javascript:hide('bpart13');javascript:hide('owords13');javascript:hide('ofruit13');javascript:hide('eshapes13');javascript:hide('eshapesNoun13');">Long A Sounds  </a><br/>
           <a href="javascript:hide('dMult1113');javascript:hide('dSub1113');javascript:hide('AddSub113');javascript:hide('ord113');javascript:hide('ord1213');javascript:hide('fac113');javascript:hide('add113');javascript:show('div113');javascript:hide('bpart13');javascript:hide('owords13');javascript:hide('ofruit13');javascript:hide('eshapes13');javascript:hide('eshapesNoun13');">Other Sounds  </a><br/>
           <a href="javascript:hide('dMult1113');javascript:hide('dSub1113');javascript:hide('AddSub113');javascript:hide('ord113');javascript:hide('ord1213');javascript:hide('fac113');javascript:hide('add113');javascript:hide('div113');javascript:show('bpart13');javascript:hide('owords13');javascript:hide('ofruit13');javascript:hide('eshapes13');javascript:hide('eshapesNoun13');">Body Parts  </a><br/>
           <a href="javascript:hide('dMult1113');javascript:hide('dSub1113');javascript:hide('AddSub113');javascript:hide('ord113');javascript:hide('ord1213');javascript:hide('fac113');javascript:hide('add113');javascript:hide('div113');javascript:hide('bpart13');javascript:show('owords13');javascript:hide('ofruit13');javascript:hide('eshapes13');javascript:hide('eshapesNoun13');">Opposite Words  </a><br/>
           <a href="javascript:hide('dMult1113');javascript:hide('dSub1113');javascript:hide('AddSub113');javascript:hide('ord113');javascript:hide('ord1213');javascript:hide('fac113');javascript:hide('add113');javascript:hide('div113');javascript:hide('bpart13');javascript:hide('owords13');javascript:show('ofruit13');javascript:hide('eshapes13');javascript:hide('eshapesNoun13');">Use of Acticles  </a><br/>
           <a href="javascript:hide('dMult1113');javascript:hide('dSub1113');javascript:hide('AddSub113');javascript:hide('ord113');javascript:hide('ord1213');javascript:hide('fac113');javascript:hide('add113');javascript:hide('div113');javascript:hide('bpart13');javascript:hide('owords13');javascript:hide('ofruit13');javascript:show('eshapes13');javascript:hide('eshapesNoun13');">Shapes Songs  </a><br/>
           <a href="javascript:hide('dMult1113');javascript:hide('dSub1113');javascript:hide('AddSub113');javascript:hide('ord113');javascript:hide('ord1213');javascript:hide('fac113');javascript:hide('add113');javascript:hide('div113');javascript:hide('bpart13');javascript:hide('owords13');javascript:hide('ofruit13');javascript:hide('eshapes13');javascript:show('eshapesNoun13');">Nouns, Singular and Plural </a><br/>

     </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="dMult1113" style="DISPLAY:none " align="left"><div class="youtube" id="NzHVmX1pnc8" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="dSub1113" style="DISPLAY:none " align="left"><div class="youtube" id="LVabbIvDcc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="AddSub113" style="DISPLAY:none " align="left"><div class="youtube" id="R-3nQX8EE8o" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="ord113" style="DISPLAY:none " align="left"><div class="youtube" id="XUoRQiZqI6E" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="ord1213" style="DISPLAY:none " align="left"><div class="youtube" id="qRVUULcS_xU" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>

<div id ="fac113" style="DISPLAY:none " align="left"><div class="youtube" id="q6LSxjSiu3w" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="add113" style="DISPLAY:none " align="left"><div class="youtube" id="iRuoRzU0MPE" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
 <div id ="div113" style="DISPLAY:none " align="left"><div class="youtube" id="DBIUeqkbCgI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/>
<div class="youtube" id="zAlX1V3lK5s" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>  </div>
<div id ="bpart13" style="DISPLAY:none " align="left"><div class="youtube" id="ot4mJ_qUNMY" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="owords13" style="DISPLAY:none " align="left"><div class="youtube" id="ZnKyhFaQxFw" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="ofruit13" style="DISPLAY:none " align="left"><div class="youtube" id="Z5ZLOCpM4N0" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="eshapes13" style="DISPLAY:none " align="left"><div class="youtube" id="qq-Ic7iAgPQ" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="eshapesNoun13" style="DISPLAY:none " align="left"><div class="youtube" id="c292_2_W-hc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>
<br/><br/><div class="youtube" id="GHWWQKUVqU4" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>  </div>
</div></td>

 </td> 

</tr></table><td></td></tr>
                </table></html:form></div>
				
				<!--    Basic Science 2 Education   -->


<div id="Chemistry2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions15" method ="Post" enctype="multipart/form-data" onsubmit="return copySub15();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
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
                                     <td align="left"><a href="javascript:copySub15();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
				
					<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h3><font color="blue">Primary 2 Basic Science Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:show('p2dMultSci111');javascript:hide('p2dSubSci111');javascript:hide('p2AddSubSci11');javascript:hide('p2ordSci11');javascript:hide('p2ordSci121');">Learning About Our Environment:Water</a><br/>
           <a href="javascript:hide('p2dMultSci111');javascript:show('p2dSubSci111');javascript:hide('p2AddSubSci11');javascript:hide('p2ordSci11');javascript:hide('p2ordSci121');">Living And Non Living Things </a><br/>
           <a href="javascript:hide('p2dMultSci111');javascript:hide('p2dSubSci111');javascript:show('p2AddSubSci11');javascript:hide('p2ordSci11');javascript:hide('p2ordSci121');">Our Enviroments </a><br/>
            <a href="javascript:hide('p2dMultSci111');javascript:hide('p2dSubSci111');javascript:hide('p2AddSubSci11');javascript:show('p2ordSci11');javascript:hide('p2ordSci121');">Learning about our enviroment </a><br/>
           <a href="javascript:hide('p2dMultSci111');javascript:hide('p2dSubSci111');javascript:hide('p2AddSubSci11');javascript:hide('p2ordSci11');javascript:show('p2ordSci121');">Enviroment </a><br/>
          
        
  </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="p2dMultSci111" style="DISPLAY:none " align="left"><div class="youtube" id="gY9HG8zUgOE" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="p2dSubSci111" style="DISPLAY:none " align="left"><div class="youtube" id="p51FiPO2_kQ" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="p2AddSubSci11" style="DISPLAY:none " align="left"><div class="youtube" id="Z_eApyjB8sM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="p2ordSci11" style="DISPLAY:none " align="left"><div class="youtube" id="sW7fxGG9cEM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="p2ordSci121" style="DISPLAY:none " align="left"><div class="youtube" id="krKyo6eAk5E" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>

 </td> 

</tr></table><td></td></tr>			  
                </table></html:form></div>


<!--    Basic Tech Studies Education  2 -->

<div id="Physics2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions16" method ="Post" enctype="multipart/form-data" onsubmit="return copySub16();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub16();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h3><font color="blue">Primary 1 Basic Technogy Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:show('p2dMultTec111');javascript:hide('p2dSubTec111');">Basic Technology:Simple Machines</a><br/>
           <a href="javascript:hide('p2dMultTec111');javascript:show('p2dSubTec111');">Understanding Basic Technology:Energy </a><br/>
 </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="p2dMultTec111" style="DISPLAY:none " align="left"><div class="youtube" id="ByLXZCP4ixc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p2dSubTec111" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
    </td> 

</tr></table><td></td></tr> 
                </table></html:form></div>


<!--    Civic Studies Education  2 -->

<div id="Biology2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions17" method ="Post" enctype="multipart/form-data" onsubmit="return copySub17();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub17();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								    <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h3><font color="blue">Primary 2 Civic Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:hide('p2dMultTec112civ');javascript:show('p2dMultTec111civ');javascript:hide('p2dSubTec111civ');">National Consciousness:People, places and objects to respect</a><br/>
           <a href="javascript:hide('p2dMultTec112civ');javascript:hide('p2dMultTec111civ');javascript:show('p2dSubTec111civ');">Good Social Behaviour :Rules and Regulations in the Society </a><br/>
		              <a href="javascript:show('p2dMultTec112civ');javascript:hide('p2dMultTec111civ');javascript:hide('p2dSubTec111civ');">Civic Education: Importance of Civic Education </a><br/>

 </td>
<td></td> 
</tr></table></td></tr> 

<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="p2dMultTec111civ" style="DISPLAY:none " align="left"><div class="youtube" id="ByLXZCP4ixc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p2dSubTec111civ" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p2dMultTec112civ" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>

    </td> 

</tr></table><td></td></tr>  
                </table></html:form></div>


<!--    Computer Studies Education  2 -->

<div id="Economics2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions18" method ="Post" enctype="multipart/form-data" onsubmit="return copySub18();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub18();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

								  
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h3><font color="blue">Basic 2 Information Technology on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr>
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3"><a href="javascript:hide('p2dAlgebraPr1c');hide('p2dStatisticsPr1c');show('p2mathsDesPr1c');">Computer Basic 1 </a><br/>
             <a href="javascript:hide('p2dAlgebraPr1c');show('p2dStatisticsPr1c');javascript:hide('p2mathsDesPr1c');">Computer Usage </a><br/>
           <a href="javascript:show('p2dAlgebraPr1c');hide('p2dStatisticsPr1c');javascript:hide('p2mathsDesPr1c');">IT Devices  </a><br/>
          
</td>
<td></td>
</tr></table></td></tr>


<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="p2mathsDesPr1c" style="DISPLAY:none " align="left"><div class="youtube" id="HrbQ6XvtLFo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p2dStatisticsPr1c" style="DISPLAY:none " align="left"><div class="youtube" id="UlvmhKaOtbM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p2dAlgebraPr1c" style="DISPLAY:none " align="left"><div class="youtube" id="_bwmLfKXTsY" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/><br/><div class="youtube" id="0UNunJOsIFM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/><br/> <div class="youtube" id="RVYwunbpMHA" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>     </div></td>
</td> 
</tr></table><td></td></tr>

		  
                </table></html:form></div>

<!--    Physical Studies Education  2 -->


<div id="Commerce2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions19" method ="Post" enctype="multipart/form-data" onsubmit="return copySub19();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it15.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO14 = (LessonsTO)it15.next();
                                    if (lessonsTO14.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation14", lessonsTO14);
                                            String st = lessonsTO14.getLessonTitle();
                                            String id = lessonsTO14.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub19();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
	

				  	  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h3><font color="blue">Primary 2 Health & Physical Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:hide('p2d2MultTec411ss');javascript:hide('p2d2MultTec311ss');javascript:hide('p2d2MultTec211ss');javascript:show('p2d2MultTec111ss');javascript:hide('p2d2SubTec111ss');">Physical and Health Education:Sports And Games: Games</a><br/>
           <a href="javascript:hide('p2d2MultTec411ss');javascript:hide('p2d2MultTec311ss');javascript:hide('p2d2MultTec211ss');javascript:hide('p2d2MultTec111ss');javascript:show('p2d2SubTec111ss');">Physical and Health Education:Health Education: Health and Hygiene </a><br/>
		              <a href="javascript:hide('p2d2MultTec411ss');javascript:hide('p2d2MultTec311ss');javascript:show('p2d2MultTec211ss');javascript:hide('p2d2MultTec111ss');javascript:hide('p2d2SubTec111ss');">Physical and Health Education:Health Education: </a><br/>
           <a href="javascript:hide('p2d2MultTec411ss');javascript:show('p2d2MultTec311ss');javascript:hide('p2d2MultTec211ss');javascript:hide('p2d2MultTec111ss');javascript:hide('p2dSubTec111ss');">Physical and Health Education:Basic Movement: Moving our body parts </a><br/>
		              <a href="javascript:show('p2d2MultTec411ss');javascript:hide('p2d2MultTec311ss');javascript:hide('p2d2MultTec211ss');javascript:hide('p2d2MultTec111ss');javascript:hide('p2d2SubTec111ss');">First aid and safety education </a><br/>


 </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="p2d2MultTec111ss" style="DISPLAY:none " align="left"><div class="youtube" id="ByLXZCP4ixc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p2d2MultTec111ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p2d2MultTec211ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p2d2MultTec311ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p2d2MultTec411ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>

    </td> 

</tr></table><td></td></tr> 									  
                </table></html:form></div>


<div id="History2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions20" method ="Post" enctype="multipart/form-data" onsubmit="return copySub20();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub20();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								    <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h3><font color="blue">Primary 2 Physical Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:hide('p2dMultTec411ss');javascript:hide('p2dMultTec311ss');javascript:hide('p2dMultTec211ss');javascript:show('p2dMultTec111ss');javascript:hide('p2dSubTec111ss');">Family As The Basic Unit Of Society</a><br/>
           <a href="javascript:hide('p2dMultTec411ss');javascript:hide('p2dMultTec311ss');javascript:hide('p2dMultTec211ss');javascript:hide('p2dMultTec111ss');javascript:show('p2dSubTec111ss');">Family As The Basic Unit Of Society: Importance of these Foods to our Growth </a><br/>
		              <a href="javascript:hide('p2dMultTec411ss');javascript:hide('p2dMultTec311ss');javascript:show('p2dMultTec211ss');javascript:hide('p2dMultTec111ss');javascript:hide('p2dSubTec111ss');">Culture And Basic Values: Greetings and Respect to Elders </a><br/>
           <a href="javascript:hide('p2dMultTec411ss');javascript:show('p2dMultTec311ss');javascript:hide('p2dMultTec211ss');javascript:hide('p2dMultTec111ss');javascript:hide('p2dSubTec111ss');">Social And Health Issues:Ways of preventing common Illness, Keeping Enviroment Clean </a><br/>
		              <a href="javascript:show('p2dMultTec411ss');javascript:hide('p2dMultTec311ss');javascript:hide('p2dMultTec211ss');javascript:hide('p2dMultTec111ss');javascript:hide('p2dSubTec111ss');">Social And Health Issues: Drugs, Harmful Substances </a><br/>


 </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="p2dMultTec111ss" style="DISPLAY:none " align="left"><div class="youtube" id="ByLXZCP4ixc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p2dMultTec211ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p2dMultTec311ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p2dMultTec411ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p2dSubTec111ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>

    </td> 

</tr></table><td></td></tr> 
                </table></html:form></div>


<div id="Mathematics3" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions21" method ="Post" enctype="multipart/form-data" onsubmit="return copySub21();">						 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub21();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Basic 3 Mathematics Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr>
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3"><a href="javascript:hide('dAlgebraPr3');hide('dStatisticsPr3');show('mathsDesPr3');javascript:hide('dfractionPr3Pr3');javascript:hide('dfraction1Pr3');javascript:hide('dMult1Pr3');javascript:hide('dSub1Pr3');">Numbers and Numeration - Whole Numbers </a><br/>
             <a href="javascript:hide('dAlgebraPr3');hide('dStatisticsPr3');show('dMult1Pr3');javascript:hide('mathsDesPr3');javascript:hide('dfractionPr3');javascript:hide('dfraction1Pr3');javascript:hide('mathsDesPr3');javascript:hide('dSub1Pr3');">Multiplication Table 2, 3, 4 </a><br/>
           <a href="javascript:hide('dAlgebraPr3');hide('dStatisticsPr3');show('dfraction1Pr3');javascript:hide('mathsDesPr3');javascript:hide('dfractionPr3');javascript:hide('dMult1Pr3');javascript:hide('dSub1Pr3');">Decimals and fractions (Part 1) </a><br/>
           <a href="javascript:hide('dAlgebraPr3');hide('dStatisticsPr3');hide('dfraction1Pr3');javascript:hide('mathsDesPr3');javascript:show('dfractionPr3');javascript:hide('dMult1Pr3');javascript:hide('dSub1Pr3');">Arithmetics  (Part 1) </a><br/>
           <a href="javascript:hide('dAlgebraPr3');hide('dStatisticsPr3');hide('dfraction1Pr3');javascript:hide('mathsDesPr3');javascript:hide('dfractionPr3');javascript:hide('dMult1Pr3');javascript:show('dSub1Pr3');">Mensuration and Geometry  </a><br/>
            <a href="javascript:show('dAlgebraPr3');hide('dStatisticsPr3');hide('dfraction1Pr3');javascript:hide('mathsDesPr3');javascript:hide('dfractionPr3');javascript:hide('dMult1Pr3');javascript:hide('dSub1Pr3');">Algebraic Processes  </a><br/>
            <a href="javascript:show('dStatisticsPr3');hide('dAlgebraPr3');hide('dfraction1Pr3');javascript:hide('mathsDesPr3');javascript:hide('dfractionPr3');javascript:hide('dMult1Pr3');javascript:hide('dSub1Pr3');">Mean, Mode and Median... Every Day Statistics  </a><br/>
       

</td>
<td></td>
</tr></table></td></tr>


<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="mathsDesPr3" style="DISPLAY:none " align="left"><div class="youtube" id="e0dJWfQHF8Y" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div> <br/><br/><div class="youtube" id="j7WhRMvlQwo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/><br/><div class="youtube" id="5W47G-h7myY" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="dfractionPr3" style="DISPLAY:none " align="left"><div class="youtube" id="IwW0GJWKH98" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div> </div>
<div id ="dfraction1Pr3" style="DISPLAY:none " align="left"><div class="youtube" id="do_IbHId2Os" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="dMult1Pr3" style="DISPLAY:none " align="left"><div class="youtube" id="7kb4FNRozCM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div> <br/><br/><div class="youtube" id="0UNunJOsIFM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/><br/> <div class="youtube" id="RVYwunbpMHA" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>    </div></td>
<div id ="dSub1Pr3" style="DISPLAY:none " align="left"><div class="youtube" id="k5etrWdIY6o" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>
<br/><br/>
<br/><br/><div class="youtube" id="_n3KZR1DSEo" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div> 
<br/><br/><div class="youtube" id="AAY1bsazcgM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="dAlgebraPr3" style="DISPLAY:none " align="left"><div class="youtube" id="NybHckSEQBI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div> <br/><br/>
<div class="youtube" id="l3XzepN03KQ" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div> <br/><br/>
<div class="youtube" id="LDIiYKYvvdA" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div> 
</div>
<div id ="dStatisticsPr3" style="DISPLAY:none " align="left"><div class="youtube" id="5C9LBF3b65s" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div> </div>

</td> 
</tr></table><td></td></tr>
                </table></html:form></div>


<div id="English3" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions22" method ="Post" enctype="multipart/form-data" onsubmit="return copySub22();">						 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub22();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>



<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Primary 3 Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
         
           <a href="javascript:hide('p3dSub1113');javascript:show('p3AddSub113');javascript:hide('p3ord113');javascript:hide('p3ord1213');javascript:hide('p3ofruit13');javascript:hide('p3eshapesNoun13');">Blends </a><br/>
           <a href="javascript:hide('p3dSub1113');javascript:hide('p3AddSub113');javascript:show('p3ord113');javascript:hide('p3ord1213');avascript:hide('p3ofruit13');javascript:hide('p3eshapesNoun13');">Digraphs - Consonant Diagraphs- Making Sounds </a><br/>
           <a href="javascript:hide('p3dSub1113');javascript:hide('p3AddSub113');javascript:hide('p3ord113');javascript:show('p3ord1213');javascript:hide('p3ofruit13');javascript:hide('p3eshapesNoun13');">Digraphs - Consonant Diagraphs- Making Long Sounds </a><br/>
  
           <a href="javascript:hide('p3dSub1113');javascript:hide('p3AddSub113');javascript:hide('p3ord113');javascript:hide('p3ord1213');javascript:hide('ofruit13');javascript:hide('eshapesNoun13');">Opposite Words  </a><br/>
           <a href="javascript:hide('p3dSub1113');javascript:hide('p3AddSub113');javascript:hide('p3ord113');javascript:hide('p3ord1213')javascript:show('p3ofruit13');javascript:hide('p3eshapesNoun13');">Use of Acticles  </a><br/>
          
           <a href="javascript:hide('p3dSub1113');javascript:hide('p3AddSub113');javascript:hide('p3ord113');javascript:hide('p3ord1213');javascript:hide('p3ofruit13');javascript:show('p3eshapesNoun13');">Nouns, Singular and Plural </a><br/>

     </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<div id ="p3dSub1113" style="DISPLAY:none " align="left"><div class="youtube" id="LVabbIvDcc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="p3AddSub113" style="DISPLAY:none " align="left"><div class="youtube" id="R-3nQX8EE8o" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="p3ord113" style="DISPLAY:none " align="left"><div class="youtube" id="XUoRQiZqI6E" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="p3ord1213" style="DISPLAY:none " align="left"><div class="youtube" id="qRVUULcS_xU" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>

<div id ="p3owords13" style="DISPLAY:none " align="left"><div class="youtube" id="ZnKyhFaQxFw" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="p3ofruit13" style="DISPLAY:none " align="left"><div class="youtube" id="Z5ZLOCpM4N0" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="p3eshapesNoun13" style="DISPLAY:none " align="left"><div class="youtube" id="c292_2_W-hc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>
<br/><br/><div class="youtube" id="GHWWQKUVqU4" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>  </div>
</div></td>

 </td> 

</tr></table><td></td></tr>

                </table></html:form></div>






<div id="Chemistry3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions23" method ="Post" enctype="multipart/form-data" onsubmit="return copySub23();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub23();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  				
					<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Primary 3 Basic Science Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:show('p3dMultSci111');javascript:hide('p3dSubSci111');javascript:hide('p3AddSubSci11');javascript:hide('p3ordSci11');javascript:hide('p3ordSci121');">Learning About Our Environment:Water, Quality and Uses of Water</a><br/>
           <a href="javascript:hide('p3dMultSci111');javascript:show('p3dSubSci111');javascript:hide('p3AddSubSci11');javascript:hide('p3ordSci11');javascript:hide('p3ordSci121');">Living And Non Living Things, Plants and Animals </a><br/>
           <a href="javascript:hide('p3dMultSci111');javascript:hide('p3dSubSci111');javascript:show('p3AddSubSci11');javascript:hide('p3ordSci11');javascript:hide('p3ordSci121');">Our Enviroments, Air in motion, Soil,  Measurement of length and mass  </a><br/>
            <a href="javascript:hide('p3dMultSci111');javascript:hide('p3dSubSci111');javascript:hide('p3AddSubSci11');javascript:show('p3ordSci11');javascript:hide('p3ordSci121');">Learning about our enviroment </a><br/>
           <a href="javascript:hide('p3dMultSci111');javascript:hide('p3dSubSci111');javascript:hide('p3AddSubSci11');javascript:hide('p3ordSci11');javascript:show('p3ordSci121');">Understanding Basic Technology:Forms of Technology and Energy </a><br/>
          
        
  </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="p3dMultSci111" style="DISPLAY:none " align="left"><div class="youtube" id="gY9HG8zUgOE" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="p3dSubSci111" style="DISPLAY:none " align="left"><div class="youtube" id="p51FiPO2_kQ" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="p3AddSubSci11" style="DISPLAY:none " align="left"><div class="youtube" id="Z_eApyjB8sM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="p3ordSci11" style="DISPLAY:none " align="left"><div class="youtube" id="sW7fxGG9cEM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="p3ordSci121" style="DISPLAY:none " align="left"><div class="youtube" id="krKyo6eAk5E" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>

 </td> 

</tr></table><td></td></tr>			  
                </table></html:form></div>





<div id="Physics3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions24" method ="Post" enctype="multipart/form-data" onsubmit="return copySub24();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub24();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								    
								  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Primary 3 Basic Technogy Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:show('p3dMultTec111');javascript:hide('p3dSubTec111');">You And Energy:Forms of Energy (Light)</a><br/>
           <a href="javascript:hide('p3dMultTec111');javascript:show('p3dSubTec111');">Understanding Basic Technology:Energy, Forms of Technology </a><br/>
 </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="p2dMultTec111" style="DISPLAY:none " align="left"><div class="youtube" id="ByLXZCP4ixc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
<div id ="p2dSubTec111" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div></td>
    </td> 

</tr></table><td></td></tr> 

                </table></html:form></div>



<div id="Biology3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions25" method ="Post" enctype="multipart/form-data" onsubmit="return copySub25();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub25();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
								    <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Primary 2 Civic Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:hide('p3dMultTec112civ');javascript:show('p3dMultTec111civ');javascript:hide('p3dSubTec111civ');">National Consciousness:People, places and objects to respect</a><br/>
           <a href="javascript:hide('p3dMultTec112civ');javascript:hide('p3dMultTec111civ');javascript:show('p3dSubTec111civ');">Good Social Behaviour :Rules and Regulations in the Society </a><br/>
		              <a href="javascript:show('p3dMultTec112civ');javascript:hide('p3dMultTec111civ');javascript:hide('p3dSubTec111civ');">Civic Education: Importance of Civic Education </a><br/>

 </td>
<td></td> 
</tr></table></td></tr> 

<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="p3dMultTec111civ" style="DISPLAY:none " align="left"><div class="youtube" id="ByLXZCP4ixc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p3dSubTec111civ" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p3dSubTec112civ" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>

    </td> 

</tr></table><td></td></tr>  

                </table></html:form></div>

<div id="Economics3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions27" method ="Post" enctype="multipart/form-data" onsubmit="return copySub27();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub27();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
	<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h3><font color="blue">Primary 3 Physical Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:hide('p3dMultTec411ss');javascript:hide('p3dMultTec311ss');javascript:hide('p3dMultTec211ss');javascript:show('p3dMultTec111ss');javascript:hide('p3dSubTec111ss');">Family As The Basic Unit Of Society</a><br/>
           <a href="javascript:hide('p3dMultTec411ss');javascript:hide('p3dMultTec311ss');javascript:hide('p3dMultTec211ss');javascript:hide('p3dMultTec111ss');javascript:show('p3dSubTec111ss');">Family As The Basic Unit Of Society </a><br/>
		              <a href="javascript:hide('p3dMultTec411ss');javascript:hide('p3dMultTec311ss');javascript:show('p3dMultTec211ss');javascript:hide('p3dMultTec111ss');javascript:hide('p3dSubTec111ss');">Meaning and Types of Culture </a><br/>
           <a href="javascript:hide('p3dMultTec411ss');javascript:show('p3dMultTec311ss');javascript:hide('p3dMultTec211ss');javascript:hide('p3dMultTec111ss');javascript:hide('p3dSubTec111ss');">Culture And Social Values </a><br/>
		              <a href="javascript:show('p3dMultTec411ss');javascript:hide('p3dMultTec311ss');javascript:hide('p3dMultTec211ss');javascript:hide('p3dMultTec111ss');javascript:hide('p3dSubTec111ss');">Social And Health Issues:Reasons for Taking Substances into the Body </a><br/>


 </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="p3dMultTec111ss" style="DISPLAY:none " align="left"><div class="youtube" id="ByLXZCP4ixc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p3dSubTec111ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p3dSubTec211ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p3dSubTec311ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p3dSubTec411ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>

    </td> 

</tr></table><td></td></tr> 				  							  
								  				  

                </table></html:form></div>



<div id="Commerce3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions28" method ="Post" enctype="multipart/form-data" onsubmit="return copySub28();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub28();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Basic 3 Health & Physical Education  on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr>
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3"><a href="javascript:hide('p31dAlgebraPr1c');hide('p31dStatisticsPr1c');show('p31mathsDesPr1c');">Physical and Health Education:Basic Movement: Moving Our Body Parts </a><br/>
             <a href="javascript:hide('p3d1AlgebraPr1c');show('p31dStatisticsPr1c');javascript:hide('p31mathsDesPr1c');">Physical and Health Education:Sports And Games </a><br/>
           <a href="javascript:show('p3d1AlgebraPr1c');hide('p31dStatisticsPr1c');javascript:hide('p31mathsDesPr1c');">Physical and Health Education:Health Education  </a><br/>
          
</td>
<td></td>
</tr></table></td></tr>


<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="p31mathsDesPr1c" style="DISPLAY:none " align="left"><div class="youtube" id="CNMyh5OyfGE" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p31dStatisticsPr1c" style="DISPLAY:none " align="left"><div class="youtube" id="UlvmhKaOtbM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p31dAlgebraPr1c" style="DISPLAY:none " align="left"><div class="youtube" id="_bwmLfKXTsY" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/><br/><div class="youtube" id="0UNunJOsIFM" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div><br/><br/> <div class="youtube" id="RVYwunbpMHA" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div>     </div>
</td> 
</tr></table><td></td></tr>
                </table></html:form></div>



<div id="History3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions29" method ="Post" enctype="multipart/form-data" onsubmit="return copySub29();">							 
											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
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
                                     <td align="left"><a href="javascript:copySub29();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs1.gif" /><h2><font color="blue">Primary 2 Physical Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:hide('p3dMultTec411ss');javascript:hide('p3dMultTec311ss');javascript:hide('p3dMultTec211ss');javascript:show('p3dMultTec111ss');javascript:hide('p3dSubTec111ss');">Fundamentals Of Social Studies: Physical Environment</a><br/>
           <a href="javascript:hide('p3dMultTec411ss');javascript:hide('p3dMultTec311ss');javascript:hide('p3dMultTec211ss');javascript:hide('p3dMultTec111ss');javascript:show('p3dSubTec111ss');">Family As The Basic Unit Of Society: Foods We Eat in our Culture as Family Members </a><br/>
		              <a href="javascript:hide('p3dMultTec411ss');javascript:hide('p3dMultTec311ss');javascript:show('p3dMultTec211ss');javascript:hide('p3dMultTec111ss');javascript:hide('p3dSubTec111ss');">Family As The Basic Unit Of Society: Importance of these Foods to our Growth </a><br/>
           <a href="javascript:hide('p3dMultTec411ss');javascript:show('p3dMultTec311ss');javascript:hide('p3dMultTec211ss');javascript:hide('p3dMultTec111ss');javascript:hide('p3dSubTec111ss');">Culture And Basic Values: Greetings and Respect to Elders in our Culture </a><br/>
		              <a href="javascript:show('p3dMultTec411ss');javascript:hide('p3dMultTec311ss');javascript:hide('p3dMultTec211ss');javascript:hide('p3dMultTec111ss');javascript:hide('p3dSubTec111ss');">Social And Health Issues: Keeping our Environment Clean </a><br/>


 </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="p3dMultTec111ss" style="DISPLAY:none " align="left"><div class="youtube" id="ByLXZCP4ixc" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p3dSubTec111ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p3dSubTec211ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p3dSubTec311ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>
<div id ="p3dSubTec411ss" style="DISPLAY:none " align="left"><div class="youtube" id="wMOpMka6PJI" data-params="modestbranding=1&showinfo=0&controls=0&vq=hd720" style="width: 500px; height: 281px;"></div></div>

    </td> 

</tr></table><td></td></tr> 
                </table></html:form></div>
                 <div>
                           

                                     <%-- tr> 
                              <td></td><td>Mental Maths Coaching</td>
                              <td colspan="2">  <a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/mentalhome"><img src="http://applications.oes.com.ng/flash/mental.jpg" ></a> 
                                                       </td>
                                     </tr --%> 
</div>


</div>          </td>
                                <td><div id="topics" style="DISPLAY:none"></div>
          </td></tr>
         <tr>
    <td width="4%"><div id="agri" style="DISPLAY:none">No Syllabus Content Yet</div></td>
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

		&copy; 2015.</span>

		<span class="right">Powered By: <a href="http://hremsoft.com">Hremsoft OES Limited </a>		</span>

		<div class="clearer"></div>


	</div></td>
                          </tr>
            </table>
		                      </div>
                          
                          
                          <tr>
                            <td colspan="3"></td>
                          </tr>
		      </table>
	
	 </td></tr>
  </div>
<div>
               <table>
		        
         
                  
</c:if>
<script type="text/javascript" src="https://code.jquery.com/jquery-2.1.1.min.js"></script>
<script type="text/javascript" src="<%= request.getContextPath() %>/html/common/js/materialize.min.js"></script>
   

<script>
     $(document).ready(function() {
        $('select').material_select();
    });
  </script>


<script language="JavaScript" type="text/javascript">

function showDiv2(){

var subj1 = document.getElementById('umeclass').value;
alert("subj1 "+subj1);

if(subj1 == 'Nur'){

show(subj1);hide('Pri1');hide('Pri2');hide('Pri3');

}

if(subj1 == 'Pri1'){

show(subj1);hide('Nur');hide('Pri2');hide('Pri3');

}

if(subj1 == 'Pri2'){

show(subj1);hide('Pri1');hide('Pri3');hide('Nur');

}
if(subj1 == 'Pri3'){

show(subj1);hide('Pri1');hide('Pri2');hide('Nur');

}



} 


$(document).ready(function() {
    $('select').material_select();
     $('#umesubject1').on('change', function(e) {



var subj = $(this).val();
if(subj == 'Mathematics1'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('English1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'English1'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Chemistry1'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Physics1'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Biology1'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Economics1'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Commerce1'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}
if(subj == 'History1'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');

}


  });
});

$(document).ready(function() {
    $('select').material_select();
     $('#umesubject4').on('change', function(e) {



var subj = $(this).val();
if(subj == 'Mathematics2'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('English1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics1');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'English2'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English1');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Chemistry2'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry1');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Physics2'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics1');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Biology2'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology1');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Economics2'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics1');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Commerce2'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce1');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}
if(subj == 'History2'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History1');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');

}

 });
});

$(document).ready(function() {
    $('select').material_select();
     $('#umesubject3').on('change', function(e) {



var subj = $(this).val();

if(subj == 'Mathematics3'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('English1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics1');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics2');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'English3'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English1');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English2');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Chemistry3'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry1');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry2');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Physics3'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics1');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics2');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Biology3'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology1');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology2');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Economics3'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics1');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics2');hide('Commerce3');hide('History3');
}

if(subj == 'Commerce3'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce1');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce2');hide('History3');
}
if(subj == 'History3'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History1');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History2');

}

 });
});


$(document).ready(function() {
    $('select').material_select();
     $('#umesubject').on('change', function(e) {



var subj = $(this).val();

if(subj == 'Mathematics'){

show(subj);hide('English');hide('Physics');hide('Chemistry');hide('Mathematics1');hide('English1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');

}


if(subj == 'English'){

show(subj);hide('Mathematics');hide('Physics');hide('Chemistry');hide('Mathematics1');hide('English1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Chemistry'){

show(subj);hide('English');hide('Mathematics');hide('Physics');
hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}

if(subj == 'Physics'){

show(subj);hide('English');hide('Mathematics');hide('Chemistry');
hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');
}



 });
});


 
function validateFormOnSubmit(theForm) {

document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions?method=execute"
document.forms[0].submit();

  return true;
} 


function copySub1() {
                     document.getElementById ("umesubject").value  = 'Mathematics';

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[1].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions1?method=execute"
document.forms[1].submit(); 
return true;
}

function copySub2() {
                   document.getElementById ("umesubject").value  = 'English';


			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[2].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions2?method=execute"
document.forms[2].submit(); 
return true;
}function copySub3() {
                     document.getElementById ("umesubject").value  = 'Sensorial';

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[3].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions3?method=execute"
document.forms[3].submit(); 
return true;
}function copySub4() {
                     document.getElementById ("umesubject").value  = 'Culture';
                     

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[4].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions4?method=execute"
document.forms[4].submit(); 
return true;
}
function copySub5() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[5].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions5?method=execute"
document.forms[5].submit(); 
}
return true;
}function copySub6() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[6].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions6?method=execute"
document.forms[6].submit(); 
}
return true;
}function copySub7() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[7].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions7?method=execute"
document.forms[7].submit(); 
}
return true;
}function copySub8() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[8].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions8?method=execute"
document.forms[8].submit(); 
}
return true;
}function copySub9() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[9].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions9?method=execute"
document.forms[9].submit(); 
}
return true;
}function copySub10() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[10].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions10?method=execute"
document.forms[10].submit(); 
}
return true;
}function copySub11() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[11].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions11?method=execute"
document.forms[11].submit(); 
}
return true;
}function copySub12() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[12].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions12?method=execute"
document.forms[12].submit(); 
}
return true;
}
function copySub13() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[13].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions13?method=execute"
document.forms[13].submit(); 
}return true;
}
function copySub14() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {
                          alert('Please enter the Above'); return false; 


			  document.getElementById ("umesubject3").value= document.getElementById ("umesubject4").value;
                    
document.forms[14].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/sortquestions?method=execute"
document.forms[14].submit(); 
}return true;
}
function copySub15() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[15].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions15?method=execute"
document.forms[15].submit(); 
}return true;
}

function copySub16() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[16].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions16?method=execute"
document.forms[16].submit(); 
}return true;
}

function copySub17() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[17].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions17?method=execute"
document.forms[17].submit(); 
}return true;
}

function copySub18() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[18].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions18?method=execute"
document.forms[18].submit(); 
}return true;
}

function copySub19() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[19].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions19?method=execute"
document.forms[19].submit(); 
}return true;
}
function copySub20() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[20].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions20?method=execute"
document.forms[20].submit(); 
}return true;
}
function copySub21() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[21].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions21?method=execute"
document.forms[21].submit(); 
}return true;
}

function copySub22() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[22].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions22?method=execute"
document.forms[22].submit(); 
}return true;
}

function copySub23() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[23].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions22?method=execute"
document.forms[23].submit(); 
}return true;
}

function copySub24() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[24].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions22?method=execute"
document.forms[24].submit(); 
}return true;
}

function copySub25() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[25].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions22?method=execute"
document.forms[25].submit(); 
}return true;
}

function copySub26() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[26].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions22?method=execute"
document.forms[26].submit(); 
}return true;
}


function copySub27() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[27].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions22?method=execute"
document.forms[27].submit(); 
}return true;
}

function copySub28() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[28].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions22?method=execute"
document.forms[28].submit(); 
}return true;
}



function copySub30() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[29].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions22?method=execute"
document.forms[29].submit(); 
}return true;
}

function copySub30() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[30].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions22?method=execute"
document.forms[30].submit(); 
}return true;
}




 




"use strict";
function r(f){/in/.test(document.readyState)?setTimeout('r('+f+')',9):f()}
r(function(){
    if(!document.getElementsByClassName) {
        // IE8 support
        var getElementsByClassName = function(node, classname) {
            var a = [];
            var re = new RegExp('(^| )'+classname+'( |$)');
            var els = node.getElementsByTagName("*");
            for(var i=0,j=els.length; i<j; i++)
                if(re.test(els[i].className))a.push(els[i]);
            return a;
        }
        var videos = getElementsByClassName(document.body,"youtube");
    }
    else {
        var videos = document.getElementsByClassName("youtube");
    }

    var nb_videos = videos.length; 
    for (var i=0; i<nb_videos; i++) {
        // Based on the YouTube ID, we can easily find the thumbnail image
        videos[i].style.backgroundImage = 'url(http://i.ytimg.com/vi/' + videos[i].id + '/sddefault.jpg)';

        // Overlay the Play icon to make it look like a video player
        var play = document.createElement("div");
        play.setAttribute("class","play");
        videos[i].appendChild(play);

        videos[i].onclick = function() {
            // Create an iFrame with autoplay set to true
            var iframe = document.createElement("iframe");
            var iframe_url = "https://www.youtube.com/embed/" + this.id + "?autoplay=1&autohide=1&rel=0";
            if (this.getAttribute("data-params")) iframe_url+='&'+this.getAttribute("data-params");
            iframe.setAttribute("src",iframe_url);
            iframe.setAttribute("frameborder",'0');

            // The height and width of the iFrame should be the same as parent
            iframe.style.width  = this.style.width;
            iframe.style.height = this.style.height;

            // Replace the YouTube thumbnail with YouTube Player
            this.parentNode.replaceChild(iframe, this);
        }
    }
});

$(document).ready(function(){
    // the "href" attribute of .modal-trigger must specify the modal ID that wants to be triggered
    $('.modal-trigger').leanModal();
  });

</script>



  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>

</html>





                   