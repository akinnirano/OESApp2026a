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
    Iterator it34 = null;
    Iterator it35 = null;
    Iterator it36 = null;
Iterator it37 = null;
    Iterator it38 = null;
Iterator it39 = null;
    Iterator it40 = null;
    Iterator it41 = null;
    Iterator it42 = null;
    Iterator it43 = null;
    Iterator it44 = null;
    Iterator it45 = null;



   FrameworkGeneralLearningLoginLogic123 report2 = new FrameworkGeneralLearningLoginLogic123();

Collection allSecEn1= report2.getAllWaecEnglishLessons();
Collection allSecEn2 = report2.getAllWaecEnglish2Lessons();
Collection allSecEn3 = report2.getAllWaecEnglish3Lessons();

Collection allSecC1 = report2.getAllWaecChemistryLessons();
Collection allSecC2 = report2.getAllWaecChemistry2Lessons();
Collection allSecC3 = report2.getAllWaecChemistry3Lessons();

Collection allSecM1= report2.getAllWaecMathematicsLessons();
Collection allSecM2= report2.getAllWaecMathematics2Lessons();
Collection allSecM3= report2.getAllWaecMathematics3Lessons();

Collection allSecCo1 = report2.getAllWaecCommerceLessons();
Collection allSecCo2 = report2.getAllWaecCommerce2Lessons();
Collection allSecCo3 = report2.getAllWaecCommerce3Lessons();


Collection allSecBo1 = report2.getAllWaecBiologyLessons();
Collection allSecBo2 = report2.getAllWaecBiology2Lessons();
Collection allSecBo3 = report2.getAllWaecBiology3Lessons();


Collection allSecP1 = report2.getAllWaecPhysicsLessons();
Collection allSecP2 = report2.getAllWaecPhysics2Lessons();
Collection allSecP3 = report2.getAllWaecPhysics3Lessons();

Collection allSecEc1 = report2.getAllWaecEconomicsLessons();
Collection allSecEc2 = report2.getAllWaecEconomics2Lessons();
Collection allSecEc3 = report2.getAllWaecEconomics3Lessons();

Collection allSecGo1 = report2.getAllWaecGovernmentLessons();
Collection allSecGo2 = report2.getAllWaecGovernment2Lessons();
Collection allSecGo3 = report2.getAllWaecGovernment3Lessons();

Collection allSecAg1 = report2.getAllWaecAgricultureLessons();
Collection allSecAg2 = report2.getAllWaecAgriculture2Lessons();
Collection allSecAg3 = report2.getAllWaecAgriculture3Lessons();

Collection allSecGe1 = report2.getAllWaecGeographyLessons();
Collection allSecGe2 = report2.getAllWaecGeography2Lessons();
Collection allSecGe3 = report2.getAllWaecGeography3Lessons();


Collection allSecAcc1 = report2.getAllWaecAccountLessons();
Collection allSecAcc2 = report2.getAllWaecAccount2Lessons();
Collection allSecAcc3 = report2.getAllWaecAccount3Lessons();


Collection allSecLit1 = report2.getAllWaecLiteratureLessons();
Collection allSecLit2 = report2.getAllWaecLiterature2Lessons();
Collection allSecLit3 = report2.getAllWaecLiterature3Lessons();

 
Collection allSecComput1 = report2.getAllWComputerExams();  
Collection allSecComput2 = report2.getAllWComputer2Exams(); 
Collection allSecComput3 = report2.getAllWComputer3Exams(); 

Collection allSecHis1 = report2.getAllWaecHistoryLessons();
Collection allSecHis2 = report2.getAllWaecHistory2Lessons();
Collection allSecHis3 = report2.getAllWaecHistory3Lessons();


Collection allSecCivil1 = report2.getAllWaecCivilExams();
Collection allSecCivil2 = report2.getAllWaecCivil2Exams();
Collection allSecCivil3 = report2.getAllWaecCivil3Exams();


    
if (null != allSecM1){
             it1 = allSecM1.iterator();
       }
     if (null != allSecM2){
             it2 = allSecM2.iterator();
       }
      if (null != allSecM3){
             it3 = allSecM3.iterator();
       } 
 

if (null != allSecEn1){
             it4 = allSecEn1.iterator();
       }
     if (null != allSecEn2){
             it5 = allSecEn2.iterator();
       }
      if (null != allSecEn3){
             it6 = allSecEn3.iterator();
       } 


    if (null != allSecC1){
             it7 = allSecC1.iterator();
       }
     if (null != allSecC2){
             it8 = allSecC2.iterator();
       }
      if (null != allSecC3){
             it9 = allSecC3.iterator();
       }

 if (null != allSecP1){
             it10 = allSecP1.iterator();
       }
     if (null != allSecP1){
             it11 = allSecP2.iterator();
       }
      if (null != allSecP3){
             it12 = allSecP3.iterator();
       }


 if (null != allSecBo1){
             it13 = allSecBo1.iterator();
       }
     if (null != allSecBo2){
             it14 = allSecBo2.iterator();
       }
      if (null != allSecBo3){
             it15 = allSecBo3.iterator();
       }

if (null != allSecGe1){
             it16 = allSecGe1.iterator();
       }
     if (null != allSecGe2){
             it17 = allSecGe2.iterator();
       }
      if (null != allSecGe3){
             it18 = allSecGe3.iterator();
       }


 if (null != allSecHis1){
             it19 = allSecHis1.iterator();
       }
     if (null != allSecHis2){
             it20 = allSecHis2.iterator();
       }
      if (null != allSecHis3){
             it21 = allSecHis3.iterator();
       }

   if (null != allSecEc1){
             it22 = allSecEc1.iterator();
       }
     if (null != allSecEc2){
             it23 = allSecEc2.iterator();
       }
      if (null != allSecEc3){
             it24 = allSecEc3.iterator();
       } 

 if (null != allSecCo1){
             it25 = allSecCo1.iterator();
       }
     if (null != allSecCo2){
             it26 = allSecCo2.iterator();
       }
      if (null != allSecCo3){
             it27 = allSecCo3.iterator();
       } 

 if (null != allSecGo1){
             it28 = allSecGo1.iterator();
       }
     if (null != allSecGo2){
             it29 = allSecGo2.iterator();
       }
      if (null != allSecGo3){
             it30 = allSecGo3.iterator();
       } 



if (null != allSecAcc1){
             it31 = allSecAcc1.iterator();
       }
     if (null != allSecAcc2){
             it32 = allSecAcc2.iterator();
       }
      if (null != allSecAcc3){
             it33 = allSecAcc3.iterator();
       }

   if (null != allSecAg1){
             it34 = allSecAg1.iterator();
       }
     if (null != allSecAg2){
             it35 = allSecAg2.iterator();
       }
      if (null != allSecAg3){
             it36 = allSecAg3.iterator();
       } 

 if (null != allSecLit1){
             it37 = allSecLit1.iterator();
       }
     if (null != allSecLit2){
             it38 = allSecLit2.iterator();
       }
      if (null != allSecLit3){
             it39 = allSecLit3.iterator();
       } 

 if (null != allSecCivil1){
             it40 = allSecCivil1.iterator();
       }
     if (null != allSecCivil2){
             it41 = allSecCivil2.iterator();
       }
      if (null != allSecCivil3){
             it42 = allSecCivil3.iterator();
       } 

 if (null != allSecComput1){
             it43 = allSecComput1.iterator();
       }
     if (null != allSecComput2){
             it44 = allSecComput2.iterator();
       }
      if (null != allSecComput3){
             it45 = allSecComput3.iterator();
       } 


           session1.setAttribute("hometype", "olevel");
    UsersTO userP = (UsersTO)session1.getAttribute("pk");


%>




<div class="outer-container" align="center">

<div class="inner-container">

  

	

	
	<br/><br/>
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
        Welcome to Senior Secondary School (SSS) Study Screen for Senior Secondary School Module Home . </td> <td width="40%">&nbsp;</td>
                          </tr></table></td>
                      
                          </tr>


       

                          <tr  align="left">
                            <td width="2%">  <a class="waves-effect waves-light btn modal-trigger white" href="#modal5"><font color="orange">Game Room</font></a>
</td>
                          <td><span></span></td>
                            <td width="98%" colnspan="3"> </td></tr>
                         
                  
                                                   <div>

		                   </tr>
		               <tr>
                            <td colspan="3"><!-- Modal Trigger -->

  <!-- Modal Structure -->
  <div id="modal5" class="modal">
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
               <table align="left"  class="responsive-table card orange-grey lighten-4">
		          <td width="970"><tr align="right"><td width="985"><div align="center">
                        <html:form action="newcgfnspostutme/specifyquestions"><table width="973" align="center" >
<table width="100%" border="0" class="responsive-table card orange-grey lighten-4" align="center" >

    <td><a href="javascript:show('ss1');hide('ss2');hide('ss3');"><img src="<%= request.getContextPath() %>/html/images/sss1.jpg"  width="250" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:hide('ss1');show('ss2');hide('ss3');"><img src="<%= request.getContextPath() %>/html/images/sss2.jpg" width="250" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:hide('ss1');hide('ss2');show('ss3');"><img src="<%= request.getContextPath() %>/html/images/sss3.jpg" width="250" /></a></td>
  </tr> 
</table>
<%-- table width="943"  align="left" > 
                          <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Class Level </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umeclass" onclick="showDiv1();" >
                                                  <html:option value="">--Choose a class--</html:option>
                                                  <html:option value="ss1">Senior Secondary School Class 1</html:option>
                                                  <html:option value="ss2">Senior Secondary School Class 2</html:option>
                                                  <html:option value="ss3">Senior Secondary School Class 3</html:option>
                                          
                            </html:select></td>
                        </tr></table --%>

         <div id="ss1" style="DISPLAY:none"> <table width="943"  align="left" > 
                          <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum Subject </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject1" onclick="showClass1();" >
                                                  <html:option value="">--Choose a Subject For SS1--</html:option>
                                                       <html:option value="Mathematics1">Mathematics</html:option>
                                                  <html:option value="English1">English</html:option>
                                                  <html:option value="Chemistry1">Chemistry</html:option>
                                                  <html:option value="Physics1">Physics</html:option>
                                                  <html:option value="Biology1">Biology</html:option>
                                                  <html:option value="Geography1">Geography</html:option>
                                                  <html:option value="History1">History</html:option>
                                                  <html:option value="Economics1">Economics</html:option>
                                                   <html:option value="Commerce1">Commerce</html:option>
                                                  <html:option value="Government1">Government</html:option>
                                                  <html:option value="Account1">Accounting</html:option>
                                                  <html:option value="Agriculture1">Agriculture Science</html:option>
                                                   <html:option value="Literature1">Literature in English</html:option>
                                                  <html:option value="Civic1">Civic Education</html:option>
                                                  <html:option value="Computer1">Computer Studies</html:option>
                                                 

                                                  
                            </html:select></td>
                        </tr> </table></div>
<div>&nbsp;</div>
  <div>&nbsp;</div>
                          
	  <div id="ss2" style="DISPLAY:none">
                        <table width="943"  align="left" >    <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Subject </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject4" onclick="showClass2();" >
                                                  <html:option value="">--Choose a Subject for SS2--</html:option>
                                                       <html:option value="Mathematics2">Mathematics</html:option>
                                                  <html:option value="English2">English</html:option>
                                                  <html:option value="Chemistry2">Chemistry</html:option>
                                                  <html:option value="Physics2">Physics</html:option>
                                                  <html:option value="Biology2">Biology</html:option>
                                                  <html:option value="Geography2">Geography</html:option>
                                                  <html:option value="History2">History</html:option>
                                                  <html:option value="Economics2">Economics</html:option>
                                                   <html:option value="Commerce2">Commerce</html:option>
                                                  <html:option value="Government2">Government</html:option>
                                                  <html:option value="Account2">Accounting</html:option>
                                                  <html:option value="Agriculture2">Agriculture Science</html:option>
                                                   <html:option value="Literature2">Literature in English</html:option>
                                                  <html:option value="Civic2">Civic Education</html:option>
                                                  <html:option value="Computer2">Computer Studies</html:option>

                                                 

                                                  
                            </html:select></td>
                        </tr></table> </div>


	  <div id="ss3" style="DISPLAY:none">
                        <table width="943"  align="left" >    <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Subject </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject3" onclick="showClass3();" >
                                                  <html:option value="">--Choose a Subject for SS3--</html:option>
                                                  <html:option value="Mathematics3">Mathematics</html:option>
                                                  <html:option value="English3">English</html:option>
                                                  <html:option value="Chemistry3">Chemistry</html:option>
                                                  <html:option value="Physics3">Physics</html:option>
                                                  <html:option value="Biology3">Biology</html:option>
                                                  <html:option value="Geography3">Geography</html:option>
                                                  <html:option value="History3">History</html:option>
                                                  <html:option value="Economics3">Economics</html:option>
                                                   <html:option value="Commerce3">Commerce</html:option>
                                                  <html:option value="Government3">Government</html:option>
                                                  <html:option value="Account3">Accounting</html:option>
                                                  <html:option value="Agriculture3">Agriculture Science</html:option>
                                                   <html:option value="Literature3">Literature in English</html:option>
                                                  <html:option value="Civic3">Civic Education</html:option>
                                                  <html:option value="Computer3">Computer Studies</html:option>

                                                 

                                                  
                            </html:select></td>
                        </tr></table> </div>
<div>&nbsp;</div>
  <div>&nbsp;</div>			
                          <tr>
                            <td colspan="3" align="left" valign="top"><table width="948" border="0">
                             
                             

                              <tr>
                                <td>&nbsp;</td>
                                <td><!-- input type="radio" name="group1" value="Year"  onclick="hide('optiondrop');show('year');return true; " id="y">  Solve by Year  --></td>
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
                           

    <div id="Mathematics1" style="DISPLAY:none"> 
									    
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
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Mathematics Classrooms on OES For O'Level for SS 1</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('1mathsss01');hide('1mathsss02');hide('1mathsss03');hide('1mathsss04');hide('1mathsss05');hide('1mathsss05');hide('1mathsss06');hide('1mathsss07');hide('1mathsss08');hide('1mathsss09');hide('1mathsss010');hide('1mathsss011');hide('1mathsss012');"> SSS - CUR:Mathematics:Number and Numeration:Number Base System  </a><br/>



<a href="#" onClick="hide('1mathsss01');show('1mathsss02');hide('1mathsss03');hide('1mathsss04');hide('1mathsss05');hide('1mathsss05');hide('1mathsss06');hide('1mathsss07');hide('1mathsss08');hide('1mathsss09');hide('1mathsss010');hide('1mathsss011');hide('1mathsss012');"> SSS - CUR:Mathematics:Number and Numeration:Modular Arithmetic </a><br/>


<a href="#" onClick="hide('1mathsss01');hide('1mathsss02');show('1mathsss03');hide('1mathsss04');hide('1mathsss05');hide('1mathsss05');hide('1mathsss06');hide('1mathsss07');hide('1mathsss08');hide('1mathsss09');hide('1mathsss010');hide('1mathsss011');hide('1mathsss012');"> SSS - CUR:Mathematics:Number and Numeration:Logarithms</a><br/>


<a href="#" onClick="hide('1mathsss01');hide('1mathsss02');hide('1mathsss03');show('1mathsss04');hide('1mathsss05');hide('1mathsss05');hide('1mathsss06');hide('1mathsss07');hide('1mathsss08');hide('1mathsss09');hide('1mathsss010');hide('1mathsss011');hide('1mathsss012');"> SSS - CUR:Mathematics:Number and Numeration:Sets </a><br/>


<a href="#" onClick="hide('1mathsss01');hide('1mathsss02');hide('1mathsss03');hide('1mathsss04');show('1mathsss05');hide('1mathsss05');hide('1mathsss06');hide('1mathsss07');hide('1mathsss08');hide('1mathsss09');hide('1mathsss010');hide('1mathsss011');hide('1mathsss012');"> SSS - CUR:Mathematics:Algebraic Process:Simple Equations and Variations</a><br/>


<a href="#" onClick="hide('1mathsss01');hide('1mathsss02');hide('1mathsss03');hide('1mathsss04');hide('1mathsss05');hide('1mathsss05');show('1mathsss06');hide('1mathsss07');hide('1mathsss08');hide('1mathsss09');hide('1mathsss010');hide('1mathsss011');hide('1mathsss012');"> SSS - CUR:Mathematics:Algebraic Process:Quadratic Equation</a><br/>



<a href="#" onClick="hide('1mathsss01');hide('1mathsss02');hide('1mathsss03');hide('1mathsss04');hide('1mathsss05');hide('1mathsss05');hide('1mathsss06');show('1mathsss07');hide('1mathsss08');hide('1mathsss09');hide('1mathsss010');hide('1mathsss011');hide('1mathsss012');"> SSS - CUR:Mathematics:Algebraic Process:Logical Reasoning </a><br/>


<a href="#" onClick="hide('1mathsss01');hide('1mathsss02');hide('1mathsss03');hide('1mathsss04');hide('1mathsss05');hide('1mathsss05');hide('1mathsss06');hide('1mathsss07');show('1mathsss08');hide('1mathsss09');hide('1mathsss010');hide('1mathsss011');hide('1mathsss012');"> SSS - CUR:Mathematics:Geometry:Constructions </a><br/>



<a href="#" onClick="hide('1mathsss01');hide('1mathsss02');hide('1mathsss03');hide('1mathsss04');hide('1mathsss05');hide('1mathsss05');hide('1mathsss06');hide('1mathsss07');hide('1mathsss08');show('1mathsss09');hide('1mathsss010');hide('1mathsss011');hide('1mathsss012');"> SSS - CUR:Mathematics:Geometry:Proofs of Some Basic equations </a><br/>



<a href="#" onClick="hide('1mathsss01');hide('1mathsss02');hide('1mathsss03');hide('1mathsss04');hide('1mathsss05');hide('1mathsss05');hide('1mathsss06');hide('1mathsss07');hide('1mathsss08');hide('1mathsss09');show('1mathsss010');hide('1mathsss011');hide('1mathsss012');"> SSS - CUR:Mathematics:Geometry:Trigonometric Ratios </a><br/>

<a href="#" onClick="hide('1mathsss01');hide('1mathsss02');hide('1mathsss03');hide('1mathsss04');hide('1mathsss05');hide('1mathsss05');hide('1mathsss06');hide('1mathsss07');hide('1mathsss08');hide('1mathsss09');hide('1mathsss010');show('1mathsss011');hide('1mathsss012');"> SSS - CUR:Mathematics:Geometry:Mensuration </a><br/>


<a href="#" onClick="hide('1mathsss01');hide('1mathsss02');hide('1mathsss03');hide('1mathsss04');hide('1mathsss05');hide('1mathsss05');hide('1mathsss06');hide('1mathsss07');hide('1mathsss08');hide('1mathsss09');hide('1mathsss010');hide('1mathsss011');show('1mathsss012');"> SSS - CUR:Mathematics:Statistics: Data Presentation  </a><br/>







</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="1mathsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="1mathsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="1mathsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="1mathsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="1mathsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="1mathsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="1mathsss07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="1mathsss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="1mathsss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="1mathsss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="1mathsss011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>

<div id="1mathsss012" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>

        </tr>



                </table></html:form></div>

 <div id="English1" style="DISPLAY:none"> 
