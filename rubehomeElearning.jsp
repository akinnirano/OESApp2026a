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


<!--Start of Zopim Live Chat Script-->
<script type="text/javascript">
window.$zopim||(function(d,s){var z=$zopim=function(c){z._.push(c)},$=z.s=
d.createElement(s),e=d.getElementsByTagName(s)[0];z.set=function(o){z.set.
_.push(o)};z._=[];z.set._=[];$.async=!0;$.setAttribute("charset","utf-8");
$.src="//v2.zopim.com/?1jDeRCB3D0Z1h0I6MmiPt5vsVFt0gcqM";z.t=+new Date;$.
type="text/javascript";e.parentNode.insertBefore($,e)})(document,"script");
</script>
<!-- End of Zopim Live Chat Script-->






<title>Registration Accepted</title>

<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />
 



</head>

<body>
<c:if test="${empty users.lastName}">
    <c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/gview" />
</c:if>

<c:if test="${!empty users.lastName}">

<div style="position:absolute; z-index:-1;">
<object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=8,0,0,0" width="1350" height="700">
<param name="movie" value="http://applications.oes.com.ng/flash/backfinal4.swf" />
<param name="quality" value="high" />
<param name="wmode" value="transparent">
<embed src="http://applications.oes.com.ng/flash/backfinal4.swf" quality="high" type="application/x-shockwave-flash" width="1350" height="700" wmode="transparent" pluginspage="http://www.macromedia.com/go/getflashplayer" />
</object>
</div>
<table width="100%" border="0">
  
  <tr>
    <td colspan="3" align="right"><div align="right"><img src="http://applications.oes.com.ng/flash/gtlogo.png" /></div></td>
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




   FrameworkGeneralLearningLoginLogic123 report2 = new FrameworkGeneralLearningLoginLogic123();

Collection allPriEng1 = report2.getAllEnglish4Lessons();
Collection allPriEng2 = report2.getAllEnglish5Lessons();
Collection allPriEng3 = report2.getAllEnglish6Lessons();

Collection allPriBS1 = report2.getAllBasicScience4Lessons();
Collection allPriBS2 = report2.getAllBasicScience5Lessons();
Collection allPriBS3 = report2.getAllBasicScience6Lessons();

Collection allPriMt1 = report2.getAllGeneralMathematics4Lessons();
Collection allPriMt2 = report2.getAllGeneralMathematics5Lessons();
Collection allPriMt3 = report2.getAllGeneralMathematics6Lessons();

Collection allPriPE1 = report2.getAllPRIPhysicalEducation4Lessons();
Collection allPriPE2 = report2.getAllPRIPhysicalEducation5Lessons();
Collection allPriPE3 = report2.getAllPRIPhysicalEducation6Lessons();


Collection allPriCE1 = report2.getAllPRICivilEducation4Lessons();
Collection allPriCE2 = report2.getAllPRICivilEducation5Lessons();
Collection allPriCE3 = report2.getAllPRICivilEducation6Lessons();


Collection allPriCS1 = report2.getAllPRIComputerScience4Lessons();
Collection allPriCS2 = report2.getAllPRIComputerScience5Lessons();
Collection allPriCS3 = report2.getAllPRIComputerScience6Lessons();

Collection allPriBT1 = report2.getAllPRIBasicTech4Lessons();
Collection allPriBT2 = report2.getAllPRIBasicTech5Lessons();
Collection allPriBT3 = report2.getAllPRIBasicTech6Lessons();

Collection allPriSS1 = report2.getAllPRISocialStudies4Lessons();
Collection allPriSS2 = report2.getAllPRISocialStudies5Lessons();
Collection allPriSS3 = report2.getAllPRISocialStudies6Lessons();

Collection allPriES1 = report2.getAllPRIHomeEconomicsScience4Lessons();
Collection allPriES2 = report2.getAllPRIHomeEconomicsScience5Lessons();
Collection allPriES3 = report2.getAllPRIHomeEconomicsScience6Lessons();

Collection allPriAS1 = report2.getAllPRIAgriculturalScience4Lessons();
Collection allPriAS2 = report2.getAllPRIAgriculturalScience5Lessons();
Collection allPriAS3 = report2.getAllPRIAgriculturalScience6Lessons();

 
  

    
if (null != allPriES1){
             it1 = allPriES1.iterator();
       }
     if (null != allPriES2){
             it2 = allPriES2.iterator();
       }
      if (null != allPriES3){
             it3 = allPriES3.iterator();
       } 
 

if (null != allPriAS1){
             it4 = allPriAS1.iterator();
       }
     if (null != allPriAS2){
             it29 = allPriAS2.iterator();
       }
      if (null != allPriAS3){
             it30 = allPriAS3.iterator();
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


     
  
            session1.setAttribute("hometype", "ube");

    UsersTO userP = (UsersTO)session1.getAttribute("pk");


%>






<div class="outer-container" align="center">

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
		          <td colspan="3" align="left"> <div >Welcome <strong>
		            <c:out value ="${pk.fullName}"/></strong>.</div>    </td>
		 
		          <td>&nbsp;</td>
		          <td><div align="right"><a href="file:///C|/Users/Hremsoft OES/Desktop/out" class="btn waves-effect waves-light z-depth-3 orange" type="submit" name="action">Logout Profile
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
        Welcome to Universal Basic Education (UBE) Study Screen for Basic 4 - 6 Module Home . </td> <td width="40%">&nbsp;</td>
                          </tr></table></td>
                      
                          </tr>


       

                          <tr  align="left">
                            <td width="2%">  <a class="waves-effect waves-light btn modal-trigger white" href="#modal2"><font color="orange">Game Room</font></a>
</td>
                          <td><span></span></td>
                            <td width="98%" colnspan="3"> </td></tr>
                         
                  
                                                   <div>





      <table width="100%" border="0" class="responsive-table card orange-grey lighten-4">
                          
                           
                        
                           <tr>
                            <td colspan="3"><!-- Modal Trigger -->

  <!-- Modal Structure -->
  <div id="modal2" class="modal">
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


                          <tr>
                            <td colspan="3"> <div align="center">
    <h3>&nbsp;</h3>
  </div> 
     <div>
              <html:form action="newcgfnspostutme/specifyquestions"> <table width="973" align="center" class="responsive-table card white-grey lighten-4">

<table width="100%" border="0" class="responsive-table card orange-grey lighten-4" align="center" >

    <td><a href="javascript:show('Pri4');hide('Pri5');hide('Pri6');"><img src="<%= request.getContextPath() %>/html/images/grade4.gif"  width="250" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:hide('Pri4');show('Pri5');hide('Pri6');"><img src="<%= request.getContextPath() %>/html/images/grade5.gif" width="250" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:hide('Pri4');hide('Pri5');show('Pri6');"><img src="<%= request.getContextPath() %>/html/images/grade6.jpg" width="250" /></a></td>
  </tr> 
</table>
		       
                        
<%-- table width="943"  align="left" class="responsive-table card white-grey lighten-4"> 
                          <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Class Level </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umeclass1" onclick="showDiv2()" >
                                                  <html:option value="">--Choose a class--</html:option>
                                                  <html:option value="Pri4">Primary 4</html:option>
                                                  <html:option value="Pri5">Primary 5</html:option>
                                                  <html:option value="Pri6">Primary 6</html:option>
                                                 

                                                 

                                                  
                            </html:select></td>
                        </tr></table --%>
                          
 <div id="Pri4" style="DISPLAY:none"> <table width="943"  align="left" > 
                          <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum Subject </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject1" onclick="showClass1()" >
                                                   <html:option value="">--Choose a Subject in Primary 4--</html:option>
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

<div id="Pri5" style="DISPLAY:none">
                        <table width="943"  align="left" >    <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum  Subject </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject4" onclick="showClass2()" >
                                                <html:option value="">--Choose a Subject in Primary 5--</html:option>
                                                  <html:option value="Mathematics2">General Mathematics</html:option>
                                                  <html:option value="English2">English Language</html:option>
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


	  <div id="Pri6" style="DISPLAY:none">
                        <table width="943"  align="left" >    <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum Subject </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject3" onclick="showClass3()" >
                                                 <html:option value="">--Choose a Subject in Primary 6--</html:option>
                                                  <html:option value="Mathematics3">General Mathematics</html:option>
                                                  <html:option value="English3">English Language</html:option>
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

                         
                          <tr>
                            <td colspan="3" align="left" valign="top"><table width="948" border="0">
                         
                          
                              <tr>
                                <td>&nbsp;</td>
                                <td><!-- input type="radio" name="group1" value="Year"  onclick="hide('optiondrop');show('year');return true; " id="y" >  Solve by Year --> </td>
                                <td><div id="year" style="DISPLAY: none"> <table width="100%" border="0" >
                                  <tr><html:hidden property="section" value="UPE" styleId="section" />
                                     <html:hidden property="queryType"  styleId="queryType" value="" />

                                    <td><div align="right">Select Examination Year </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="umeyear" styleId="umeyear">
                                                  <html:option value="">--Select Year--</html:option>

                                                      <html:option value="2009">2009</html:option>
                                           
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
                              <tr>
                                <td>&nbsp;</td>
                                <td><input type="radio" name="group1" value="Topics" selected  onclick=" hide('year');show('optiondrop');javascript:showDiv1();return true;" id="t"> Solve by Topics </td>
                                 <td><div id="optiondrop" style="DISPLAY:">
                           

    <div id="Mathematics1" style="DISPLAY:none"> 
									    
<html:form action ="newcgfnspostutme/specifyquestions1" method ="Post" enctype="multipart/form-data" onsubmit="return copySub1();">
											  <table width="808" style="border-style:dotted; ">  
                                    
                   <tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />

 
                                    <td><div align="left">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub1();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>


       	    


	<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 4 Mathematics Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020'); "> PRI-CUR - Mathematics:Numbers And Numeration:- Whole Numbers</a><br/>


<a href="#" onClick="hide('4mathpri01');show('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');"> PRI-CUR - Mathematics:Numbers And Numeration:- Whole Numbers  </a><br/>


<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');show('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');">  PRI-CUR - Mathematics:Numbers And Numeration:- Whole Numbers</a><br/>


<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');show('4mathpri04');hide('4mathpri05');hide('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');"> PRI-CUR - Mathematics:Numbers And Numeration:- LCM  </a><br/>


<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');show('4mathpri05');hide('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');"> PRI-CUR - Mathematics:Numbers And Numeration:- HCF </a><br/>


<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');show('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');"> PRI-CUR - Mathematics:Numbers And Numeration:- Fractions </a><br/>

<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');show('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');"> PRI-CUR - Mathematics:Basic Operations:- Addition and Subtraction </a><br/>


<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');hide('4mathpri07');show('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');"> PRI-CUR - Mathematics:Basic Operations:- Division</a><br/>


<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');show('4mathpri07');hide('4mathpri08');show('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');"> PRI-CUR - Mathematics:Basic Operations:- Multiplication </a><br/>


<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');show('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');"> PRI-CUR - Mathematics:Basic Operations:- Estimate </a><br/>

<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');show ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');"> PRI-CUR - Mathematics:Algebraic Processes:-Open Sentences</a><br/>


