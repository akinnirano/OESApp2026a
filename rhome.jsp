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
com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.*, com.hremsoft.cgfns.ejb.entity.hosipital.nurse.question.*,
com.hremsoft.cgfns.ejb.entity.framework.lessons.*, com.hremsoft.cgfns.ejb.entity.framework.users.*, com.hremsoft.question.controller.FrameworkQuestionLogic" %>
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


<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Registration Accepted</title>

<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />
 
<link href="../../common/default.css" rel="stylesheet" type="text/css">
<script>  
function validateFormOnSubmit(theForm) {

document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestionsUEE?method=execute"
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
                    
document.forms[9].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/specifyquestions2?method=execute"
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





   FrameworkLoginLogicUTME124 report3 = new FrameworkLoginLogicUTME124();

   FrameworkLoginLogicUTME12 report2 = new FrameworkLoginLogicUTME12();
   //Collection all5Users = report2.getAllUTMELessons();
   Collection allEquation = report2.getAllUTMEMathematicsLessons();
   Collection allEnglish = report2.getAllUTMEEnglishLessons();
   Collection allChemistry = report2.getAllUTMEChemistryLessons();
   Collection allPhysics = report2.getAllUTMEPhysicsLessons();
   Collection allBiology = report2.getAllUTMEBiologyLessons();
   Collection allGeography = report2.getAllUTMEGeographyLessons();
   Collection allHistory = report2.getAllUTMEHistoryLessons();
   Collection allBible = report2.getAllUTMEBibleLessons();
   Collection allGovernment = report2.getAllUTMEGovernmentLessons();
   Collection allCommerce = report2.getAllUTMECommerceLessons();
   Collection allEconomics = report2.getAllUTMEEconomicsLessons();
   Collection allAccounting = report2.getAllUTMEAccountingLessons();
   Collection allAgriculture = report2.getAllUTMEAgricultureLessons();
   Collection allGeneralPapers = report3.getAllGeneralPapersEntranceExams();

     if (null != allEquation){
             it1 = allEquation.iterator();
       }
      if (null != allEnglish){
             it2 = allEnglish.iterator();
       }

      if (null != allChemistry){
             it3 = allChemistry.iterator();
       }
      if (null != allPhysics){
             it4 = allPhysics.iterator();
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

if (null != allGovernment){
             it9 = allGovernment.iterator();
       }
if (null != allCommerce){
             it11 = allCommerce.iterator();
       }
if (null != allEconomics){
             it12 = allEconomics.iterator();
       }
if (null != allAccounting){
             it13 = allAccounting.iterator();
       }
if (null != allGeneralPapers){
             it14 = allGeneralPapers.iterator();
       }

         session1.setAttribute("hometype", "uee");


%>
<%

int tTotalValue = 0;
int tTotalScore = 0;
int ptotalscore = 0;

String[] subjects  = {"Mathematics", "English", "Chemistry", "Physics", "Biology", "Economics", "Geography", "Commerce", "Government", "Accounting", "Literature"};
int[] lscore = new int[11];
int[] tScore = new int[11];
int[] aScore = new int[11];
UserAnswerHistoryTO[] history = new UserAnswerHistoryTO[11];
double[] judge = new double[11];
double[] position = new double[11];
double[] res = new double[11];

%><%
Collection quest1 ;
UsersTO user2 = (UsersTO)request.getSession().getAttribute("users");
int totalScoreExpected1 =0, realscore1= 0;
int totalScoreExpected2 =0, realscore2= 0;
int totalScoreExpected3 =0, realscore3= 0;
int totalScoreExpected4 =0, realscore4= 0;
int totalScoreExpected5 =0, realscore5= 0;
int totalScoreExpected6 =0, realscore6= 0;
int totalScoreExpected7 =0, realscore7= 0;
int totalScoreExpected8 =0, realscore8= 0;
int totalScoreExpected9 =0, realscore9= 0;
int totalScoreExpected10 =0, realscore10= 0;
int totalScoreExpected11 =0, realscore11= 0;


FrameworkGeneralLoginLogic123 report21 = new FrameworkGeneralLoginLogic123();
try{
if (null != user2){
quest1  = report21.getMyPerformanceReport(user2.getId());
Iterator it1001 = quest1.iterator();
for (int i=0; it1001.hasNext(); i++ ){   
UserAnswerHistoryTO userAnswerHistoryTO = (UserAnswerHistoryTO)it1001.next();
//history[i] = userAnswerHistoryTO ;
 if (null != userAnswerHistoryTO.getAnswer13()){
if (userAnswerHistoryTO.getAnswer13().equals("uee") || userAnswerHistoryTO.getAnswer13().equals("UEE")){
if (userAnswerHistoryTO.getAnswer5().equals("Mathematics") || userAnswerHistoryTO.getAnswer5().equals("mathematics")){

totalScoreExpected1 = totalScoreExpected1 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore1 = realscore1 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[0]=totalScoreExpected1;
lscore[0]= realscore1;

}

if (userAnswerHistoryTO.getAnswer5().equals("English") || userAnswerHistoryTO.getAnswer5().equals("english")){

totalScoreExpected2 = totalScoreExpected2 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore2 = realscore2 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[1]=totalScoreExpected2;
lscore[1]= realscore2;


}

if (userAnswerHistoryTO.getAnswer5().equals("chemistry") || userAnswerHistoryTO.getAnswer5().equals("Chemistry")){

totalScoreExpected3 = totalScoreExpected3 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore3 = realscore3 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[2]=totalScoreExpected3;
lscore[2]= realscore3;

}

if (userAnswerHistoryTO.getAnswer5().equals("Physics")|| userAnswerHistoryTO.getAnswer5().equals("physics")){

totalScoreExpected4 = totalScoreExpected4 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore4 = realscore4 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[3]=totalScoreExpected4;
lscore[3]= realscore4;

}

if (userAnswerHistoryTO.getAnswer5().equals("Biology") || userAnswerHistoryTO.getAnswer5().equals("biology")){

totalScoreExpected5 = totalScoreExpected5 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore5 = realscore5 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[4]=totalScoreExpected5;
lscore[4]= realscore5;

}


if (userAnswerHistoryTO.getAnswer5().equals("Economics") || userAnswerHistoryTO.getAnswer5().equals("economics")){

totalScoreExpected6 = totalScoreExpected6 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore6 = realscore6 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[5]=totalScoreExpected6;
lscore[5]= realscore6;

}

if (userAnswerHistoryTO.getAnswer5().equals("Geography") || userAnswerHistoryTO.getAnswer5().equals("geography")){

totalScoreExpected7 = totalScoreExpected7 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore7 = realscore7 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[6]=totalScoreExpected7;
lscore[6]= realscore7;

}

if (userAnswerHistoryTO.getAnswer5().equals("Commerce") || userAnswerHistoryTO.getAnswer5().equals("commerce")){

totalScoreExpected8 = totalScoreExpected8 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore8 = realscore8 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[7]=totalScoreExpected8;
lscore[7]= realscore8;

}

if (userAnswerHistoryTO.getAnswer5().equals("Government") || userAnswerHistoryTO.getAnswer5().equals("government")){

totalScoreExpected9 = totalScoreExpected9 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore9 = realscore9 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[8]=totalScoreExpected9;
lscore[8]= realscore9;

}

if (userAnswerHistoryTO.getAnswer5().equals("Account") || userAnswerHistoryTO.getAnswer5().equals("account")){

totalScoreExpected10 = totalScoreExpected10 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore10 = realscore10 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[9]=totalScoreExpected10;
lscore[9]= realscore10;

}

if (userAnswerHistoryTO.getAnswer5().equals("Literature") || userAnswerHistoryTO.getAnswer5().equals("literature")){

totalScoreExpected11 = totalScoreExpected11 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore11 = realscore11 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[10]=totalScoreExpected11;
lscore[10]= realscore11;

}

}
}

}

}

 } catch (Exception e) {
                out.println(e);
            }

%>
<%
     try {
         //   final double[][] data = new double[][]{   {210, 300, 320, 265, 299},   {200, 304, 201, 201, 340}   };
            DefaultCategoryDataset dataset = new DefaultCategoryDataset();
      for (int p=0; p<subjects.length; p++){
             
             dataset.setValue(lscore[p], "Actual Score Obtained", subjects[p]);
            dataset.setValue(tScore[p], "Total Estimated Score", subjects[p]);
			
	  }
                                /*         String  module = (String)request.getSession().getAttribute("module"); 
                                         String  query4 = (String)request.getSession().getAttribute("query"); 

                                String  year = (String)request.getSession().getAttribute("year"); 
                                String valulesson = "";
                               if (null != year && "" != year ){
                                  valulesson =  "Score History in year " +year + " on module " +module+ " for " +query4 + " Subject";
                                } else {
                                  valulesson = "Score History on Topic " +lesson.getLessonTitle();
                                 }
 */
           // final CategoryDataset dataset = DatasetUtilities.createCategoryDataset(countCtnIn, "", product);

            final JFreeChart chart = ChartFactory.createBarChart3D(user2.getFullName()+" Study and Analysis Pattern So Far",
                   "Prep. Practice For Year 2014/2015 based on Universal Entrance Examination", "Score Range", dataset, PlotOrientation.VERTICAL, true, true, false);

            final CategoryPlot plot = chart.getCategoryPlot();
 CategoryAxis xAxis = (CategoryAxis)plot.getDomainAxis();
           xAxis.setCategoryLabelPositions(CategoryLabelPositions.UP_45);
            plot.setForegroundAlpha(0.5f);
          //  plot.setRangeGridLinePaint(new Color(200, 231, 236));
            chart.setBackgroundPaint(new Color(249, 231, 236));
            chart.getTitle().setPaint(Color.blue);
 
     
 
     

            try {
                final ChartRenderingInfo info = new ChartRenderingInfo(new StandardEntityCollection());
                final File file1 = new File("/usr/local/jboss/server/default/deploy/newcgfnspostutme.war/html/images/historyueechart.png");
                ChartUtilities.saveChartAsPNG(file1, chart, 600, 500, info);
            } catch (Exception e) {
                out.println(e);
            }

 } catch (Exception e) {
                out.println(e);
            }
tTotalValue =  tScore[0] + tScore[1] + tScore[2] + tScore[3] + tScore[4] + tScore[5] + tScore[6] + tScore[7] + tScore[8] + tScore[9] + tScore[10] ;
tTotalScore = lscore[0] + lscore[1] + lscore[2] + lscore[3] + lscore[4] + lscore[5] + lscore[6] + lscore[7] + lscore[8] + lscore[9] + lscore[10];

ptotalscore = tTotalScore * 5;

%>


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
		        <tr>
		         <td valign="top"  colspan="8">
                      <object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,19,0" width="300" height="220">
        <param name="movie" value="http://applications.oes.com.ng/flash/ad/samcrony.swf" />
        <param name="quality" value="high" />
        <embed src="http://applications.oes.com.ng/flash/ad/samcrony.swf" quality="high" pluginspage="http://www.macromedia.com/go/getflashplayer" type="application/x-shockwave-flash" width="300" height="220"></embed>
      </object>  <IMG SRC="<%= request.getContextPath()%>/html/images/historyueechart.png" WIDTH="600" HEIGHT="400" BORDER="0" USEMAP="#chart"></td><br/></td> 
                    </tr>            
		      </table>
		                <table width="100%" border="0">
                          <tr>
                            <td width="4%">&nbsp;</td>
                            <td width="70%">Welcome to Post UTME Simulation. Change Examination Module </td>
                            <td width="26%">&nbsp;</td>
                          </tr>
                           
                         <tr><td></td><td colnspan="3"><table width="100%"  border="0">
                          <tr>
                            <td>&nbsp;</td>
                            <td>All Total Questions Attempted: </td>
                            <td><font color="red"><%=tTotalValue%></font></td>
                          </tr>
<tr>
                            <td>&nbsp;</td>
                            <td>All Total Scores Obtained: </td>
                            <td><font color="red"><%=tTotalScore%></font></td>
                          </tr>
<tr>
                            <td>&nbsp;</td>
                            <td align="left">You are expected to have this total points or even above to receive a scholarship or an award: </td>
                            <td align="left"><strong><font color="red">20000pts.</font></strong> <font color="blue">1 correct mark for 5 points.</font></td>
                          </tr>
<tr>
                            <td>&nbsp;</td>
                            <td>Total Points Obtained: </td>
                            <td><font color="red"><%=ptotalscore%></font></td>
                          </tr>
                     </table></td></tr>
                          <tr>
                            <td colspan="3"> <div align="center">
    <h3>&nbsp;</h3>
  </div> 
                              <div>                              </div>                              <div>
               <table align="left">
		          <td width="970"><tr align="right"><td width="985"><div align="center">
                        <html:form action="newcgfnspostutme/specifyquestionsUEE"><table width="973" height="171" align="center" >


                          <tr> 
                            <td width="13" rowspan="2">&nbsp;</td> 
                            <td width="143" align="left"><div align="left"><strong>Please Select Subject </strong></div></td>
                            <td width="641" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject" onclick="showDiv1()" >
                                                  <html:option value="">--Choose a Subject--</html:option>
                                                   <html:option value="Mathematics">Mathematics</html:option>
                                                  <html:option value="English">English</html:option>
                                                  <html:option value="English">Literature in English</html:option>
                                                  <html:option value="Chemistry">Chemistry</html:option>
                                                  <html:option value="Economics">Economics</html:option>
                                                  <html:option value="Physics">Physics</html:option>
                                                  <html:option value="Geography">Geography</html:option>
                                                  <html:option value="History">History</html:option>
                                                  <html:option value="Commerce">Commerce</html:option>
                                                  <html:option value="Biology">Biology</html:option>
                                                  <html:option value="Government">Government</html:option>
                                                  <html:option value="Accounting">Accounting</html:option>
                                                  <html:option value="GeneralPaper">General Papers</html:option>


                                                  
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
                                  <tr><html:hidden property="section" value="UEE" styleId="section" />

                                    <td><div align="right">Select Examination Year </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="umeyear" styleId="umeyear">
                                                  <html:option value="">--Select Year--</html:option>

                                              
                                                  <html:option value="2006">2006</html:option>
                                                  <html:option value="2007">2007</html:option>
                                                  <html:option value="2008">2008</html:option>
                                                  <html:option value="2009">2009</html:option>
                                                  <html:option value="2010">2010</html:option>
		                                    <html:option value="2011">2011</html:option>
                                                  <html:option value="2012">2012</html:option>
                                                  <html:option value="2013">2013</html:option>
                                                  <html:option value="2014">2014</html:option>

                                                    </html:select></td>
 <td align="left"><html:select styleClass="teamNoticeBox" property="queryType" >
                                  
                                              
                                                  <html:option value="UTME Unilag">University of Lagos</html:option>
                                                  <html:option value="UTME OAU">Obafemi Awolowo University</html:option>
                                                  <html:option value="UTME FUAA">Federal University of Agricultural, Abeokuta</html:option>
                                                  <html:option value="UTME Uniuyo">University of Uyo</html:option>
                                                  <html:option value="UTME ABU">ABU University</html:option>
                                                  <html:option value="UTME LAUTECH">Ladoke Akintola University</html:option>
                                                  <html:option value="UTME PTI">Petroleum Training Institute</html:option>
                                                  <html:option value="UTME UNIBEN">University of Benin</html:option>
                                                  <html:option value="UTME FED-AKURE">Federal University of Technology, Akure</html:option>
                                                  <html:option value="UTME UNIADOEKITI">University of Ado Ekiti</html:option>
                                                  <html:option value="UTME AAU">Adekunle Ajasin University</html:option>
                                                  <html:option value="UTME FED-POLY">The Federal Polytechnic, Ede</html:option>
                                                  <html:option value="UTME FED-POLY-ILARO">The Federal Polytechnic, Ilaro</html:option>
                                                  <html:option value="UTME SUE">Tai Solarin University of Education</html:option>
                                                  <html:option value="UTME IE">Institute of Education</html:option>
                                                  <html:option value="LASPOTECH"> Lagos State Polytechnic </html:option>

                                                    <html:option value="UTME UNN">University of Nigeria, Nsukka</html:option>
                          


                                                                                                    
                                             </html:select>
					        </td>
                                     <td align="left"><a href="javascript:validateFormOnSubmit(this);" >
					        <img src="<%=request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                                </table></div></td>
                              </tr></html:form>
                              <tr>
                                <td>&nbsp;</td>
                                <td><input type="radio" name="group1" value="Topics" selected  onclick=" hide('year');show('optiondrop');javascript:showDiv1();return true;" id="t"> Solve by Topics </td>
                                 <td><div id="optiondrop" style="DISPLAY:">
                           

    <div id="Mathematics" style="DISPLAY:none"> 
									    
<html:form action ="newcgfnspostutme/specifyquestions1" method ="Post" enctype="multipart/form-data" onsubmit="return copySub1();">
											  <table width="808" style="border-style:dotted; ">  
                                    
                   <tr><html:hidden property="section" value="UEE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub1();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>
                 <div id="English" style="DISPLAY:none"> 
<html:form action ="newcgfnspostutme/specifyquestions2" method ="Post" enctype="multipart/form-data" onsubmit="return copySub2();">

											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UEE" styleId="section" />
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
<tr><html:hidden property="section" value="UEE" styleId="section" />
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
                </table></html:form></div>

<div id="Physics" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions4" method ="Post" enctype="multipart/form-data" onsubmit="return copySub4();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UEE" styleId="section" />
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
                </table></html:form></div>

<div id="Biology" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions5" method ="Post" enctype="multipart/form-data" onsubmit="return copySub5();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UEE" styleId="section" />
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
                </table></html:form></div>


<div id="Geography" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions6" method ="Post" enctype="multipart/form-data" onsubmit="return copySub6();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UEE" styleId="section" />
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
<tr><html:hidden property="section" value="UEE" styleId="section" />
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
<tr><html:hidden property="section" value="UEE" styleId="section" />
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
                                     <td align="left"><a href="javascript:copySub8();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>

<div id="Economics" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions9" method ="Post" enctype="multipart/form-data" onsubmit="return copySub9();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UEE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it12.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO8 = (LessonsTO)it12.next();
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
<tr><html:hidden property="section" value="UEE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it11.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO9 = (LessonsTO)it11.next();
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
<tr><html:hidden property="section" value="UEE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it9.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO13 = (LessonsTO)it9.next();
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
<div id="Accounting" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions12" method ="Post" enctype="multipart/form-data" onsubmit="return copySub12();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UEE" styleId="section" />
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
                                     <td align="left"><a href="javascript:copySub13();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>
<div id="GeneralPaper" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions13" method ="Post" enctype="multipart/form-data" onsubmit="return copySub13();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UEE" styleId="section" />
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
                                     <td align="left"><a href="javascript:copySub13();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>




</div>
          </td>
                                <td><div id="topics" style="DISPLAY:none"><table width="100%" border="0" >
          <tr><td><table width="808" style="border-style:dotted; ">
<tr><td colspan="2">&nbsp;</td></tr>
              <tr>
                 <td width="475"><h3>Subjects Available: Click here to see Syllabus Topics (University Entrance Examination (UEE))</h3><br/><br/>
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

function showDiv1(){

var subj = document.getElementById('umesubject').value;

if(subj == 'Mathematics'){

show(subj);hide('GeneralPaper');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Accounting');hide('Agriculture');



}

if(subj == 'English'){

show(subj);hide('GeneralPaper');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Accounting');hide('Agriculture');



}

if(subj == 'Chemistry'){

show(subj);hide('GeneralPaper');hide('English');hide('Mathematics');hide('Physics');hide('Biology');hide('Geography');hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Accounting');hide('Agriculture');



}

if(subj == 'Physics'){

show(subj);hide('GeneralPaper');hide('English');hide('Chemistry');hide('Mathematics');hide('Biology');hide('Geography');hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Accounting');hide('Agriculture');



}

if(subj == 'Biology'){

show(subj);hide('GeneralPaper');hide('English');hide('Chemistry');hide('Physics');hide('Mathematics');hide('Geography');hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Accounting');hide('Agriculture');



}

if(subj == 'Geography'){

show(subj);hide('GeneralPaper');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Mathematics');hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Accounting');hide('Agriculture');


}
if(subj == 'History'){

show(subj);hide('GeneralPaper');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');hide('Mathematics');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Accounting');hide('Agriculture');


}
if(subj == 'Bible'){

show(subj);hide('GeneralPaper');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');hide('Mathematics');hide('History');hide('Economics');hide('Government');hide('Commerce');hide('Accounting');hide('Agriculture');



}

if(subj == 'Economics'){

show(subj);hide('GeneralPaper');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Government');hide('Commerce');hide('Accounting');hide('Agriculture');


}

if(subj == 'Government'){

show(subj);hide('GeneralPaper');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Economics');hide('Commerce');hide('Accounting');hide('Agriculture');

}

if(subj == 'Commerce'){

show(subj);hide('GeneralPaper');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Economics');hide('Government');hide('Accounting');hide('Agriculture');


}



if(subj == 'Accounting'){

show(subj);hide('GeneralPaper');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Economics');hide('Government');hide('Agriculture');hide('Commerce');

}

if(subj == 'Agriculture'){

show(subj);hide('GeneralPaper');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Economics');hide('Government');hide('Accounting');hide('Commerce');


}

if(subj == 'GeneralPaper'){

show(subj);hide('Agriculture');hide('Accounting');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');hide('History');hide('Mathematics');hide('Bible');hide('Economics');hide('Government');hide('Commerce');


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



                   