<html:form action ="newcgfnspostutme/specifyquestions2" method ="Post" enctype="multipart/form-data" onsubmit="return copySub2();">

											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it4.hasNext(); ){    
                                    
                                    LessonsTO lessons2 = (LessonsTO)it4.next();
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
								  
								  
								  
								    
 <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For O'Level SS 1</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('1egsss01');hide('1egsss02');hide('1egsss03');hide('1egsss04');">SSS - CUR :English: Vocabulary Development: Vocabulary  </a><br/>

<a href="#" onClick="hide('2egsss01');show('2egsss02');hide('1egsss03');hide('1egsss04');">SSS - CUR :English:Reading Comprehension: Comprehension</a><br/>
<a href="#" onClick="hide('2egsss01');hide('2egsss02');show('1egsss03');hide('1egsss04');">SSS - CUR :English:Grammar:Adjectives and Verbs</a><br/>
<a href="#" onClick="hide('2egsss01');hide('2egsss02');hide('1egsss03');show('1egsss04');">SSS - CUR :English:Grammar:Tense form and Adverbs</a><br/></td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="1egsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="1egsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="1egsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="1egsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
        </tr>
								  
								  
                </table></html:form></div>
<div id="Chemistry1" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions3" method ="Post" enctype="multipart/form-data" onsubmit="return copySub3();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it7.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO3 = (LessonsTO)it7.next();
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
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Chemistry Classrooms on OES For O'Level for SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('1ckmistsss01');hide('1ckmistsss02');hide('1ckmistsss03');hide('1ckmistsss04');hide('1ckmistsss05');hide('1ckmistsss06');hide('1ckmistsss07');hide('1ckmistsss08');hide('1ckmistsss09');hide('1ckmistsss010');"> SSS - CUR Chemistry:Chemistry And Industry:Chemical Industries</a><br/>


<a href="#" onClick="hide('1ckmistsss01');show('1ckmistsss02');hide('1ckmistsss03');hide('1ckmistsss04');hide('1ckmistsss05');hide('1ckmistsss06');hide('1ckmistsss07');hide('1ckmistsss08');hide('1ckmistsss09');hide('1ckmistsss010');"> SSS - CUR Chemistry:The Chemical World:Introduction to Chemistry  </a><br/>


<a href="#" onClick="hide('1ckmistsss01');hide('1ckmistsss02');show('1ckmistsss03');hide('1ckmistsss04');hide('1ckmistsss05');hide('1ckmistsss06');hide('1ckmistsss07');hide('1ckmistsss08');hide('1ckmistsss09');hide('1ckmistsss010');">  SSS - CUR Chemistry:The Chemical World:Particulate Nature of Matter</a><br/>


<a href="#" onClick="hide('1ckmistsss01');hide('1ckmistsss02');hide('1ckmistsss03');show('1ckmistsss04');hide('1ckmistsss05');hide('1ckmistsss06');hide('1ckmistsss07');hide('1ckmistsss08');hide('1ckmistsss09');hide('1ckmistsss010');"> SSS - CUR Chemistry:The Chemical World:Symbols, Formulae and Equations  </a><br/>


<a href="#" onClick="hide('1ckmistsss01');hide('1ckmistsss02');hide('1ckmistsss03');hide('1ckmistsss04');show('1ckmistsss05');hide('1ckmistsss06');hide('1ckmistsss07');hide('1ckmistsss08');hide('1ckmistsss09');hide('1ckmistsss010');"> SSS - CUR Chemistry:The Chemical World:Chemical Combination </a><br/>


<a href="#" onClick="hide('1ckmistsss01');hide('1ckmistsss02');hide('1ckmistsss03');hide('1ckmistsss04');hide('1ckmistsss05');show('1ckmistsss06');hide('1ckmistsss07');hide('1ckmistsss08');hide('1ckmistsss09');hide('1ckmistsss010');"> SSS - CUR Chemistry:The Chemical World:Gas Laws </a><br/>

<a href="#" onClick="hide('1ckmistsss01');hide('1ckmistsss02');hide('1ckmistsss03');hide('1ckmistsss04');hide('1ckmistsss05');hide('1ckmistsss06');show('1ckmistsss07');hide('1ckmistsss08');hide('1ckmistsss09');hide('1ckmistsss010');"> SSS - CUR Chemistry:Chemistry And Environment:Standard Separation Techniques for Mixtures </a><br/>


<a href="#" onClick="hide('1ckmistsss01');hide('1ckmistsss02');hide('1ckmistsss03');hide('1ckmistsss04');hide('1ckmistsss05');hide('1ckmistsss06');hide('1ckmistsss07');show('1ckmistsss08');hide('1ckmistsss09');hide('1ckmistsss010');"> SSS - CUR Chemistry:Chemistry And Environment:Acids, Bases and Salts </a><br/>


<a href="#" onClick="hide('1ckmistsss01');hide('1ckmistsss02');hide('1ckmistsss03');hide('1ckmistsss04');hide('1ckmistsss05');hide('1ckmistsss06');show('1ckmistsss07');hide('1ckmistsss08');show('1ckmistsss09');hide('1ckmistsss010');"> SSS - CUR Chemistry:Chemistry And Environment:Water </a><br/>


<a href="#" onClick="hide('1ckmistsss01');hide('1ckmistsss02');hide('1ckmistsss03');hide('1ckmistsss04');hide('1ckmistsss05');hide('1ckmistsss06');hide('1ckmistsss07');hide('1ckmistsss08');hide('1ckmistsss09');show('1ckmistsss010');"> SSS - CUR Chemistry:The Chemistry Of Life: Carbon and its Compounds </a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="1ckmistsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="1ckmistsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="1ckmistsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="1ckmistsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="1ckmistsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="1ckmistsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="1ckmistsss07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="1ckmistsss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="1ckmistsss09" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="1ckmistsss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

</td>        </tr>   		  
								  
                </table></html:form></div>

<div id="Physics1" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions4" method ="Post" enctype="multipart/form-data" onsubmit="return copySub4();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />
 

                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it10.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO4 = (LessonsTO)it10.next();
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

	  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Chemistry Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="http://www.rsc.org/learn-chemistry/resource/res00001534/chemical-tests#!cmpid=CMP00005894">More About O'Level Chemistry. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('sss1physics01');hide('sss1physics02');hide('sss1physics03');hide('sss1physics04');hide('sss1physics05');hide('sss1physics06');hide('sss1physics07');hide('sss1physics08');hide('sss1physics09');hide('sss1physics010');hide('sss1physics011');hide('sss1physics012');hide('sss1physics013');hide('sss1physics014');hide('sss1physics015');"> SSS - CUR :Physics :Interaction Of Matter, Space And Time: Fundamentals and Derive`Quantities and Units </a><br/>
				  
		
<a href="#" onClick="hide('sss1physics01');show('sss1physics02');hide('sss1physics03');hide('sss1physics04');hide('sss1physics05');hide('sss1physics06');hide('sss1physics07');hide('sss1physics08');hide('sss1physics09');hide('sss1physics010');hide('sss1physics011');hide('sss1physics012');hide('sss1physics013');hide('sss1physics014');hide('sss1physics015');">  SSS - CUR :Physics :Interaction Of Matter, Space And Time: Position, Distance and Displacement</a><br/>


<a href="#" onClick="hide('sss1physics01');hide('sss1physics02');show('sss1physics03');hide('sss1physics04');hide('sss1physics05');hide('sss1physics06');hide('sss1physics07');hide('sss1physics08');hide('sss1physics09');hide('sss1physics010');hide('sss1physics011');hide('sss1physics012');hide('sss1physics013');hide('sss1physics014');hide('sss1physics015');"> SSS - CUR :Physics :Interaction Of Matter, Space And Time: Speed and Velocity, Time and Motion  </a><br/>

<a href="#" onClick="hide('sss1physics01');hide('sss1physics02');hide('sss1physics03');show('sss1physics04');hide('sss1physics05');hide('sss1physics06');hide('sss1physics07');hide('sss1physics08');hide('sss1physics09');hide('sss1physics010');hide('sss1physics011');hide('sss1physics012');hide('sss1physics013');hide('sss1physics014');hide('sss1physics015');"> SSS - CUR :Physics :Interaction Of Matter, Space And Time: Speed and Velocity </a><br/>
<a href="#" onClick="hide('sss1physics01');hide('sss1physics02');hide('sss1physics03');hide('sss1physics04');show('sss1physics05');hide('sss1physics06');hide('sss1physics07');hide('sss1physics08');hide('sss1physics09');hide('sss1physics010');hide('sss1physics011');hide('sss1physics012');hide('sss1physics013');hide('sss1physics014');hide('sss1physics015');">  SSS - CUR :Physics :Interaction Of Matter, Space And Time:Speed and Velocity </a><br/>


<a href="#" onClick="hide('sss1physics01');hide('sss1physics02');hide('sss1physics03');hide('sss1physics04');hide('sss1physics05');show('sss1physics06');hide('sss1physics07');hide('sss1physics08');hide('sss1physics09');hide('sss1physics010');hide('sss1physics011');hide('sss1physics012');hide('sss1physics013');hide('sss1physics014');hide('sss1physics015');"> SSS - CUR :Physics :Conservation Principles: Work, Energy and Power </a><br/>


<a href="#" onClick="hide('sss1physics01');hide('sss1physics02');hide('sss1physics03');hide('sss1physics04');hide('sss1physics05');hide('sss1physics06');show('sss1physics07');hide('sss1physics08');hide('sss1physics09');hide('sss1physics010');hide('sss1physics011');hide('sss1physics012');hide('sss1physics013');hide('sss1physics014');hide('sss1physics015');"> SSS - CUR :Physics :Conservation Principles:  Heat Energy and Electric charges </a><br/>

<a href="#" onClick="hide('sss1physics01');hide('sss1physics02');hide('sss1physics03');hide('sss1physics04');hide('sss1physics05');hide('sss1physics06');hide('sss1physics07');show('sss1physics08');hide('sss1physics09');hide('sss1physics010');hide('sss1physics011');hide('sss1physics012');hide('sss1physics013');hide('sss1physics014');hide('sss1physics015');"> SSS - CUR :Physics :Field At Rest And In Motion: Description and property of Fields </a><br/>


<a href="#" onClick="hide('sss1physics01');hide('sss1physics02');hide('sss1physics03');hide('sss1physics04');hide('sss1physics05');hide('sss1physics06');hide('sss1physics07');hide('sss1physics08');show('sss1physics09');hide('sss1physics010');hide('sss1physics011');hide('sss1physics012');hide('sss1physics013');hide('sss1physics014');hide('sss1physics015');"> SSS - CUR :Physics :Field At Rest And In Motion: Gravitational and Electric field </a><br/>


<a href="#" onClick="hide('sss1physics01');hide('sss1physics02');hide('sss1physics03');hide('sss1physics04');hide('sss1physics05');hide('sss1physics06');hide('sss1physics07');hide('sss1physics08');hide('sss1physics09');show('sss1physics010');hide('sss1physics011');hide('sss1physics012');hide('sss1physics013');hide('sss1physics014');hide('sss1physics015');"> SSS - CUR :Physics :Energy Quantization And Quality Of Matter:  Particulate Nature of Matter </a><br/>


<a href="#" onClick="hide('sss1physics01');hide('sss1physics02');hide('sss1physics03');hide('sss1physics04');hide('sss1physics05');hide('sss1physics06');hide('sss1physics07');hide('sss1physics08');hide('sss1physics09');hide('sss1physics010');show('sss1physics011');hide('sss1physics012');hide('sss1physics013');hide('sss1physics014');hide('sss1physics015');"> SSS - CUR :Physics :Energy Quantization And Quality Of Matter:  Fluids at rest and in motion</a><br/>

<a href="#" onClick="hide('sss1physics01');hide('sss1physics02');hide('sss1physics03');hide('sss1physics04');hide('sss1physics05');hide('sss1physics06');hide('sss1physics07');hide('sss1physics08');hide('sss1physics09');hide('sss1physics010');hide('sss1physics011');show('sss1physics012');hide('sss1physics013');hide('sss1physics014');hide('sss1physics015');"> SSS - CUR :Physics :Energy Quantization And Quality Of Matter:Physics In Technology  </a><br/>


<a href="#" onClick="hide('sss1physics01');hide('sss1physics02');hide('sss1physics03');hide('sss1physics04');hide('sss1physics05');hide('sss1physics06');hide('sss1physics07');hide('sss1physics08');hide('sss1physics09');hide('sss1physics010');hide('sss1physics011');hide('sss1physics012');show('sss1physics013');hide('sss1physics014');hide('sss1physics015');">SSS - CUR :Physics :Physics In Technology: Units of Measurement</a><br/>


<a href="#" onClick="hide('sss1physics01');hide('sss1physics02');hide('sss1physics03');hide('sss1physics04');hide('sss1physics05');hide('sss1physics06');hide('sss1physics07');hide('sss1physics08');hide('sss1physics09');hide('sss1physics010');hide('sss1physics011');hide('sss1physics012');hide('sss1physics013');show('sss1physics014');hide('sss1physics015');"> SSS - CUR :Physics :Physics In Technology:Electrical continuity testing  </a><br/>		  		  
	

<a href="#" onClick="hide('sss1physics01');hide('sss1physics02');hide('sss1physics03');hide('sss1physics04');hide('sss1physics05');hide('sss1physics06');hide('sss1physics07');hide('sss1physics08');hide('sss1physics09');hide('sss1physics010');hide('sss1physics011');hide('sss1physics012');hide('sss1physics013');hide('sss1physics014');show('sss1physics015');">  SSS - CUR :Physics :Physics In Technology: Solar Collector </a><br/>		 



</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="sss1physics01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="d8VWbv4I_js" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
          
         </table></div>
<div id="sss1physics02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Gj6weMW6Dfc" style="width:300px; height: 151px;"></div>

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
<div id="sss1physics03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Sy-sMp8jdPk" style="width:300px; height: 151px;"></div></td> 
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
<div id="sss1physics04" style="display:none"><table width="100%" border="0">           <tr>
             <td><div class="youtube" id="ciVCBeqpiyw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="sss1physics05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="8U33HKEZ6jk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="sss1physics06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="STCrjxxRf-g" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1physics07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>
</td>
           </tr>
         </table></div>
<div id="sss1physics08" style="display:none"><table width="100%" border="0" controls="controls">
           <tr>
             <td> <div class="youtube" id="SbaFYIhWm0c" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
         </table></div>

<div id="sss1physics09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="qE2jH5HtB-s" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 <div id="sss1physics011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="spdE3oxklIg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 	 <div id="sss1physics012" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1physics013" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1physics014" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1physics015" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
		 
</td><td width="47%">
</td>        </tr>

                </table></html:form></div>

<div id="Biology1" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions5" method ="Post" enctype="multipart/form-data" onsubmit="return copySub5();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it13.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO5 = (LessonsTO)it13.next();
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

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Chemistry Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="">More About O'Level Biology. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('sss1biology01');hide('sss1biology02');hide('sss1biology03');hide('sss1biology04');hide('sss1biology05');hide('sss1biology06');hide('sss1biology07');hide('sss1biology08');hide('sss1biology09');hide('sss1biology010');hide('sss1biology011');hide('sss1biology012');hide('sss1biology013');hide('sss1biology014');hide('sss1biology015');hide('sss1biology016');"> SSS - CUR :Biology:Organization Of Life:Recognizing Living Things </a><br/>
				  
		
<a href="#" onClick="hide('sss1biology01');show('sss1biology02');hide('sss1biology03');hide('sss1biology04');hide('sss1biology05');hide('sss1biology06');hide('sss1biology07');hide('sss1biology08');hide('sss1biology09');hide('sss1biology010');hide('sss1biology011');hide('sss1biology012');hide('sss1biology013');hide('sss1biology014');hide('sss1biology015');hide('sss1biology016');"> SSS - CUR :Biology:Organization Of Life:Classification of Living Things 1 Kingdoms </a><br/>

<a href="#" onClick="hide('sss1biology01');hide('sss1biology02');show('sss1biology03');hide('sss1biology04');hide('sss1biology05');hide('sss1biology06');hide('sss1biology07');hide('sss1biology08');hide('sss1biology09');hide('sss1biology010');hide('sss1biology011');hide('sss1biology012');hide('sss1biology013');hide('sss1biology014');hide('sss1biology015');hide('sss1biology016');"> SSS - CUR :Biology:Organization Of Life:The Cell and its Environment </a><br/>

<a href="#" onClick="hide('sss1biology01');hide('sss1biology02');hide('sss1biology03');show('sss1biology04');hide('sss1biology05');hide('sss1biology06');hide('sss1biology07');hide('sss1biology08');hide('sss1biology09');hide('sss1biology010');hide('sss1biology011');hide('sss1biology012');hide('sss1biology013');hide('sss1biology014');hide('sss1biology015');hide('sss1biology016');"> SSS - CUR :Biology:Organization Of Life:Some Properties and 'Functions of the Cell </a><br/>

<a href="#" onClick="hide('sss1biology01');hide('sss1biology02');hide('sss1biology03');hide('sss1biology04');show('sss1biology05');hide('sss1biology06');hide('sss1biology07');hide('sss1biology08');hide('sss1biology09');hide('sss1biology010');hide('sss1biology011');hide('sss1biology012');hide('sss1biology013');hide('sss1biology014');hide('sss1biology015');hide('sss1biology016');">SSS - CUR :Biology:The Organisation At Work:Tissues and Supporting Systems </a><br/>

<a href="#" onClick="hide('sss1biology01');hide('sss1biology02');hide('sss1biology03');hide('sss1biology04');hide('sss1biology05');show('sss1biology06');hide('sss1biology07');hide('sss1biology08');hide('sss1biology09');hide('sss1biology010');hide('sss1biology011');hide('sss1biology012');hide('sss1biology013');hide('sss1biology014');hide('sss1biology015');hide('sss1biology016');"> SSS - CUR :Biology:The Organism And Its Environment:Basic Ecological Concepts </a><br/>

<a href="#" onClick="hide('sss1biology01');hide('sss1biology02');hide('sss1biology03');hide('sss1biology04');hide('sss1biology05');hide('sss1biology06');show('sss1biology07');hide('sss1biology08');hide('sss1biology09');hide('sss1biology010');hide('sss1biology011');hide('sss1biology012');hide('sss1biology013');hide('sss1biology014');hide('sss1biology015');hide('sss1biology016');">SSS - CUR :Biology:The Organism And Its Environment:Ecosystem  </a><br/>

<a href="#" onClick="hide('sss1biology01');hide('sss1biology02');hide('sss1biology03');hide('sss1biology04');hide('sss1biology05');hide('sss1biology06');hide('sss1biology07');show('sss1biology08');hide('sss1biology09');hide('sss1biology010');hide('sss1biology011');hide('sss1biology012');hide('sss1biology013');hide('sss1biology014');hide('sss1biology015');hide('sss1biology016');"> SSS - CUR :Biology:The Organism And Its Environment: Energy Transformation in Nature  </a><br/>

<a href="#" onClick="hide('sss1biology01');hide('sss1biology02');hide('sss1biology03');hide('sss1biology04');hide('sss1biology05');hide('sss1biology06');hide('sss1biology07');hide('sss1biology08');show('sss1biology09');hide('sss1biology010');hide('sss1biology011');hide('sss1biology012');hide('sss1biology013');hide('sss1biology014');hide('sss1biology015');hide('sss1biology016');">SSS - CUR :Biology:The Organism And Its Environment: Relevance of Biology to Agriculture  </a><br/>

<a href="#" onClick="hide('sss1biology01');hide('sss1biology02');hide('sss1biology03');hide('sss1biology04');hide('sss1biology05');hide('sss1biology06');hide('sss1biology07');hide('sss1biology08');hide('sss1biology09');show('sss1biology010');hide('sss1biology011');hide('sss1biology012');hide('sss1biology013');hide('sss1biology014');hide('sss1biology015');hide('sss1biology016');">SSS - CUR :Biology:The Organism And Its Environment:  Micro-organisms around us </a><br/>

<a href="#" onClick="hide('sss1biology01');hide('sss1biology02');hide('sss1biology03');hide('sss1biology04');hide('sss1biology05');hide('sss1biology06');hide('sss1biology07');hide('sss1biology08');hide('sss1biology09');hide('sss1biology010');show('sss1biology011');hide('sss1biology012');hide('sss1biology013');hide('sss1biology014');hide('sss1biology015');hide('sss1biology016');"> SSS - CUR :Biology:The Organism And Its Environment: Micro-organisms in action  </a><br/>

<a href="#" onClick="hide('sss1biology01');hide('sss1biology02');hide('sss1biology03');hide('sss1biology04');hide('sss1biology05');hide('sss1biology06');hide('sss1biology07');hide('sss1biology08');hide('sss1biology09');hide('sss1biology010');hide('sss1biology011');show('sss1biology012');hide('sss1biology013');hide('sss1biology014');hide('sss1biology015');hide('sss1biology016');">SSS - CUR :Biology:Organization Of Life:Recognizing Living Things  </a><br/>

<a href="#" onClick="hide('sss1biology01');hide('sss1biology02');hide('sss1biology03');hide('sss1biology04');hide('sss1biology05');hide('sss1biology06');hide('sss1biology07');hide('sss1biology08');hide('sss1biology09');hide('sss1biology010');hide('sss1biology011');hide('sss1biology012');show('sss1biology013');hide('sss1biology014');hide('sss1biology015');hide('sss1biology016');"> SSS - CUR :Biology:The Organism And Its Environment: Towards better health  </a><br/>

<a href="#" onClick="hide('sss1biology01');hide('sss1biology02');hide('sss1biology03');hide('sss1biology04');hide('sss1biology05');hide('sss1biology06');hide('sss1biology07');hide('sss1biology08');hide('sss1biology09');hide('sss1biology010');hide('sss1biology011');hide('sss1biology012');hide('sss1biology013');show('sss1biology014');hide('sss1biology015');hide('sss1biology016');"> SSS - Biology:The Organism And Its Environment: Aquatic habitat</a><br/>

<a href="#" onClick="hide('sss1biology01');hide('sss1biology02');hide('sss1biology03');hide('sss1biology04');hide('sss1biology05');hide('sss1biology06');hide('sss1biology07');hide('sss1biology08');hide('sss1biology09');hide('sss1biology010');hide('sss1biology011');hide('sss1biology012');hide('sss1biology013');hide('sss1biology014');show('sss1biology015');hide('sss1biology016');"> SSS - CUR :Biology:The Organism And Its Environment: Terrestrial Habitat</a><br/>

<a href="#" onClick="hide('sss1biology01');hide('sss1biology02');hide('sss1biology03');hide('sss1biology04');hide('sss1biology05');hide('sss1biology06');hide('sss1biology07');hide('sss1biology08');hide('sss1biology09');hide('sss1biology010');hide('sss1biology011');hide('sss1biology012');hide('sss1biology013');hide('sss1biology014');hide('sss1biology015');show('sss1biology016');"> Biology:Continuity Of Life:Reproduction In Unicellular Organisms And Invertebrates</a><br/>



</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="sss1biology01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="d8VWbv4I_js" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
          
         </table></div>
<div id="sss1biology02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Gj6weMW6Dfc" style="width:300px; height: 151px;"></div>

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
<div id="sss1biology03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Sy-sMp8jdPk" style="width:300px; height: 151px;"></div></td> 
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
<div id="sss1biology04" style="display:none"><table width="100%" border="0">           <tr>
             <td><div class="youtube" id="ciVCBeqpiyw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="sss1biology05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="8U33HKEZ6jk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="sss1biology06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="STCrjxxRf-g" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1biology07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>
</td>
           </tr>
         </table></div>
<div id="sss1biology08" style="display:none"><table width="100%" border="0" controls="controls">
           <tr>
             <td> <div class="youtube" id="SbaFYIhWm0c" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
         </table></div>

<div id="sss1biology09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="qE2jH5HtB-s" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 <div id="sss1biology010" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="spdE3oxklIg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

		 
		 	 <div id="sss1biology011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1biology012" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1biology013" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1biology014" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1biology015" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1biology016" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
		 
</td><td width="47%">
</td>        </tr>
                  </table></html:form></div>

<div id="Geography1" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions6" method ="Post" enctype="multipart/form-data" onsubmit="return copySub6();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it16.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO6 = (LessonsTO)it16.next();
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
      
	  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Geography Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="">More About O'Level Geography. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Local Geography:Town/ Village </a><br/>
				  
		
<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Local Geography:he Local Government Area (LGA)  </a><br/>

<a href="#" onClick="hide('sss1geography01');show('sss1geography02');show('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Local Geography:The earth and other planets </a><br/>

<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');show('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Local Geography:Earth's rotation and revolution </a><br/>

<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');show('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Local Geography: Latitudes and Longitudes   </a><br/>

<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');show('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Local Geography: The Earth's Structure</a><br/>

<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');show('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Local Geography: Rocks </a><br/>

<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');show('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Local Geography: Mountains </a><br/>

<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');show('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Local Geography: Lowlands </a><br/>

<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');show('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Environment And It Resources:The Environment  </a><br/>

<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');show('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Environment And It Resources:Weather </a><br/>

<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');show('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Environment And It Resources:Climate </a><br/>

<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');show('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Regional Geography Of Nigeria:Nigeria: Location and position    </a><br/>


<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');show('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');">  SSS - CUR :Geography:Regional Geography Of Nigeria:Physical setting of Nigeria </a><br/>

<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');show('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Regional Geography Of Nigeria:Population of Nigeria </a><br/>

<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');show('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Regional Geography Of Nigeria:Resources of Nigeria </a><br/>


<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');show('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Map Reading And Interpretation:Basic Concepts in Map Reading</a><br/>

<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');show('sss1geography018');hide('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Map Reading And InterpretationMap Distances </a><br/>

<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');show('sss1geography019');hide('sss1geography0120');hide('sss1geography0121');">  SSS - CUR :Geography:Map Reading And Interpretation:Map Distances, reduction and Enlargement </a><br/>



<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');show('sss1geography0120');hide('sss1geography0121');"> SSS - CUR :Geography:Economic And Human Geography:Transportation and Industry </a><br/>



<a href="#" onClick="hide('sss1geography01');show('sss1geography02');hide('sss1geography03');hide('sss1geography04');hide('sss1geography05');hide('sss1geography06');hide('sss1geography07');hide('sss1geography08');hide('sss1geography09');hide('sss1geography010');hide('sss1geography011');hide('sss1geography012');hide('sss1geography013');hide('sss1geography014');hide('sss1geography015');hide('sss1geography016');hide('sss1geography017');hide('sss1geography018');hide('sss1geography019');hide('sss1geography0120');show('sss1geography0121');"> SSS - CUR :Geography:Introductory Geographic Information System (Gis)</a><br/>


</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="sss1geography01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="d8VWbv4I_js" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
          
         </table></div>
<div id="sss1geography02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Gj6weMW6Dfc" style="width:300px; height: 151px;"></div>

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
<div id="sss1geography03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Sy-sMp8jdPk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 
           

         </table></div>
<div id="sss1geography04" style="display:none"><table width="100%" border="0">           <tr>
             <td><div class="youtube" id="ciVCBeqpiyw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="sss1geography05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="8U33HKEZ6jk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="sss1geography06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="STCrjxxRf-g" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1geography07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>
</td>
           </tr>
         </table></div>
<div id="sss1geography08" style="display:none"><table width="100%" border="0" controls="controls">
           <tr>
             <td> <div class="youtube" id="SbaFYIhWm0c" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
         </table></div>

<div id="sss1geography09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="qE2jH5HtB-s" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 <div id="sss1geography010" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="spdE3oxklIg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 	 <div id="sss1geography011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1geography012" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1geography013" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1geography014" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1geography015" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1geography016" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1geography017" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1geography018" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1geography019" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1geography020" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1geography021" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>		 
</td><td width="47%">
</td>        </tr>

                </table></html:form></div>
<div id="History1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions7" method ="Post" enctype="multipart/form-data" onsubmit="return copySub7();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it19.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it19.next();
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

<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">History Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="">More About O'Level History. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Historiography And Historical Skills: Meaning of history, sources and dating </a><br/>
				  
		
<a href="#" onClick="hide('sss1history01');show('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Historiography And Historical Skills:  Historical skills (ancient and modern approaches) </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');show('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Historiography And Historical Skills:Prospects of ICT in Historical Studies </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');show('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria : Land and peoples of Nigeria </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');show('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria : Traditions of origin and Historical links among certain groups </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');show('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria :  Early Centres of Civilization in Nigeria </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');show('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria :Centralised and Non-Centralised States </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');show('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria :Kanem and Bornu to 1800,The Hausa States to 1800 </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');show('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria :The Jukun, Nupe, Ife and Oyo </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');show('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria :Benin, The Efik </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');show('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria :Non-Centralised States 1.	Social Political Organization </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');show('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria : Aspects of the History of the non-centralised states of Nigeria </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');show('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria : Economic activities and Inter-group relations </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');show('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria :  Indigenous Technology, Crafts and Industries </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');show('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria :	Contact with North African Trade and Islam </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');show('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria :	Islam in Kanem Bornu and Hausa land </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');show('sss1history017');hide('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria :	Early European Contacts with the Coastal States </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');show('sss1history018');hide('sss1history019');hide('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria : Trans-Atlantic Slave Trade Origin of the Atlantic Slave Trade </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');show('sss1history019');hide('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria :  Organisation of the slave trade </a><br/>

<a href="#" onClick="hide('sss1history01');hide('sss1history02');hide('sss1history03');hide('sss1history04');hide('sss1history05');hide('sss1history06');hide('sss1history07');hide('sss1history08');hide('sss1history09');hide('sss1history010');hide('sss1history011');hide('sss1history012');hide('sss1history013');hide('sss1history014');hide('sss1history015');hide('sss1history016');hide('sss1history017');hide('sss1history018');hide('sss1history019');show('sss1history020');"> SSS - CUR :History :Pre-Colonial Nigeria :The effects of the Atlantic slave trade </a><br/>


</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="sss1history01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="d8VWbv4I_js" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
          
         </table></div>
<div id="sss1history02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Gj6weMW6Dfc" style="width:300px; height: 151px;"></div>

             <td>&nbsp;</td>
             <td></td>
           </tr> 
           </table></div>
<div id="sss1history03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Sy-sMp8jdPk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 
         </table></div>
<div id="sss1history04" style="display:none"><table width="100%" border="0">           <tr>
             <td><div class="youtube" id="ciVCBeqpiyw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="sss1history05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="8U33HKEZ6jk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="sss1history06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="STCrjxxRf-g" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1history07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>
</td>
           </tr>
         </table></div>
<div id="sss1history08" style="display:none"><table width="100%" border="0" controls="controls">
           <tr>
             <td> <div class="youtube" id="SbaFYIhWm0c" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
         </table></div>

<div id="sss1history09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="qE2jH5HtB-s" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 <div id="sss1history010" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="spdE3oxklIg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 	 <div id="sss1history011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1history012" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1history013" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1history014" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1history015" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1history016" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1history017" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1history018" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1history019" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1history020" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

		 
</td><td width="47%">
</td>        </tr>

                </table></html:form></div>

<div id="Computer1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions8" method ="Post" enctype="multipart/form-data" onsubmit="return copySub8();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it43.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO31 = (LessonsTO)it43.next();
                                    if (lessonsTO31.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub8();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>


		  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Computer Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="">More About O'Level Computer Studies. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('sss1computer01');hide('sss1computer02');hide('sss1computer03');hide('sss1computer04');hide('sss1computer05');hide('sss1computer06');hide('sss1computer07');hide('sss1computer08');hide('sss1computer09');hide('sss1computer010');hide('sss1computer011');hide('sss1computer012');hide('sss1computer013');hide('sss1computer014');"> SSS - CUR:Computer:Fundamentals Of Computer:computer system  </a><br/>
				  
		
<a href="#" onClick="hide('sss1computer01');show('sss1computer02');hide('sss1computer03');hide('sss1computer04');hide('sss1computer05');hide('sss1computer06');hide('sss1computer07');hide('sss1computer08');hide('sss1computer09');hide('sss1computer010');hide('sss1computer011');hide('sss1computer012');hide('sss1computer013');hide('sss1computer014');"> SSS - CUR:Computer:Fundamentals Of Computer:Data and Information </a><br/>
				  
				  <a href="#" onClick="hide('sss1computer01');hide('sss1computer02');show('sss1computer03');hide('sss1computer04');hide('sss1computer05');hide('sss1computer06');hide('sss1computer07');hide('sss1computer08');hide('sss1computer09');hide('sss1computer010');hide('sss1computer011');hide('sss1computer012');hide('sss1computer013');hide('sss1computer014');">SSS - CUR:Computer:Computer Evolution:Computing devices </a><br/>
				  
				  <a href="#" onClick="hide('sss1computer01');hide('sss1computer02');hide('sss1computer03');show('sss1computer04');hide('sss1computer05');hide('sss1computer06');hide('sss1computer07');hide('sss1computer08');hide('sss1computer09');hide('sss1computer010');hide('sss1computer011');hide('sss1computer012');hide('sss1computer013');hide('sss1computer014');"> SSS - CUR:Computer:Computer Hardware:Input Devices </a><br/>
				  
				  <a href="#" onClick="hide('sss1computer01');hide('sss1computer02');hide('sss1computer03');hide('sss1computer04');show('sss1computer05');hide('sss1computer06');hide('sss1computer07');hide('sss1computer08');hide('sss1computer09');hide('sss1computer010');hide('sss1computer011');hide('sss1computer012');hide('sss1computer013');hide('sss1computer014');"> SSS - CUR:Computer:Computer Hardware:Output Devices </a><br/>
				  
				  <a href="#" onClick="hide('sss1computer01');hide('sss1computer02');hide('sss1computer03');hide('sss1computer04');hide('sss1computer05');show('sss1computer06');hide('sss1computer07');hide('sss1computer08');hide('sss1computer09');hide('sss1computer010');hide('sss1computer011');hide('sss1computer012');hide('sss1computer013');hide('sss1computer014');"> SSS - CUR:Computer:Computer Software:Computer System Software </a><br/>
				  
				  <a href="#" onClick="hide('sss1computer01');show('sss1computer02');hide('sss1computer03');hide('sss1computer04');hide('sss1computer05');hide('sss1computer06');hide('sss1computer07');hide('sss1computer08');hide('sss1computer09');hide('sss1computer010');hide('sss1computer011');hide('sss1computer012');hide('sss1computer013');hide('sss1computer014');"> SSS - CUR:Computer:Fundamentals Of Computer:computer system  </a><br/>
				  
				  <a href="#" onClick="hide('sss1computer01');hide('sss1computer02');hide('sss1computer03');hide('sss1computer04');hide('sss1computer05');hide('sss1computer06');show('sss1computer07');hide('sss1computer08');hide('sss1computer09');hide('sss1computer010');hide('sss1computer011');hide('sss1computer012');hide('sss1computer013');hide('sss1computer014');"> SSS - CUR:Computer:Developing Problem-Solving Skings:Computing Application Software  </a><br/>
				  
				  <a href="#" onClick="hide('sss1computer01');hide('sss1computer02');hide('sss1computer03');hide('sss1computer04');hide('sss1computer05');hide('sss1computer06');hide('sss1computer07');show('sss1computer08');hide('sss1computer09');hide('sss1computer010');hide('sss1computer011');hide('sss1computer012');hide('sss1computer013');hide('sss1computer014');"> SSS - CUR:Computer:Developing Problem-Solving Skings:Programming Language </a><br/>
				  
				  <a href="#" onClick="hide('sss1computer01');hide('sss1computer02');hide('sss1computer03');hide('sss1computer04');hide('sss1computer05');hide('sss1computer06');hide('sss1computer07');hide('sss1computer08');show('sss1computer09');hide('sss1computer010');hide('sss1computer011');hide('sss1computer012');hide('sss1computer013');hide('sss1computer014');"> SSS - CUR:Computer:Developing Problem-Solving Skings:Programming Language </a><br/>
				  
				  <a href="#" onClick="hide('sss1computer01');hide('sss1computer02');hide('sss1computer03');hide('sss1computer04');hide('sss1computer05');hide('sss1computer06');hide('sss1computer07');hide('sss1computer08');hide('sss1computer09');show('sss1computer010');hide('sss1computer011');hide('sss1computer012');hide('sss1computer013');hide('sss1computer014');"> SSS - CUR:Computer:Information And Communications Technology:Communication Systems  </a><br/>
				  
				  <a href="#" onClick="hide('sss1computer01');hide('sss1computer02');hide('sss1computer03');hide('sss1computer04');hide('sss1computer05');hide('sss1computer06');hide('sss1computer07');hide('sss1computer08');hide('sss1computer09');hide('sss1computer010');show('sss1computer011');hide('sss1computer012');hide('sss1computer013');hide('sss1computer014');"> SSS - CUR:Computer:Information And Communications Technology:Application Areas of ICT </a><br/>
				  
				  
<a href="#" onClick="hide('sss1computer01');hide('sss1computer02');hide('sss1computer03');hide('sss1computer04');hide('sss1computer05');hide('sss1computer06');hide('sss1computer07');hide('sss1computer08');hide('sss1computer09');hide('sss1computer010');hide('sss1computer011');show('sss1computer012');hide('sss1computer013');hide('sss1computer014');"> SSS - CUR:Computer:Operating The Computer:Basic Computer Operation </a><br/>
				  
				  
				  <a href="#" onClick="hide('sss1computer01');hide('sss1computer02');hide('sss1computer03');hide('sss1computer04');hide('sss1computer05');hide('sss1computer06');hide('sss1computer07');hide('sss1computer08');hide('sss1computer09');hide('sss1computer010');hide('sss1computer011');hide('sss1computer012');show('sss1computer013');hide('sss1computer014');"> SSS - CUR:Computer:Computer Applications:Word Processing  </a><br/>
				  
				  
				  <a href="#" onClick="hide('sss1computer01');hide('sss1computer02');hide('sss1computer03');hide('sss1computer04');hide('sss1computer05');hide('sss1computer06');hide('sss1computer07');hide('sss1computer08');hide('sss1computer09');hide('sss1computer010');hide('sss1computer011');hide('sss1computer012');hide('sss1computer013');show('sss1computer014');"> SSS - CUR:Computer:Computer Applications:Presentation Package </a><br/>
				  



</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="sss1computer01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="d8VWbv4I_js" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
          
         </table></div>
<div id="sss1computer02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Gj6weMW6Dfc" style="width:300px; height: 151px;"></div>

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
<div id="sss1computer03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Sy-sMp8jdPk" style="width:300px; height: 151px;"></div></td> 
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
<div id="sss1computer04" style="display:none"><table width="100%" border="0">           <tr>
             <td><div class="youtube" id="ciVCBeqpiyw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="sss1computer05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="8U33HKEZ6jk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="sss1computer06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="STCrjxxRf-g" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1computer07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>
</td>
           </tr>
         </table></div>
<div id="sss1computer08" style="display:none"><table width="100%" border="0" controls="controls">
           <tr>
             <td> <div class="youtube" id="SbaFYIhWm0c" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
         </table></div>

<div id="sss1computer09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="qE2jH5HtB-s" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 <div id="sss1computer010" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="spdE3oxklIg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 	 <div id="sss1computer011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1computer012" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1computer013" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1computer014" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

	 
</td><td width="47%">
</td>        </tr>


                </table></html:form></div>
<div id="Economics1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions9" method ="Post" enctype="multipart/form-data" onsubmit="return copySub9();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it22.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO8 = (LessonsTO)it22.next();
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

  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Economics Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="">More About O'Level Economics Studies. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('sss1econss01');hide('sss1econss02');hide('sss1econss03');hide('sss1econss04');hide('sss1econss05');hide('sss1econss06');hide('sss1econss07');hide('sss1econss08');hide('sss1econss09');hide('sss1econss010');hide('sss1econss011');hide('sss1econss012');hide('sss1econss013');hide('sss1econss014');hide('sss1econss015');"> SSS - CUR:Economics:Principles Of Economics:Meaning of Economics</a><br/>
				  
		
<a href="#" onClick="hide('sss1econss01');show('sss1econss02');hide('sss1econss03');hide('sss1econss04');hide('sss1econss05');hide('sss1econss06');hide('sss1econss07');hide('sss1econss08');hide('sss1econss09');hide('sss1econss010');hide('sss1econss011');hide('sss1econss012');hide('sss1econss013');hide('sss1econss014');hide('sss1econss015');"> SSS - CUR:Economics:Principles Of Economics: Basic tools of Economic Analysis </a><br/>


<a href="#" onClick="hide('sss1econss01');hide('sss1econss02');show('sss1econss03');hide('sss1econss04');hide('sss1econss05');hide('sss1econss06');hide('sss1econss07');hide('sss1econss08');hide('sss1econss09');hide('sss1econss010');hide('sss1econss011');hide('sss1econss012');hide('sss1econss013');hide('sss1econss014');hide('sss1econss015');"> SSS - CUR:Economics:Principles Of Economics:Concept of Demand and Supply    </a><br/>


<a href="#" onClick="hide('sss1econss01');hide('sss1econss02');hide('sss1econss03');show('sss1econss04');hide('sss1econss05');hide('sss1econss06');hide('sss1econss07');hide('sss1econss08');hide('sss1econss09');hide('sss1econss010');hide('sss1econss011');hide('sss1econss012');hide('sss1econss013');hide('sss1econss014');hide('sss1econss015');"> SSS - CUR:Economics:Principles Of Economics:Theory of Production </a><br/>



<a href="#" onClick="hide('sss1econss01');hide('sss1econss02');hide('sss1econss03');hide('sss1econss04');show('sss1econss05');hide('sss1econss06');hide('sss1econss07');hide('sss1econss08');hide('sss1econss09');hide('sss1econss010');hide('sss1econss011');hide('sss1econss012');hide('sss1econss013');hide('sss1econss014');hide('sss1econss015');"> SSS - CUR:Economics:Economic Systems:Basic Economics Problems of Society </a><br/>


<a href="#" onClick="hide('sss1econss01');hide('sss1econss02');hide('sss1econss03');hide('sss1econss04');hide('sss1econss05');show('sss1econss06');hide('sss1econss07');hide('sss1econss08');hide('sss1econss09');hide('sss1econss010');hide('sss1econss011');hide('sss1econss012');hide('sss1econss013');hide('sss1econss014');hide('sss1econss015');"> SSS - CUR:Economics:Business Organizations:Firms & Industry </a><br/>


<a href="#" onClick="hide('sss1econss01');hide('sss1econss02');hide('sss1econss03');hide('sss1econss04');hide('sss1econss05');hide('sss1econss06');show('sss1econss07');hide('sss1econss08');hide('sss1econss09');hide('sss1econss010');hide('sss1econss011');hide('sss1econss012');hide('sss1econss013');hide('sss1econss014');hide('sss1econss015');"> SSS - CUR:Economics:Population, Labour Market And Human Capital Development:Population </a><br/>

<a href="#" onClick="hide('sss1econss01');hide('sss1econss02');hide('sss1econss03');hide('sss1econss04');hide('sss1econss05');hide('sss1econss06');hide('sss1econss07');show('sss1econss08');hide('sss1econss09');hide('sss1econss010');hide('sss1econss011');hide('sss1econss012');hide('sss1econss013');hide('sss1econss014');hide('sss1econss015');"> SSS - CUR:Economics:Population, Labour Market And Human Capital Development:Labour Market </a><br/>


<a href="#" onClick="hide('sss1econss01');hide('sss1econss02');hide('sss1econss03');hide('sss1econss04');hide('sss1econss05');hide('sss1econss06');hide('sss1econss07');hide('sss1econss08');show('sss1econss09');hide('sss1econss010');hide('sss1econss011');hide('sss1econss012');hide('sss1econss013');hide('sss1econss014');hide('sss1econss015');"> SSS - CUR:Economics:Structure Of The Nigerian Economy:The Nature of the Nigerian Economy  </a><br/>



<a href="#" onClick="hide('sss1econss01');hide('sss1econss02');hide('sss1econss03');hide('sss1econss04');hide('sss1econss05');hide('sss1econss06');hide('sss1econss07');hide('sss1econss08');hide('sss1econss09');show('sss1econss010');hide('sss1econss011');hide('sss1econss012');hide('sss1econss013');hide('sss1econss014');hide('sss1econss015');"> SSS - CUR:Economics:Structure Of The Nigerian Economy:Agriculture  </a><br/>


<a href="#" onClick="hide('sss1econss01');hide('sss1econss02');hide('sss1econss03');hide('sss1econss04');hide('sss1econss05');hide('sss1econss06');hide('sss1econss07');hide('sss1econss08');hide('sss1econss09');hide('sss1econss010');show('sss1econss011');hide('sss1econss012');hide('sss1econss013');hide('sss1econss014');hide('sss1econss015');"> SSS - CUR:Economics:Structure Of The Nigerian Economy:Mining </a><br/>


<a href="#" onClick="hide('sss1econss01');hide('sss1econss02');hide('sss1econss03');hide('sss1econss04');hide('sss1econss05');hide('sss1econss06');hide('sss1econss07');hide('sss1econss08');hide('sss1econss09');hide('sss1econss010');hide('sss1econss011');show('sss1econss012');hide('sss1econss013');hide('sss1econss014');hide('sss1econss015');"> SSS - CUR:Economics:Financial Institutions And Regulatory Agencies:Meaning of Financial institutions</a><br/>


<a href="#" onClick="hide('sss1econss01');hide('sss1econss02');hide('sss1econss03');hide('sss1econss04');hide('sss1econss05');hide('sss1econss06');hide('sss1econss07');hide('sss1econss08');hide('sss1econss09');hide('sss1econss010');hide('sss1econss011');hide('sss1econss012');show('sss1econss013');hide('sss1econss014');hide('sss1econss015');"> SSS - CUR:Economics:Money And Inflation/Deflation:Money </a><br/>


<a href="#" onClick="hide('sss1econss01');hide('sss1econss02');hide('sss1econss03');hide('sss1econss04');hide('sss1econss05');hide('sss1econss06');hide('sss1econss07');hide('sss1econss08');hide('sss1econss09');hide('sss1econss010');hide('sss1econss011');hide('sss1econss012');hide('sss1econss013');show('sss1econss014');hide('sss1econss015');"> SSS - CUR:Economics:Distributive Trade:Channels of Distribution </a><br/>


<a href="#" onClick="hide('sss1econss01');hide('sss1econss02');hide('sss1econss03');hide('sss1econss04');hide('sss1econss05');hide('sss1econss06');hide('sss1econss07');hide('sss1econss08');hide('sss1econss09');hide('sss1econss010');hide('sss1econss011');hide('sss1econss012');hide('sss1econss013');hide('sss1econss014');show('sss1econss015');"> SSS - CUR :Economics: Business Finance:Instruments of Business Finance</a><br/>




</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="sss1econss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="d8VWbv4I_js" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
          
         </table></div>
<div id="sss1econss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Gj6weMW6Dfc" style="width:300px; height: 151px;"></div>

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
<div id="sss1econss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Sy-sMp8jdPk" style="width:300px; height: 151px;"></div></td> 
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
<div id="sss1econss04" style="display:none"><table width="100%" border="0">           <tr>
             <td><div class="youtube" id="ciVCBeqpiyw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="sss1econss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="8U33HKEZ6jk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="sss1econss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="STCrjxxRf-g" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1econss07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>
</td>
           </tr>
         </table></div>
<div id="sss1econss08" style="display:none"><table width="100%" border="0" controls="controls">
           <tr>
             <td> <div class="youtube" id="SbaFYIhWm0c" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
         </table></div>

<div id="sss1econss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="qE2jH5HtB-s" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 <div id="sss1econss010" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="spdE3oxklIg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 	 <div id="sss1econss011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1econss012" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1econss013" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1econss014" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1econss015" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>


	 
</td><td width="47%">
</td>        </tr>

                </table></html:form></div>
<div id="Commerce1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions10" method ="Post" enctype="multipart/form-data" onsubmit="return copySub10();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it25.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO9 = (LessonsTO)it25.next();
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


  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Commerce Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="">More About O'Level Commerce Studies. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('sss1commcc01');hide('sss1commcc02');hide('sss1commcc03');hide('sss1commcc04');hide('sss1commcc05');hide('sss1commcc06');hide('sss1commcc07');hide('sss1commcc08');hide('sss1commcc09');"> SSS - CUR: Commerce:Basic Information:Introduction to Commerce </a><br/>
				  
		
<a href="#" onClick="hide('sss1commcc01');show('sss1commcc02');hide('sss1commcc03');hide('sss1commcc04');hide('sss1commcc05');hide('sss1commcc06');hide('sss1commcc07');hide('sss1commcc08');hide('sss1commcc09');"> SSS - CUR: Commerce:Basic Information:History of Commerce </a><br/>
				  

<a href="#" onClick="hide('sss1commcc01');hide('sss1commcc02');show('sss1commcc03');hide('sss1commcc04');hide('sss1commcc05');hide('sss1commcc06');hide('sss1commcc07');hide('sss1commcc08');hide('sss1commcc09');"> SSS - CUR: Commerce:Basic Information:Occupation </a><br/>
				  
<a href="#" onClick="hide('sss1commcc01');hide('sss1commcc02');hide('sss1commcc03');show('sss1commcc04');hide('sss1commcc05');hide('sss1commcc06');hide('sss1commcc07');hide('sss1commcc08');hide('sss1commcc09');"> SSS - CUR: Commerce:Basic Information:Production, Division of Labour, Specialization and Exchange </a><br/>


<a href="#" onClick="hide('sss1commcc01');hide('sss1commcc02');hide('sss1commcc03');hide('sss1commcc04');show('sss1commcc05');hide('sss1commcc06');hide('sss1commcc07');hide('sss1commcc08');hide('sss1commcc09');"> SSS - CUR: Commerce:Trade And Business Organizations:Trade </a><br/>


<a href="#" onClick="hide('sss1commcc01');hide('sss1commcc02');hide('sss1commcc03');hide('sss1commcc04');hide('sss1commcc05');show('sss1commcc06');hide('sss1commcc07');hide('sss1commcc08');hide('sss1commcc09');"> SSS - CUR: Commerce:Trade And Business Organizations:Commodity Exchange  </a><br/>


<a href="#" onClick="hide('sss1commcc01');hide('sss1commcc02');hide('sss1commcc03');hide('sss1commcc04');hide('sss1commcc05');hide('sss1commcc06');show('sss1commcc07');hide('sss1commcc08');hide('sss1commcc09');"> SSS - CUR: Commerce:Trade And Business Organizations:Sole Proprietorship  </a><br/>


<a href="#" onClick="hide('sss1commcc01');show('sss1commcc02');hide('sss1commcc03');hide('sss1commcc04');hide('sss1commcc05');hide('sss1commcc06');hide('sss1commcc07');hide('sss1commcc08');hide('sss1commcc09');"> SSS - CUR: Commerce:Trade And Business Organizations:Partnership </a><br/>


<a href="#" onClick="hide('sss1commcc01');hide('sss1commcc02');hide('sss1commcc03');hide('sss1commcc04');hide('sss1commcc05');hide('sss1commcc06');hide('sss1commcc07');hide('sss1commcc08');show('sss1commcc09');"> SSS - CUR: Commerce:Trade And Business Organizations:Money </a><br/>


 



</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="sss1commcc01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="d8VWbv4I_js" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
          
         </table></div>
<div id="sss1commcc02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Gj6weMW6Dfc" style="width:300px; height: 151px;"></div>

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
<div id="sss1commcc03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Sy-sMp8jdPk" style="width:300px; height: 151px;"></div></td> 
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
<div id="sss1commcc04" style="display:none"><table width="100%" border="0">           <tr>
             <td><div class="youtube" id="ciVCBeqpiyw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="sss1commcc05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="8U33HKEZ6jk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="sss1commcc06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="STCrjxxRf-g" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1commcc07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>
</td>
           </tr>
         </table></div>
<div id="sss1commcc08" style="display:none"><table width="100%" border="0" controls="controls">
           <tr>
             <td> <div class="youtube" id="SbaFYIhWm0c" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
         </table></div>

<div id="sss1commcc09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="qE2jH5HtB-s" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		

	 
</td><td width="47%">
</td>        </tr>

                </table></html:form></div>
<div id="Government1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions11" method ="Post" enctype="multipart/form-data" onsubmit="return copySub11();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it28.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO13 = (LessonsTO)it28.next();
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

  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Government Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="">More About O'Level Government. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Political Concepts And Principles:Definition, characteristics and Functions of Government </a><br/>
				  
		
<a href="#" onClick="hide('sss1govtt01');show('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Political Concepts And Principles:Government as a process or art of governing </a><br/>
				  

<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');show('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Political Concepts And Principles:Governmenmt as an academic field of study </a><br/>



<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');show('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Political Concepts And Principles:Power, Authority, Legitimacy, Sovereignty, Democracy  </a><br/>



<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');show('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSSS - CUR :Government :Political Concepts And Principles:Political culture and political socialization </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');show('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Political Concepts And Principles: Communalism, Feudalism,Capitalism,  Socialism </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');show('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Political Concepts And Principles: Oligarchy, Communism, Facism, Totalitarianism </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');show('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Political Concepts And Principles: Types and characteristic of government: unitary government </a><br/>



<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');show('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Political Concepts And Principles: Types and characteristic of government:Federal government </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');show('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government : Political Concepts And Principles: Types and characteristic of government:Presidential system of government </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');show('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government : Political Concepts And Principles: Parliamentary or cabinet system of government   </a><br/>



<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');show('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Concepts And Principles Of Government:Confederal government  </a><br/>



<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');show('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Concepts And Principles Of Government:Monarchy, republicanism </a><br/>



<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');show('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');">  SSS - CUR :Government :Concepts And Principles Of Government:constitutions and constitutionalism </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');show('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Concepts And Principles Of Government:Executive, legislature, Judiciary </a><br/>




<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');show('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Concepts And Principles Of Government:Rule of law, fundamental human right </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');show('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Concepts And Principles Of Government:seperation of powers </a><br/>



<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');show('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR : Government : Concepts And Principles Of Government </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');show('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Concepts And Principles Of Government: Political Participation </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');show('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Concepts And Principles Of Government: Centralization and Decentralization </a><br/>



<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');show('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSSS - CUR :Government :Concepts And Principles Of Government: Delegated Legislation </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');show('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Concepts And Principles Of Government: Citizenship</a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');show('sss1govtt0123');"> SSS - CUR :Government :Political Parties And Pressure Groups: Political party,  Party systems, Pressure group </a><br/>



</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="sss1govtt01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="d8VWbv4I_js" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
          
         </table></div>
<div id="sss1govtt02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Gj6weMW6Dfc" style="width:300px; height: 151px;"></div>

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
<div id="sss1govtt03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Sy-sMp8jdPk" style="width:300px; height: 151px;"></div></td> 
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
<div id="sss1govtt04" style="display:none"><table width="100%" border="0">           <tr>
             <td><div class="youtube" id="ciVCBeqpiyw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="sss1govtt05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="8U33HKEZ6jk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="sss1govtt06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="STCrjxxRf-g" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1govtt07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>
</td>
           </tr>
         </table></div>
<div id="sss1govtt08" style="display:none"><table width="100%" border="0" controls="controls">
           <tr>
             <td> <div class="youtube" id="SbaFYIhWm0c" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
         </table></div>

<div id="sss1govtt09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="qE2jH5HtB-s" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 <div id="sss1govtt010" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="spdE3oxklIg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 	 <div id="sss1govtt011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1govtt012" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1govtt013" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1govtt014" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1govtt015" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1govtt016" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>	 
<div id="sss1govtt017" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1govtt018" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1govtt019" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1govtt020" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1govtt021" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1govtt022" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>	
<div id="sss1govtt023" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>	
</td><td width="47%">
</td>        </tr>

                </table></html:form></div>

<div id="Account1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions12" method ="Post" enctype="multipart/form-data" onsubmit="return copySub12();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it31.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO13 = (LessonsTO)it31.next();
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

 <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>



                </table></html:form></div>
<div id="Agriculture1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions13" method ="Post" enctype="multipart/form-data" onsubmit="return copySub13();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it34.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO31 = (LessonsTO)it34.next();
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

 <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Agriculture Science Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="">More About O'Level Agric. Science. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');;hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');hide('sss1agscics014');hide('sss1agscics015');hide('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Basic Concept: Meaning and Importance of Agriculture </a><br/>
				  
				  
<a href="#" onClick="hide('sss1agscics01');show('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');;hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');hide('sss1agscics014');hide('sss1agscics015');hide('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Basic Concept: Problems of Agricultural development and possible Solutions </a><br/>


<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');show('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');;hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');hide('sss1agscics014');hide('sss1agscics015');hide('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Basic Concept: Meaning and differences between Subsistence and Commercial Agriculture </a><br/>		



	<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');show('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');;hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');hide('sss1agscics014');hide('sss1agscics015');hide('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Basic Concept: Role of Government in Agriculural Development </a><br/>	
	
	
	
	<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');show('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');;hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');hide('sss1agscics014');hide('sss1agscics015');hide('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Basic Concept: Role of Non Governmental Organisation in Agricultural Development</a><br/>		
	


<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');show('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');;hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');hide('sss1agscics014');hide('sss1agscics015');hide('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Basic Concept:  Agricultural Laws and Reforms </a><br/>		
	

<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');show('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');;hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');hide('sss1agscics014');hide('sss1agscics015');hide('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Ecology:Meaning and Importance of Agricultural Ecology </a><br/>
		
	
<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');show('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');;hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');hide('sss1agscics014');hide('sss1agscics015');hide('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Ecology:Meaning and Importance of Agricultural Ecology Land and its uses </a><br/>		
	

<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');show('sss1agscics09');hide('sss1agscics010');;hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');hide('sss1agscics014');hide('sss1agscics015');hide('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Ecology:Factors affecting land availability for Agriculural purposes  </a><br/>	


<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');show('sss1agscics010');;hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');hide('sss1agscics014');hide('sss1agscics015');hide('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Ecology: Agro-Allied Industries and Relationship between Agriculture and Industry  </a><br/>
	

<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');show('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');hide('sss1agscics014');hide('sss1agscics015');hide('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Ecology:Environmental Factors affecting Agricultural production </a><br/>	



<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');hide('sss1agscics011');show('sss1agscics012');hide('sss1agscics013');hide('sss1agscics014');hide('sss1agscics015');hide('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Ecology:Rock Formation  </a><br/>	



<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');hide('sss1agscics011');hide('sss1agscics012');show('sss1agscics013');hide('sss1agscics014');hide('sss1agscics015');hide('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Ecology:Rock Formation  </a><br/>	



<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');show('sss1agscics014');hide('sss1agscics015');hide('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Ecology:Soil Formation and Profile development  </a><br/>	



<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');show('sss1agscics014');show('sss1agscics015');hide('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Ecology:Types, composition and properties of soil   </a><br/>


<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');show('sss1agscics014');show('sss1agscics015');hide('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Agricultural Engineering & Mechanisation:Simple farm Tools, uses and Maintenance </a><br/>


<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');show('sss1agscics014');hide('sss1agscics015');show('sss1agscics016');hide('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Agricultural Engineering & Mechanisation:Farm Machinery and Implements </a><br/>



<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');show('sss1agscics014');hide('sss1agscics015');show('sss1agscics016');show('sss1agscics017');hide('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Agricultural Engineering & Mechanisation:Maintenance Practices and Precautionary Measures </a><br/>



<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');show('sss1agscics014');hide('sss1agscics015');show('sss1agscics016');hide('sss1agscics017');show('sss1agscics018');hide('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');">  SSS - CUR:Agriculture:Agricultural Engineering & Mechanisation:Problems of Agriculture mechanization</a><br/>
	

<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');show('sss1agscics014');hide('sss1agscics015');show('sss1agscics016');show('sss1agscics017');show('sss1agscics018');show('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');">  SSS - CUR:Agriculture:Agricultural Engineering & Mechanisation:Prospects of Agriculture Mecahnization</a><br/>
	

<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');show('sss1agscics014');hide('sss1agscics015');show('sss1agscics016');show('sss1agscics017');show('sss1agscics018');hide('sss1agscics019');show('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Agricultural Engineering & Mechanisation:Sources of Farm Power </a><br/>

	
<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');show('sss1agscics014');hide('sss1agscics015');show('sss1agscics016');show('sss1agscics017');show('sss1agscics018');show('sss1agscics019');hide('sss1agscics0120');show('sss1agscics0121');hide('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Crop Production:Classification of Crops </a><br/>
	
	
<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');show('sss1agscics014');hide('sss1agscics015');show('sss1agscics016');show('sss1agscics017');show('sss1agscics018');show('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');show('sss1agscics0122');hide('sss1agscics0123');"> SSS - CUR:Agriculture:Crop Production: Husbandary of Selected Crops </a><br/>
	
<a href="#" onClick="hide('sss1agscics01');hide('sss1agscics02');hide('sss1agscics03');hide('sss1agscics04');hide('sss1agscics05');hide('sss1agscics06');hide('sss1agscics07');hide('sss1agscics08');hide('sss1agscics09');hide('sss1agscics010');hide('sss1agscics011');hide('sss1agscics012');hide('sss1agscics013');show('sss1agscics014');hide('sss1agscics015');show('sss1agscics016');show('sss1agscics017');show('sss1agscics018');show('sss1agscics019');hide('sss1agscics0120');hide('sss1agscics0121');hide('sss1agscics0122');show('sss1agscics0123');"> SSS - CUR:Agriculture:Crop Production: Pasture and Forage Crops </a><br/>
	
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="sss1agscics01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="d8VWbv4I_js" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
          
         </table></div>
<div id="sss1agscics02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Gj6weMW6Dfc" style="width:300px; height: 151px;"></div>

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
<div id="sss1agscics03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Sy-sMp8jdPk" style="width:300px; height: 151px;"></div></td> 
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
<div id="sss1agscics04" style="display:none"><table width="100%" border="0">           <tr>
             <td><div class="youtube" id="ciVCBeqpiyw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="sss1agscics05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="8U33HKEZ6jk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="sss1agscics06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="STCrjxxRf-g" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1agscics07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>
</td>
           </tr>
         </table></div>
<div id="sss1agscics08" style="display:none"><table width="100%" border="0" controls="controls">
           <tr>
             <td> <div class="youtube" id="SbaFYIhWm0c" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
         </table></div>

<div id="sss1agscics09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="qE2jH5HtB-s" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 <div id="sss1agscics010" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="spdE3oxklIg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 	 <div id="sss1agscics011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1agscics012" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1agscics013" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1agscics014" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1agscics015" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1agscics016" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1govtt017" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1govtt018" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>	
<div id="sss1govtt019" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>	

<div id="sss1agscics020" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1govtt021" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1govtt022" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>	
<div id="sss1govtt023" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>	
</td><td width="47%">
</td>        </tr>

                </table></html:form></div>

<div id="Literature1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions14" method ="Post" enctype="multipart/form-data" onsubmit="return copySub14();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it37.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO31 = (LessonsTO)it37.next();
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

 <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Literature Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="">More About O'Level Literature. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td> <!-- a href="#" onClick="show('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Political Concepts And Principles:Definition, characteristics and Functions of Government </a><br/>
				  
		
<a href="#" onClick="hide('sss1govtt01');show('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Political Concepts And Principles:Government as a process or art of governing </a><br/>
				  

<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');show('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Political Concepts And Principles:Governmenmt as an academic field of study </a><br/>



<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');show('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Political Concepts And Principles:Power, Authority, Legitimacy, Sovereignty, Democracy  </a><br/>



<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');show('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSSS - CUR :Government :Political Concepts And Principles:Political culture and political socialization </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');show('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Political Concepts And Principles: Communalism, Feudalism,Capitalism,  Socialism </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');show('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Political Concepts And Principles: Oligarchy, Communism, Facism, Totalitarianism </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');show('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Political Concepts And Principles: Types and characteristic of government: unitary government </a><br/>



<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');show('sss1govtt09');hide('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Political Concepts And Principles: Types and characteristic of government:Federal government </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');show('sss1govtt010');;hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government : Political Concepts And Principles: Types and characteristic of government:Presidential system of government </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');show('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government : Political Concepts And Principles: Parliamentary or cabinet system of government   </a><br/>



<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');show('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Concepts And Principles Of Government:Confederal government  </a><br/>



<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');show('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Concepts And Principles Of Government:Monarchy, republicanism </a><br/>



<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');show('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');">  SSS - CUR :Government :Concepts And Principles Of Government:constitutions and constitutionalism </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');show('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Concepts And Principles Of Government:Executive, legislature, Judiciary </a><br/>




<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');show('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Concepts And Principles Of Government:Rule of law, fundamental human right </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');show('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Concepts And Principles Of Government:seperation of powers </a><br/>



<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');show('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR : Government : Concepts And Principles Of Government </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');show('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Concepts And Principles Of Government: Political Participation </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');show('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Concepts And Principles Of Government: Centralization and Decentralization </a><br/>



<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');show('sss1govtt0121');hide('sss1govtt0122');hide('sss1govtt0123');"> SSSS - CUR :Government :Concepts And Principles Of Government: Delegated Legislation </a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');show('sss1govtt0122');hide('sss1govtt0123');"> SSS - CUR :Government :Concepts And Principles Of Government: Citizenship</a><br/>