<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');show('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');"> PRI-CUR - Mathematics:Mensuration And Geometry:- Money </a><br/>



<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');show('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');"> PRI-CUR - Mathematics:Mensuration And Geometry:- Lenght </a><br/>



<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');show('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');"> PRI-CUR - Mathematics:Mensuration And Geometry:- Weight</a><br/>




<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');show('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');"> PRI-CUR - Mathematics:Mensuration And Geometry:- Time </a><br/>


<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');show('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');"> PRI-CUR - Mathematics:Mensuration And Geometry:- Area  </a><br/>


<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');show('4mathpri017');hide('4mathpri018');hide('4mathpri019');hide('4mathpri020');"> PRI-CUR - Mathematics:Mensuration And Geometry:- Capacity  </a><br/>


<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');show('4mathpri018');hide('4mathpri019');hide('4mathpri020');"> PRI-CUR - Mathematics:Mensuration And Geometry:- Plane Shapes </a><br/>


<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');show('4mathpri019');hide('4mathpri020');">  PRI-CUR - Mathematics:Mensuration And Geometry:- Three Dimensional Shapes </a><br/>


<a href="#" onClick="hide('4mathpri01');hide('4mathpri02');hide('4mathpri03');hide('4mathpri04');hide('4mathpri05');hide('4mathpri06');hide('4mathpri07');hide('4mathpri08');hide('4mathpri09');hide('4mathpri010');hide ('4mathpri011');hide('4mathpri012');hide('4mathpri013');hide('4mathpri014');hide('4mathpri015');hide('4mathpri016');hide('4mathpri017');hide('4mathpri018');hide('4mathpri019');show('4mathpri020');"> PRI-CUR - Mathematics:Everyday Statistics:- Bar Graph </a><br/>










</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="4mathpri01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="RayixNjlIJE" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="4mathpri02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
<div id="4mathpri03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
<div id="4mathpri04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Ldx1BBmTsF0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>
<div id="4mathpri05" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="4mathpri06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="9hZkk73nJ_Y" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="4mathpri07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="N0_TWQTrJ-k" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div>
</td>
           </tr>
         </table></div>
<div id="4mathpri08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="VCkvIAiwpxA" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>
<div id="4mathpri09" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube" id="BZ41Fh2MEVw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div>
</td>
           </tr>
         </table></div>
<div id="4mathpri010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="YWHx0RsRNzI" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>

<div id="4mathpri011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="OU87O69sTLM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>

<div id="4mathpri012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="EDEj7O-ah_w" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>

<div id="4mathpri013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="qfmTp8InjeY" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>

<div id="4mathpri014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="vKXqzpz-G0s" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>

<div id="4mathpri015" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="9OUTs00e-QM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>

<div id="4mathpri016" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="v1jy6d3bRzE" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>

<div id="4mathpri017" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="15likNwNMjk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>

<div id="4mathpri018" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="2cg-Uc556-Q" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>

<div id="4mathpri019" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="AsQ_uJDBrIU" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>

<div id="4mathpri020" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="AsQ_uJDBrIU" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>
</td>        </tr>


                </table></html:form></div>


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
                                     <td align="left"><a href="javascript:copySub2();" >
		 			        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
	
	<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 4 English Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('4english01');hide('4english02');hide('4english03');hide('4english04'); "> PRI-CUR - English:Reading: Comprehension</a><br/>
						 
<a href="#" onClick="hide('4english01');show('4english02');hide('4english03');hide('4english04'); "> PRI-CUR - English:Grammatical Accuracy: Using past, present and future tenses accurately</a><br/>

<a href="#" onClick="hide('4english01');hide('4english02');show('4english03');hide('4english04'); "> PRI-CUR - English:Grammatical Accuracy: Nouns and pronouns</a><br/>
	
<a href="#" onClick="hide('4english01');hide('4english02');hide('4english03');show('4english04'); "> PRI-CUR - English:Grammatical Accuracy: Adjectives and Adverbs Year</a><br/>
	
				  
								  
	
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="4english01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="e4p_Cd62cF0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="4english02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="iL0dsiTf5QE" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
<div id="4english03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="udK8N-ZqSxM" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
<div id="4english04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="X-BxJWWyO0E" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>
			  
								  
		 
</td></tr>	
			
							  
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
                                     <td align="left"><a href="javascript:copySub3();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
								  
	<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 4 Basic Science Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>       <tr>            <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('4basicspr01');hide('4basicspr02');hide('4basicspr03');hide('4basicspr04');hide('4basicspr05');hide('4basicspr06');hide('4basicspr07');hide('4basicspr08'); "> PRI-CUR - Basic Science:Changes in Nature</a><br/>
						 
<a href="#" onClick="hide('4basicspr01');show('4basicspr02');hide('4basicspr03');hide('4basicspr04');hide('4basicspr05');hide('4basicspr06');hide('4basicspr07');hide('4basicspr08'); "> PRI-CUR - Basic Science:Our weather </a><br/>
						 
						 <a href="#" onClick="hide('4basicspr01');hide('4basicspr02');show('4basicspr03');hide('4basicspr04');hide('4basicspr05');hide('4basicspr06');hide('4basicspr07');hide('4basicspr08'); "> PRI-CUR - Basic Science:Safety in Our Environment </a><br/>
						 
						 <a href="#" onClick="hide('4basicspr01');hide('4basicspr02');hide('4basicspr03');show('4basicspr04');hide('4basicspr05');hide('4basicspr06');hide('4basicspr07');hide('4basicspr08'); "> PRI-CUR - Basic Science:Living And Non-Living Things:  Changes in Plants and Animals</a><br/>
						 
						 <a href="#" onClick="hide('4basicspr01');hide('4basicspr02');hide('4basicspr03');hide('4basicspr04');show('4basicspr05');hide('4basicspr06');hide('4basicspr07');hide('4basicspr08'); "> PRI-CUR - Basic Science:Human Body </a><br/>
						 
						 <a href="#" onClick="hide('4basicspr01');hide('4basicspr02');hide('4basicspr03');hide('4basicspr04');hide('4basicspr05');show('4basicspr06');hide('4basicspr07');hide('4basicspr08'); "> PRI-CUR - Basic Science:Water </a><br/>
						 
						 <a href="#" onClick="hide('4basicspr01');hide('4basicspr02');hide('4basicspr03');hide('4basicspr04');hide('4basicspr05');hide('4basicspr06');show('4basicspr07');hide('4basicspr08'); "> PRI-CUR - Basic Science:Water cycle</a><br/>
						 
						 <a href="#" onClick="hide('4basicspr01');hide('4basicspr02');hide('4basicspr03');hide('4basicspr04');hide('4basicspr05');hide('4basicspr06');hide('4basicspr07');show('4basicspr08'); "> PRI-CUR - Basic Science:Measuring liquids </a><br/>
						 
		
				  
	
								  							  
	
</td>
                       </tr>
                     </table>
  </td></tr>

    <tr>
         <td colspan="2"><div id="4basicspr01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="4basicspr02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