<a href="#" onClick="hide('sss1govtt01');hide('sss1govtt02');hide('sss1govtt03');hide('sss1govtt04');hide('sss1govtt05');hide('sss1govtt06');hide('sss1govtt07');hide('sss1govtt08');hide('sss1govtt09');hide('sss1govtt010');hide('sss1govtt011');hide('sss1govtt012');hide('sss1govtt013');hide('sss1govtt014');hide('sss1govtt015');hide('sss1govtt016');hide('sss1govtt017');hide('sss1govtt018');hide('sss1govtt019');hide('sss1govtt0120');hide('sss1govtt0121');hide('sss1govtt0122');show('sss1govtt0123');"> SSS - CUR :Government :Political Parties And Pressure Groups: Political party,  Party systems, Pressure group </a --> <br/>



</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="sss1govtt01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="d8VWbv4I_js" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
          
         </table></div>
<div id="sss1govtt02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Gj6weMW6Dfc" style="width:300px; height: 151px;"></div>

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
<div id="sss1govtt03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Sy-sMp8jdPk" style="width:300px; height: 151px;"></div></td> 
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
<div id="sss1govtt04" style="display:none"><table width="100%" border="0">           <tr>
             <td><div class="youtube" id="ciVCBeqpiyw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="sss1govtt05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="8U33HKEZ6jk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="sss1govtt06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="STCrjxxRf-g" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1govtt07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>
</td>
           </tr>
         </table></div>
<div id="sss1govtt08" style="display:none"><table width="100%" border="0" controls="controls">
           <tr>
             <td> <div class="youtube" id="SbaFYIhWm0c" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
         </table></div>

<div id="sss1govtt09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="qE2jH5HtB-s" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 <div id="sss1govtt010" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="spdE3oxklIg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 	 <div id="sss1govtt011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1govtt012" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1govtt013" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1govtt014" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1govtt015" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1govtt016" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>	 
<div id="sss1govtt017" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1govtt018" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1govtt019" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
 <div id="sss1govtt020" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1govtt021" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="sss1govtt022" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>	
<div id="sss1govtt023" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>	
</td><td width="47%">
</td>        </tr>

                </table></html:form></div>
<div id="Civic1" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions15" method ="Post" enctype="multipart/form-data" onsubmit="return copySub15();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it40.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO31 = (LessonsTO)it40.next();
                                    if (lessonsTO31.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub15();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

 <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Civic Education Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="">More About O'Level Civic Studies. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('sss1civs01');hide('sss1civs02');hide('sss1civs03');hide('sss1civs04');hide('sss1civs05');hide('sss1civs06');hide('sss1civs07');hide('sss1civs08');hide('sss1civs09');hide('sss1civs010');hide('sss1civs011');">   SSS - CUR: Civic Education:Our Values: Values  </a><br/>

<a href="#" onClick="hide('sss1civs01');show('sss1civs02');hide('sss1civs03');hide('sss1civs04');hide('sss1civs05');hide('sss1civs06');hide('sss1civs07');hide('sss1civs08');hide('sss1civs09');hide('sss1civs010');hide('sss1civs011');">   SSS - CUR: Civic Education:Emerging Issues: HIV/AIDS </a><br/>


<a href="#" onClick="hide('sss1civs01');hide('sss1civs02');show('sss1civs03');hide('sss1civs04');hide('sss1civs05');hide('sss1civs06');hide('sss1civs07');hide('sss1civs08');hide('sss1civs09');hide('sss1civs010');hide('sss1civs011');">   SSS - CUR: Civic Education:Emerging Issues: Youth empowerment </a><br/>				  
		


<a href="#" onClick="hide('sss1civs01');hide('sss1civs02');hide('sss1civs03');show('sss1civs04');hide('sss1civs05');hide('sss1civs06');hide('sss1civs07');hide('sss1civs08');hide('sss1civs09');hide('sss1civs010');hide('sss1civs011');">   SSS - CUR: Civic Education:Citizenship:  Goals of citizenship education </a><br/>


<a href="#" onClick="hide('sss1civs01');hide('sss1civs02');show('sss1civs03');hide('sss1civs04');show('sss1civs05');hide('sss1civs06');hide('sss1civs07');hide('sss1civs08');hide('sss1civs09');hide('sss1civs010');hide('sss1civs011');">   SSS - CUR: Civic Education:Representive Democracy:Characteristic of democracy </a><br/>

<a href="#" onClick="hide('sss1civs01');hide('sss1civs02');show('sss1civs03');hide('sss1civs04');hide('sss1civs05');show('sss1civs06');hide('sss1civs07');hide('sss1civs08');hide('sss1civs09');hide('sss1civs010');hide('sss1civs011');">   SSS - CUR: Civic Education:Pillars Of Democracy:The major pillars of democracy </a><br/>


<a href="#" onClick="hide('sss1civs01');hide('sss1civs02');show('sss1civs03');hide('sss1civs04');hide('sss1civs05');hide('sss1civs06');show('sss1civs07');hide('sss1civs08');hide('sss1civs09');hide('sss1civs010');hide('sss1civs011');">  SSS - CUR: Civic Education:Human Rights:History and Core freedom of UDHR </a><br/>


<a href="#" onClick="hide('sss1civs01');hide('sss1civs02');show('sss1civs03');hide('sss1civs04');hide('sss1civs05');hide('sss1civs06');hide('sss1civs07');show('sss1civs08');hide('sss1civs09');hide('sss1civs010');hide('sss1civs011');">  SSSS - CUR: Civic Education:Human Rights:Responsibility of individuals, groups and Government in UDHR </a><br/>


<a href="#" onClick="hide('sss1civs01');hide('sss1civs02');show('sss1civs03');hide('sss1civs04');hide('sss1civs05');hide('sss1civs06');hide('sss1civs07');hide('sss1civs08');show('sss1civs09');hide('sss1civs010');hide('sss1civs011');">   SSS - CUR: Civic Education:Law And Order:Orderliness </a><br/>


<a href="#" onClick="hide('sss1civs01');hide('sss1civs02');show('sss1civs03');hide('sss1civs04');hide('sss1civs05');hide('sss1civs06');hide('sss1civs07');hide('sss1civs08');hide('sss1civs09');show('sss1civs010');hide('sss1civs011');"> SSS - CUR: Civic Education:Cultism:Cultism </a><br/>

<a href="#" onClick="hide('sss1civs01');hide('sss1civs02');show('sss1civs03');hide('sss1civs04');hide('sss1civs05');hide('sss1civs06');hide('sss1civs07');hide('sss1civs08');hide('sss1civs09');hide('sss1civs010');show('sss1civs011');">  SSS - CUR: Civic Education:Law And Order:Respect of constituted authority </a><br/>



</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="sss1civs01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="d8VWbv4I_js" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
          
         </table></div>
<div id="sss1civs02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Gj6weMW6Dfc" style="width:300px; height: 151px;"></div>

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
<div id="sss1civs03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Sy-sMp8jdPk" style="width:300px; height: 151px;"></div></td> 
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
<div id="sss1civs04" style="display:none"><table width="100%" border="0">           <tr>
             <td><div class="youtube" id="ciVCBeqpiyw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="sss1civs05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="8U33HKEZ6jk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="sss1civs06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="STCrjxxRf-g" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="sss1civs07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="CRNhJn4XIbk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>
</td>
           </tr>
         </table></div>
<div id="sss1civs08" style="display:none"><table width="100%" border="0" controls="controls">
           <tr>
             <td> <div class="youtube" id="SbaFYIhWm0c" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
         </table></div>

<div id="sss1civs09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="qE2jH5HtB-s" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 <div id="sss1civs010" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="spdE3oxklIg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 	 <div id="sss1civs011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="aAWcCQB75d0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="9DL4-m8IMr8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

</td><td width="47%">
</td>        </tr>

                </table></html:form></div>



<div id="Mathematics2" style="DISPLAY:none"> 
									    
<html:form action ="newcgfnspostutme/specifyquestions11" method ="Post" enctype="multipart/form-data" onsubmit="return copySub16();">
											  <table width="808" style="border-style:dotted; "> 
                    <tr><td colspan="3"><br/><h2><font color="blue">All Simulated Practice Past </font><font color="red">Questions on Mathematics</font> <font color="blue">in OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>
 
                                    
                   <tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                     <td width="127"><div align="left">Select A Topic </div></td>
                                     <td width="268" align="left"><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it2.hasNext(); ){    
                                    
                                    LessonsTO lessonsEquationTO11 = (LessonsTO)it2.next();
                                    if (lessonsEquationTO11.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsEquationTO11);
                                            String st = lessonsEquationTO11.getLessonTitle();
                                            String id = lessonsEquationTO11.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                     </html:select></td>
                                      <td width="391" align="left"><a href="javascript:copySub16();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
  </tr>


                   <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Mathematics Classrooms on OES For O'Level for SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('2mathsss01');hide('2mathsss02');hide('2mathsss03');hide('2mathsss04');hide('2mathsss05');hide('2mathsss05');hide('2mathsss06');hide('2mathsss07');hide('2mathsss08');hide('2mathsss09');hide('2mathsss010');hide('2mathsss011');hide('2mathsss012');hide('2mathsss013');hide('2mathsss014');hide('2mathsss015');hide('2mathsss016');hide('2mathsss017');hide('2mathsss018');"> SSS - CUR: Mathematics:Number And Numeration:Logarithm  </a><br/>



<a href="#" onClick="hide('2mathsss01');show('2mathsss02');hide('2mathsss03');hide('2mathsss04');hide('2mathsss05');hide('2mathsss05');hide('2mathsss06');hide('2mathsss07');hide('2mathsss08');hide('2mathsss09');hide('2mathsss010');hide('2mathsss011');hide('2mathsss012');hide('2mathsss013');hide('2mathsss014');hide('2mathsss015');hide('2mathsss016');hide('2mathsss017');hide('2mathsss018');"> SSS - CUR:Mathematics:Number And Numeration:Approximations </a><br/>


<a href="#" onClick="hide('2mathsss01');hide('2mathsss02');show('2mathsss03');hide('2mathsss04');hide('2mathsss05');hide('2mathsss05');hide('2mathsss06');hide('2mathsss07');hide('2mathsss08');hide('2mathsss09');hide('2mathsss010');hide('2mathsss011');hide('2mathsss012');hide('2mathsss013');hide('2mathsss014');hide('2mathsss015');hide('2mathsss016');hide('2mathsss017');hide('2mathsss018');"> SSS - CUR:Mathematics:Number And Numeration:Sequence and Series</a><br/>


<a href="#" onClick="hide('2mathsss01');hide('2mathsss02');hide('2mathsss03');show('2mathsss04');hide('2mathsss05');hide('2mathsss05');hide('2mathsss06');hide('2mathsss07');hide('2mathsss08');hide('2mathsss09');hide('2mathsss010');hide('2mathsss011');hide('2mathsss012');hide('2mathsss013');hide('2mathsss014');hide('2mathsss015');hide('2mathsss016');hide('2mathsss017');hide('2mathsss018');"> SSS - CUR:Mathematics:Algebraic Process:Quadratic equation </a><br/>


<a href="#" onClick="hide('2mathsss01');hide('2mathsss02');hide('2mathsss03');hide('2mathsss04');show('2mathsss05');hide('2mathsss05');hide('2mathsss06');hide('2mathsss07');hide('2mathsss08');hide('2mathsss09');hide('2mathsss010');hide('2mathsss011');hide('2mathsss012');hide('2mathsss013');hide('2mathsss014');hide('2mathsss015');hide('2mathsss016');hide('2mathsss017');hide('2mathsss018');"> SSS - CUR:Mathematics:Algebraic Process: Simultaneous linear </a><br/>


<a href="#" onClick="hide('2mathsss01');hide('2mathsss02');hide('2mathsss03');hide('2mathsss04');hide('2mathsss05');hide('2mathsss05');show('2mathsss06');hide('2mathsss07');hide('2mathsss08');hide('2mathsss09');hide('2mathsss010');hide('2mathsss011');hide('2mathsss012');hide('2mathsss013');hide('2mathsss014');hide('2mathsss015');hide('2mathsss016');hide('2mathsss017');hide('2mathsss018');"> SSS - CUR:Mathematics:Algebraic Process:  Gradient of a Curve</a><br/>



<a href="#" onClick="hide('2mathsss01');hide('2mathsss02');hide('2mathsss03');hide('2mathsss04');hide('2mathsss05');hide('2mathsss05');hide('2mathsss06');show('2mathsss07');hide('2mathsss08');hide('2mathsss09');hide('2mathsss010');hide('2mathsss011');hide('2mathsss012');hide('2mathsss013');hide('2mathsss014');hide('2mathsss015');hide('2mathsss016');hide('2mathsss017');hide('2mathsss018');"> SSS - CUR:Mathematics:Algebraic Process: Linear Inequalities </a><br/>


<a href="#" onClick="hide('2mathsss01');hide('2mathsss02');hide('2mathsss03');hide('2mathsss04');hide('2mathsss05');hide('2mathsss05');hide('2mathsss06');hide('2mathsss07');show('2mathsss08');hide('2mathsss09');hide('2mathsss010');hide('2mathsss011');hide('2mathsss012');hide('2mathsss013');hide('2mathsss014');hide('2mathsss015');hide('2mathsss016');hide('2mathsss017');hide('2mathsss018');"> SSS - CUR:Mathematics:Algebraic Process:  Logical Reasoning </a><br/>



<a href="#" onClick="hide('2mathsss01');hide('2mathsss02');hide('2mathsss03');hide('2mathsss04');hide('2mathsss05');hide('2mathsss05');hide('2mathsss06');hide('2mathsss07');hide('2mathsss08');show('2mathsss09');hide('2mathsss010');hide('2mathsss011');hide('2mathsss012');hide('2mathsss013');hide('2mathsss014');hide('2mathsss015');hide('2mathsss016');hide('2mathsss017');hide('2mathsss018');"> SSS - CUR:Mathematics:Algebraic Process:  Linear Inequalities </a><br/>



<a href="#" onClick="hide('2mathsss01');hide('2mathsss02');hide('2mathsss03');hide('2mathsss04');hide('2mathsss05');hide('2mathsss05');hide('2mathsss06');hide('2mathsss07');hide('2mathsss08');hide('2mathsss09');show('2mathsss010');hide('2mathsss011');hide('2mathsss012');hide('2mathsss013');hide('2mathsss014');hide('2mathsss015');hide('2mathsss016');hide('2mathsss017');hide('2mathsss018');"> SSS - CUR:Mathematics:Algebraic Process:Algebraic Fractions </a><br/>



<a href="#" onClick="hide('2mathsss01');hide('2mathsss02');hide('2mathsss03');hide('2mathsss04');hide('2mathsss05');hide('2mathsss05');hide('2mathsss06');hide('2mathsss07');hide('2mathsss08');hide('2mathsss09');hide('2mathsss010');show('2mathsss011');hide('2mathsss012');hide('2mathsss013');hide('2mathsss014');hide('2mathsss015');hide('2mathsss016');hide('2mathsss017');hide('2mathsss018');"> SSS - CUR:Mathematics:Geometry:Chord Property  </a><br/>


<a href="#" onClick="hide('2mathsss01');hide('2mathsss02');hide('2mathsss03');hide('2mathsss04');hide('2mathsss05');hide('2mathsss05');hide('2mathsss06');hide('2mathsss07');hide('2mathsss08');hide('2mathsss09');hide('2mathsss010');hide('2mathsss011');show('2mathsss012');hide('2mathsss013');hide('2mathsss014');hide('2mathsss015');hide('2mathsss016');hide('2mathsss017');hide('2mathsss018');"> SSS - CUR:Mathematics:Geometry:Circle Theorems </a><br/>



<a href="#" onClick="hide('2mathsss01');hide('2mathsss02');hide('2mathsss03');hide('2mathsss04');hide('2mathsss05');hide('2mathsss05');hide('2mathsss06');hide('2mathsss07');hide('2mathsss08');hide('2mathsss09');hide('2mathsss010');hide('2mathsss011');hide('2mathsss012');show('2mathsss013');hide('2mathsss014');hide('2mathsss015');hide('2mathsss016');hide('2mathsss017');hide('2mathsss018');"> SSS - CUR:Mathematics:Geometry:Trigonometry  </a><br/>


<a href="#" onClick="hide('2mathsss01');hide('2mathsss02');hide('2mathsss03');hide('2mathsss04');hide('2mathsss05');hide('2mathsss05');hide('2mathsss06');hide('2mathsss07');hide('2mathsss08');hide('2mathsss09');hide('2mathsss010');hide('2mathsss011');hide('2mathsss012');hide('2mathsss013');show('2mathsss014');hide('2mathsss015');hide('2mathsss016');hide('2mathsss017');hide('2mathsss018');"> SSS - CUR:Mathematics:Trigonometry: Bearings </a><br/>


<a href="#" onClick="hide('2mathsss01');hide('2mathsss02');hide('2mathsss03');hide('2mathsss04');hide('2mathsss05');hide('2mathsss05');hide('2mathsss06');hide('2mathsss07');hide('2mathsss08');hide('2mathsss09');hide('2mathsss010');hide('2mathsss011');hide('2mathsss012');hide('2mathsss013');hide('2mathsss014');show('2mathsss015');hide('2mathsss016');hide('2mathsss017');hide('2mathsss018');"> SSS - CUR:Mathematics:Trigonometry: Measures of Central Tendency</a><br/>

<a href="#" onClick="hide('2mathsss01');hide('2mathsss02');hide('2mathsss03');hide('2mathsss04');hide('2mathsss05');hide('2mathsss05');hide('2mathsss06');hide('2mathsss07');hide('2mathsss08');hide('2mathsss09');hide('2mathsss010');hide('2mathsss011');hide('2mathsss012');hide('2mathsss013');hide('2mathsss014');hide('2mathsss015');show('2mathsss016');hide('2mathsss017');hide('2mathsss018');"> SSS - CUR:Mathematics:Statistics:Measures of Dispersion </a><br/>


<a href="#" onClick="hide('2mathsss01');hide('2mathsss02');hide('2mathsss03');hide('2mathsss04');hide('2mathsss05');hide('2mathsss05');hide('2mathsss06');hide('2mathsss07');hide('2mathsss08');hide('2mathsss09');hide('2mathsss010');hide('2mathsss011');hide('2mathsss012');hide('2mathsss013');hide('2mathsss014');hide('2mathsss015');hide('2mathsss016');show('2mathsss017');hide('2mathsss018');"> SSS - CUR:Mathematics:Statistics:Histograms , Cummulative Frequency</a><br/>


<a href="#" onClick="hide('2mathsss01');hide('2mathsss02');hide('2mathsss03');hide('2mathsss04');hide('2mathsss05');hide('2mathsss05');hide('2mathsss06');hide('2mathsss07');hide('2mathsss08');hide('2mathsss09');hide('2mathsss010');hide('2mathsss011');hide('2mathsss012');hide('2mathsss013');hide('2mathsss014');hide('2mathsss015');hide('2mathsss016');hide('2mathsss017');show('2mathsss018');"> SSS - CUR:Mathematics:StatisticsProbability </a><br/>

</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="2mathsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2mathsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2mathsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2mathsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2mathsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2mathsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2mathsss07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2mathsss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2mathsss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="2mathsss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2mathsss011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2mathsss012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2mathsss013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="2mathsss014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2mathsss015" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2mathsss016" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2mathsss017" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="2mathsss018" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
        </tr>


                </table></html:form></div>
<div id="English2" style="DISPLAY:none"> 
<html:form action ="newcgfnspostutme/specifyquestions17" method ="Post" enctype="multipart/form-data" onsubmit="return copySub17();">

											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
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
                                     <td align="left"><a href="javascript:copySub17();" >
		 			        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

 <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For O'Level SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('2egsss01');hide('2egsss02');">SSS - CUR:English:English Grammar: Noun Phrases, Pronouns, Nominalisation, Verb Forms  </a><br/>

<a href="#" onClick="hide('2egsss01');show('2egsss02');"> SSS - CUR:English:English Grammar: Adjuncts, Complex Sentence Structure</a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="2egsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2egsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
        </tr>


                </table></html:form></div>


<div id="Chemistry2" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions18" method ="Post" enctype="multipart/form-data" onsubmit="return copySub18();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it8.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO3 = (LessonsTO)it8.next();
                                    if (lessonsTO3.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO3);
                                            String st = lessonsTO3.getLessonTitle();
                                            String id = lessonsTO3.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub18();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                          
                             		  
								<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Chemistry Classrooms on OES For O'Level for SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('2ckmistsss01');hide('2ckmistsss02');hide('2ckmistsss03');hide('2ckmistsss04');hide('2ckmistsss05');hide('2ckmistsss06');hide('2ckmistsss07');hide('2ckmistsss08');"> SSS - CUR Chemistry:The Chemical World:Periodic Table and Chemical Reactions</a><br/>


<a href="#" onClick="hide('2ckmistsss01');show('2ckmistsss02');hide('2ckmistsss03');hide('2ckmistsss04');hide('2ckmistsss05');hide('2ckmistsss06');hide('2ckmistsss07');hide('2ckmistsss08');"> SSS - CUR Chemistry:The Chemical World:Mass, Volume Relationships  </a><br/>


<a href="#" onClick="hide('2ckmistsss01');hide('2ckmistsss02');show('2ckmistsss03');hide('2ckmistsss04');hide('2ckmistsss05');hide('2ckmistsss06');hide('2ckmistsss07');hide('2ckmistsss08');">  SSS - CUR Chemistry:The Chemical World:Acid-Base Reactions</a><br/>


<a href="#" onClick="hide('2ckmistsss01');hide('2ckmistsss02');hide('2ckmistsss03');show('2ckmistsss04');hide('2ckmistsss05');hide('2ckmistsss06');hide('2ckmistsss07');hide('2ckmistsss08');"> SSS - CUR Chemistry:Chemistry And Environment:Hydrogen, Water, Air  </a><br/>


<a href="#" onClick="hide('2ckmistsss01');hide('2ckmistsss02');hide('2ckmistsss03');hide('2ckmistsss04');show('2ckmistsss05');hide('2ckmistsss06');hide('2ckmistsss07');hide('2ckmistsss08');"> SSS - CUR Chemistry:Chemistry And Environment:Oxygen, Halogens, Nitrogen, Sulphur </a><br/>


<a href="#" onClick="hide('2ckmistsss01');hide('2ckmistsss02');hide('2ckmistsss03');hide('2ckmistsss04');hide('2ckmistsss05');show('2ckmistsss06');hide('2ckmistsss07');hide('2ckmistsss08');"> SSS - CUR Chemistry:Chemistry And Industry:Oxygen, Halogens, Nitrogen, Sulphur </a><br/>

<a href="#" onClick="hide('2ckmistsss01');hide('2ckmistsss02');hide('2ckmistsss03');hide('2ckmistsss04');hide('2ckmistsss05');hide('2ckmistsss06');show('2ckmistsss07');hide('2ckmistsss08');"> SSS - CUR Chemistry:Chemistry And Industry: Ionic Theory, Electrolysis </a><br/>


<a href="#" onClick="hide('2ckmistsss01');hide('2ckmistsss02');hide('2ckmistsss03');hide('2ckmistsss04');hide('2ckmistsss05');hide('2ckmistsss06');hide('2ckmistsss07');show('2ckmistsss08');"> SSS - CUR Chemistry:Chemistry Of Life: Hydrocarbons and Alkanols </a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="2ckmistsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2ckmistsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2ckmistsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2ckmistsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2ckmistsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2ckmistsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2ckmistsss07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2ckmistsss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

</td>        </tr>
                </table></html:form></div>

<div id="Physics2" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions19" method ="Post" enctype="multipart/form-data" onsubmit="return copySub19();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />
 

                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it11.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO4 = (LessonsTO)it11.next();
                                    if (lessonsTO4.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO4);
                                            String st = lessonsTO4.getLessonTitle();
                                            String id = lessonsTO4.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                      <td align="left"><a href="javascript:copySub19();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>


<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Physics Classrooms on OES For O'Level for SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('2physss01');hide('2physss02');hide('2physss03');hide('2physss04');hide('2physss05');hide('2physss05');hide('2physss06');hide('2physss07');hide('2physss08');hide('2physss09');hide('2physss010');"> SSS - CUR:  Physics:Interaction Of Matter, Space And Time: Position, distance and displacement </a><br/>



<a href="#" onClick="hide('2physss01');show('2physss02');hide('2physss03');hide('2physss04');hide('2physss05');hide('2physss05');hide('2physss06');hide('2physss07');hide('2physss08');hide('2physss09');hide('2physss010');"> SSS - CUR: Physics:Interaction Of Matter, Space And Time: Speed, velocity and Acceleration, Vectors </a><br/>


<a href="#" onClick="hide('2physss01');hide('2physss02');show('2physss03');hide('2physss04');hide('2physss05');hide('2physss05');hide('2physss06');hide('2physss07');hide('2physss08');hide('2physss09');hide('2physss010');"> SSS - CUR: Physics:Interaction Of Matter, Space And Time: Equation of uniformly accelerated motion</a><br/>


<a href="#" onClick="hide('2physss01');hide('2physss02');hide('2physss03');show('2physss04');hide('2physss05');hide('2physss05');hide('2physss06');hide('2physss07');hide('2physss08');hide('2physss09');hide('2physss010');"> SSS - CUR: Physics:Interaction Of Matter, Space And Time: Equilbrium of forces, Projectile </a><br/>


<a href="#" onClick="hide('2physss01');hide('2physss02');hide('2physss03');hide('2physss04');show('2physss05');hide('2physss05');hide('2physss06');hide('2physss07');hide('2physss08');hide('2physss09');hide('2physss010');"> SSS - CUR: Physics:Interaction Of Matter, Space And Time: Simple harmonic motion </a><br/>


<a href="#" onClick="hide('2physss01');hide('2physss02');hide('2physss03');hide('2physss04');hide('2physss05');hide('2physss05');show('2physss06');hide('2physss07');hide('2physss08');hide('2physss09');hide('2physss010');"> SSS - CUR: Physics:Conservation Principles: Mechanical Energy</a><br/>



<a href="#" onClick="hide('2physss01');hide('2physss02');hide('2physss03');hide('2physss04');hide('2physss05');hide('2physss05');hide('2physss06');show('2physss07');hide('2physss08');hide('2physss09');hide('2physss010');"> SSS - CUR: Physics:Conservation Principles: Heat Energy </a><br/>


<a href="#" onClick="hide('2physss01');hide('2physss02');hide('2physss03');hide('2physss04');hide('2physss05');hide('2physss05');hide('2physss06');hide('2physss07');show('2physss08');hide('2physss09');hide('2physss010');"> SSS - CUR: Physics:Conservation Principles: Gas Laws </a><br/>



<a href="#" onClick="hide('2physss01');hide('2physss02');hide('2physss03');hide('2physss04');hide('2physss05');hide('2physss05');hide('2physss06');hide('2physss07');hide('2physss08');show('2physss09');hide('2physss010');"> SSS - CUR: Physics:Waves-Motion Without Material Transfer: Types of Waves </a><br/>



<a href="#" onClick="hide('2physss01');hide('2physss02');hide('2physss03');hide('2physss04');hide('2physss05');hide('2physss05');hide('2physss06');hide('2physss07');hide('2physss08');hide('2physss09');show('2physss010');"> SSS - CUR: Physics:Waves-Motion Without Material Transfer: Human Eye </a><br/>




</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="2physss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2physss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2physss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2physss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2physss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2physss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2physss07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2physss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2physss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="2physss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

        </tr>



                </table></html:form></div>
<div id="Biology2" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions20" method ="Post" enctype="multipart/form-data" onsubmit="return copySub20();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it14.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO5 = (LessonsTO)it14.next();
                                    if (lessonsTO5.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO5);
                                            String st = lessonsTO5.getLessonTitle();
                                            String id = lessonsTO5.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub20();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
						
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Mathematics Classrooms on OES For O'Level for SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('2bioysss01');hide('2bioysss02');hide('2bioysss03');hide('2bioysss04');hide('2bioysss05');hide('2bioysss06');hide('2bioysss07');hide('2bioysss08');hide('2bioysss08');hide('2bioysss09');">  SSS - CUR Biology :Organization Of Life: Classification of Plants </a><br/>


<a href="#" onClick="hide('2bioysss01');show('2bioysss02');hide('2bioysss03');hide('2bioysss04');hide('2bioysss05');hide('2bioysss06');hide('2bioysss07');hide('2bioysss08');hide('2bioysss08');hide('2bioysss09');"> SSS - CUR Biology :The Organism At Work: Digestive, Respiratory and Excretory System </a><br/>

<a href="#" onClick="hide('2bioysss01');hide('2bioysss02');show('2bioysss03');hide('2bioysss04');hide('2bioysss05');hide('2bioysss06');hide('2bioysss07');hide('2bioysss08');hide('2bioysss08');hide('2bioysss09');"> SSS - CUR Biology :The Organism At Work: Transportation System  </a><br/>

<a href="#" onClick="hide('2bioysss01');hide('2bioysss02');hide('2bioysss03');show('2bioysss04');hide('2bioysss05');hide('2bioysss06');hide('2bioysss07');hide('2bioysss08');hide('2bioysss08');hide('2bioysss09');">   SSS - CUR Biology :The Organism And Its Environment: Nutrient Cycling in Nature  </a><br/>

<a href="#" onClick="hide('2bioysss01');hide('2bioysss02');hide('2bioysss03');hide('2bioysss04');show('2bioysss05');hide('2bioysss06');hide('2bioysss07');hide('2bioysss08');hide('2bioysss08');hide('2bioysss09');">  SSS - CUR Biology :The Organism And Its Environment:Ecological Management: Association, Tolerance, Adaptation, Pollution  </a><br/>

<a href="#" onClick="hide('2bioysss01');hide('2bioysss02');hide('2bioysss03');hide('2bioysss04');hide('2bioysss05');show('2bioysss06');hide('2bioysss07');hide('2bioysss08');hide('2bioysss08');hide('2bioysss09');">   SSS - CUR Biology :The Organism And Its Environment:Conservation of Natural Resources </a><br/>

<a href="#" onClick="hide('2bioysss01');hide('2bioysss02');hide('2bioysss03');hide('2bioysss04');hide('2bioysss05');hide('2bioysss06');show('2bioysss07');hide('2bioysss08');hide('2bioysss08');hide('2bioysss09');"> SSS - CUR Biology :The Organism And Its Environment: Pests and Diseases of Crops </a><br/>

<a href="#" onClick="hide('2bioysss01');hide('2bioysss02');hide('2bioysss03');hide('2bioysss04');hide('2bioysss05');hide('2bioysss06');hide('2bioysss07');hide('2bioysss08');show('2bioysss08');hide('2bioysss09');">  SSS - CUR Biology :Continuity Of Life:Reproductive Systems in Vertebrates and Plants</a><br/>

<a href="#" onClick="hide('2bioysss01');hide('2bioysss02');hide('2bioysss03');hide('2bioysss04');hide('2bioysss05');hide('2bioysss06');hide('2bioysss07');hide('2bioysss08');hide('2bioysss08');show('2bioysss09');"> SSS - CUR Biology :Continuity Of Life:Pollination in Plant</a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="2bioysss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2bioysss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2bioysss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>

         </table></div>
<div id="2bioysss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2bioysss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2bioysss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2bioysss07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2bioysss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2bioysss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
</td>
</tr>
                  </table></html:form></div>

<div id="Geography2" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions21" method ="Post" enctype="multipart/form-data" onsubmit="return copySub21();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it17.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO6 = (LessonsTO)it17.next();
                                    if (lessonsTO6.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO6);
                                            String st = lessonsTO6.getLessonTitle();
                                            String id = lessonsTO6.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub21();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Geography Classrooms on OES For O'Level for SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');hide('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:The Earth And The Solar System </a><br/>


<a href="#" onClick="hide('2geogysss01');show('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');hide('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Environment And Its Resources: Climate </a><br/>

<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');show('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');hide('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Environment And Its Resources: Enviromental Resources and Problems</a><br/>
<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');show('2geogysss04');hide('2geogysss05');hide('2geogysss06');hide('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Environment And Its Resources: Renewable and Non-Renewable Resources </a><br/>


<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');show('2geogysss05');hide('2geogysss06');hide('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Environment And Its Resources: Environmental Conservation </a><br/>


<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');show('2geogysss06');hide('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Regional Geography Of Nigeria: Agriculture</a><br/>

<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Regional Geography Of Nigeria:Transport and Communication in Nigeria </a><br/>


<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');show('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Regional Geography Of Nigeria:Manufacturing Industries in Nigeria </a><br/>


<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');hide('2geogysss08');show('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Regional Geography Of Nigeria:Commercial Activities in Nigeria </a><br/>


<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');hide('2geogysss08');hide('2geogysss09');show('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Map Reading And Interpretation:  Direction and Bearing </a><br/>


<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');show('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Map Reading And Interpretation:Representation of Relief Forms  </a><br/>


<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');show('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Economic And Human Geography: Population  </a><br/>


<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');show('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Economic And Human Geography: Settlements </a><br/>

<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');show('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Economic And Human Geography: Geo-political Issues  </a><br/>



<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');show('2geogysss015');">SSS - CUR:Geography:Geographic Information System (Gis) </a><br/>



</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="2geogysss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2geogysss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2geogysss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2geogysss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2geogysss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2geogysss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2geogysss07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2geogysss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2geogysss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="2geogysss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2geogysss011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2geogysss012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2geogysss013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="2geogysss014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2geogysss015" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>

        </tr>



                </table></html:form></div>
<div id="History2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions22" method ="Post" enctype="multipart/form-data" onsubmit="return copySub22();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it20.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it20.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub22();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">History Classrooms on OES For O'Level for SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('2hisysss01');hide('2hisysss02');hide('2hisysss03');hide('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');">SSS - CUR:History: Nigeria In The 19Th Centur: The Sokoto Caliphate</a><br/>


<a href="#" onClick="hide('2hisysss01');show('2hisysss02');hide('2hisysss03');hide('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');">SSS - CUR:History: Nigeria In The 19Th Centur: The administration of the Caliphate </a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');show('2hisysss03');hide('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');">SSS - CUR:History: Nigeria In The 19Th Centur: The impact of the Jihad </a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');">SSS - CUR:History: Nigeria In The 19Th Centur: Bornu under the Shehus The emergence of El-kanemi</a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');hide('2hisysss04');show('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');">SSS - CUR:History: Nigeria In The 19Th Centur: Developments under El-Kanemi and the Shehus   </a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');show('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');">SSS - CUR: History: Nigeria In The 19Th Centur: Yoruba land in the 19th Century Oyo Empire</a><br/>