<div id="4basicspr03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div></td>
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
<div id="4basicspr04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>
		 
		 <div id="4basicspr05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>							  
						
						<div id="4basicspr06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>							  
						
						<div id="4basicspr07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>							  
						
						<div id="4basicspr08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>							  
						
			
		</td></tr>	
			
							  
                </table></html:form></div>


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
                                     <td align="left"><a href="javascript:copySub4();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
							  
	<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 4 Basic Technology Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('4btechnology01');hide('4btechnology02');hide('4btechnology03');hide('4btechnology04'); "> PRI-CUR - Basic Technology:Understanding Basic Technology:Technology and You</a><br/>
						 

<a href="#" onClick="hide('4btechnology01');show('4btechnology02');hide('4btechnology03');hide('4btechnology04'); "> PRI-CUR - Basic Technology: Shape construction with paper, wood or metal </a><br/>
						 

<a href="#" onClick="hide('4btechnology01');hide('4btechnology02');show('4btechnology03');hide('4btechnology04'); "> PRI-CUR - Basic Technology: Vehicles </a><br/>

<a href="#" onClick="hide('4btechnology01');hide('4btechnology02');hide('4btechnology03');show('4btechnology04'); "> PRI-CUR - Basic Technology:You And Energy : Forms of Energy</a><br/>
						
						
		
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="4btechnology01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="4btechnology02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
<div id="4btechnology03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
<div id="4btechnology04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>	
		
		
</td></tr>	
			
							  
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
                                     <td align="left"><a href="javascript:copySub5();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 4 Civic Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('4civicE01');hide('4civicE02');hide('4civicE03');hide('4civicE04');hide('4civicE05');hide('4civicE06'); "> PRI-CUR - Civic Education:Governance: Meaning and importance of good Governance</a><br/>
						 

<a href="#" onClick="hide('4civicE01');show('4civicE02');hide('4civicE03');hide('4civicE04');hide('4civicE05');hide('4civicE06'); "> PRI-CUR - Civic Education:Types of Government </a><br/>

<a href="#" onClick="hide('4civicE01');hide('4civicE02');show('4civicE03');hide('4civicE04');hide('4civicE05');hide('4civicE06'); "> PRI-CUR - Civic Education:National Consciousness: National Values</a><br/>
						 

<a href="#" onClick="hide('4civicE01');hide('4civicE02');hide('4civicE03');show('4civicE04');hide('4civicE05');hide('4civicE06'); "> PRI-CUR - Civic Education:National Consciousness: Nation</a><br/>

<a href="#" onClick="hide('4civicE01');hide('4civicE02');hide('4civicE03');hide('4civicE04');show('4civicE05');hide('4civicE06'); "> PRI-CUR - Civic Education:National Consciousness: Building our Nation</a><br/>

<a href="#" onClick="hide('4civicE01');hide('4civicE02');hide('4civicE03');hide('4civicE04');hide('4civicE05');show('4civicE06'); "> PRI-CUR - Civic Education:National Consciousness: Ethnicity and its Problems</a><br/>
						 
						
						
		
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="4civicE01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="4civicE02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
<div id="4civicE03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
<div id="4civicE04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>	
		
		
<div id="4civicE05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>	
		
<div id="4civicE06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>	
		
							</td></tr>	
			
							  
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
                                     <td align="left"><a href="javascript:copySub6();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 4 Information Technology Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('4InforTech01');hide('4InforTech02');hide('4InforTech03');hide('4InforTech04');hide('4InforTech05'); "> PRI-CUR -Information Technology:Basic Computer Operations:Computer hard ware </a><br/>
						 

<a href="#" onClick="hide('4InforTech01');show('4InforTech02');hide('4InforTech03');hide('4InforTech04');hide('4InforTech05'); "> PRI-CUR -Information Technology:Basic Computer Operations:Computer soft ware</a><br/>
						 

<a href="#" onClick="hide('4InforTech01');hide('4InforTech02');show('4InforTech03');hide('4InforTech04');hide('4InforTech05'); "> PRI-CUR -Information Technology:Basic Computer Operations:Computer Starting up the Computer</a><br/>


<a href="#" onClick="hide('4InforTech01');hide('4InforTech02');hide('4InforTech03');show('4InforTech04');hide('4InforTech05'); "> PRI-CUR -Information Technology:Basic Computer Operations:Data and Information</a><br/>


<a href="#" onClick="hide('4InforTech01');hide('4InforTech02');hide('4InforTech03');hide('4InforTech04');show('4InforTech05'); "> PRI-CUR -Information Technology:Basic Concepts Of Information Technology:Common IT Gadgets </a><br/>
						  
						
						
		
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="4InforTech01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="AkFi90lZmXA" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="4InforTech02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="kSSY1jzpARE" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
<div id="4InforTech03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="ihir0h5Kht0" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
<div id="4InforTech04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="T1hMP4crgs" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>	
		
		
<div id="4InforTech05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="yYA5DP_zPu0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></td>
           </tr>
         </table></div>	
		
</td></tr>	
			
							  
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
                                     <td align="left"><a href="javascript:copySub7();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue"> Basic 4 Physical Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('4PyhEdu01');hide('4PyhEdu02');hide('4PyhEdu03');hide('4PyhEdu04'); "> PRI-CUR -Physical and Health Education:Basic Movement: Moving our Body Parts</a><br/>
						 

<a href="#" onClick="hide('4PyhEdu01');show('4PyhEdu02');hide('4PyhEdu03');hide('4PyhEdu04'); "> PRI-CUR -Physical and Health Education:Health Education: First Aid and Safety Education </a><br/>
						 
<a href="#" onClick="hide('4PyhEdu01');hide('4PyhEdu02');show('4PyhEdu03');hide('4PyhEdu04'); "> PRI-CUR -Physical and Health Education:Health Education: Safety Education and accident prevention</a><br/>

<a href="#" onClick="hide('4PyhEdu01');hide('4PyhEdu02');hide('4PyhEdu03');show('4PyhEdu04'); "> PRI-CUR -Social Studies:Fundamentals Of Social Studies: Social Environment </a><br/>
						 



		
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="4PyhEdu01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="4PyhEdu02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
<div id="4PyhEdu03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
<div id="4PyhEdu04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>	
		
	</td></tr>		  
							  
								  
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
                                     <td align="left"><a href="javascript:copySub8();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue"> Basic 4 Social Studies Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('4SocStud01');hide('4SocStud02');hide('4SocStud03');hide('4SocStud04');hide('4SocStud05');hide('4SocStud06'); "> PRI-CUR -Social Studies:Family As The Basic Unit Of Society:  The Relationship of some Members of the Family </a><br/>
						 

<a href="#" onClick="hide('4SocStud01');show('4SocStud02');hide('4SocStud03');hide('4SocStud04');hide('4SocStud05');hide('4SocStud06'); "> PRI-CUR -Social Studies:Culture And Social Values: Culture </a><br/>
						 
<a href="#" onClick="hide('4SocStud01');hide('4SocStud02');show('4SocStud03');hide('4SocStud04');hide('4SocStud05');hide('4SocStud06'); "> PRI-CUR -Social Studies:Culture And Social Values: Other People's Beliefs and Traditions </a><br/>

<a href="#" onClick="hide('4SocStud01');hide('4SocStud02');hide('4SocStud03');show('4SocStud04');hide('4SocStud05');hide('4SocStud06'); "> PRI-CUR -Social Studies:Social And Health Issues:Characteristics of Drug Abusers, their Treatment and Rehabilitation </a><br/>

<a href="#" onClick="hide('4SocStud01');hide('4SocStud02');hide('4SocStud03');hide('4SocStud04');show('4SocStud05');hide('4SocStud06'); "> PRI-CUR -Social Studies:Social And Health Issues: Prevention of Drug Abuse- Life Coping Skills Year 4 </a><br/>

<a href="#" onClick="hide('4SocStud01');hide('4SocStud02');hide('4SocStud03');hide('4SocStud04');hide('4SocStud05');show('4SocStud06'); "> PRI-CUR -Social Studies:Social And Health Issues:  Attitude to Different Forms of Accident </a><br/>
						 			 



		
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="4SocStud01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="4SocStud02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
<div id="4SocStud03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
<div id="4SocStud04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>	
		
  
</table></div>
<div id="4SocStud05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>	

</table></div>
<div id="4SocStud06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Bb6n3jkx-wg" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
         </table></div>	
		 
		 
		</td></tr>		  
						  
								  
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
                                     <td align="left"><a href="javascript:copySub9();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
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
                                     <td align="left"><a href="javascript:copySub10();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 4 Agricultural Science Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('4AgriScie01');hide('4AgriScie02');hide('4AgriScie03'); "> PRI-CUR - Agriculture:Introduction And Medium Of Agricultural Production: Meaning of Agriculture</a><br/>								  
								  
<a href="#" onClick="hide('4AgriScie01');show('4AgriScie02');hide('4AgriScie03'); "> PRI-CUR- Agriculture:Introduction And Medium Of Agricultural Production: Soil Types and Enrichment </a><br/>								  
		
<a href="#" onClick="hide('4AgriScie01');hide('4AgriScie02');show('4AgriScie03'); "> PRI-CUR- Agriculture:Agricultural Tools and Equipment </a><br/>								  
								  								  
			
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="4AgriScie01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="4AgriScie02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
<div id="4AgriScie03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="y3XCqkFAB9o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
		 
		 
		 </td></tr>		  
		  
								  
								  
                </table></html:form></div>