<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');show('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');">SSS - CUR: History: Nigeria In The 19Th Centur: The era of Ibadan imperialism </a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');show('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');">SSS - CUR: History: Nigeria In The 19Th Centur: The peace treaty of 1886 and its aftermath   </a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');show('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');">SSS - CUR: History: Nigeria In The 19Th Centur: Benin in the 19th century </a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');show('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');">SSS - CUR: History: Nigeria In The 19Th Centur:  The first Phase of British Conquest 1851-1900 </a><br/>



<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');show('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');">SSS - CUR: History: Nigeria In The 19Th Centur:  The first Phase of British Conquest 1851-1900 </a><br/>

<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');show('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');">SSS - CUR: History: Nigeria In The 19Th Century:The Second Phase of British Conquest, 1900-1914 </a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');show('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');">SSS - CUR: History: British Rule And Nigerian Reaction 1900-1914 :The early Phase of British rule, 1900-1914 </a><br/>



<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');show('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');">SSS - CUR: History: British Rule And Nigerian Reaction 1900-1914 :The Amalgamation of Nigeria and its Significance</a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');show('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');">SSS - CUR: History: British Rule And Nigerian Reaction 1900-1914 : COLONIAL RULE AND ITS IMPACT</a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');show('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');"> SSS - CUR: History: British Rule And Nigerian Reaction 1900-1914 :Social Development and Inter- Group Relations</a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');show('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');"> SSS - CUR: History: The Decolonization Process In Nigeria, 1922-1945:  Origins of Nationalism </a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');show('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');"> SSS - CUR: History: The Decolonization Process In Nigeria, 1945-1960: Nationalist movement-s after the Second World War Origins of Nationalism </a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');show('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');"> SSS - CUR: History: The Decolonization Process In Nigeria, 1945-1960:  The road to Independence and the attainment of Independence </a><br/>

<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');show('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');"> SSS - CUR: History: Nigeria Since Independence:1960-1966: Political and Economic Developments </a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');show('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');"> SSS - CUR: History: Military Intervention In Governance: THE 1966 COUP D�??ETAT AND THE NIGERIAN CIVIL WAR </a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');show('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');">  SSS - CUR: History: Post Civil War Nigeria: THE MILITARY RULE AND THE RECONSTRUCTION </a><br/>

<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');show('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');"> SSS - CUR: History: Post Civil War Nigeria: THE MILITARY ADMINISTRATION OF 1975-1979</a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');show('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');"> SSS - CUR: History: Post Civil War Nigeria: The Second Republic 1979-1983</a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');show('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');"> SSS - CUR: History: Post Civil War Nigeria: The Return of the Military THE BUHARI/IDIAGBON REGIME</a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');show('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');"> SSS - CUR: History: Post Civil War Nigeria: THE IBRAHIM BABANGIDA REGIME, 1985-1993 </a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');show('2hisysss0126');hide('2hisysss0127');hide('2hisysss0128');"> SSS - CUR: History: Post Civil War Nigeria: The Challenges of Democratic Governance </a><br/>



<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');show('2hisysss0127');hide('2hisysss0128');"> SSS - CUR: History: Post Civil War Nigeria: The Transition and the Fourth Republic </a><br/>


<a href="#" onClick="hide('2hisysss01');hide('2hisysss02');hide('2hisysss03');show('2hisysss04');hide('2hisysss05');hide('2hisysss06');hide('2hisysss07');hide('2hisysss08');hide('2hisysss09');hide('2hisysss010');hide('2hisysss011');hide('2hisysss012');hide('2hisysss013');hide('2hisysss014');hide('2hisysss015');hide('2hisysss016');hide('2hisysss017');hide('2hisysss018');hide('2hisysss019');hide('2hisysss0120');hide('2hisysss0121');hide('2hisysss0122');hide('2hisysss0123');hide('2hisysss0124');hide('2hisysss0125');hide('2hisysss0126');hide('2hisysss0127');show('2hisysss0128');"> SSS - CUR: History:Enduring Issues In An Attempt At Nation Building: Enduring Issues</a><br/>




</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="2hisysss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2hisysss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2hisysss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2hisysss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2hisysss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2hisysss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2hisysss07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2hisysss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2hisysss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="2hisysss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2hisysss011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2hisysss012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2hisysss013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="2hisysss014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2hisysss015" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2hisysss016" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2hisysss017" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="2hisysss018" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="2hisysss19" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="2hisysss020" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2hisysss021" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2hisysss022" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2hisysss023" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="2hisysss024" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2hisysss025" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2hisysss026" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2hisysss027" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="2hisysss028" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
        </tr>

                </table></html:form></div>


<div id="Computer2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions23" method ="Post" enctype="multipart/form-data" onsubmit="return copySub23();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it44.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO31 = (LessonsTO)it44.next();
                                    if (lessonsTO31.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub23();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Computer Studies Classrooms on OES For O'Level for SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('2cputsss01');hide('2cputsss02');hide('2cputsss03');hide('2cputsss04');hide('2cputsss05');hide('2cputsss06');hide('2cputsss07');hide('2cputsss08');hide('2cputsss09');hide('2cputsss010');">SSS - CUR:Computer:Basic Concept Of Computer Hardware:Central Processing and Memory Unit </a><br/>

<a href="#" onClick="hide('2cputsss01');show('2cputsss02');hide('2cputsss03');hide('2cputsss04');hide('2cputsss05');hide('2cputsss06');hide('2cputsss07');hide('2cputsss08');hide('2cputsss09');hide('2cputsss010');">SSS - CUR:Computer:Computer Hardware: Logis Circuits </a><br/>



<a href="#" onClick="hide('2cputsss01');hide('2cputsss02');show('2cputsss03');hide('2cputsss04');hide('2cputsss05');hide('2cputsss06');hide('2cputsss07');hide('2cputsss08');hide('2cputsss09');hide('2cputsss010');">SSS - CUR:Computer:Basic Computer Operation:Computer Data Conversion</a><br/>


<a href="#" onClick="hide('2cputsss01');hide('2cputsss02');hide('2cputsss03');show('2cputsss04');hide('2cputsss05');hide('2cputsss06');hide('2cputsss07');hide('2cputsss08');hide('2cputsss09');hide('2cputsss010');">SSS - CUR:Computer:Concept of Computer Files  </a><br/>

<a href="#" onClick="hide('2cputsss01');hide('2cputsss02');hide('2cputsss03');hide('2cputsss04');show('2cputsss05');hide('2cputsss06');hide('2cputsss07');hide('2cputsss08');hide('2cputsss09');hide('2cputsss010');">SSS - CUR:Computer:Word Processing </a><br/>

<a href="#" onClick="hide('2cputsss01');hide('2cputsss02');hide('2cputsss03');hide('2cputsss04');hide('2cputsss05');show('2cputsss06');hide('2cputsss07');hide('2cputsss08');hide('2cputsss09');hide('2cputsss010');">SSS - CUR:Computer:Developing Problem-Solving Skills: Systems Development Cycle  </a><br/>


<a href="#" onClick="hide('2cputsss01');hide('2cputsss02');hide('2cputsss03');hide('2cputsss04');hide('2cputsss05');hide('2cputsss06');show('2cputsss07');hide('2cputsss08');hide('2cputsss09');hide('2cputsss010');">SSS - CUR:Computer:Developing Problem-Solving Skills: Programme Development </a><br/>


<a href="#" onClick="hide('2cputsss01');hide('2cputsss02');hide('2cputsss03');hide('2cputsss04');hide('2cputsss05');hide('2cputsss06');hide('2cputsss07');show('2cputsss08');hide('2cputsss09');hide('2cputsss010');">SSS - CUR:Computer:Developing Problem-Solving Skills:Algorithms and Flowchart </a><br/>


<a href="#" onClick="hide('2cputsss01');hide('2cputsss02');hide('2cputsss03');hide('2cputsss04');hide('2cputsss05');hide('2cputsss06');hide('2cputsss07');hide('2cputsss08');show('2cputsss09');hide('2cputsss010');">SSS - CUR:Computer:Developing Problem-Solving Skills: BASIC Programming II </a><br/>


<a href="#" onClick="hide('2cputsss01');hide('2cputsss02');hide('2cputsss03');hide('2cputsss04');hide('2cputsss05');hide('2cputsss06');hide('2cputsss07');hide('2cputsss08');hide('2cputsss09');show('2cputsss010');">SSS - CUR:Computer:Information And Communication Technology:Internet, Electronic mail (Email). Services </a><br/>




</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="2cputsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2cputsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2cputsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2cputsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2cputsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2cputsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2cputsss07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2cputsss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2cputsss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="2cputsss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>



                </table></html:form></div>


<div id="Economics2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions24" method ="Post" enctype="multipart/form-data" onsubmit="return copySub24();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it23.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO8 = (LessonsTO)it23.next();
                                    if (lessonsTO8.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO8);
                                            String st = lessonsTO8.getLessonTitle();
                                            String id = lessonsTO8.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub24();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Economics Classrooms on OES For O'Level for SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('2enomisss01');hide('2enomisss02');hide('2enomisss03');hide('2enomisss04');hide('2enomisss05');hide('2enomisss06');hide('2enomisss07');hide('2enomisss08');hide('2enomisss09');hide('2enomisss010');hide('2enomisss011');hide('2enomisss012');hide('2enomisss013');">SSS - CUR:Economics:Principles Of Economics:Tools of Economic Analysis </a><br/>


<a href="#" onClick="hide('2enomisss01');show('2enomisss02');hide('2enomisss03');hide('2enomisss04');hide('2enomisss05');hide('2enomisss06');hide('2enomisss07');hide('2enomisss08');hide('2enomisss09');hide('2enomisss010');hide('2enomisss011');hide('2enomisss012');hide('2enomisss013');">SSS - CUR:Economics:Principles Of Economics:Concept of Demand and Supply </a><br/>


<a href="#" onClick="hide('2enomisss01');hide('2enomisss02');show('2enomisss03');hide('2enomisss04');hide('2enomisss05');hide('2enomisss06');hide('2enomisss07');hide('2enomisss08');hide('2enomisss09');hide('2enomisss010');hide('2enomisss011');hide('2enomisss012');hide('2enomisss013');">SSS - CUR:Economics:Principles Of Economics:The Production Possibility Curve</a><br/>


<a href="#" onClick="hide('2enomisss01');hide('2enomisss02');hide('2enomisss03');show('2enomisss04');hide('2enomisss05');hide('2enomisss06');hide('2enomisss07');hide('2enomisss08');hide('2enomisss09');hide('2enomisss010');hide('2enomisss011');hide('2enomisss012');hide('2enomisss013');">SSS - CUR:Economics:Principles Of Economics:Cost  and RevenueConcepts </a><br/>


<a href="#" onClick="hide('2enomisss01');hide('2enomisss02');hide('2enomisss03');hide('2enomisss04');show('2enomisss05');hide('2enomisss06');hide('2enomisss07');hide('2enomisss08');hide('2enomisss09');hide('2enomisss010');hide('2enomisss011');hide('2enomisss012');hide('2enomisss013');">SSS - CUR:Economics:Types and Features of Economic systems </a><br/>


<a href="#" onClick="hide('2enomisss01');hide('2enomisss02');hide('2enomisss03');hide('2enomisss04');hide('2enomisss05');show('2enomisss06');hide('2enomisss07');hide('2enomisss08');hide('2enomisss09');hide('2enomisss010');hide('2enomisss011');hide('2enomisss012');hide('2enomisss013');">SSS - CUR:Economics:Population, Labour Market And Human Capital Development  </a><br/>


<a href="#" onClick="hide('2enomisss01');hide('2enomisss02');hide('2enomisss03');hide('2enomisss04');hide('2enomisss05');hide('2enomisss06');show('2enomisss07');hide('2enomisss08');hide('2enomisss09');hide('2enomisss010');hide('2enomisss011');hide('2enomisss012');hide('2enomisss013');">SSS - CUR:EconomicsConsumer Behaviour, Price Determination And Market Structures </a><br/>


<a href="#" onClick="hide('2enomisss01');hide('2enomisss02');hide('2enomisss03');hide('2enomisss04');hide('2enomisss05');hide('2enomisss06');hide('2enomisss07');show('2enomisss08');hide('2enomisss09');hide('2enomisss010');hide('2enomisss011');hide('2enomisss012');hide('2enomisss013');">SSS - CUR:Economics:Nigerian Economy And Major Natural Resources:Industries and Agriculture in Nigeria</a><br/>

<a href="#" onClick="hide('2enomisss01');hide('2enomisss02');hide('2enomisss03');hide('2enomisss04');hide('2enomisss05');hide('2enomisss06');hide('2enomisss07');hide('2enomisss08');show('2enomisss09');hide('2enomisss010');hide('2enomisss011');hide('2enomisss012');hide('2enomisss013');">SSS - CUR:Economics:National Income And Public Finance: fiscal policy </a><br/>


<a href="#" onClick="hide('2enomisss01');hide('2enomisss02');hide('2enomisss03');hide('2enomisss04');hide('2enomisss05');hide('2enomisss06');hide('2enomisss07');hide('2enomisss08');hide('2enomisss09');show('2enomisss010');hide('2enomisss011');hide('2enomisss012');hide('2enomisss013');">SSS - CUR:Economics:National Income And Public Finance: Balanced and Unbalanced budget</a><br/>


<a href="#" onClick="hide('2enomisss01');hide('2enomisss02');hide('2enomisss03');hide('2enomisss04');hide('2enomisss05');hide('2enomisss06');hide('2enomisss07');hide('2enomisss08');hide('2enomisss09');hide('2enomisss010');show('2enomisss011');hide('2enomisss012');hide('2enomisss013');">SSS - CUR:Economics:National Income And Public Finance:  Elements of National Income Accounting </a><br/>


<a href="#" onClick="hide('2enomisss01');hide('2enomisss02');hide('2enomisss03');hide('2enomisss04');hide('2enomisss05');hide('2enomisss06');hide('2enomisss07');hide('2enomisss08');hide('2enomisss09');hide('2enomisss010');hide('2enomisss011');show('2enomisss012');hide('2enomisss013');">SSS - CUR:Economics:Financial Institutions And Regulatory Agencies </a><br/>


<a href="#" onClick="hide('2enomisss01');hide('2enomisss02');hide('2enomisss03');hide('2enomisss04');hide('2enomisss05');hide('2enomisss06');hide('2enomisss07');hide('2enomisss08');hide('2enomisss09');hide('2enomisss010');hide('2enomisss011');hide('2enomisss012');show('2enomisss013');">SSS - CUR:Economics:Money And Inflation/Deflation</a><br/>



</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="2enomisss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2enomisss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2enomisss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2enomisss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2enomisss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2enomisss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2enomisss07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2enomisss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2enomisss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="2enomisss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2enomisss011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2enomisss012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2enomisss013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

        </tr>

                </table></html:form></div>

<div id="Commerce2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions25" method ="Post" enctype="multipart/form-data" onsubmit="return copySub25();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it26.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO9 = (LessonsTO)it26.next();
                                    if (lessonsTO9.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO9);
                                            String st = lessonsTO9.getLessonTitle();
                                            String id = lessonsTO9.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub25();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Commerce Classrooms on OES For O'Level for SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('2comrrsss01');hide('2comrrsss02');hide('2comrrsss03');hide('2comrrsss04');hide('2comrrsss05');hide('2comrrsss06');">SSS - CUR:Commerce:Associations And Enterprises:Career Opportunities  </a><br/>


<a href="#" onClick="hide('2comrrsss01');show('2comrrsss02');hide('2comrrsss03');hide('2comrrsss04');hide('2comrrsss05');hide('2comrrsss06');">SSS - CUR:Commerce:Associations And Enterprises:Cooperative Societies </a><br/>


<a href="#" onClick="hide('2comrrsss01');hide('2comrrsss02');show('2comrrsss03');hide('2comrrsss04');hide('2comrrsss05');hide('2comrrsss06');">SSS - CUR:Commerce:Associations And Enterprises:Public Enterprises and  Limited Companies </a><br/>


<a href="#" onClick="hide('2comrrsss01');hide('2comrrsss02');hide('2comrrsss03');show('2comrrsss04');hide('2comrrsss05');hide('2comrrsss06');">SSS - CUR:Commerce:Associations And Enterprises:Trade Associations and Other enterprises</a><br/>



<a href="#" onClick="hide('2comrrsss01');hide('2comrrsss02');hide('2comrrsss03');hide('2comrrsss04');show('2comrrsss05');hide('2comrrsss06');">SSS - CUR:Commerce:Aids To Trade:Transportation, Communication, Advertising </a><br/>


<a href="#" onClick="hide('2comrrsss01');hide('2comrrsss02');hide('2comrrsss03');hide('2comrrsss04');hide('2comrrsss05');show('2comrrsss06');">SSS - CUR:Commerce:Aids To Trade:Tourism, Insurance, Banking,Warehousing </a><br/>



</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="2comrrsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2comrrsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2comrrsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2comrrsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2comrrsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2comrrsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


        </tr>

                </table></html:form></div>


<div id="Government2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions21" method ="Post" enctype="multipart/form-data" onsubmit="return copySub26();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it29.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO13 = (LessonsTO)it29.next();
                                    if (lessonsTO13.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO13);
                                            String st = lessonsTO13.getLessonTitle();
                                            String id = lessonsTO13.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub221();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Government Classrooms on OES For O'Level for SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('2govmsss01');hide('2govmsss02');hide('2govmsss03');hide('2govmsss04');hide('2govmsss05');hide('2govmsss06');hide('2govmsss07');hide('2govmsss08');hide('2govmsss09')">SSS - CUR:Government:Political Parties, Pressure Groups And Election:  Electoral process </a><br/>


<a href="#" onClick="hide('2govmsss01');show('2govmsss02');hide('2govmsss03');hide('2govmsss04');hide('2govmsss05');hide('2govmsss06');hide('2govmsss07');hide('2govmsss08')hide('2govmsss09')">SSS - CUR:Government:Political Parties, Pressure Groups And Election:Public opinion and Mass Media </a><br/>


<a href="#" onClick="hide('2govmsss01');hide('2govmsss02');show('2govmsss03');hide('2govmsss04');hide('2govmsss05');hide('2govmsss06');hide('2govmsss07');hide('2govmsss08');hide('2govmsss09')"> SSS - CUR:Government:Public Administration: Civil service </a><br/>


<a href="#" onClick="hide('2govmsss01');hide('2govmsss02');hide('2govmsss03');show('2govmsss04');hide('2govmsss05');hide('2govmsss06');hide('2govmsss07');hide('2govmsss08');hide('2govmsss09')"> SSS - CUR:Government:Public Administration:  Public corporations </a><br/>


<a href="#" onClick="hide('2govmsss01');hide('2govmsss02');hide('2govmsss03');hide('2govmsss04');show('2govmsss05');hide('2govmsss06');hide('2govmsss07');hide('2govmsss08');hide('2govmsss09')"> SSS - CUR:Government:Public Administration:  Structure and organisation </a><br/>

<a href="#" onClick="hide('2govmsss01');hide('2govmsss02');hide('2govmsss03');hide('2govmsss04');hide('2govmsss05');show('2govmsss06');hide('2govmsss07');hide('2govmsss08');hide('2govmsss09')"> SSS - CUR:Government:Public Administration:Local government</a><br/>


<a href="#" onClick="hide('2govmsss01');hide('2govmsss02');hide('2govmsss03');hide('2govmsss04');hide('2govmsss05');hide('2govmsss06');show('2govmsss07');hide('2govmsss08');hide('2govmsss09')"> SSS - CUR:Government:Pre Colonial And Colonial Administration In Nigeria</a><br/>


<a href="#" onClick="hide('2govmsss01');hide('2govmsss02');hide('2govmsss03');hide('2govmsss04');hide('2govmsss05');hide('2govmsss06');hide('2govmsss07');show('2govmsss08');hide('2govmsss09')"> SSS - CUR:Government:Pre Colonial And Colonial Administration In Nigeria:  Nationalism </a><br/>


<a href="#" onClick="hide('2govmsss01');hide('2govmsss02');hide('2govmsss03');hide('2govmsss04');hide('2govmsss05');hide('2govmsss06');hide('2govmsss07');hide('2govmsss08');show('2govmsss09')"> SSS - CUR:Government:Pre Colonial And Colonial Administration In Nigeria:Constitutional development in nigeria </a><br/>

</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="2govmsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2govmsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2govmsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2govmsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2govmsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2govmsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2govmsss07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="2govmsss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2govmsss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
        </tr>



                </table></html:form></div>
<div id="Account2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions27" method ="Post" enctype="multipart/form-data" onsubmit="return copySub27();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it32.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO13 = (LessonsTO)it32.next();
                                    if (lessonsTO13.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO13);
                                            String st = lessonsTO13.getLessonTitle();
                                            String id = lessonsTO13.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub27();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

<%-- tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Geography Classrooms on OES For O'Level for SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');hide('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:The Earth And The Solar System </a><br/>


<a href="#" onClick="hide('2geogysss01');show('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');hide('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Environment And Its Resources: Climate </a><br/>

<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');show('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');hide('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Environment And Its Resources: Enviromental Resources and Problems</a><br/>
<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');show('2geogysss04');hide('2geogysss05');hide('2geogysss06');hide('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Environment And Its Resources: Renewable and Non-Renewable Resources </a><br/>


<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');show('2geogysss05');hide('2geogysss06');hide('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Environment And Its Resources: Environmental Conservation </a><br/>


<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');show('2geogysss06');hide('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Regional Geography Of Nigeria: Agriculture</a><br/>

<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Regional Geography Of Nigeria:Transport and Communication in Nigeria </a><br/>


<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');show('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Regional Geography Of Nigeria:Manufacturing Industries in Nigeria </a><br/>


<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');hide('2geogysss08');show('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Regional Geography Of Nigeria:Commercial Activities in Nigeria </a><br/>


<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');hide('2geogysss08');hide('2geogysss09');show('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Map Reading And Interpretation:  Direction and Bearing </a><br/>


<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');show('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Map Reading And Interpretation:Representation of Relief Forms  </a><br/>


<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');show('2geogysss012');hide('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Economic And Human Geography: Population  </a><br/>


<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');show('2geogysss013');hide('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Economic And Human Geography: Settlements </a><br/>

<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');show('2geogysss014');hide('2geogysss015');">SSS - CUR:Geography:Economic And Human Geography: Geo-political Issues  </a><br/>



<a href="#" onClick="hide('2geogysss01');hide('2geogysss02');hide('2geogysss03');hide('2geogysss04');hide('2geogysss05');hide('2geogysss06');show('2geogysss07');hide('2geogysss08');hide('2geogysss09');hide('2geogysss010');hide('2geogysss011');hide('2geogysss012');hide('2geogysss013');hide('2geogysss014');show('2geogysss015');">SSS - CUR:Geography:Geographic Information System (Gis) </a><br/>



</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="2geogysss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2geogysss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2geogysss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2geogysss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2geogysss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2geogysss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2geogysss07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2geogysss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2geogysss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="2geogysss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2geogysss011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2geogysss012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2geogysss013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="2geogysss014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2geogysss015" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>

        </tr --%>
                </table></html:form></div>


  <div id="Agriculture2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions28" method ="Post" enctype="multipart/form-data" onsubmit="return copySub28();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it35.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO31 = (LessonsTO)it35.next();
                                    if (lessonsTO31.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub28();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Agriculture Science Classrooms on OES For O'Level for SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Agricultural Ecology: Plant Nutrient and Nutrient Cycle </a><br/>

<a href="#" onClick="hide('2agculsss01');show('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Agricultural Ecology:  Irrigation and Drainage </a><br/>


<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');show('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Agricultural Ecology: Agricultural Pollution  </a><br/>



<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');show('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Agricultural Engineering:Farm Surveying and Planning  </a><br/>



<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');show('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Agricultural Engineering:Principles of Farm Stead, Planning and Location of Buildings/Structures  </a><br/>


<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');show('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Forestry:Forest Management </a><br/>



<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');show('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Forestry:Agro-forestry Practices in Nigeria </a><br/>


<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');show('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Ornamental Plants:Meaning and Importance of Ornamental Plants </a><br/>


<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');show('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Ornamental Plants: Common Types of Ornamental Plants each type</a><br/>


<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');show('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Ornamental Plants: Settings and Locations for planting each type </a><br/>

<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');show('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Ornamental Plants:  Method of cultivating ornamental plants </a><br/>



<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');show('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Ornamental Plants: Maintenance of ornamental plants </a><br/>



<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');show('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Crop Production: Diseases and Pests of Crop </a><br/>



<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');show('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Crop Production:Weeds and Weed Control </a><br/>


<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');show('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Animal Science:Types and Classification of Farm Animals </a><br/>


<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');show('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Animal Science:Anatomy and Physiology of Farm Animals</a><br/>


<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');show('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');">SSS - CUR :Agriculture :Animal Science:Animal Reproduction </a><br/>


<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');show('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');"> SSS - CUR :Agriculture :Animal Science:Enviromental Physiology </a><br/>


<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');show('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');"> SSS - CUR :Agriculture :Animal Science: Livestock Mangement </a><br/>



<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');show('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');"> SSS - CUR :Agriculture :Animal Science:  Animal Nutrition  </a><br/>


<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');show('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');"> SSS - CUR :Agriculture :Animal Science:Rangeland Mangement</a><br/>


<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');show('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');"> SSS - CUR :Agriculture :Agricultural Economics And Extension: Basic Economic Principles</a><br/>


<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');show('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');"> SSS - CUR :Agriculture :Agricultural Economics And Extension: Factors of Production</a><br/>

<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');show('2agculsss0123');hide('2agculsss0124');hide('2agculsss0125');"> SSS - CUR :Agriculture :Agricultural Economics And Extension: Principles of Demand and Supply </a><br/>


<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');show('2agculsss0124');hide('2agculsss0125');"> SSS - CUR :Agriculture :Agricultural Economics And Extension: Implication of Demand and Supply for Agricultural Production </a><br/>


<a href="#" onClick="hide('2agculsss01');hide('2agculsss02');hide('2agculsss03');hide('2agculsss04');hide('2agculsss05');hide('2agculsss06');hide('2agculsss07');hide('2agculsss08');hide('2agculsss09');hide('2agculsss010');hide('2agculsss011');hide('2agculsss012');hide('2agculsss013');hide('2agculsss014');hide('2agculsss015');hide('2agculsss016');hide('2agculsss017');hide('2agculsss018');hide('2agculsss019');hide('2agculsss0120');hide('2agculsss0121');hide('2agculsss0122');hide('2agculsss0123');hide('2agculsss0124');show('2agculsss0125');"> SSS - CUR :Agriculture :Agricultural Economics And Extension:  Functions  and problems faced by Farm Manager</a><br/>




</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="2agculsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2agculsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2agculsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2agculsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2agculsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2agculsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="2agculsss07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2agculsss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2agculsss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2agculsss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2agculsss011" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2agculsss012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="2agculsss013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2agculsss014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2agculsss015" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2agculsss016" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2agculsss017" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2agculsss018" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="2agculsss019" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2agculsss0120" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2agculsss0121" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2agculsss0122" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2agculsss0123" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2agculsss0124" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2agculsss0125" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
        </tr>
                </table></html:form></div>

<div id="Literature2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions29" method ="Post" enctype="multipart/form-data" onsubmit="return copySub29();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it38.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO31 = (LessonsTO)it38.next();
                                    if (lessonsTO31.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub29();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Geography Classrooms on OES For O'Level for SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('2litesss01');hide('2litesss02');hide('2litesss03');hide('2litesss04');hide('2litesss05');hide('2litesss06');hide('2litesss07');hide('2litesss08');hide('2litesss09');hide('2litesss010');hide('2litesss011');">SSS - CUR: Literature:Poetry: Agbor Dancer J.P. Clark </a><br/>


<a href="#" onClick="hide('2litesss01');show('2litesss02');hide('2litesss03');hide('2litesss04');hide('2litesss05');hide('2litesss06');hide('2litesss07');hide('2litesss08');hide('2litesss09');hide('2litesss010');hide('2litesss011');">SSS - CUR: Literature:Prose: Great Expection-Charles Dickens </a><br/>

<a href="#" onClick="hide('2litesss01');hide('2litesss02');show('2litesss03');hide('2litesss04');hide('2litesss05');hide('2litesss06');hide('2litesss07');hide('2litesss08');hide('2litesss09');hide('2litesss010');hide('2litesss011');">SSS - CUR: Literature:Drama Richardii- Williams Shakespear </a><br/>

<a href="#" onClick="hide('2litesss01');hide('2litesss02');hide('2litesss03');show('2litesss04');hide('2litesss05');hide('2litesss06');hide('2litesss07');hide('2litesss08');hide('2litesss09');hide('2litesss010');hide('2litesss011');">SSS - CUR: Literature:Poetry:Wole Soyinka Post Mortem </a><br/>

<a href="#" onClick="hide('2litesss01');hide('2litesss02');hide('2litesss03');hide('2litesss04');show('2litesss05');hide('2litesss06');hide('2litesss07');hide('2litesss08');hide('2litesss09');hide('2litesss010');hide('2litesss011');">SSS - CUR: Literature:General Introduction To Drama </a><br/>

<a href="#" onClick="hide('2litesss01');hide('2litesss02');hide('2litesss03');hide('2litesss04');hide('2litesss05');show('2litesss06');hide('2litesss07');hide('2litesss08');hide('2litesss09');hide('2litesss010');hide('2litesss011');">SSS - CUR: Literature:General Introduction To Prose </a><br/>

<a href="#" onClick="hide('2litesss01');hide('2litesss02');hide('2litesss03');hide('2litesss04');hide('2litesss05');hide('2litesss06');show('2litesss07');hide('2litesss08');hide('2litesss09');hide('2litesss010');hide('2litesss011');">SSS - CUR: Literature:General Introduction To Poetry </a><br/>

<a href="#" onClick="hide('2litesss01');hide('2litesss02');hide('2litesss03');hide('2litesss04');hide('2litesss05');hide('2litesss06');hide('2litesss07');show('2litesss08');hide('2litesss09');hide('2litesss010');hide('2litesss011');">SSS - CUR: Literature:The Marriage Of Anansewa-Efua Sutherland </a><br/>

<a href="#" onClick="hide('2litesss01');hide('2litesss02');hide('2litesss03');hide('2litesss04');hide('2litesss05');hide('2litesss06');hide('2litesss07');hide('2litesss08');show('2litesss09');hide('2litesss010');hide('2litesss011');">SSS - CUR: Literature:Poetry-The Fulani Creation Story-Anonymous </a><br/>

<a href="#" onClick="hide('2litesss01');hide('2litesss02');hide('2litesss03');hide('2litesss04');hide('2litesss05');hide('2litesss06');hide('2litesss07');hide('2litesss08');hide('2litesss09');show('2litesss010');hide('2litesss011');">SSS - CUR: Literature:Prose Chinua Achebe:Arrow Of God  </a><br/>

<a href="#" onClick="hide('2litesss01');hide('2litesss02');hide('2litesss03');hide('2litesss04');hide('2litesss05');hide('2litesss06');hide('2litesss07');hide('2litesss08');hide('2litesss09');hide('2litesss010');show('2litesss011');">SSS - CUR: Literature:Poetry-A Sulmber Did My Spirit Seal-Williams Wordsworth </a><br/>



</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="2litesss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2litesss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2litesss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2litesss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2litesss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2litesss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2litesss07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>
<div id="2litesss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="tmEn-Cb_lLw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="nf9YCrmya9k" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="2litesss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0UI2vbvaeOo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="2litesss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2litesss011" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="PjSAI0mOobg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="V0V1AGlGN38" style="width:300px; height: 151px;"></div>
</td>
           </tr>
         </table></div>


        </tr>
                </table></html:form></div>

<div id="Civic2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions30" method ="Post" enctype="multipart/form-data" onsubmit="return copySub30();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it41.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO31 = (LessonsTO)it41.next();
                                    if (lessonsTO31.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub30();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Civic Education Classrooms on OES For O'Level for SS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('2civvsss01');hide('2civvsss02');hide('2civvsss03');hide('2civvsss04');hide('2civvsss05');hide('2civvsss06');hide('2civvsss07');hide('2civvsss08');hide('2civvsss09');hide('2civvsss010');hide('2civvsss011');">SSS - CUR:Civic Education:Citizenship: Importance of citizenship education   </a><br/>

<a href="#" onClick="hide('2civvsss01');show('2civvsss02');hide('2civvsss03');hide('2civvsss04');hide('2civvsss05');hide('2civvsss06');hide('2civvsss07');hide('2civvsss08');hide('2civvsss09');hide('2civvsss010');hide('2civvsss011');">SSS - CUR:Civic Education:Democracy And National Development: Capitalist democracy</a><br/>


<a href="#" onClick="hide('2civvsss01');hide('2civvsss02');show('2civvsss03');hide('2civvsss04');hide('2civvsss05');hide('2civvsss06');hide('2civvsss07');hide('2civvsss08');hide('2civvsss09');hide('2civvsss010');hide('2civvsss011');">SSS - CUR:Civic Education:Dangers Of Political Apathy:Meaning and forms of aparthy </a><br/>

<a href="#" onClick="hide('2civvsss01');hide('2civvsss02');hide('2civvsss03');show('2civvsss04');hide('2civvsss05');hide('2civvsss06');hide('2civvsss07');hide('2civvsss08');hide('2civvsss09');hide('2civvsss010');hide('2civvsss011');">SSS - CUR:Civic Education:Achieving Popular Participation In Politics:Popular participation </a><br/>

<a href="#" onClick="hide('2civvsss01');hide('2civvsss02');hide('2civvsss03');hide('2civvsss04');show('2civvsss05');hide('2civvsss06');hide('2civvsss07');hide('2civvsss08');hide('2civvsss09');hide('2civvsss010');hide('2civvsss011');">SSS - CUR:Civic Education:Limitation Of Human Rights:Human Rights </a><br/>

<a href="#" onClick="hide('2civvsss01');hide('2civvsss02');hide('2civvsss03');hide('2civvsss04');hide('2civvsss05');show('2civvsss06');hide('2civvsss07');hide('2civvsss08');hide('2civvsss09');hide('2civvsss010');hide('2civvsss011');">SSS - CUR:Civic Education:Drugs And Drug Abuse: Drug Use, Abuse and Effect</a><br/>

<a href="#" onClick="hide('2civvsss01');hide('2civvsss02');hide('2civvsss03');hide('2civvsss04');hide('2civvsss05');hide('2civvsss06');show('2civvsss07');hide('2civvsss08');hide('2civvsss09');hide('2civvsss010');hide('2civvsss011');">SSS - CUR:Civic Education:Drugs And Drug Abuse: Prevention of Drug Abuse</a><br/>

<a href="#" onClick="hide('2civvsss01');hide('2civvsss02');hide('2civvsss03');hide('2civvsss04');hide('2civvsss05');hide('2civvsss06');hide('2civvsss07');show('2civvsss08');hide('2civvsss09');hide('2civvsss010');hide('2civvsss011');">SSS - CUR:Civic Education:Drugs And Drug Abuse: Drug Law, Enforcement and Adminstration </a><br/>

<a href="#" onClick="hide('2civvsss01');hide('2civvsss02');hide('2civvsss03');hide('2civvsss04');hide('2civvsss05');hide('2civvsss06');hide('2civvsss07');hide('2civvsss08');show('2civvsss09');hide('2civvsss010');hide('2civvsss011');">SSS - CUR:Civic Education:Responsible Parenthood </a><br/>


<a href="#" onClick="hide('2civvsss01');hide('2civvsss02');hide('2civvsss03');hide('2civvsss04');hide('2civvsss05');hide('2civvsss06');hide('2civvsss07');hide('2civvsss08');hide('2civvsss09');show('2civvsss010');hide('2civvsss011');">SSS - CUR:Civic Education:Traffic Regulations </a><br/>


<a href="#" onClick="hide('2civvsss01');hide('2civvsss02');hide('2civvsss03');hide('2civvsss04');hide('2civvsss05');hide('2civvsss06');hide('2civvsss07');hide('2civvsss08');hide('2civvsss09');hide('2civvsss010');show('2civvsss011');">SSS - CUR:Civic Education:Relationships::Interpersonal Relations and Inter-Communal Relationship</a><br/>



</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="2civvsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="2civvsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="2civvsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2civvsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2civvsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2civvsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="2civvsss07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="2civvsss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="2civvsss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="2civvsss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="2civvsss011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

        </tr>


        


                </table></html:form></div>


<div id="Mathematics3" style="DISPLAY:none"> 
									    
<html:form action ="newcgfnspostutme/specifyquestions31" method ="Post" enctype="multipart/form-data" onsubmit="return copySub31();">
											  <table width="808" style="border-style:dotted; "> 
                    <tr><td colspan="3"><br/><h2><font color="blue">All Simulated Practice Past </font><font color="red">Questions on Mathematics</font> <font color="blue">in OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>
 
                                    
                   <tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                     <td width="127"><div align="left">Select A Topic </div></td>
                                     <td width="268" align="left"><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it3.hasNext(); ){    
                                    
                                    LessonsTO lessonsEquationTO11 = (LessonsTO)it3.next();
                                    if (lessonsEquationTO11.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsEquationTO11);
                                            String st = lessonsEquationTO11.getLessonTitle();
                                            String id = lessonsEquationTO11.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                     </html:select></td>
                                      <td width="391" align="left"><a href="javascript:copySub31();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
  </tr>


                   <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Mathematics Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('3matttsss01');hide('3matttsss02');hide('3matttsss03');hide('3matttsss04');hide('3matttsss05');hide('3matttsss06');hide('3matttsss07');hide('3matttsss08');hide('3matttsss09');hide('3matttsss010');hide('3matttsss011');hide('3matttsss012');hide('3matttsss013');hide('3matttsss014');hide('3matttsss015');hide('3matttsss016');hide('3matttsss017');hide('3matttsss018');">SSS - CUR:Mathematics:Number And Numeration:Approximations </a><br/>

<a href="#" onClick="hide('3matttsss01');show('3matttsss02');hide('3matttsss03');hide('3matttsss04');hide('3matttsss05');hide('3matttsss06');hide('3matttsss07');hide('3matttsss08');hide('3matttsss09');hide('3matttsss010');hide('3matttsss011');hide('3matttsss012');hide('3matttsss013');hide('3matttsss014');hide('3matttsss015');hide('3matttsss016');hide('3matttsss017');hide('3matttsss018');">SSS - CUR:Mathematics:Number And Numeration:Sequence and Series </a><br/>


<a href="#" onClick="hide('3matttsss01');hide('3matttsss02');show('3matttsss03');hide('3matttsss04');hide('3matttsss05');hide('3matttsss06');hide('3matttsss07');hide('3matttsss08');hide('3matttsss09');hide('3matttsss010');hide('3matttsss011');hide('3matttsss012');hide('3matttsss013');hide('3matttsss014');hide('3matttsss015');hide('3matttsss016');hide('3matttsss017');hide('3matttsss018');">SSS - CUR:Mathematics: Algebraic Process: Quadratic equation </a><br/>


<a href="#" onClick="hide('3matttsss01');hide('3matttsss02');hide('3matttsss03');show('3matttsss04');hide('3matttsss05');hide('3matttsss06');hide('3matttsss07');hide('3matttsss08');hide('3matttsss09');hide('3matttsss010');hide('3matttsss011');hide('3matttsss012');hide('3matttsss013');hide('3matttsss014');hide('3matttsss015');hide('3matttsss016');hide('3matttsss017');hide('3matttsss018');"> SSS - CUR:Mathematics: Algebraic Process: Simultaneous linear and Quadratic Equations </a><br/>


<a href="#" onClick="hide('3matttsss01');hide('3matttsss02');hide('3matttsss03');hide('3matttsss04');show('3matttsss05');hide('3matttsss06');hide('3matttsss07');hide('3matttsss08');hide('3matttsss09');hide('3matttsss010');hide('3matttsss011');hide('3matttsss012');hide('3matttsss013');hide('3matttsss014');hide('3matttsss015');hide('3matttsss016');hide('3matttsss017');hide('3matttsss018');"> SSS - CUR:Mathematics: Algebraic Process: Simultaneous linear and Quadratic Equations Gradient of a Curve </a><br/>


<a href="#" onClick="hide('3matttsss01');hide('3matttsss02');hide('3matttsss03');hide('3matttsss04');hide('3matttsss05');show('3matttsss06');hide('3matttsss07');hide('3matttsss08');hide('3matttsss09');hide('3matttsss010');hide('3matttsss011');hide('3matttsss012');hide('3matttsss013');hide('3matttsss014');hide('3matttsss015');hide('3matttsss016');hide('3matttsss017');hide('3matttsss018');"> SSS - CUR:Mathematics: Algebraic Process: Logical Reasoning </a><br/>


<a href="#" onClick="hide('3matttsss01');hide('3matttsss02');hide('3matttsss03');hide('3matttsss04');hide('3matttsss05');hide('3matttsss06');show('3matttsss07');hide('3matttsss08');hide('3matttsss09');hide('3matttsss010');hide('3matttsss011');hide('3matttsss012');hide('3matttsss013');hide('3matttsss014');hide('3matttsss015');hide('3matttsss016');hide('3matttsss017');hide('3matttsss018');"> SSS - CUR:Mathematics: Algebraic Process: Linear Inequalities  </a><br/>


<a href="#" onClick="hide('3matttsss01');hide('3matttsss02');hide('3matttsss03');hide('3matttsss04');hide('3matttsss05');hide('3matttsss06');hide('3matttsss07');show('3matttsss08');hide('3matttsss09');hide('3matttsss010');hide('3matttsss011');hide('3matttsss012');hide('3matttsss013');hide('3matttsss014');hide('3matttsss015');hide('3matttsss016');hide('3matttsss017');hide('3matttsss018');"> SSS - CUR:Mathematics: Algebraic Process: Algebraic Fractions </a><br/>


<a href="#" onClick="hide('3matttsss01');hide('3matttsss02');hide('3matttsss03');hide('3matttsss04');hide('3matttsss05');hide('3matttsss06');hide('3matttsss07');hide('3matttsss08');show('3matttsss09');hide('3matttsss010');hide('3matttsss011');hide('3matttsss012');hide('3matttsss013');hide('3matttsss014');hide('3matttsss015');hide('3matttsss016');hide('3matttsss017');hide('3matttsss018');"> SSS - CUR:Mathematics: Geometry: Chord Property   </a><br/>


<a href="#" onClick="hide('3matttsss01');hide('3matttsss02');hide('3matttsss03');hide('3matttsss04');hide('3matttsss05');hide('3matttsss06');hide('3matttsss07');hide('3matttsss08');hide('3matttsss09');show('3matttsss010');hide('3matttsss011');hide('3matttsss012');hide('3matttsss013');hide('3matttsss014');hide('3matttsss015');hide('3matttsss016');hide('3matttsss017');hide('3matttsss018');">SSS - CUR:Mathematics: Geometry: Circle Theorems </a><br/>


<a href="#" onClick="hide('3matttsss01');hide('3matttsss02');hide('3matttsss03');hide('3matttsss04');hide('3matttsss05');hide('3matttsss06');hide('3matttsss07');hide('3matttsss08');hide('3matttsss09');hide('3matttsss010');show('3matttsss011');hide('3matttsss012');hide('3matttsss013');hide('3matttsss014');hide('3matttsss015');hide('3matttsss016');hide('3matttsss017');hide('3matttsss018');">SSS - CUR:Mathematics: Geometry: Trigonometry </a><br/>


<a href="#" onClick="hide('3matttsss01');hide('3matttsss02');hide('3matttsss03');hide('3matttsss04');hide('3matttsss05');hide('3matttsss06');hide('3matttsss07');hide('3matttsss08');hide('3matttsss09');hide('3matttsss010');hide('3matttsss011');show('3matttsss012');hide('3matttsss013');hide('3matttsss014');hide('3matttsss015');hide('3matttsss016');hide('3matttsss017');hide('3matttsss018');">SSS - CUR:Mathematics: Trigonometry:  Bearings </a><br/>


<a href="#" onClick="hide('3matttsss01');hide('3matttsss02');hide('3matttsss03');hide('3matttsss04');hide('3matttsss05');hide('3matttsss06');hide('3matttsss07');hide('3matttsss08');hide('3matttsss09');hide('3matttsss010');hide('3matttsss011');hide('3matttsss012');show('3matttsss013');hide('3matttsss014');hide('3matttsss015');hide('3matttsss016');hide('3matttsss017');hide('3matttsss018');">SSS - CUR:Mathematics: Trigonometry: Measures of Central Tendency </a><br/>

<a href="#" onClick="hide('3matttsss01');hide('3matttsss02');hide('3matttsss03');hide('3matttsss04');hide('3matttsss05');hide('3matttsss06');hide('3matttsss07');hide('3matttsss08');hide('3matttsss09');hide('3matttsss010');hide('3matttsss011');hide('3matttsss012');hide('3matttsss013');show('3matttsss014');hide('3matttsss015');hide('3matttsss016');hide('3matttsss017');hide('3matttsss018');">SSS - CUR:Mathematics: Statistics: Measures of Dispersion</a><br/>


<a href="#" onClick="hide('3matttsss01');hide('3matttsss02');hide('3matttsss03');hide('3matttsss04');hide('3matttsss05');hide('3matttsss06');hide('3matttsss07');hide('3matttsss08');hide('3matttsss09');hide('3matttsss010');hide('3matttsss011');hide('3matttsss012');hide('3matttsss013');hide('3matttsss014');show('3matttsss015');hide('3matttsss016');hide('3matttsss017');hide('3matttsss018');">SSS - CUR:Mathematics: Statistics:  Histograms of Grouped Data</a><br/>


<a href="#" onClick="hide('3matttsss01');hide('3matttsss02');hide('3matttsss03');hide('3matttsss04');hide('3matttsss05');hide('3matttsss06');hide('3matttsss07');hide('3matttsss08');hide('3matttsss09');hide('3matttsss010');hide('3matttsss011');hide('3matttsss012');hide('3matttsss013');hide('3matttsss014');hide('3matttsss015');show('3matttsss016');hide('3matttsss017');hide('3matttsss018');">SSS - CUR:Mathematics: Statistics: Cummulative Frequency graph </a><br/>


<a href="#" onClick="hide('3matttsss01');hide('3matttsss02');hide('3matttsss03');hide('3matttsss04');hide('3matttsss05');hide('3matttsss06');hide('3matttsss07');hide('3matttsss08');hide('3matttsss09');hide('3matttsss010');hide('3matttsss011');hide('3matttsss012');hide('3matttsss013');hide('3matttsss014');hide('3matttsss015');hide('3matttsss016');show('3matttsss017');hide('3matttsss018');">SSS - CUR:Mathematics: Statistics: Measures of central tendency for grouped data </a><br/>


<a href="#" onClick="hide('3matttsss01');hide('3matttsss02');hide('3matttsss03');hide('3matttsss04');hide('3matttsss05');hide('3matttsss06');hide('3matttsss07');hide('3matttsss08');hide('3matttsss09');hide('3matttsss010');hide('3matttsss011');hide('3matttsss012');hide('3matttsss013');hide('3matttsss014');hide('3matttsss015');hide('3matttsss016');hide('3matttsss017');show('3matttsss018');">SSS - CUR:Mathematics: Statistics:  Probability </a><br/>



</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="3matttsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="3matttsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3matttsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3matttsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3matttsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3matttsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3matttsss07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3matttsss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3matttsss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3matttsss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3matttsss011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3matttsss012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3matttsss013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3matttsss014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3matttsss015" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3matttsss016" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3matttsss017" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


<div id="3matttsss018" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
        </tr>


                </table></html:form></div>

                
  

  <div id="English3" style="DISPLAY:none"> 
<html:form action ="newcgfnspostutme/specifyquestions32" method ="Post" enctype="multipart/form-data" onsubmit="return copySub32();">

											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it6.hasNext(); ){    
                                    
                                    LessonsTO lessons2 = (LessonsTO)it6.next();
                                    if (lessons2.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessons2 );
                                            String st = lessons2.getLessonTitle();
                                            String id = lessons2.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub32();" >
		 			        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For O'Level SS 3</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('3enlllsss01');hide('3enlllsss02');hide('3enlllsss03');">SSS - CUR: English :Vocabulary Development:  Idioms and Idiomatic Expressions </a><br/>

<a href="#" onClick="show('3enlllsss01');show('3enlllsss02');hide('3enlllsss03');">SSS - CUR: English :English Grammatical Structures : Nouns, Pronouns, Verbs, Tenses </a><br/>

<a href="#" onClick="show('3enlllsss01');hide('3enlllsss02');show('3enlllsss03');">SSS - CUR: English :English Grammatical Structures : Adjectives and Adjuncts</a><br/></td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="3enlllsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="3enlllsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>

<div id="3enlllsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
        </tr>

                </table></html:form></div>



<div id="Chemistry3" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions33" method ="Post" enctype="multipart/form-data" onsubmit="return copySub33();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it9.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO3 = (LessonsTO)it9.next();
                                    if (lessonsTO3.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO3);
                                            String st = lessonsTO3.getLessonTitle();
                                            String id = lessonsTO3.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub33();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                          
                             		  
								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Chemistry Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="http://www.rsc.org/learn-chemistry/resource/res00001534/chemical-tests#!cmpid=CMP00005894">More About O'Level Chemistry. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('3chistyyysss01');hide('3chistyyysss02');hide('3chistyyysss03');hide('3chistyyysss04');hide('3chistyyysss05');hide('3chistyyysss06');hide('3chistyyysss07');">SSS - CUR: Chemistry: Chemical World:  Quantitative and Qualitative Analysis </a><br/>


<a href="#" onClick="show('3chistyyysss01');hide('3chistyyysss02');hide('3chistyyysss03');hide('3chistyyysss04');hide('3chistyyysss05');hide('3chistyyysss06');hide('3chistyyysss07');">SSS - CUR: Chemistry: Chemistry And Industry: Petroleum or Crude Oil </a><br/>

<a href="#" onClick="show('3chistyyysss01');hide('3chistyyysss02');hide('3chistyyysss03');hide('3chistyyysss04');hide('3chistyyysss05');hide('3chistyyysss06');hide('3chistyyysss07');">SSS - CUR: Chemistry: Chemistry And Industry:  Metals and Iron </a><br/>
<a href="#" onClick="show('3chistyyysss01');hide('3chistyyysss02');hide('3chistyyysss03');hide('3chistyyysss04');hide('3chistyyysss05');hide('3chistyyysss06');hide('3chistyyysss07');">SSS - CUR: Chemistry: Chemistry And Industry: Ethical, Legal and Social Issues</a><br/>

<a href="#" onClick="show('3chistyyysss01');hide('3chistyyysss02');hide('3chistyyysss03');hide('3chistyyysss04');hide('3chistyyysss05');hide('3chistyyysss06');hide('3chistyyysss07');">SSS - CUR: Chemistry: Chemistry Of Life:  Fats and Oil </a><br/>

<a href="#" onClick="show('3chistyyysss01');hide('3chistyyysss02');hide('3chistyyysss03');hide('3chistyyysss04');hide('3chistyyysss05');hide('3chistyyysss06');hide('3chistyyysss07');">SSS - CUR: Chemistry: Chemistry Of Life:Soap and Detergents</a><br/>

<a href="#" onClick="show('3chistyyysss01');hide('3chistyyysss02');hide('3chistyyysss03');hide('3chistyyysss04');hide('3chistyyysss05');hide('3chistyyysss06');hide('3chistyyysss07');">SSS - CUR: Chemistry: Chemistry Of Life : Giant Molecules (Sugars, Starch, Proteins)</a><br/>


</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="3chistyyysss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="3chistyyysss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3chistyyysss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3chistyyysss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3chistyyysss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3chistyyysss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3chistyyysss07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

        </tr>                </table></html:form></div>





<div id="Physics3" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions34" method ="Post" enctype="multipart/form-data" onsubmit="return copySub34();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />
 

                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it12.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO4 = (LessonsTO)it12.next();
                                    if (lessonsTO4.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO4);
                                            String st = lessonsTO4.getLessonTitle();
                                            String id = lessonsTO4.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                      <td align="left"><a href="javascript:copySub34();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>


	  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Physics Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="http://www.rsc.org/learn-chemistry/resource/res00001534/chemical-tests#!cmpid=CMP00005894">More About O'Level Chemistry. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('3pysicccsss01');hide('3pysicccsss02')hide('3pysicccsss03');hide('3pysicccsss04');hide('3pysicccsss05');hide('3pysicccsss06');hide('3pysicccsss07');hide('3pysicccsss08');hide('3pysicccsss09');hide('3pysicccsss010');hide('3pysicccsss011');hide('3pysicccsss012');hide('3pysicccsss013');hide('3pysicccsss014');hide('3pysicccsss015');hide('3pysicccsss016');hide('3pysicccsss017');;">SSS - CUR : Physics: Conservation Principles: Energy and Society </a><br/>


<a href="#" onClick="hide('3pysicccsss01');show('3pysicccsss02');hide('3pysicccsss03');hide('3pysicccsss04');hide('3pysicccsss05');hide('3pysicccsss06');hide('3pysicccsss07');hide('3pysicccsss08');hide('3pysicccsss09');hide('3pysicccsss010');hide('3pysicccsss011');hide('3pysicccsss012');hide('3pysicccsss013');hide('3pysicccsss014');hide('3pysicccsss015');hide('3pysicccsss016');hide('3pysicccsss017');">SSS - CUR : Physics: Conservation Principles: Conversion of Energy  </a><br/>


<a href="#" onClick="hide('3pysicccsss01');hide('3pysicccsss02');show('3pysicccsss03');hide('3pysicccsss04');hide('3pysicccsss05');hide('3pysicccsss06');hide('3pysicccsss07');hide('3pysicccsss08');hide('3pysicccsss09');hide('3pysicccsss010');hide('3pysicccsss011');hide('3pysicccsss012');hide('3pysicccsss013');hide('3pysicccsss014');hide('3pysicccsss015');hide('3pysicccsss016');hide('3pysicccsss017');">SSS - CUR : Physics: Waves,Motion Without Material Transfer </a><br/>


<a href="#" onClick="hide('3pysicccsss01');hide('3pysicccsss02');hide('3pysicccsss03');show('3pysicccsss04');hide('3pysicccsss05');hide('3pysicccsss06');hide('3pysicccsss07');hide('3pysicccsss08');hide('3pysicccsss09');hide('3pysicccsss010');hide('3pysicccsss011');hide('3pysicccsss012');hide('3pysicccsss013');hide('3pysicccsss014');hide('3pysicccsss015');hide('3pysicccsss016');hide('3pysicccsss017');">SSS - CUR : Physics: Fields At Rest And In Motion: Gravitational and Electric Field</a><br/>

<a href="#" onClick="hide('3pysicccsss01');hide('3pysicccsss02');hide('3pysicccsss03');hide('3pysicccsss04');show('3pysicccsss05');hide('3pysicccsss06');hide('3pysicccsss07');hide('3pysicccsss08');hide('3pysicccsss09');hide('3pysicccsss010');hide('3pysicccsss011');hide('3pysicccsss012');hide('3pysicccsss013');hide('3pysicccsss014');hide('3pysicccsss015');hide('3pysicccsss016');hide('3pysicccsss017');">SSS - CUR : Physics: Fields At Rest And In Motion: Magnetic fields and Electro -Magnectic Fields</a><br/>


<a href="#" onClick="hide('3pysicccsss01');hide('3pysicccsss02');hide('3pysicccsss03');hide('3pysicccsss04');hide('3pysicccsss05');show('3pysicccsss06');hide('3pysicccsss07');hide('3pysicccsss08');hide('3pysicccsss09');hide('3pysicccsss010');hide('3pysicccsss011');hide('3pysicccsss012');hide('3pysicccsss013');hide('3pysicccsss014');hide('3pysicccsss015');hide('3pysicccsss016');hide('3pysicccsss017');">SSS - CUR : Physics: Fields At Rest And In Motion: Simple A.C. circuits</a><br/>

<a href="#" onClick="hide('3pysicccsss01');hide('3pysicccsss02');hide('3pysicccsss03');hide('3pysicccsss04');hide('3pysicccsss05');hide('3pysicccsss06');show('3pysicccsss07');hide('3pysicccsss08');hide('3pysicccsss09');hide('3pysicccsss010');hide('3pysicccsss011');hide('3pysicccsss012');hide('3pysicccsss013');hide('3pysicccsss014');hide('3pysicccsss015');hide('3pysicccsss016');hide('3pysicccsss017');">SSS - CUR : Physics:Energy Quantization And Duality Of Matter: Models of the atom </a><br/>


<a href="#" onClick="hide('3pysicccsss01');hide('3pysicccsss02');hide('3pysicccsss03');hide('3pysicccsss04');hide('3pysicccsss05');hide('3pysicccsss06');hide('3pysicccsss07');show('3pysicccsss08');hide('3pysicccsss09');hide('3pysicccsss010');hide('3pysicccsss011');hide('3pysicccsss012');hide('3pysicccsss013');hide('3pysicccsss014');hide('3pysicccsss015');hide('3pysicccsss016');hide('3pysicccsss017');">SSS - CUR : Physics:Energy Quantization And Duality Of Matter: Nucleus </a><br/>


<a href="#" onClick="hide('3pysicccsss01');hide('3pysicccsss02');hide('3pysicccsss03');hide('3pysicccsss04');hide('3pysicccsss05');hide('3pysicccsss06');hide('3pysicccsss07');hide('3pysicccsss08');show('3pysicccsss09');hide('3pysicccsss010');hide('3pysicccsss011');hide('3pysicccsss012');hide('3pysicccsss013');hide('3pysicccsss014');hide('3pysicccsss015');hide('3pysicccsss016');hide('3pysicccsss017');">SSS - CUR : Physics:Energy Quantization And Duality Of Matter:Energy quantization </a><br/>


<a href="#" onClick="hide('3pysicccsss01');hide('3pysicccsss02');hide('3pysicccsss03');hide('3pysicccsss04');hide('3pysicccsss05');hide('3pysicccsss06');hide('3pysicccsss07');hide('3pysicccsss08');hide('3pysicccsss09');show('3pysicccsss010');hide('3pysicccsss011');hide('3pysicccsss012');hide('3pysicccsss013');hide('3pysicccsss014');hide('3pysicccsss015');hide('3pysicccsss016');hide('3pysicccsss017');">SSS - CUR : Physics:Energy Quantization And Duality Of Matter:Duality of Matter</a><br/>


<a href="#" onClick="hide('3pysicccsss01');hide('3pysicccsss02');hide('3pysicccsss03');hide('3pysicccsss04');hide('3pysicccsss05');hide('3pysicccsss06');hide('3pysicccsss07');hide('3pysicccsss08');hide('3pysicccsss09');hide('3pysicccsss010');show('3pysicccsss011');hide('3pysicccsss012');hide('3pysicccsss013');hide('3pysicccsss014');hide('3pysicccsss015');hide('3pysicccsss016');hide('3pysicccsss017');">SSS - CUR : Physics:Physics In Technology: Electroplating and Battery </a><br/>

<a href="#" onClick="hide('3pysicccsss01');hide('3pysicccsss02');hide('3pysicccsss03');hide('3pysicccsss04');hide('3pysicccsss05');hide('3pysicccsss06');hide('3pysicccsss07');hide('3pysicccsss08');hide('3pysicccsss09');hide('3pysicccsss010');hide('3pysicccsss011');show('3pysicccsss012');hide('3pysicccsss013');hide('3pysicccsss014');hide('3pysicccsss015');hide('3pysicccsss016');hide('3pysicccsss017');">SSS - CUR : Physics: Physics In Technology: Application of Electromagnetic field </a><br/>


<a href="#" onClick="hide('3pysicccsss01');hide('3pysicccsss02');hide('3pysicccsss03');hide('3pysicccsss04');hide('3pysicccsss05');hide('3pysicccsss06');hide('3pysicccsss07');hide('3pysicccsss08');hide('3pysicccsss09');hide('3pysicccsss010');hide('3pysicccsss011');hide('3pysicccsss012');show('3pysicccsss013');hide('3pysicccsss014');hide('3pysicccsss015');hide('3pysicccsss016');hide('3pysicccsss017');">SSS - CUR : Physics: Physics In Technology: Transmission systems</a><br/>


<a href="#" onClick="hide('3pysicccsss01');hide('3pysicccsss02');hide('3pysicccsss03');hide('3pysicccsss04');hide('3pysicccsss05');hide('3pysicccsss06');hide('3pysicccsss07');hide('3pysicccsss08');hide('3pysicccsss09');hide('3pysicccsss010');hide('3pysicccsss011');hide('3pysicccsss012');hide('3pysicccsss013');show('3pysicccsss014');hide('3pysicccsss015');hide('3pysicccsss016');hide('3pysicccsss017');">SSS - CUR : Physics: Physics In Technology: Uses and repairs of machines </a><br/>


<a href="#" onClick="hide('3pysicccsss01');hide('3pysicccsss02');hide('3pysicccsss03');hide('3pysicccsss04');hide('3pysicccsss05');hide('3pysicccsss06');hide('3pysicccsss07');hide('3pysicccsss08');hide('3pysicccsss09');hide('3pysicccsss010');hide('3pysicccsss011');hide('3pysicccsss012');hide('3pysicccsss013');hide('3pysicccsss014');show('3pysicccsss015');hide('3pysicccsss016');hide('3pysicccsss017');">SSS - CUR : Physics: Physics In Technology: Dams and Energy Production</a><br/>


<a href="#" onClick="hide('3pysicccsss01');hide('3pysicccsss02');hide('3pysicccsss03');hide('3pysicccsss04');hide('3pysicccsss05');hide('3pysicccsss06');hide('3pysicccsss07');hide('3pysicccsss08');hide('3pysicccsss09');hide('3pysicccsss010');hide('3pysicccsss011');hide('3pysicccsss012');hide('3pysicccsss013');hide('3pysicccsss014');hide('3pysicccsss015');show('3pysicccsss016');hide('3pysicccsss017');">SSS - CUR : Physics: Physics In Technology:  Rockets and Satellites</a><br/>


<a href="#" onClick="hide('3pysicccsss01');hide('3pysicccsss02');hide('3pysicccsss03');hide('3pysicccsss04');hide('3pysicccsss05');hide('3pysicccsss06');hide('3pysicccsss07');hide('3pysicccsss08');hide('3pysicccsss09');hide('3pysicccsss010');hide('3pysicccsss011');hide('3pysicccsss012');hide('3pysicccsss013');hide('3pysicccsss014');hide('3pysicccsss015');hide('3pysicccsss016');show('3pysicccsss017');">SSS - CUR : Physics: Physics In Technology: Niger-SAT I, NICOM-SAT I </a><br/>

</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="3pysicccsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="3pysicccsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3pysicccsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3pysicccsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3pysicccsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3pysicccsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


<div id="3pysicccsss07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3pysicccsss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3pysicccsss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3pysicccsss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


<div id="3pysicccsss011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3pysicccsss012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3pysicccsss013" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3pysicccsss014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3pysicccsss015" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3pysicccsss016" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3pysicccsss017" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
        </tr>         



                </table></html:form></div>


<div id="Biology3" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions35" method ="Post" enctype="multipart/form-data" onsubmit="return copySub35();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it15.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO5 = (LessonsTO)it15.next();
                                    if (lessonsTO5.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO5);
                                            String st = lessonsTO5.getLessonTitle();
                                            String id = lessonsTO5.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub35();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Biology Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="http://www.rsc.org/learn-chemistry/resource/res00001534/chemical-tests#!cmpid=CMP00005894">More About O'Level Chemistry. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('3bioyyysss01');hide('3bioyyysss02');hide('3bioyyysss03');hide('3bioyyysss04');hide('3bioyyysss05');hide('3bioyyysss06');hide('3bioyyysss07');hide('3bioyyysss08');hide('3bioyyysss09');">SSS - CUR: Biology: The Organism At Work:  Regulation of Internal Environment</a><br/>


<a href="#" onClick="hide('3bioyyysss01');show('3bioyyysss02');hide('3bioyyysss03');hide('3bioyyysss04');hide('3bioyyysss05');hide('3bioyyysss06');hide('3bioyyysss07');hide('3bioyyysss08');hide('3bioyyysss09');">SSS - CUR: Biology: The Organism At Work: Nervous Co-ordination and Sense Organs</a><br/>


<a href="#" onClick="hide('3bioyyysss01');hide('3bioyyysss02');show('3bioyyysss03');hide('3bioyyysss04');hide('3bioyyysss05');hide('3bioyyysss06');hide('3bioyyysss07');hide('3bioyyysss08');hide('3bioyyysss09');">SSS - CUR: Biology: The Organism And Its Environment:  Ecology of Population </a><br/>


<a href="#" onClick="hide('3bioyyysss01');hide('3bioyyysss02');hide('3bioyyysss03');show('3bioyyysss04');hide('3bioyyysss05');hide('3bioyyysss06');hide('3bioyyysss07');hide('3bioyyysss08');hide('3bioyyysss09');">SSS - CUR: Biology: The Organism And Its Environment: Balance in Nature</a><br/>


<a href="#" onClick="hide('3bioyyysss01');hide('3bioyyysss02');hide('3bioyyysss03');hide('3bioyyysss04');show('3bioyyysss05');hide('3bioyyysss06');hide('3bioyyysss07');hide('3bioyyysss08');hide('3bioyyysss09');">SSS - CUR: Biology: Continuity Of Life: Reproductive System and Reproduction in Humans </a><br/>


<a href="#" onClick="hide('3bioyyysss01');hide('3bioyyysss02');hide('3bioyyysss03');hide('3bioyyysss04');hide('3bioyyysss05');show('3bioyyysss06');hide('3bioyyysss07');hide('3bioyyysss08');hide('3bioyyysss09');">SSS - CUR: Biology: Continuity Of Life: Development of New Seeds</a><br/>


<a href="#" onClick="hide('3bioyyysss01');hide('3bioyyysss02');hide('3bioyyysss03');hide('3bioyyysss04');hide('3bioyyysss05');hide('3bioyyysss06');show('3bioyyysss07');hide('3bioyyysss08');hide('3bioyyysss09');">SSS - CUR: Biology: Continuity Of Life: Fruits, Reproductive Behaviours </a><br/>

<a href="#" onClick="hide('3bioyyysss01');hide('3bioyyysss02');hide('3bioyyysss03');hide('3bioyyysss04');hide('3bioyyysss05');hide('3bioyyysss06');hide('3bioyyysss07');show('3bioyyysss08');hide('3bioyyysss09');">SSS - CUR: Biology: Continuity Of Life:  Biology of Heredity (Genetics) </a><br/>

<a href="#" onClick="hide('3bioyyysss01');hide('3bioyyysss02');hide('3bioyyysss03');hide('3bioyyysss04');hide('3bioyyysss05');hide('3bioyyysss06');hide('3bioyyysss07');hide('3bioyyysss08');show('3bioyyysss09');">SSS - CUR: Biology: Continuity Of Life: Evolution </a><br/>


</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="3bioyyysss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="3bioyyysss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3bioyyysss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3bioyyysss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3bioyyysss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3bioyyysss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3bioyyysss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3bioyyysss07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3bioyyysss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3bioyyysss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


        </tr>  

	
                  </table></html:form></div>


<div id="Geography3" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions36" method ="Post" enctype="multipart/form-data" onsubmit="return copySub36();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it18.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO6 = (LessonsTO)it18.next();
                                    if (lessonsTO6.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO6);
                                            String st = lessonsTO6.getLessonTitle();
                                            String id = lessonsTO6.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub36();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>


								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Geography Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('3gegrapsss01');hide('3gegrapsss02');hide('3gegrapsss03');hide('3gegrapsss04');hide('3gegrapsss05');hide('3gegrapsss06');hide('3gegrapsss07');hide('3gegrapsss08');hide('3gegrapsss09');">SSS - CUR: Geography:The Earth And The Solar System : Earth's Internal Processes </a><br/>

<a href="#" onClick="show('3gegrapsss01');hide('3gegrapsss02');hide('3gegrapsss03');hide('3gegrapsss04');hide('3gegrapsss05');hide('3gegrapsss06');hide('3gegrapsss07');hide('3gegrapsss08');hide('3gegrapsss09');">SSS - CUR: Geography:The Earth And The Solar System : Denudational Processes </a><br/>


<a href="#" onClick="show('3gegrapsss01');hide('3gegrapsss02');hide('3gegrapsss03');hide('3gegrapsss04');hide('3gegrapsss05');hide('3gegrapsss06');hide('3gegrapsss07');hide('3gegrapsss08');hide('3gegrapsss09');">SSS - CUR: Geography:The Earth And The Solar System : Weathering </a><br/>


<a href="#" onClick="show('3gegrapsss01');hide('3gegrapsss02');hide('3gegrapsss03');hide('3gegrapsss04');hide('3gegrapsss05');hide('3gegrapsss06');hide('3gegrapsss07');hide('3gegrapsss08');hide('3gegrapsss09');">SSS - CUR: Geography:The Earth And The Solar System : Mass Movements </a><br/>

<a href="#" onClick="show('3gegrapsss01');hide('3gegrapsss02');hide('3gegrapsss03');hide('3gegrapsss04');hide('3gegrapsss05');hide('3gegrapsss06');hide('3gegrapsss07');hide('3gegrapsss08');hide('3gegrapsss09');">SSS - CUR: Geography: Environment And Its Resources : Climatic Change</a><br/>

<a href="#" onClick="show('3gegrapsss01');hide('3gegrapsss02');hide('3gegrapsss03');hide('3gegrapsss04');hide('3gegrapsss05');hide('3gegrapsss06');hide('3gegrapsss07');hide('3gegrapsss08');hide('3gegrapsss09');">SSS - CUR: Geography: Regional Geography Of Nigeria: ECOWAS</a><br/>


<a href="#" onClick="show('3gegrapsss01');hide('3gegrapsss02');hide('3gegrapsss03');hide('3gegrapsss04');hide('3gegrapsss05');hide('3gegrapsss06');hide('3gegrapsss07');hide('3gegrapsss08');hide('3gegrapsss09');">SSS - CUR: Geography: Economic And Human Geography: Trade, Tourism</a><br/>

<a href="#" onClick="show('3gegrapsss01');hide('3gegrapsss02');hide('3gegrapsss03');hide('3gegrapsss04');hide('3gegrapsss05');hide('3gegrapsss06');hide('3gegrapsss07');hide('3gegrapsss08');hide('3gegrapsss09');">SSS - CUR: Geography: Geographic Information System (GIS): Satellite Remote Sensing</a><br/>

<a href="#" onClick="show('3gegrapsss01');hide('3gegrapsss02');hide('3gegrapsss03');hide('3gegrapsss04');hide('3gegrapsss05');hide('3gegrapsss06');hide('3gegrapsss07');hide('3gegrapsss08');hide('3gegrapsss09');"> SSS - CUR: Geography: Geographic Information System (GIS): GIS Application</a><br/>


</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="3gegrapsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="3gegrapsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3gegrapsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3gegrapsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3gegrapsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3gegrapsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3gegrapsss07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3gegrapsss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3gegrapsss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

        </tr>   

                </table></html:form></div>


<div id="History3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions37" method ="Post" enctype="multipart/form-data" onsubmit="return copySub37();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it21.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it21.next();
                                    if (lessonsTO7.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub37();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

 <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Chemistry Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="http://www.rsc.org/learn-chemistry/resource/res00001534/chemical-tests#!cmpid=CMP00005894">More About O'Level Chemistry. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR: History: Africa And The Wider World Since 1800: Islamic Movement and the establishment of Muslim States in West Africa  </a><br/>


<a href="#" onClick="hide('3hisyyysss01');show('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR: History: Africa And The Wider World Since 1800: The Jihad of Ahmadu Seku </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');show('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR: History: Africa And The Wider World Since 1800: The Jihad of Alhaji Umar </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');show('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR: History: Africa And The Wider World Since 1800: The Activities of Samori Toure</a><br/>



<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');show('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR: History: Africa And The Wider World Since 1800: The Muslim states in the face of European Colonization </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');show('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR: History: Africa And The Wider World Since 1800: Christian Missionary Activity in West Africa</a><br/>



<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');show('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR: History: Africa And The Wider World Since 1800:Impact of Christian Missionary Activities in West Africa </a><br/>



<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');show('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR: History: West Africa And African History: Empires in Western Sudan </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');show('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR: History: The Scramble For And Partition Of Africa: The Industrial Revolution </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');show('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR: History: The Scramble For And Partition Of Africa:The Berlin Conference and Partition of Africa</a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');show('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR: History: Colonial Rule In Africa:  Colonial subjugation, occupation and African Reaction</a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');show('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR: History: Colonial Rule In Africa:  Colonial Rule in Africa</a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');show('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR: History: Colonial Rule In Africa: Consolidation of European Culture in Africa</a><br/>



<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');show('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR: History: Colonial Rule In Africa:The Colonial Economy and the Under-development of Africa </a><br/>



<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');show('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR: History: Colonial Rule In Africa:Colonial Africa and the Two World Wars   </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');show('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR: History: Nationalist Movements : Colonial Policies and African Discontent </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');show('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR : History :Formation of Political Parties and Association in West Africa: Colonial Policies </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');show('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR :History:Prelude To Apartheid: Apartheid Legislation and the Suppression of African Nationalist Movement </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');show('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR : History: Prelude To Apartheid:  External Reaction to Apartheid </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');show('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR :History: Prelude To Apartheid: The O.A.U. and Apartheid </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');show('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR :History: Problems Of Independent African States: Neo-Colonialism and Political Development </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');show('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR : History: Problems Of Independent African States: Neo-Colonialism and Economic Under-Development </a><br/>

<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');show('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR : History: Problems Of Independent African States: Unequal development within States and Instability </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');show('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR : History: History And Global Issues:The Military intervention in African Politics </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');show('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR : History: History And Global Issues:The Military intervention in African PoliticsBoundary Disputes and the Threat to African Unity </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');show('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR :History: History And Global Issues:The Commonwealth, OAU (AU), ECOWAS, UNO and OPEC </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');show('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR :History: History And Global Issues:The Commonwealth, OAU (AU), ECOWAS, UNO and OPEC </a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');show('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR :History: History And Global Issues:Racism and the African </a><br/>

<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');show('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR :History: History And Global Issues: Debt Relief and International Aids</a><br/>


<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');show('3hisyyysss0129');hide('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR :History :History And Global Issues:  Peacekeeping and Socio-political Interest of the Developed Societies</a><br/>

<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');show('3hisyyysss0130');hide('3hisyyysss0131');">SSS - CUR :History: History And Global Issues: Armaments, Nuclear Science and World Peace</a><br/>

<a href="#" onClick="hide('3hisyyysss01');hide('3hisyyysss02');hide('3hisyyysss03');hide('3hisyyysss04');hide('3hisyyysss05');hide('3hisyyysss06');hide('3hisyyysss07');hide('3hisyyysss08');hide('3hisyyysss09');hide('3hisyyysss010');hide('3hisyyysss011');hide('3hisyyysss012');hide('3hisyyysss013');hide('3hisyyysss014');hide('3hisyyysss015');hide('3hisyyysss016');hide('3hisyyysss017');hide('3hisyyysss018');hide('3hisyyysss019');hide('3hisyyysss0120');hide('3hisyyysss0121');hide('3hisyyysss0122');hide('3hisyyysss0123');hide('3hisyyysss0124');hide('3hisyyysss0125');hide('3hisyyysss0126');hide('3hisyyysss0127');hide('3hisyyysss0128');hide('3hisyyysss0129');hide('3hisyyysss0130');show('3hisyyysss0131');">SSS - CUR :History: History And Global Issues:  Millennium Development Goals (MDG) and NEEDS</a><br/>

</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="3hisyyysss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="3hisyyysss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3hisyyysss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3hisyyysss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3hisyyysss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3hisyyysss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


<div id="3hisyyysss07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3hisyyysss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3hisyyysss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3hisyyysss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


<div id="3hisyyysss011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3hisyyysss012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3hisyyysss013" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3hisyyysss014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3hisyyysss015" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3hisyyysss016" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3hisyyysss017" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>


<div id="3hisyyysss018" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3hisyyysss019" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3hisyyysss0120" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3hisyyysss0121" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


<div id="3hisyyysss0122" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3hisyyysss0123" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3hisyyysss0124" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3hisyyysss0125" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3hisyyysss0126" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3hisyyysss0127" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3hisyyysss0128" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

<div id="3hisyyysss0129" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3hisyyysss0130" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3hisyyysss0131" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>

        </tr>   

                </table></html:form></div>


<div id="Computer3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions38" method ="Post" enctype="multipart/form-data" onsubmit="return copySub38();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it45.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO31 = (LessonsTO)it45.next();
                                    if (lessonsTO31.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub38();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Chemistry Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('3coputrrrss01');hide('3coputrrrss02');hide('3coputrrrss03');hide('3coputrrrss04');hide('3coputrrrss05');hide('3coputrrrss06');hide('3coputrrrss07');hide('3coputrrrss08');">SSS - CUR: Computer :Networking and World Wide Web </a><br/>

<a href="#" onClick="hide('3coputrrrss01');show('3coputrrrss02');hide('3coputrrrss03');hide('3coputrrrss04');hide('3coputrrrss05');hide('3coputrrrss06');hide('3coputrrrss07');hide('3coputrrrss08');">SSS - CUR: Computer : Cables & Connectors</a><br/>

<a href="#" onClick="hide('3coputrrrss01');hide('3coputrrrss02');show('3coputrrrss03');hide('3coputrrrss04');hide('3coputrrrss05');hide('3coputrrrss06');hide('3coputrrrss07');hide('3coputrrrss08');">SSS - CUR: Computer : Computer Applications: Database and Graphics</a><br/>


<a href="#" onClick="hide('3coputrrrss01');hide('3coputrrrss02');hide('3coputrrrss03');show('3coputrrrss04');hide('3coputrrrss05');hide('3coputrrrss06');hide('3coputrrrss07');hide('3coputrrrss08');">SSS - CUR: Computer : Problems - Solving Skills: BASIC programme</a><br/>


<a href="#" onClick="hide('3coputrrrss01');hide('3coputrrrss02');hide('3coputrrrss03');hide('3coputrrrss04');show('3coputrrrss05');hide('3coputrrrss06');hide('3coputrrrss07');hide('3coputrrrss08');">SSS - CUR: Computer : Problems - Solving Skills: High Level Languages (H.L.L.)</a><br/>


<a href="#" onClick="hide('3coputrrrss01');hide('3coputrrrss02');hide('3coputrrrss03');hide('3coputrrrss04');hide('3coputrrrss05');show('3coputrrrss06');hide('3coputrrrss07');hide('3coputrrrss08');">SSS - CUR: Computer : Coding Systems In Computer: Overview of Number BASES(H.L.L.)</a><br/>


<a href="#" onClick="hide('3coputrrrss01');hide('3coputrrrss02');hide('3coputrrrss03');hide('3coputrrrss04');hide('3coputrrrss05');hide('3coputrrrss06');show('3coputrrrss07');hide('3coputrrrss08');">SSS - CUR: Computer : Coding Systems In Computer: Data Representation(H.L.L.)</a><br/>

<a href="#" onClick="hide('3coputrrrss01');hide('3coputrrrss02');hide('3coputrrrss03');hide('3coputrrrss04');hide('3coputrrrss05');hide('3coputrrrss06');hide('3coputrrrss07');show('3coputrrrss08');">SSS - CUR: Computer : Computer Ethics:  Security and Ethics(H.L.L.)</a><br/>


</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="3coputrrrss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="3coputrrrss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3coputrrrss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3coputrrrss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3coputrrrss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3coputrrrss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3coputrrrss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3coputrrrss07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3coputrrrss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>

        </tr>   

                </table></html:form></div>


<div id="Economics3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions39" method ="Post" enctype="multipart/form-data" onsubmit="return copySub39();">							 
							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it24.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO8 = (LessonsTO)it24.next();
                                    if (lessonsTO8.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO8);
                                            String st = lessonsTO8.getLessonTitle();
                                            String id = lessonsTO8.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub39();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Economics Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('3ecmicsss01');hide('3ecmicsss02');hide('3ecmicsss03');hide('3ecmicsss04');hide('3ecmicsss05');hide('3ecmicsss06');hide('3ecmicsss07');hide('3ecmicsss08');hide('3ecmicsss09');hide('3ecmicsss010');hide('3ecmicsss011');hide('3ecmicsss012');hide('3ecmicsss013');hide('3ecmicsss014');">SSS - CUR: Economics : Comparative Economics </a><br/>


<a href="#" onClick="hide('3ecmicsss01');show('3ecmicsss02');hide('3ecmicsss03');hide('3ecmicsss04');hide('3ecmicsss05');hide('3ecmicsss06');hide('3ecmicsss07');hide('3ecmicsss08');hide('3ecmicsss09');hide('3ecmicsss010');hide('3ecmicsss011');hide('3ecmicsss012');hide('3ecmicsss013');hide('3ecmicsss014');">SSS - CUR: Economics : Population, Labour Market And Human Capital Development</a><br/>


<a href="#" onClick="hide('3ecmicsss01');hide('3ecmicsss02');show('3ecmicsss03');hide('3ecmicsss04');hide('3ecmicsss05');hide('3ecmicsss06');hide('3ecmicsss07');hide('3ecmicsss08');hide('3ecmicsss09');hide('3ecmicsss010');hide('3ecmicsss011');hide('3ecmicsss012');hide('3ecmicsss013');hide('3ecmicsss014');">SSS - CUR: Economics : Nigerian Economy : Petroleum and the Nigerian Economy </a><br/>



<a href="#" onClick="hide('3ecmicsss01');hide('3ecmicsss02');hide('3ecmicsss03');show('3ecmicsss04');hide('3ecmicsss05');hide('3ecmicsss06');hide('3ecmicsss07');hide('3ecmicsss08');hide('3ecmicsss09');hide('3ecmicsss010');hide('3ecmicsss011');hide('3ecmicsss012');hide('3ecmicsss013');hide('3ecmicsss014');">SSS - CUR: Economics : Nigerian Economy : Manufacturing and Construction </a><br/>


<a href="#" onClick="hide('3ecmicsss01');hide('3ecmicsss02');hide('3ecmicsss03');hide('3ecmicsss04');show('3ecmicsss05');hide('3ecmicsss06');hide('3ecmicsss07');hide('3ecmicsss08');hide('3ecmicsss09');hide('3ecmicsss010');hide('3ecmicsss011');hide('3ecmicsss012');hide('3ecmicsss013');hide('3ecmicsss014');">SSS - CUR: Economics : Nigerian Economy : Service Industries </a><br/>


<a href="#" onClick="hide('3ecmicsss01');hide('3ecmicsss02');hide('3ecmicsss03');hide('3ecmicsss04');hide('3ecmicsss05');show('3ecmicsss06');hide('3ecmicsss07');hide('3ecmicsss08');hide('3ecmicsss09');hide('3ecmicsss010');hide('3ecmicsss011');hide('3ecmicsss012');hide('3ecmicsss013');hide('3ecmicsss014');">SSS - CUR: Economics : Financial Institutions And Regulatory Agencies: Service Industries</a><br/>


<a href="#" onClick="hide('3ecmicsss01');hide('3ecmicsss02');hide('3ecmicsss03');hide('3ecmicsss04');hide('3ecmicsss05');hide('3ecmicsss06');show('3ecmicsss07');hide('3ecmicsss08');hide('3ecmicsss09');hide('3ecmicsss010');hide('3ecmicsss011');hide('3ecmicsss012');hide('3ecmicsss013');hide('3ecmicsss014');">SSS - CUR: Economics : Financial Institutions And Regulatory Agencies: Functions and role of regulatory agencies</a><br/>


<a href="#" onClick="hide('3ecmicsss01');hide('3ecmicsss02');hide('3ecmicsss03');hide('3ecmicsss04');hide('3ecmicsss05');hide('3ecmicsss06');hide('3ecmicsss07');show('3ecmicsss08');hide('3ecmicsss09');hide('3ecmicsss010');hide('3ecmicsss011');hide('3ecmicsss012');hide('3ecmicsss013');hide('3ecmicsss014');">SSS - CUR: Economics : International Trade And Balance Of Payments </a><br/>


<a href="#" onClick="hide('3ecmicsss01');hide('3ecmicsss02');hide('3ecmicsss03');hide('3ecmicsss04');hide('3ecmicsss05');hide('3ecmicsss06');hide('3ecmicsss07');hide('3ecmicsss08');show('3ecmicsss09');hide('3ecmicsss010');hide('3ecmicsss011');hide('3ecmicsss012');hide('3ecmicsss013');hide('3ecmicsss014');">SSS - CUR: Economics : Development Economics: Economic growth and development </a><br/>

<a href="#" onClick="hide('3ecmicsss01');hide('3ecmicsss02');hide('3ecmicsss03');hide('3ecmicsss04');hide('3ecmicsss05');hide('3ecmicsss06');hide('3ecmicsss07');hide('3ecmicsss08');hide('3ecmicsss09');show('3ecmicsss010');hide('3ecmicsss011');hide('3ecmicsss012');hide('3ecmicsss013');hide('3ecmicsss014');">SSS - CUR: Economics : Development Economics: Economic development planning  </a><br/>

<a href="#" onClick="hide('3ecmicsss01');hide('3ecmicsss02');hide('3ecmicsss03');hide('3ecmicsss04');hide('3ecmicsss05');hide('3ecmicsss06');hide('3ecmicsss07');hide('3ecmicsss08');hide('3ecmicsss09');('3ecmicsss010');show('3ecmicsss011');hide('3ecmicsss012');hide('3ecmicsss013');hide('3ecmicsss014');">SSS - CUR: Economics : International Economic Organizations  </a><br/>

<a href="#" onClick="hide('3ecmicsss01');hide('3ecmicsss02');hide('3ecmicsss03');hide('3ecmicsss04');hide('3ecmicsss05');hide('3ecmicsss06');hide('3ecmicsss07');hide('3ecmicsss08');hide('3ecmicsss09');hide('3ecmicsss010');hide('3ecmicsss011');show('3ecmicsss012');hide('3ecmicsss013');hide('3ecmicsss014');">SSS - CUR: Economics :Applied Economics : Current Economic plans; MDGs,NEEDS, Vision 2020 </a><br/>

<a href="#" onClick="hide('3ecmicsss01');hide('3ecmicsss02');hide('3ecmicsss03');hide('3ecmicsss04');hide('3ecmicsss05');hide('3ecmicsss06');hide('3ecmicsss07');hide('3ecmicsss08');hide('3ecmicsss09');hide('3ecmicsss010');hide('3ecmicsss011');hide('3ecmicsss012');show('3ecmicsss013');hide('3ecmicsss014');">SSS - CUR: Economics :Applied Economics : Economic Development challenges </a><br/>


<a href="#" onClick="hide('3ecmicsss01');hide('3ecmicsss02');hide('3ecmicsss03');hide('3ecmicsss04');hide('3ecmicsss05');hide('3ecmicsss06');hide('3ecmicsss07');hide('3ecmicsss08');hide('3ecmicsss09');hide('3ecmicsss010');hide('3ecmicsss011');hide('3ecmicsss012');hide('3ecmicsss013');show('3ecmicsss014');">SSS - CUR: Economics :Applied Economics :  Economic reform programs</a><br/>

</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="3ecmicsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="3ecmicsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3ecmicsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3ecmicsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3ecmicsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3ecmicsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


<div id="3ecmicsss07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3ecmicsss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3ecmicsss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3ecmicsss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


<div id="3ecmicsss011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3ecmicsss012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3ecmicsss013" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3ecmicsss014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
        </tr>   
                </table></html:form></div>

<div id="Commerce3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions40" method ="Post" enctype="multipart/form-data" onsubmit="return copySub40();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it27.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO9 = (LessonsTO)it27.next();
                                    if (lessonsTO9.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO9);
                                            String st = lessonsTO9.getLessonTitle();
                                            String id = lessonsTO9.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub40();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Commerce Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="http://www.rsc.org/learn-chemistry/resource/res00001534/chemical-tests#!cmpid=CMP00005894">More About O'Level Chemistry. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('3commrsss01');hide('3commrsss02');hide('3commrsss03');hide('3commrsss04');hide('3commrsss05');hide('3commrsss06');hide('3commrsss07');hide('3commrsss08');hide('3commrsss09');">SSS - CUR: Commerce:Business Capital And Customer Services: Capital, Credit, Profit, Turnover </a><br/>

<a href="#" onClick="hide('3commrsss01');show('3commrsss02');hide('3commrsss03');hide('3commrsss04');hide('3commrsss05');hide('3commrsss06');hide('3commrsss07');hide('3commrsss08');hide('3commrsss09');">SSS - CUR: Commerce :Establishment And Management Of Business: Business Law and Structure of Business </a><br/>

<a href="#" onClick="hide('3commrsss01');hide('3commrsss02');show('3commrsss03');hide('3commrsss04');hide('3commrsss05');hide('3commrsss06');hide('3commrsss07');hide('3commrsss08');hide('3commrsss09');">SSS - CUR: Commerce :Establishment And Management Of Business: Business Management, Marketing </a><br/>

<a href="#" onClick="hide('3commrsss01');hide('3commrsss02');hide('3commrsss03');show('3commrsss04');hide('3commrsss05');hide('3commrsss06');hide('3commrsss07');hide('3commrsss08');hide('3commrsss09');">SSS - CUR: Commerce :Establishment And Management Of Business: Business Management, Marketing Consumer Protection</a><br/>

<a href="#" onClick="hide('3commrsss01');hide('3commrsss02');hide('3commrsss03');hide('3commrsss04');show('3commrsss05');hide('3commrsss06');hide('3commrsss07');hide('3commrsss08');hide('3commrsss09');">SSS - CUR: Commerce :Establishment And Management Of Business:  Business Documents and Commercialization </a><br/>

<a href="#" onClick="hide('3commrsss01');hide('3commrsss02');hide('3commrsss03');hide('3commrsss04');hide('3commrsss05');show('3commrsss06');hide('3commrsss07');hide('3commrsss08');hide('3commrsss09');">SSS - CUR: Commerce :Establishment And Management Of Business: Privatization and Deregulation</a><br/>


<a href="#" onClick="hide('3commrsss01');hide('3commrsss02');hide('3commrsss03');hide('3commrsss04');hide('3commrsss05');hide('3commrsss06');show('3commrsss07');hide('3commrsss08');hide('3commrsss09');">SSS - CUR: Commerce :Capital Market:History of the Nigerian Capital market </a><br/>

<a href=
"javascript:hide('3commrsss01');hide('3commrsss02');hide('3commrsss03');hide('3commrsss04');hide('3commrsss05');hide('3commrsss06');hide('3commrsss07');show('3commrsss08');hide('3commrsss09');">SSS - CUR: Commerce :Capital Market:Stock Exchange and Second Tier Securities Market</a><br/>

<a href="#" onClick="hide('3commrsss01');hide('3commrsss02');hide('3commrsss03');hide('3commrsss04');hide('3commrsss05');hide('3commrsss06');hide('3commrsss07');hide('3commrsss08');show('3commrsss09');">SSS - CUR: Commerce :Capital Market: Economic Groupings in West Africa </a><br/>

</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="3commrsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="3commrsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3commrsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3commrsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3commrsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3commrsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


<div id="3commrsss07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3commrsss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3commrsss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3commrsss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


<div id="3commrsss011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3commrsss012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3commrsss013" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3commrsss014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
        </tr>   
                </table></html:form></div>






<div id="Government3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions41" method ="Post" enctype="multipart/form-data" onsubmit="return copySub41();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it30.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO13 = (LessonsTO)it30.next();
                                    if (lessonsTO13.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO13);
                                            String st = lessonsTO13.getLessonTitle();
                                            String id = lessonsTO13.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub41();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Government Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('3gvmtsss01');hide('3gvmtsss02');hide('3gvmtsss03');hide('3gvmtsss04');hide('3gvmtsss05');hide('3gvmtsss06');hide('3gvmtsss07');hide('3gvmtsss08');hide('3gvmtsss09');hide('3gvmtsss010');hide('3gvmtsss011');hide('3gvmtsss012');hide('3gvmtsss013');hide('3gvmtsss014');;hide('3gvmtsss015');hide('3gvmtsss016');hide('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government: Federalism And Development Of Political Parties In Nigeria: Federalism </a><br/>


<a href="#" onClick="hide('3gvmtsss01');show('3gvmtsss02');hide('3gvmtsss03');hide('3gvmtsss04');hide('3gvmtsss05');hide('3gvmtsss06');('3gvmtsss07');hide('3gvmtsss08');hide('3gvmtsss09');hide('3gvmtsss010');hide('3gvmtsss011');hide('3gvmtsss012');hide('3gvmtsss013');hide('3gvmtsss014');hide('3gvmtsss015');hide('3gvmtsss016');hide('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government: Federalism And Development Of Political Parties In Nigeria: Minority issues and the creation of states </a><br/>

<a href="#" onClick="hide('3gvmtsss01');hide('3gvmtsss02');show('3gvmtsss03');hide('3gvmtsss04');hide('3gvmtsss05');hide('3gvmtsss06');hide('3gvmtsss07');hide('3gvmtsss08');hide('3gvmtsss09');hide('3gvmtsss010');hide('3gvmtsss011');hide('3gvmtsss012');hide('3gvmtsss013');hide('3gvmtsss014');hide('3gvmtsss015');hide('3gvmtsss016');;hide('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government: Federalism And Development Of Political Parties In Nigeria: Inter ethnic rivalry and issue of secession </a><br/>


<a href="#" onClick="hide('3gvmtsss01');hide('3gvmtsss02');hide('3gvmtsss03');show('3gvmtsss04');hide('3gvmtsss05');hide('3gvmtsss06');hide('3gvmtsss07');hide('3gvmtsss08');hide('3gvmtsss09');hide('3gvmtsss010');hide('3gvmtsss011');hide('3gvmtsss012');hide('3gvmtsss013');hide('3gvmtsss014');hide('3gvmtsss015');hide('3gvmtsss016');hide('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government: Federalism And Development Of Political Parties In Nigeria: Development of political parties in nigeria  </a><br/>


<a href="#" onClick="hide('3gvmtsss01');hide('3gvmtsss02');hide('3gvmtsss03');hide('3gvmtsss04');show('3gvmtsss05');hide('3gvmtsss06');hide('3gvmtsss07');hide('3gvmtsss08');hide('3gvmtsss09');hide('3gvmtsss010');hide('3gvmtsss011');hide('3gvmtsss012');hide('3gvmtsss013');hide('3gvmtsss014');hide('3gvmtsss015');hide('3gvmtsss016');hide('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government: Federalism And Development Of Political Parties In Nigeria: Action group(AG) Northern peoples congress(NPC) Northern element progressive union(NEPU)</a><br/>


<a href="#" onClick="hide('3gvmtsss01');hide('3gvmtsss02');hide('3gvmtsss03');hide('3gvmtsss04');hide('3gvmtsss05');show('3gvmtsss06');hide('3gvmtsss07');hide('3gvmtsss08');hide('3gvmtsss09');hide('3gvmtsss010');hide('3gvmtsss011');hide('3gvmtsss012');hide('3gvmtsss013');hide('3gvmtsss014');hide('3gvmtsss015');hide('3gvmtsss016');hide('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government: Federalism And Development Of Political Parties In Nigeria: National party of nigeria(NPN)Unity party of nigeria(UPN) Nigerian peopleS party(NPP)</a><br/>


<a href="#" onClick="hide('3gvmtsss01');hide('3gvmtsss02');hide('3gvmtsss03');hide('3gvmtsss04');hide('3gvmtsss05');hide('3gvmtsss06');show('3gvmtsss07');hide('3gvmtsss08');hide('3gvmtsss09');hide('3gvmtsss010');hide('3gvmtsss011');hide('3gvmtsss012');hide('3gvmtsss013');hide('3gvmtsss014');hide('3gvmtsss015');hide('3gvmtsss016');hide('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government: Federalism And Development Of Political Parties In Nigeria: Social democratic party(SDP) National republic convention </a><br/>


<a href="#" onClick="hide('3gvmtsss01');hide('3gvmtsss02');hide('3gvmtsss03');hide('3gvmtsss04');hide('3gvmtsss05');hide('3gvmtsss06');hide('3gvmtsss07');show('3gvmtsss08');hide('3gvmtsss09');hide('3gvmtsss010');hide('3gvmtsss011');hide('3gvmtsss012');hide('3gvmtsss013');hide('3gvmtsss014');hide('3gvmtsss015');hide('3gvmtsss016');hide('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government: Federalism And Development Of Political Parties In Nigeria: People democratic party(PDP) All nigerian people party(ANPP) Alliance for democracy (ad) Action congress and small political party </a><br/>


<a href="#" onClick="hide('3gvmtsss01');hide('3gvmtsss02');hide('3gvmtsss03');hide('3gvmtsss04');hide('3gvmtsss05');hide('3gvmtsss06');hide('3gvmtsss07');hide('3gvmtsss08');show('3gvmtsss09');hide('3gvmtsss010');hide('3gvmtsss011');hide('3gvmtsss012');hide('3gvmtsss013');hide('3gvmtsss014');hide('3gvmtsss015');hide('3gvmtsss016');hide('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government:Political Crises And Military Rule In Nigeria: Major political crises in nigeria </a><br/>




<a href="#" onClick="hide('3gvmtsss01');hide('3gvmtsss02');hide('3gvmtsss03');hide('3gvmtsss04');hide('3gvmtsss05');hide('3gvmtsss06');hide('3gvmtsss07');show('3gvmtsss08');hide('3gvmtsss09');show('3gvmtsss010');hide('3gvmtsss011');hide('3gvmtsss012');hide('3gvmtsss013');hide('3gvmtsss014');hide('3gvmtsss015');hide('3gvmtsss016');hide('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government:Political Crises And Military Rule In Nigeria: Military rule in nigeria </a><br/>


<a href="#" onClick="hide('3gvmtsss01');hide('3gvmtsss02');hide('3gvmtsss03');hide('3gvmtsss04');hide('3gvmtsss05');hide('3gvmtsss06');hide('3gvmtsss07');show('3gvmtsss08');hide('3gvmtsss09');hide('3gvmtsss010');show('3gvmtsss011');hide('3gvmtsss012');hide('3gvmtsss013');hide('3gvmtsss014');hide('3gvmtsss015');hide('3gvmtsss016');hide('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government: Political Crises And Military Rule In Nigeria: Conflict resolution in nigeria </a><br/>



<a href="#" onClick="hide('3gvmtsss01');hide('3gvmtsss02');hide('3gvmtsss03');hide('3gvmtsss04');hide('3gvmtsss05');hide('3gvmtsss06');hide('3gvmtsss07');show('3gvmtsss08');hide('3gvmtsss09');hide('3gvmtsss010');hide('3gvmtsss011');show('3gvmtsss012');hide('3gvmtsss013');hide('3gvmtsss014');hide('3gvmtsss015');hide('3gvmtsss016');hide('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government: Political Crises And Military Rule In Nigeria: Peace education </a><br/>


<a href="#" onClick="hide('3gvmtsss01');hide('3gvmtsss02');hide('3gvmtsss03');hide('3gvmtsss04');hide('3gvmtsss05');hide('3gvmtsss06');hide('3gvmtsss07');show('3gvmtsss08');hide('3gvmtsss09');hide('3gvmtsss010');hide('3gvmtsss011');hide('3gvmtsss012');show('3gvmtsss013');hide('3gvmtsss014');hide('3gvmtsss015');hide('3gvmtsss016');hide('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government: Nigeria And The World: The inter dependence of nature and globalization</a><br/>


<a href="#" onClick="hide('3gvmtsss01');hide('3gvmtsss02');hide('3gvmtsss03');hide('3gvmtsss04');hide('3gvmtsss05');hide('3gvmtsss06');hide('3gvmtsss07');show('3gvmtsss08');hide('3gvmtsss09');hide('3gvmtsss010');hide('3gvmtsss011');hide('3gvmtsss012');hide('3gvmtsss013');show('3gvmtsss014');hide('3gvmtsss015');hide('3gvmtsss016');hide('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government: Nigeria And The World: Nigerian foreign policy </a><br/>


<a href="#" onClick="hide('3gvmtsss01');hide('3gvmtsss02');hide('3gvmtsss03');hide('3gvmtsss04');hide('3gvmtsss05');hide('3gvmtsss06');hide('3gvmtsss07');show('3gvmtsss08');hide('3gvmtsss09');hide('3gvmtsss010');hide('3gvmtsss011');hide('3gvmtsss012');hide('3gvmtsss013');hide('3gvmtsss014');show('3gvmtsss015');hide('3gvmtsss016');hide('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government: Nigeria And The World: International orgarnization </a><br/>

<a href="#" onClick="hide('3gvmtsss01');hide('3gvmtsss02');hide('3gvmtsss03');hide('3gvmtsss04');hide('3gvmtsss05');hide('3gvmtsss06');hide('3gvmtsss07');show('3gvmtsss08');hide('3gvmtsss09');hide('3gvmtsss010');hide('3gvmtsss011');hide('3gvmtsss012');hide('3gvmtsss013');hide('3gvmtsss014');hide('3gvmtsss015');show('3gvmtsss016');hide('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government: Nigeria And The World: Millinieum development goal(MDG)</a><br/>


<a href="#" onClick="hide('3gvmtsss01');hide('3gvmtsss02');hide('3gvmtsss03');hide('3gvmtsss04');hide('3gvmtsss05');hide('3gvmtsss06');hide('3gvmtsss07');show('3gvmtsss08');hide('3gvmtsss09');hide('3gvmtsss010');hide('3gvmtsss011');hide('3gvmtsss012');hide('3gvmtsss013');hide('3gvmtsss014');hide('3gvmtsss015');hide('3gvmtsss016');show('3gvmtsss017');hide('3gvmtsss018');">SSS - CUR: Government: Nigeria And The World: New economic partnership or economic development (NEPAD)</a><br/>


<a href="#" onClick="hide('3gvmtsss01');hide('3gvmtsss02');hide('3gvmtsss03');hide('3gvmtsss04');hide('3gvmtsss05');hide('3gvmtsss06');hide('3gvmtsss07');show('3gvmtsss08');hide('3gvmtsss09');hide('3gvmtsss010');hide('3gvmtsss011');hide('3gvmtsss012');hide('3gvmtsss013');hide('3gvmtsss014');hide('3gvmtsss015');hide('3gvmtsss016');hide('3gvmtsss017');show('3gvmtsss018');">SSS - CUR: Government: Nigeria And The World: E- government,  Leadership and followership </a><br/>

</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="3gvmtsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="3gvmtsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3gvmtsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3gvmtsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3gvmtsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3gvmtsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


<div id="3gvmtsss07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3gvmtsss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3gvmtsss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3gvmtsss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


<div id="3gvmtsss011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3gvmtsss012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3gvmtsss013" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3gvmtsss014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3gvmtsss015" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3gvmtsss016" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3gvmtsss017" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3gvmtsss018" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div></td>
        </tr>   


                </table></html:form></div>



<div id="Account3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions42" method ="Post" enctype="multipart/form-data" onsubmit="return copySub42();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it33.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO13 = (LessonsTO)it33.next();
                                    if (lessonsTO13.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO13);
                                            String st = lessonsTO13.getLessonTitle();
                                            String id = lessonsTO13.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub42();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>


								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Chemistry Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="http://www.rsc.org/learn-chemistry/resource/res00001534/chemical-tests#!cmpid=CMP00005894">More About O'Level Chemistry. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Introduction to Accounting </a><br/>

            <a href="#" onClick="hide('3accountsss01');show('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Principles and Practice of Double-Entry</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');show('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: The Principal Book: Ledger</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');show('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: The Cash Book </a><br/>  
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');show('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Trial Balance and balancing the ledger accounts</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');show('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Bank Reconciliation Statement</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');show('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Correction of Errors</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');show('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Suspense Account</a><br/>   
         
            <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');show('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Reserves and Provisions </a><br/>  
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');show('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Depreciation of Fixes Assets</a><br/>   
         
            <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');show('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account:The Final Accounts of a Sole Trader</a><br/>   
         
            <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');show('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Manufacturing Accounts </a><br/>  
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');show('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Control Accounts</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');show('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Single Entry and Incomplete Records</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');show('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Accounts of Non-Profit   making Organization</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');show('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Accounting Concepts and Conversions</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');show('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Goodwill Accounts</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');show('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Revaluation Accounts</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');show('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Dissolution of Partnership</a><br/>   
         
            <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');show('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Company Accounts</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');show('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Issues of shares</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');show('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Purchase of Business</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');show('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SS-CUR - Account: Interpretation of Accounts using Simple ratio</a><br/>   
         
            <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');show('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Departmental Accounts</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');show('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Hire Purchase Accounts</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');show('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Capital and Revenue Expenditure</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');showe('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Joint Ventures</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');show('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Consignment Accounts</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');show('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Branch Accounts</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');show('3accountsss0130');hide('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Contract and Estate Accounts</a><br/>   
         
             <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');show('3accountsss0131');hide('3accountsss0132');">SSS-CUR - Account: Public Sector Accounting</a><br/>   
         
            <a href="#" onClick="hide('3accountsss01');hide('3accountsss02');hide('3accountsss03');hide('3accountsss04');hide('3accountsss05');hide('3accountsss06');hide('3accountsss07');hide('3accountsss08');hide('3accountsss09');hide('3accountsss010');hide('3accountsss011');hide('3accountsss012');hide('3accountsss013');hide('3accountsss014');hide('3accountsss015');hide('3accountsss016');hide('3accountsss017');hide('3accountsss018');hide('3accountsss019');hide('3accountsss0120');hide('3accountsss0121');hide('3accountsss0122');hide('3accountsss0123');hide('3accountsss0124');hide('3accountsss0125');hide('3accountsss0126');hide('3accountsss0127');hide('3accountsss0128');hide('3accountsss0129');hide('3accountsss0130');hide('3accountsss0131');show('3accountsss0132');">SSS-CUR - Account: Introduction to Data Processing</a><br/>   
         


</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="3accountsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="3accountsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3accountsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3accountsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3accountsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3accountsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


<div id="3accountsss07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3accountsss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3accountsss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3accountsss010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


<div id="3accountsss011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3accountsss012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3accountsss013" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3accountsss014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3accountsss015" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3accountsss016" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3accountsss017" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3accountsss018" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>


<div id="3accountsss019" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3accountsss0120" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3accountsss0121" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3accountsss0122" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3accountsss0123" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3accountsss0124" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3accountsss0125" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3accountsss0126" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3accountsss0127" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3accountsss0128" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3accountsss0129" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3accountsss0130" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3accountsss0131" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3accountsss0132" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div> </td>        </tr>   
                </table></html:form></div>




<div id="Agriculture3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions43" method ="Post" enctype="multipart/form-data" onsubmit="return copySub43();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it36.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO31 = (LessonsTO)it36.next();
                                    if (lessonsTO31.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub43();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Agriclture Science Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><a href="http://www.rsc.org/learn-chemistry/resource/res00001534/chemical-tests#!cmpid=CMP00005894">More About O'Level Chemistry. Check Through.</a><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('3aricsss01');hide('3aricsss02');hide('3aricsss03');hide('3aricsss04');hide('3aricsss05');hide('3aricsss06');hide('3aricsss07');hide('3aricsss08');hide('3aricsss09');hide('3aricsss010');">SSS - CUR: Agriculture:Crop Production </a><br/>

	
         
             <a href="#" onClick="show('3aricsss01');show('3aricsss02');hide('3aricsss03');hide('3aricsss04');hide('3aricsss05');hide('3aricsss06');hide('3aricsss07');hide('3aricsss08');hide('3aricsss09');hide('3aricsss010');">SSS - CUR: Agriculture:Animal Science: Animal Improvement </a><br/>  
         
             <a href="#" onClick="hide('3aricsss01');hide('3aricsss02');show('3aricsss03');hide('3aricsss04');hide('3aricsss05');hide('3aricsss06');hide('3aricsss07');hide('3aricsss08');hide('3aricsss09');hide('3aricsss010');">SSS - CUR: Agriculture:Animal Science:  Animal Health Management</a><br/>   
         
             <a href="#" onClick="hide('3aricsss01');hide('3aricsss02');hide('3aricsss03');show('3aricsss04');hide('3aricsss05');hide('3aricsss06');hide('3aricsss07');hide('3aricsss08');hide('3aricsss09');hide('3aricsss010');">SSS - CUR: Agriculture:Animal Science: Aquaculture </a><br/>  
         
            <a href="#" onClick="hide('3aricsss01');hide('3aricsss02');hide('3aricsss03');hide('3aricsss04');show('3aricsss05');hide('3aricsss06');hide('3aricsss07');hide('3aricsss08');hide('3aricsss09');hide('3aricsss010');">SSS - CUR: Agriculture:Animal Science: Apiculture or Bee Keeping </a><br/>  
         
             <a href="#" onClick="hide('3aricsss01');hide('3aricsss02');hide('3aricsss03');hide('3aricsss04');hide('3aricsss05');show('3aricsss06');hide('3aricsss07');hide('3aricsss08');hide('3aricsss09');hide('3aricsss010');">SSS - CUR: Agriculture:Animal Science: Agric Economics And Extension</a><br/>   
         
            <a href="#" onClick="hide('3aricsss01');hide('3aricsss02');hide('3aricsss03');hide('3aricsss04');hide('3aricsss05');hide('3aricsss06');show('3aricsss07');hide('3aricsss08');hide('3aricsss09');hide('3aricsss010');">SSS - CUR: Agriculture:Animal Science: Agricultural Finance </a><br/>  
         
             <a href="#" onClick="hide('3aricsss01');hide('3aricsss02');hide('3aricsss03');hide('3aricsss04');hide('3aricsss05');hide('3aricsss06');hide('3aricsss07');show('3aricsss08');hide('3aricsss09');hide('3aricsss010');">SSS - CUR: Agriculture:Animal Science: Marketing of Agricultural Produce</a><br/>   
         
            <a href="#" onClick="hide('3aricsss01');hide('3aricsss02');hide('3aricsss03');hide('3aricsss04');hide('3aricsss05');hide('3aricsss06');hide('3aricsss07');hide('3aricsss08');show('3aricsss09');hide('3aricsss010');">SSS - CUR: Agriculture:Animal Science: Agricultural Insurance </a><br/>  
         
            <a href="#" onClick="hide('3aricsss01');hide('3aricsss02');hide('3aricsss03');hide('3aricsss04');hide('3aricsss05');hide('3aricsss06');hide('3aricsss07');hide('3aricsss08');hide('3aricsss09');show('3aricsss010');">SSS - CUR: Agriculture:Animal Science: Agricultural Extension </a><br/> 
	

</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="3aricsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="3aricsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3aricsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3aricsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3aricsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3aricsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>

<div id="3aricsss07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3aricsss07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3aricsss08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3aricsss09" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div></td>
        </tr>   
                </table></html:form></div>                      

<div id="Literature3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions44" method ="Post" enctype="multipart/form-data" onsubmit="return copySub44();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it39.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO31 = (LessonsTO)it39.next();
                                    if (lessonsTO31.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub44();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Chemistry Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('3lituesss01');hide('3lituesss02');">SSS - CUR :Literature: Prose:So Long A Letter-Mariama Ba </a><br/>

<a href="#" onClick="show('3lituesss01');hide('3lituesss02');">SSS - CUR :Literature: Poetry:Kublan Khan </a><br/>

</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="3lituesss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="3lituesss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div></td>

        </tr>   
                </table></html:form></div>


<div id="Civic3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions45" method ="Post" enctype="multipart/form-data" onsubmit="return copySub45();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it42.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO31 = (LessonsTO)it42.next();
                                    if (lessonsTO31.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub45();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Chemistry Classrooms on OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('3vicccsss01');hide('3vicccsss02');hide('3vicccsss03');hide('3vicccsss04');hide('3vicccsss05');hide('3vicccsss06');">SSS - CUR: Civic Education:Characteristics and category of human rights </a><br/>

	
 <a href="#" onClick="hide('3vicccsss01');show('3vicccsss02');hide('3vicccsss03');hide('3vicccsss04');hide('3vicccsss05');hide('3vicccsss06');">SSS - CUR: Civic Education: Political Apathy</a><br/>        
           
<a href="#" onClick="hide('3vicccsss01');hide('3vicccsss02');show('3vicccsss03');hide('3vicccsss04');hide('3vicccsss05');hide('3vicccsss06');">SSS - CUR: Civic Education: Public Service In A Democracy </a><br/>        
        								  							  
<a href="#" onClick="hide('3vicccsss01');hide('3vicccsss02');hide('3vicccsss03');show('3vicccsss04');hide('3vicccsss05');hide('3vicccsss06');">SSS - CUR: Civic Education:Civil Society And Popular Participation</a><br/>        
        		
 <a href="#" onClick="hide('3vicccsss01');hide('3vicccsss02');hide('3vicccsss03');hide('3vicccsss04');show('3vicccsss05');hide('3vicccsss06');">SSS - CUR: Civic Education:Constitution Of Democracy And The Rule Of Law</a><br/> 
 
        
  <a href="#" onClick="hide('3vicccsss01');hide('3vicccsss02');hide('3vicccsss03');hide('3vicccsss04');hide('3vicccsss05');show('3vicccsss06');">SSS - CUR: Civic Education:Human Trafficing </a><br/> 
   


</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="3vicccsss01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jpk-76h9o2o" style="width:300px; height: 151px;"></div></td>
           </tr>
                    </table></div>
<div id="3vicccsss02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="jZhfve_9vPs" style="width:300px; height: 151px;"></div></td>
           </tr> 
 
         </table></div>
<div id="3vicccsss03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="KUIFwiVQ6qU" style="width:300px; height: 151px;"></div></td>
           </tr>
 


         </table></div>
<div id="3vicccsss04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div></td>
           </tr>
         </table></div>
<div id="3vicccsss05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="3vicccsss06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="REZ4r6cQBpo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>



        </tr>   
                </table></html:form></div>









          </td></tr>
                      

                              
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
	 

	 </td></tr>
  

               <table>
		        
        
         </c:if>         
<script type="text/javascript" src="https://code.jquery.com/jquery-2.1.1.min.js"></script>
<script type="text/javascript" src="<%= request.getContextPath() %>/html/common/js/materialize.min.js"></script>
<script type="text/javascript" src="<%= request.getContextPath() %>/html/common/oesjavascript4.js"></script>



  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>

</html>




 



                    