<div id="Mathematics2" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions11" method ="Post" enctype="multipart/form-data" onsubmit="return copySub11();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType3">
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
                                     <td align="left"><a href="javascript:copySub11();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 5 Mathematics Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); "> PRI-CUR - Mathematics:Numbers and Numeration: Whole numbers</a><br/>								  
								  

<a href="#" onClick="hide('5mathG001');show('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); "> PRI-CUR - Mathematics:Numbers and Numeration: Fractions</a><br/>								  
								  							  								  

<a href="#" onClick="hide('5mathG001');hide('5mathG002');show('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); "> PRI-CUR - Mathematics:Numbers and Numeration: Multiplication</a><br/>								  
				


<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');show('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); "> PRI-CUR - Mathematics:Numbers and Numeration: Division </a><br/>


<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');show('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); "> PRI-CUR - Mathematics:Basic operation: Addition and Subtraction</a><br/>


<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');show('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); "> PRI-CUR - Mathematics: Algebraic Processes: Open Sentences </a><br/>



<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');show('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); "> PRI-CUR - Mathematics: Mensuration And Geometry: Money </a><br/>


<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');show('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); "> PRI-CUR - Mathematics: Mensuration And Geometry: Lenght </a><br/>


<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');show('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); ">  PRI-CUR - Mathematics: Mensuration And Geometry: Weight </a><br/>

								  
	
	
<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');show('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); ">  PRI-CUR - Mathematics: Mensuration And Geometry: Time</a><br/>
		

<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');show('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); ">  PRI-CUR - Mathematics: Mensuration And Geometry: Temperature </a><br/>
		

<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');show('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); ">  PRI-CUR - Mathematics: Mensuration And Geometry: Area </a><br/>
		


<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');show('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); ">   PRI-CUR - Mathematics: Mensuration And Geometry: Volume</a><br/>
		

<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');show('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); ">   PRI-CUR - Mathematics: Mensuration And Geometry: Capacity </a><br/>
		
<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');show('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); ">   PRI-CUR - Mathematics: Everyday Statistics: Data Presentation  </a><br/>


<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');show('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); "> PRI-CUR - Mathematics: Everyday Statistics: Measures of central tendency </a><br/>


<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');show('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); "> PRI-CUR - Mathematics: Everyday Statistics: Tossing coins and throwing of die </a><br/>


<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');show('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); "> PRI-CUR - Mathematics: Number And Numeration: Demography</a><br/>


<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');show('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); "> PRI-CUR - Mathematics: Number And Numeration: Fractions </a><br/>



<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');show('5mathG0020');hide('5mathG0021');hide('5mathG0022');hide('5mathG0023'); "> PRI-CUR - Mathematics: Number And Numeration: Ratios and Proportions</a><br/>


<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');show('5mathG0021');hide('5mathG0022');hide('5mathG0023'); "> PRI-CUR - Mathematics: Number And Numeration: Ratio of family size and resources </a><br/>


<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');show('5mathG0022');hide('5mathG0023'); "> PRI-CUR - Mathematics: Number And Numeration: Ratio of two populations</a><br/>



<a href="#" onClick="hide('5mathG001');hide('5mathG002');hide('5mathG003');hide('5mathG004');hide('5mathG005');hide('5mathG006');hide('5mathG007');hide('5mathG008');hide('5mathG009');hide('5mathG0010');hide('5mathG0011');hide('5mathG0012');hide('5mathG0013');hide('5mathG0014');hide('5mathG0015');hide('5mathG0016');hide('5mathG0017');hide('5mathG0018');hide('5mathG0019');hide('5mathG0020');hide('5mathG0021');hide('5mathG0022');show('5mathG0023'); "> PRI-CUR - Mathematics: Number And Numeration: Percentages</a><br/>


	
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="5mathG001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="ujEGPx_BlNU" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="5mathG002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="iI9uYdTzO3g" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
<div id="5mathG003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="igoGDE5hLjw" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 

<div id="5mathG004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="_xrDNNF8BfA" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="N0_TWQTrJ-k" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="OU87O69sTLM" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="10dTx1Zy_4w" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="kWkKGYWWGqQ" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="q2AsmvD__2o" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="z5W_qve5jt4" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="r8c8z_k-3vs" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="qDtv2kLYjeY" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="IJXqecg8Sh8" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="XU8KIZ6s2o0" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0015" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="NQsaz-AsRZA" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0016" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="uydzT_WiRz4" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0017" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="8ZsEYKN0ht8" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0018" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="fKmFHRrkFuQ" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0019" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="rqy01xzVwvA" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0020" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="D8dA4pE5hEY" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0021" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="9LJflR2TPis" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0022" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="rkd-Vs_gTyc" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0023" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lRYvtHyoDP0" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
</td></tr>		  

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
                                     <td align="left"><a href="javascript:copySub12();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 5 English Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('5EngL001');hide('5EngL002'); "> PRI-CUR -English: Reading: Phonics</a><br/>	
						 							  
<a href="#" onClick="hide('5EngL001');show('5EngL002'); "> PRI-CUR -English: Reading: Comprehension </a><br/>											  
								  
								  
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="5EngL001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="mEDMXZFfqfo" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="5EngL002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lgJ0dJUfglQ" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
		</td></tr>		  
						  
                </table></html:form></div>

<div id="Chemistry2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions13" method ="Post" enctype="multipart/form-data" onsubmit="return copySub13();">							 
											  <table width="808" style="border-style:dotted; ">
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
                                     <td align="left"><a href="javascript:copySub13();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  

<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 5 Basic Science Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('5BasicSS001');hide('5BasicSS002');hide('5BasicSS003');hide('5BasicSS004');hide('5BasicSS005');hide('5BasicSS006');hide('5BasicSS007');"> PRI-CUR -Basic Science:Learning About Our Environment:Environmental Changes </a><br/>	
						 								  
								  
<a href="#" onClick="hide('5BasicSS001');show('5BasicSS002');hide('5BasicSS003');hide('5BasicSS004');hide('5BasicSS005');hide('5BasicSS006');hide('5BasicSS007');"> PRI-CUR -Basic Science:Learning About Our Environment:Waste and Waste Disposal</a><br/>	
						 					

<a href="#" onClick="hide('5BasicSS001');hide('5BasicSS002');show('5BasicSS003');hide('5BasicSS004');hide('5BasicSS005');hide('5BasicSS006');hide('5BasicSS007');"> PRI-CUR -Basic Science:Learning About Our Environment:Environmental Quality </a><br/>	


<a href="#" onClick="hide('5BasicSS001');hide('5BasicSS002');hide('5BasicSS003');show('5BasicSS004');hide('5BasicSS005');hide('5BasicSS006');hide('5BasicSS007');"> PRI-CUR -Basic Science:Living And Non-Living Things: The Human Body (The Skeleton) </a><br/>	


<a href="#" onClick="hide('5BasicSS001');hide('5BasicSS002');hide('5BasicSS003');hide('5BasicSS004');show('5BasicSS005');hide('5BasicSS006');hide('5BasicSS007');"> PRI-CUR -Basic Science:Living And Non-Living Things: Reproduction in Plants </a><br/>	


<a href="#" onClick="hide('5BasicSS001');hide('5BasicSS002');hide('5BasicSS003');hide('5BasicSS004');hide('5BasicSS005');show('5BasicSS006');hide('5BasicSS007');"> PRI-CUR -Basic Science:Living And Non-Living Things: Rocks  </a><br/>
	

<a href="#" onClick="hide('5BasicSS001');hide('5BasicSS002');hide('5BasicSS003');hide('5BasicSS004');hide('5BasicSS005');hide('5BasicSS006');show('5BasicSS007');"> PRI-CUR -Basic Science:Living And Non-Living Things: Acids and Bases </a><br/>	
						 					




	
	</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="5BasicSS001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="5BasicSS002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  
<div id="5BasicSS003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="5BasicSS004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="5BasicSS005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="5BasicSS006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="5BasicSS007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         

		</td></tr>		  
				  
				  
								  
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
                                     <td align="left"><a href="javascript:copySub14();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 5 Basic Technology Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('5BasicT001');hide('5BasicT002');hide('5BasicT003');hide('5BasicT004');hide('5BasicT005');hide('5BasicT006');hide('5BasicT007');"> PRI-CUR -Basic Technology:Understanding Basic Technology: Materials and Maintenance </a><br/>	
						 								  
								  
<a href="#" onClick="hide('5BasicT001');show('5BasicT002');hide('5BasicT003');hide('5BasicT004');hide('5BasicT005');hide('5BasicT006');hide('5BasicT007');"> PRI-CUR -Basic Technology:Understanding Basic Technology: Basic Motor Vehicle Parts (Internal)</a><br/>									  
								 								  
																  
<a href="#" onClick="hide('5BasicT001');hide('5BasicT002');show('5BasicT003');hide('5BasicT004');hide('5BasicT005');hide('5BasicT006');hide('5BasicT007');"> PRI-CUR -Basic Technology:Understanding Basic Technology: Drawing Instruments </a><br/>									  
								 																  

<a href="#" onClick="hide('5BasicT001');hide('5BasicT002');hide('5BasicT003');show('5BasicT004');hide('5BasicT005');hide('5BasicT006');hide('5BasicT007');"> PRI-CUR -Basic Technology:You And Energy: Energy Conversion </a><br/>									  
								 

<a href="#" onClick="hide('5BasicT001');hide('5BasicT002');hide('5BasicT003');hide('5BasicT004');show('5BasicT005');hide('5BasicT006');hide('5BasicT007');"> PRI-CUR -Basic Technology:You And Energy: Heat and Temperature</a><br/>									  
								 
								 
<a href="#" onClick="hide('5BasicT001');hide('5BasicT002');hide('5BasicT003');hide('5BasicT004');hide('5BasicT005');show('5BasicT006');hide('5BasicT007');"> PRI-CUR -Basic Technology:You And Energy: Basic Electricity</a><br/>									  
								 															  
	
<a href="#" onClick="hide('5BasicT001');hide('5BasicT002');hide('5BasicT003');hide('5BasicT004');hide('5BasicT005');hide('5BasicT006');show('5BasicT007');"> PRI-CUR -Basic Technology:You And Energy: Magnetism</a><br/>									  
								 															  
		
	
	</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="5BasicT001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="5BasicT002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  
<div id="5BasicT003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="5BasicT004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="5BasicT005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="5BasicT006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="5BasicT007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         

	</td></tr>		  
				  
								  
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
                                     <td align="left"><a href="javascript:copySub15();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 5 Civic Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('5CivicED001');hide('5CivicED002');hide('5CivicED003');hide('5CivicED004');hide('5CivicED005');hide('5CivicED006');hide('5CivicED007');hide('5CivicED008');"> PRI-CUR -Civic Education:National Consciousness: Meaning of Loyalty </a><br/>	
						 								  
	
<a href="#" onClick="hide('5CivicED001');show('5CivicED002');hide('5CivicED003');hide('5CivicED004');hide('5CivicED005');hide('5CivicED006');hide('5CivicED007');hide('5CivicED008');"> PRI-CUR -Civic Education: Goverance: Meaning and Types of Leadership</a><br/>	
						 				

<a href="#" onClick="hide('5CivicED001');hide('5CivicED002');show('5CivicED003');hide('5CivicED004');hide('5CivicED005');hide('5CivicED006');hide('5CivicED007');hide('5CivicED008');"> PRI-CUR -Civic Education: Goverance: Leadership of different levels  </a><br/>	
	
	
<a href="#" onClick="hide('5CivicED001');hide('5CivicED002');hide('5CivicED003');show('5CivicED004');hide('5CivicED005');hide('5CivicED006');hide('5CivicED007');hide('5CivicED008');"> PRI-CUR -Civic Education: Goverance: Good and Bad leadership </a><br/>	


<a href="#" onClick="hide('5CivicED001');hide('5CivicED002');hide('5CivicED003');hide('5CivicED004');show('5CivicED005');hide('5CivicED006');hide('5CivicED007');hide('5CivicED008');"> PRI-CUR -Civic Education: Goverance: Arms of Government </a><br/>	
						 				

<a href="#" onClick="hide('5CivicED001');hide('5CivicED002');hide('5CivicED003');hide('5CivicED004');hide('5CivicED005');show('5CivicED006');hide('5CivicED007');hide('5CivicED008');"> PRI-CUR -Civic Education: Democracy: Pressure Groups</a><br/>	


<a href="#" onClick="hide('5CivicED001');hide('5CivicED002');hide('5CivicED003');hide('5CivicED004');hide('5CivicED005');hide('5CivicED006');show('5CivicED007');hide('5CivicED008');"> PRI-CUR -Civic Education: Democracy: Values (Hard work)</a><br/>	


<a href="#" onClick="hide('5CivicED001');hide('5CivicED002');hide('5CivicED003');hide('5CivicED004');hide('5CivicED005');hide('5CivicED006');hide('5CivicED007');show('5CivicED008');"> PRI-CUR -Civic Education: Democracy: Social Injustice </a><br/>	
						 					
	
	
	</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="5CivicED001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="5CivicED002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  
<div id="5CivicED003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="5CivicED004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="5CivicED005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="5CivicED006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="5CivicED007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="5CivicED008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         																  
		</td></tr>		  
						  								  
								  
								  
								  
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
                                     <td align="left"><a href="javascript:copySub16();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 5 Information Technology Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('5InfoT001');hide('5InfoT002');hide('5InfoT003');"> PRI-CUR -Information Technology: Basic Computer Operation: Computer Games</a><br/>	
						 								  
<a href="#" onClick="hide('5InfoT001');show('5InfoT002');hide('5InfoT003');"> PRI-CUR -Information Technology: Basic Computer Operation: Care and Protection of Computers</a><br/>
	

<a href="#" onClick="hide('5InfoT001');hide('5InfoT002');show('5InfoT003');"> PRI-CUR -Information Technology: Basic Concepts Of Information: Internet </a><br/>	
	

	
	
	</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="5InfoT001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="5InfoT002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  
<div id="5InfoT003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
					  
	  </td></tr>		  

								  
                </table></html:form></div>

<div id="Commerce2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions17" method ="Post" enctype="multipart/form-data" onsubmit="return copySub17();">							 
											  <table width="808" style="border-style:dotted; ">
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
                                     <td align="left"><a href="javascript:copySub17();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 5 Information Technology Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('5PEducA001');hide('5PEducA002');hide('5PEducA003');hide('5PEducA004');hide('5PEducA005');hide('5PEducA006');"> PRI-CUR -Physical and Health Education: Basic Movement:Creative Rhythmic Activities Measuring Physical Fitness Components (Endurance, Strength and speed) </a><br/>	
						 								  

<a href="#" onClick="hide('5PEducA001');show('5PEducA002');hide('5PEducA003');hide('5PEducA004');hide('5PEducA005');hide('5PEducA006');"> PRI-CUR -Physical and Health Education: Athletics:Field Events  </a><br/>	
						 			
									
<a href="#" onClick="hide('5PEducA001');hide('5PEducA002');show('5PEducA003');hide('5PEducA004');hide('5PEducA005');hide('5PEducA006');"> PRI-CUR -Physical and Health Education: Games And Sports:Ball Games </a><br/>	
						 			

<a href="#" onClick="hide('5PEducA001');hide('5PEducA002');hide('5PEducA003');show('5PEducA004');hide('5PEducA005');hide('5PEducA006');"> PPRI-CUR -Physical and Health Education: Health Education:Nutrition </a><br/>	
						 			

<a href="#" onClick="hide('5PEducA001');hide('5PEducA002');hide('5PEducA003');hide('5PEducA004');show('5PEducA005');hide('5PEducA006');"> PRI-CUR -Physical and Health Education: Health Education:Drug Education</a><br/>	
						 			

<a href="#" onClick="hide('5PEducA001');hide('5PEducA002');hide('5PEducA003');hide('5PEducA004');hide('5PEducA005');show('5PEducA006');"> PRI-CUR -Physical and Health Education: Pathogens, Diseases And Prevention:Diseases </a><br/>	
						 			
	
	
	</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="5PEducA001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="5PEducA002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  
<div id="5PEducA003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="5PEducA004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>

<div id="5PEducA005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
 
 <div id="5PEducA006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
        </td></tr>		  
 					  								  
		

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
                                     <td align="left"><a href="javascript:copySub18();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 5 Social Studies Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('5SocSTUD001');hide('5SocSTUD002');hide('5SocSTUD003');hide('5SocSTUD004');hide('5SocSTUD005');"> PRI-CUR -Social Studies:Fundamentals Of Social Studies: Influence of man and his environment  </a><br/>	
						 								  

<a href="#" onClick="hide('5SocSTUD001');show('5SocSTUD002');hide('5SocSTUD003');hide('5SocSTUD004');hide('5SocSTUD005');"> PRI-CUR -Social Studies:Family As The Basic Unit Of Society: Other People in the family  </a><br/>	
						 		
								
<a href="#" onClick="hide('5SocSTUD001');hide('5SocSTUD002');show('5SocSTUD003');hide('5SocSTUD004');hide('5SocSTUD005');"> PRI-CUR -Social Studies:Culture And Social Values: Unity in Cultural Diversity</a><br/>	
						 

<a href="#" onClick="hide('5SocSTUD001');hide('5SocSTUD002');hide('5SocSTUD003');show('5SocSTUD004');hide('5SocSTUD005');"> PRI-CUR -Social Studies:Culture And Social Values: Responsible Parenthood </a><br/>	
						 		

<a href="#" onClick="hide('5SocSTUD001');hide('5SocSTUD002');hide('5SocSTUD003');hide('5SocSTUD004');show('5SocSTUD005');"> PRI-CUR -Social Studies:Culture And Social Values: Personal Hygiene and Physical Development</a><br/>	
						 		
	
	</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="5SocSTUD001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="5SocSTUD002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  
<div id="5SocSTUD003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="5SocSTUD004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>

<div id="5SocSTUD005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
 
 			  
			</td></tr>		  
					  
								  
		
								  
								  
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
                                     <td align="left"><a href="javascript:copySub19();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 5 Home Economics Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('5HomEcoN001');hide('5HomEcoN002');hide('5HomEcoN003');hide('5HomEcoN004');hide('5HomEcoN005');"> PRI-CUR -Home Economics: Family Living And Resource Management: Family: Functions, Relationships/ Tree, Family, Values and Life Cycle </a><br/>	
						 								  

<a href="#" onClick="hide('5HomEcoN001');show('5HomEcoN002');hide('5HomEcoN003');hide('5HomEcoN004');hide('5HomEcoN005');"> PRI-CUR -Home Economics: Family Living And Resource Management: Uses of Personal and Family Resources</a><br/>	
						 		
								
<a href="#" onClick="hide('5HomEcoN001');hide('5HomEcoN002');show('5HomEcoN003');hide('5HomEcoN004');hide('5HomEcoN005');"> PRI-CUR -Home Economics: Clothing And Textile : Types and Uses of Simple Sewing Tools and Equipment </a><br/>	
						 

<a href="#" onClick="hide('5HomEcoN001');hide('5HomEcoN002');hide('5HomEcoN003');show('5HomEcoN004');hide('5HomEcoN005');"> PRI-CUR -Home Economics: Food And Nutrition: Cooking Tools and Equipment </a><br/>	
						 		

<a href="#" onClick="hide('5HomEcoN001');hide('5HomEcoN002');hide('5HomEcoN003');hide('5HomEcoN004');show('5HomEcoN005');"> PRI-CUR -Home Economics: Food And Nutrition: Food Safety and Cooking Methods</a><br/>	
						 		
	
	</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="5HomEcoN001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="5HomEcoN002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  
<div id="5HomEcoN003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="5HomEcoN004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>

<div id="5HomEcoN005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
 </td></tr>		  

 			  
	
								  
								  
                </table></html:form></div>

<div id="Agric2" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions20" method ="Post" enctype="multipart/form-data" onsubmit="return copySub20();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it29.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO7 = (LessonsTO)it29.next();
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
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 5 Agricultural Science Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('5AGicC001');hide('5AGicC002');hide('5AGicC003');"> PRI-CUR -Agriculture: Introduction And Medium Of Agricultural Production: Meaning of Agriculture</a><br/>	
						 								  

<a href="#" onClick="hide('5AGicC001');show('5AGicC002');hide('5AGicC003');"> PRI-CUR -Agriculture: Introduction And Medium Of Agricultural Production: Soil Types and Enrichment</a><br/>	
						 			

<a href="#" onClick="hide('5AGicC001');hide('5AGicC002');show('5AGicC003');"> PRI-CUR -Agriculture: Introduction And Medium Of Agricultural Production: Agricultural Tools and Equipment  </a><br/>	
						 			
	
	</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="5AGicC001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="5AGicC002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  
<div id="5AGicC003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
</td></tr>		  
								  
								  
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
                                     <td align="left"><a href="javascript:copySub21();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>









<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 6 Mathematics Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics: Basic Operations: Addition and Subtraction </a><br/>								  
								  

<a href="#" onClick="hide('6math6G001');show('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics: Basic Operations: Multiplication </a><br/>								  
								  

<a href="#" onClick="hide('6math6G001');hide('6math6G002');show('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics: Basic Operations: Division </a><br/>								  
								  

<a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');show('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics: Basic Operations: Order of operations</a><br/>								  
				
<a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');show('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics: Basic Operations: Ratio and percentage</a><br/>	    
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');show('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics: Basic Operations: Indices (power)</a><br/>  
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');show('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics: Algebraic Processes: Open Sentences</a><br/>   
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');show('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics: Measurement: Money</a><br/>   
         

<a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');show('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics: Measurement: Lenght</a><br/>    
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');show('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics: Measurement:Weight</a><br/>    
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');show('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics: Measurement:Time</a><br/>     
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');show('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics: Measurement:Perimeter</a><br/>     
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');show('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics: Measurement:Area</a><br/>    
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');show('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); ">           PRI-CUR - Mathematics: Measurement:Volume</a><br/>    
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');show('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics: Measurement:Capacity</a><br/>     
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');show('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics: Measurement: Capacity</a><br/>    
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');show('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics: Measurement: Speed</a><br/>      
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');show('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics:Mensuration And Geometry: Plain Figures</a><br/>      
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');show('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics:Mensuration And Geometry: Angles</a><br/>      


             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');show('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics:Mensuration And Geometry: Height and distances</a><br/>    
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');show('6math6G0021');hide('6math6G0022');hide('6math6G0023');hide('6math6G0024'); ">PRI-CUR - Mathematics:Mensuration And Geometry: Polygons</a><br/>   
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');show('6math6G0022');hide('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics:Mensuration And Geometry: Scale Drawing</a><br/>    
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');show('6math6G0023');hide('6math6G0024'); "> PRI-CUR - Mathematics:Everyday Statistics: Population</a><br/>  
         
             <a href="#" onClick="hide('6math6G001');hide('6math6G002');hide('6math6G003');hide('6math6G004');hide('6math6G005');hide('6math6G006');hide('6math6G007');hide('6math6G008');hide('6math6G009');hide('6math6G0010');hide('6math6G0011');hide('6math6G0012');hide('6math6G0013');hide('6math6G0014');hide('6math6G0015');hide('6math6G0016');hide('6math6G0017');hide('6math6G0018');hide('6math6G0019');hide('6math6G0020');hide('6math6G0021');hide('6math6G0022');hide('6math6G0023');show('6math6G0024'); "> PRI-CUR - Mathematics:Everyday Statistics: Measures of Central Tendency</a><br/>      


	
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="6math6G001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="QjsINqOdTd0" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="6math6G002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="v6oJ5rw9mys" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
<div id="6math6G003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="0uZiqk_ZdcA" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 

<div id="6math6G004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jdi19vsEv6c" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="YWHx0RsRNzI" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="ZGpqSoiCxfA" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="f2eZ0Dbh1U0" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="9vy7pnqRbZQ" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="zsv7bYSrzMU" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="o4DcyY2c5FQ" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="At5atF4mKiU" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="6mopAgqjkVM" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="1dqAOKdJmRI" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMhy4wfZSts" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0015" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="TkXxn0bJ4r0" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0016" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="ih-Jny73DUg" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0017" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lvekW79pJjk" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0018" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="xBj4dqgGb1s" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0019" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="zUAFXd2nbvA" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0020" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="6lF1Kz6c2r4" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0021" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="2cg-Uc556-Q" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0022" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="7BsI1Htvr-Q" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0024" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="aXmfQLC8ju4" style="width:300px; height: 151px;"></div>
</td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
 


         </table></div>
	
</td></tr>	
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
                                     <td align="left"><a href="javascript:copySub22();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 6 English Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('6Elanguage001');hide('6Elanguage002');hide('6Elanguage003');hide('6Elanguage004');hide('6Elanguage005');hide('6Elanguage006');hide('6Elanguage007');hide('6Elanguage008'); "> PRI-CUR -English: Reading: Phonics</a><br/>	
						 							  
<a href="#" onClick="hide('6Elanguage001');show('6Elanguage002');hide('6Elanguage003');hide('6Elanguage004');hide('6Elanguage005');hide('6Elanguage006');hide('6Elanguage007');hide('6Elanguage008'); "> PRI-CUR -English: Reading: Comprehension</a><br/>  
         
             <a href="#" onClick="hide('6Elanguage001');hide('6Elanguage002');show('6Elanguage003');hide('6Elanguage004');hide('6Elanguage005');hide('6Elanguage006');hide('6Elanguage007');hide('6Elanguage008'); "> PRI-CUR -English: Reading: Vocabulary</a><br/>  
         
             <a href="#" onClick="hide('6Elanguage001');hide('6Elanguage002');hide('6Elanguage003');show('6Elanguage004');hide('6Elanguage005');hide('6Elanguage006');hide('6Elanguage007');hide('6Elanguage008'); "> PRI-CUR -English: Grammatical Accuracy: Use of Idiomatic Expressions</a><br/>    
        
             <a href="#" onClick="hide('6Elanguage001');hide('6Elanguage002');hide('6Elanguage003');hide('6Elanguage004');show('6Elanguage005');hide('6Elanguage006');hide('6Elanguage007');hide('6Elanguage008'); "> PRI-CUR -English: Grammatical Accuracy: Synonyms and Antonyms</a><br/>    
         
             <a href="#" onClick="hide('6Elanguage001');hide('6Elanguage002');hide('6Elanguage003');hide('6Elanguage004');hide('6Elanguage005');show('6Elanguage006');hide('6Elanguage007');hide('6Elanguage008'); "> PRI-CUR -English: Grammatical Accuracy:Verb forms</a><br/>   
         
             <a href="#" onClick="hide('6Elanguage001');hide('6Elanguage002');hide('6Elanguage003');hide('6Elanguage004');hide('6Elanguage005');hide('6Elanguage006');show('6Elanguage007');hide('6Elanguage008'); "> PRI-CUR -English: Grammatical Accuracy:Direct and Indirect Speech</a><br/>    
         
             <a href="#" onClick="hide('6Elanguage001');hide('6Elanguage002');hide('6Elanguage003');hide('6Elanguage004');hide('6Elanguage005');hide('6Elanguage006');hide('6Elanguage007');show('6Elanguage008'); "> PRI-CUR -English: Grammatical Accuracy:Similes and Metaphors</a><br/>   

								  							  
								  
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="6Elanguage001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="NzHVmX1pnc8" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="6Elanguage002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="WRpXiqBRudI" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  								  
								  
 <div id="6Elanguage003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="HLx1R39kc38" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6Elanguage004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="Fo2cSioY6wI" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6Elanguage005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="vSNs2oAkXA8" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6Elanguage006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="QlZXd-m6Pdw" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6Elanguage007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="pGOYlbXbN0o" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6Elanguage008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="OhtjqpVeLkk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div></td></tr>	
         
						
      
								  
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
                                     <td align="left"><a href="javascript:copySub23();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 6 Basic Science Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('6BSciencE001');hide('6BSciencE002');hide('6BSciencE003');hide('6BSciencE004');hide('6BSciencE005');hide('6BSciencE006');hide('6BSciencE007');hide('6BSciencE008');"> PRI-CUR -Basic Science: Learning About Our Environment:The Solar System </a><br/>	
						 								  
<a href="#" onClick="hide('6BSciencE001');show('6BSciencE002');hide('6BSciencE003');hide('6BSciencE004');hide('6BSciencE005');hide('6BSciencE006');hide('6BSciencE007');hide('6BSciencE008');">           PRI-CUR -Basic Science: Learning About Our Environment:The Earth and its movements</a><br/>    
         
             <a href="#" onClick="hide('6BSciencE001');hide('6BSciencE002');show('6BSciencE003');hide('6BSciencE004');hide('6BSciencE005');hide('6BSciencE006');hide('6BSciencE007');hide('6BSciencE008');">           PRI-CUR -Basic Science: Learning About Our Environment:Changes in Our Climate</a><br/>    
         
<a href="#" onClick="hide('6BSciencE001');hide('6BSciencE002');hide('6BSciencE003');show('6BSciencE004');hide('6BSciencE005');hide('6BSciencE006');hide('6BSciencE007');hide('6BSciencE008');">           PRI-CUR -Basic Science: Learning About Our Environment:Force</a><br/>  
         
             <a href="#" onClick="hide('6BSciencE001');hide('6BSciencE002');hide('6BSciencE003');hide('6BSciencE004');show('6BSciencE005');hide('6BSciencE006');hide('6BSciencE007');hide('6BSciencE008');">           PRI-CUR -Basic Science: Living And Non-Living Things:Blood circulation</a><br/>   
         
             <a href="#" onClick="hide('6BSciencE001');hide('6BSciencE002');hide('6BSciencE003');hide('6BSciencE004');hide('6BSciencE005');show('6BSciencE006');hide('6BSciencE007');hide('6BSciencE008');">           PRI-CUR -Basic Science: Living And Non-Living Things:Reproduction</a><br/>    
         
             <a href="#" onClick="show('6BSciencE001');hide('6BSciencE002');hide('6BSciencE003');hide('6BSciencE004');hide('6BSciencE005');hide('6BSciencE006');show('6BSciencE007');hide('6BSciencE008');">           PRI-CUR -Basic Science: Living And Non-Living Things:Air</a><br/>    
         
             <a href="#" onClick="hide('6BSciencE001');hide('6BSciencE002');hide('6BSciencE003');hide('6BSciencE004');hide('6BSciencE005');hide('6BSciencE006');hide('6BSciencE007');show('6BSciencE008');"> PRI-CUR -Basic Science: Living And Non-Living Things:Mineral Resources</a><br/>   


	
	</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="6BSciencE001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="6BSciencE002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  
<div id="6BSciencE003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6BSciencE004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6BSciencE005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6BSciencE006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6BSciencE007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6BSciencE008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
							</td></tr>									  
								  
 
								  
								  							  
								  
								  
								  
								  
								  
								  
								  
								  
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
                                     <td align="left"><a href="javascript:copySub24();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
	<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 6 Basic Technology Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('6BTechnology001');hide('6BTechnology002');hide('6BTechnology003');hide('6BTechnology004');hide('6BTechnology005');hide('6BTechnology006');"> PRI-CUR -Basic Technology: Understanding Basic Technology:Primary and Secondary Colours </a><br/>	
						 								  
<a href="#" onClick="hide('6BTechnology001');show('6BTechnology002');hide('6BTechnology003');hide('6BTechnology004');hide('6BTechnology005');hide('6BTechnology006');"> PRI-CUR -Basic Technology: Understanding Basic Technology: Use of Drawing Instruments  </a><br/>	
						 								  
									  
<a href="#" onClick="hide('6BTechnology001');hide('6BTechnology002');show('6BTechnology003');hide('6BTechnology004');hide('6BTechnology005');hide('6BTechnology006');"> PRI-CUR -Basic Technology: Understanding Basic Technology: Woodwork Hand Tools</a><br/>	  
         
 <a href="#" onClick="hide('6BTechnology001');hide('6BTechnology002');hide('6BTechnology003');show('6BTechnology004');hide('6BTechnology005');hide('6BTechnology006');"> PRI-CUR -Basic Technology: Understanding Basic Technology: Maintenance and Safety on Our Roads</a><br/>	   
         
 <a href="#" onClick="hide('6BTechnology001');hide('6BTechnology002');hide('6BTechnology003');hide('6BTechnology004');show('6BTechnology005');hide('6BTechnology006');"> PRI-CUR -Basic Technology:You And Energy: Simple Machines</a><br/>	
         
 <a href="#" onClick="hide('6BTechnology001');hide('6BTechnology002');hide('6BTechnology003');hide('6BTechnology004');hide('6BTechnology005');show('6BTechnology006');"> PRI-CUR -Basic Technology:You And Energy: Inclined Plane</a><br/>	 
	
	
	</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="6BTechnology001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="6BTechnology002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  
<div id="6BTechnology003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6BTechnology004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6BTechnology005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6BTechnology006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         

																	  
								  
								  							  
								  
				</td></tr>		  
				  
								  
								  
								  
								  
					 </table></html:form></div>



<div id="Biology3" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions24" method ="Post" enctype="multipart/form-data" onsubmit="return copySub25();">							 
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
                                     <td align="left"><a href="javascript:copySub25();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 6 Civic Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('6CivCC001');hide('6CivCC002');hide('6CivCC003');"> PRI-CUR -Civic Education:Civic Education: National Honours Awards </a><br/>	
						 								  
<a href="#" onClick="hide('6CivCC001');show('6CivCC002');hide('6CivCC003');"> PRI-CUR -Civic Education:Values: Valuing Nigerian Goods </a><br/>
	
<a href="#" onClick="hide('6CivCC001');hide('6CivCC002');show('6CivCC003');"> PRI-CUR -Civic Education:Values: National Values  </a><br/>	
	
            
	</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="6CivCC001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="6CivCC002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  
<div id="6CivCC003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
					  
								  
								  							  
								  
				</td></tr>		  
				  
								  						  
								  				  
								  
								  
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
                                     <td align="left"><a href="javascript:copySub26();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 6 Information Technology Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('6INFoTEH001');hide('6INFoTEH002');hide('6INFoTEH003');hide('6INFoTEH004');hide('6INFoTEH005');hide('6INFoTEH006');"> PRI-CUR -Information Technology:Word Processing With the Computer</a><br/>	
						 								  
<a href="#" onClick="hide('6INFoTEH001');show('6INFoTEH002');hide('6INFoTEH003');hide('6INFoTEH004');hide('6INFoTEH005');hide('6INFoTEH006');"> PRI-CUR -Information Technology:Drawing with the Computer</a><br/>	

<a href="#" onClick="hide('6INFoTEH001');hide('6INFoTEH002');show('6INFoTEH003');hide('6INFoTEH004');hide('6INFoTEH005');hide('6INFoTEH006');"> PRI-CUR -Information Technology:Basic Computer Operations :Precautions in the Use of Computers</a><br/>	

<a href="#" onClick="hide('6INFoTEH001');hide('6INFoTEH002');hide('6INFoTEH003');show('6INFoTEH004');hide('6INFoTEH005');hide('6INFoTEH006');"> Information Technology:Basic Concepts Of Information Technology :Classification Uses Common IT Gadgets</a><br/>	

<a href="#" onClick="hide('6INFoTEH001');hide('6INFoTEH002');hide('6INFoTEH003');hide('6INFoTEH004');show('6INFoTEH005');hide('6INFoTEH006');"> PRI-CUR -Information Technology:Basic Concepts Of Information Technology :Internet</a><br/>	

<a href="#" onClick="hide('6INFoTEH001');hide('6INFoTEH002');hide('6INFoTEH003');hide('6INFoTEH004');hide('6INFoTEH005');show('6INFoTEH006');"> PRI-CUR -Information Technology:Basic Concepts Of Information Technology :IT and the Society</a><br/>	
	
	
	
	</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="6INFoTEH001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="6INFoTEH002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  
<div id="6INFoTEH003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6INFoTEH004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6INFoTEH005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6INFoTEH006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         

																	  
								  
								  							  
								  
				</td></tr>		  
				  
								  									
								  
								  
								  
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
                                     <td align="left"><a href="javascript:copySub27();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 6 Physical Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('6PHYEEDu001');hide('6PHYEEDu002');hide('6PHYEEDu003');hide('6PHYEEDu004');hide('6PHYEEDu005');hide('6PHYEEDu006');hide('6PHYEEDu007');"> PRI-CUR -Physical and Health Education:Basic Movement :Physical Fitness and Body Conditioning </a><br/>	
						 								  

<a href="#" onClick="hide('6PHYEEDu001');show('6PHYEEDu002');hide('6PHYEEDu003');hide('6PHYEEDu004');hide('6PHYEEDu005');hide('6PHYEEDu006');hide('6PHYEEDu007');"> PRI-CUR -Physical and Health Education:Games and Sports: Athletics </a><br/>	
						 				
										
<a href="#" onClick="hide('6PHYEEDu001');hide('6PHYEEDu002');show('6PHYEEDu003');hide('6PHYEEDu004');hide('6PHYEEDu005');hide('6PHYEEDu006');hide('6PHYEEDu007');"> PRI-CUR -Physical and Health Education:Games and Sports: Ball Games </a><br/>	
						 				
										
<a href="#" onClick="hide('6PHYEEDu001');hide('6PHYEEDu002');hide('6PHYEEDu003');show('6PHYEEDu004');hide('6PHYEEDu005');hide('6PHYEEDu006');hide('6PHYEEDu007');"> PRI-CUR -Physical and Health Education:Games and Sports:  Indigenous Games </a><br/>	
						 				
										
<a href="#" onClick="hide('6PHYEEDu001');hide('6PHYEEDu002');hide('6PHYEEDu003');hide('6PHYEEDu004');show('6PHYEEDu005');hide('6PHYEEDu006');hide('6PHYEEDu007');"> PRI-CUR -Physical and Health Education:Health Education: Personal and Environmental Health</a><br/>	
						 				
										
<a href="#" onClick="hide('6PHYEEDu001');hide('6PHYEEDu002');hide('6PHYEEDu003');hide('6PHYEEDu004');hide('6PHYEEDu005');show('6PHYEEDu006');hide('6PHYEEDu007');"> PRI-CUR -Physical and Health Education:Health Education: Use of Medicine</a><br/>	
						 				
										
										
<a href="#" onClick="hide('6PHYEEDu001');hide('6PHYEEDu002');hide('6PHYEEDu003');hide('6PHYEEDu004');hide('6PHYEEDu005');hide('6PHYEEDu006');show('6PHYEEDu007');"> PRI-CUR -Physical and Health Education:Health Education: Effects of Drug Abuse</a><br/>	
						 				
	
	
	</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="6PHYEEDu001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="6PHYEEDu002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  
<div id="6PHYEEDu003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6PHYEEDu004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6PHYEEDu005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6PHYEEDu006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6PHYEEDu007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
																	  
								  
								  							  
								  
				</td></tr>		  
				  
								  				  
								  
                </table></html:form></div>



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
                                     <td align="left"><a href="javascript:copySub28();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 6 Social Studies Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('6SSocialS001');hide('6SSocialS002');hide('6SSocialS003');hide('6SSocialS004');hide('6SSocialS005');hide('6SSocialS006');hide('6SSocialS007');"> PRI-CUR -Social Studies:Fundamentals Of Social Studies: Living Together </a><br/>	
						 								  

<a href="#" onClick="show('6SSocialS001');show('6SSocialS002');hide('6SSocialS003');hide('6SSocialS004');hide('6SSocialS005');hide('6SSocialS006');hide('6SSocialS007');"> PRI-CUR -Social Studies:Family As The Basic Unit Of Society: External Influences on Nigerian Family Life</a><br/>	

<a href="#" onClick="hide('6SSocialS001');hide('6SSocialS002');show('6SSocialS003');hide('6SSocialS004');hide('6SSocialS005');hide('6SSocialS006');hide('6SSocialS007');"> PRI-CUR -Social Studies:Culture And Social Values: Inter Marriage</a><br/>	

<a href="#" onClick="hide('6SSocialS001');hide('6SSocialS002');hide('6SSocialS003');show('6SSocialS004');hide('6SSocialS005');hide('6SSocialS006');hide('6SSocialS007');"> PRI-CUR -Social Studies:Culture And Social Values: The Characteristics of Healthy Boy-Girl Relationship  </a><br/>	

<a href="#" onClick="hide('6SSocialS001');hide('6SSocialS002');hide('6SSocialS003');hide('6SSocialS004');show('6SSocialS005');hide('6SSocialS006');hide('6SSocialS007');"> PRI-CUR -Social Studies:Culture And Social Values: Some Foreign cultures that are affecting our values and culture</a><br/>	

<a href="#" onClick="hide('6SSocialS001');hide('6SSocialS002');hide('6SSocialS003');hide('6SSocialS004');hide('6SSocialS005');show('6SSocialS006');hide('6SSocialS007');"> PRI-CUR -Social Studies:Social And Health Issues: Gender Discrimination and its consequences </a><br/>	

<a href="#" onClick="hide('6SSocialS001');hide('6SSocialS002');hide('6SSocialS003');hide('6SSocialS004');hide('6SSocialS005');hide('6SSocialS006');show('6SSocialS007');"> PRI-CUR -Social Studies:Conflict and Cooperation</a><br/>	
			
	
	
	</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="6SSocialS001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="6SSocialS002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  
<div id="6SSocialS003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6SSocialS004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6SSocialS005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6SSocialS006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6SSocialS007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
																	  
								  
								  							  
								  
				</td></tr>		  
				  
								  				  								 			  
								  
								  
								  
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
                                     <td align="left"><a href="javascript:copySub29();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 6 Home Economics Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('6HEcoSS001');hide('6HEcoSS002');hide('6HEcoSS003');hide('6HEcoSS004');hide('6HEcoSS005');"> PRI-CUR -Home Economics:Family Living And Resource Management: Healthy Home Environment</a><br/>	
						 								  

<a href="#" onClick="hide('6HEcoSS001');show('6HEcoSS002');hide('6HEcoSS003');hide('6HEcoSS004');hide('6HEcoSS005');"> PRI-CUR -Home Economics:Clothing And Textile: Stitches: Types and Uses</a><br/>

<a href="#" onClick="hide('6HEcoSS001');hide('6HEcoSS002');show('6HEcoSS003');hide('6HEcoSS004');hide('6HEcoSS005');"> PRI-CUR -Home Economics:Clothing And Textile: Clothing Construction Process</a><br/>


<a href="#" onClick="hide('6HEcoSS001');hide('6HEcoSS002');hide('6HEcoSS003');show('6HEcoSS004');hide('6HEcoSS005');"> PRI-CUR -Home Economics:Food And Nutrition: Clothing Meal Planning for Healthy Living</a><br/>


<a href="#" onClick="hide('6HEcoSS001');hide('6HEcoSS002');hide('6HEcoSS003');hide('6HEcoSS004');show('6HEcoSS005');"> PRI-CUR -Home Economics:Food And Nutrition: Kitchen: Definition, Types </a><br/>

	
	</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="6HEcoSS001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="6HEcoSS002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  
<div id="6HEcoSS003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6HEcoSS004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
<div id="6HEcoSS005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         

																	  
								  
								  							  
								  
				</td></tr>		  
				  
								  				  								 			  
								  
								  								  
								  
 
								  
								  
								  
								  
								  
								  
								  
								  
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
                                     <td align="left"><a href="javascript:copySub30();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Basic 6 Agricultural Science Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('6agRRICC001');hide('6agRRICC002');hide('6agRRICC003');"> PRI-CUR -Agriculture: Produce Packaging, Marketing And Farm Records: Preservation of Farm Produce</a><br/>	
						 								  

<a href="#" onClick="hide('6agRRICC001');show('6agRRICC002');hide('6agRRICC003');"> PRI-CUR -Agriculture: Produce Packaging, Marketing And Farm Records: Packaging Methods</a><br/>	
						 			
									
<a href="#" onClick="hide('6agRRICC001');hide('6agRRICC002');show('6agRRICC003');"> PRI-CUR -Agriculture: Produce Packaging, Marketing And Farm Records: Marketing and Farm Records</a><br/>	
						 										  
   
	</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="6agRRICC001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="jgl5lkZVAiM" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr>
                    </table></div>
<div id="6agRRICC002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></div></td>
           </tr> 
 
         </table></div>
         
								  
<div id="6agRRICC002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube" id="lMtXsLpiOxk" style="width:300px; height: 151px;"></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- -->                                                                                   </div></td>
           </tr> 
 
         </table></div>
         


																	  
								  
								  							  
								  
				</td></tr>		  
				  
								  				  								 			  
								  								  
								  
								  
								  
		  
								  
								  
								  
								  
								  
                </table></html:form></div>
                 
                 
           


</div>          </td>
                              <td></td>
  </tr>
</table>
�</td>
                              </tr>
                            
                                                        </table></td>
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
		                      </div>
                          
                          
                          <tr>
                            <td colspan="3"></td>
                          </tr>
		      </table>
	   </td></tr>
  

               <table>
		        
        
                  
</c:if>
<script type="text/javascript" src="https://code.jquery.com/jquery-2.1.1.min.js"></script>
<script type="text/javascript" src="<%= request.getContextPath() %>/html/common/js/materialize.min.js"></script>
<script type="text/javascript" src="<%= request.getContextPath() %>/html/common/oesjavascript2.js"></script>


  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>

</html>





                   