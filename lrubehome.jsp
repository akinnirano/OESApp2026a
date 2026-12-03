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
<!--Start of Zopim Live Chat Script-->
<script type="text/javascript">
window.$zopim||(function(d,s){var z=$zopim=function(c){z._.push(c)},$=z.s=
d.createElement(s),e=d.getElementsByTagName(s)[0];z.set=function(o){z.set.
_.push(o)};z._=[];z.set._=[];$.async=!0;$.setAttribute("charset","utf-8");
$.src="//v2.zopim.com/?1jDeRCB3D0Z1h0I6MmiPt5vsVFt0gcqM";z.t=+new Date;$.
type="text/javascript";e.parentNode.insertBefore($,e)})(document,"script");
</script>
<!--End of Zopim Live Chat Script-->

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






   FrameworkGeneralLoginLogic123 report2 = new FrameworkGeneralLoginLogic123();
   Collection allEquation = report2.getAllNCEMathsLessons();
   Collection allEnglish = report2.getAllNCEEnglishLessons();
   Collection allSocialStudies = report2.getAllNCESocialStudiesLessons();
   Collection allVerbalAptitude = report2.getAllNCEVerbalAptitudeLessons();
   Collection allGeneralScience = report2.getAllNCEGeneralScienceLessons();
   Collection allEnglish2 = report2.getAllNCEEnglish2Lessons();
   Collection allQuantitativeAptitude = report2.getAllNCEQuantitativeAptitudeLessons();

 
  

      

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
<link href="<%= request.getContextPath() %>/html/sks/css/default.css" rel="stylesheet" type="text/css" />
 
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
}return true;
}

function copySub14() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {
                          alert('Please enter the Above'); return false; 


			  document.getElementById ("umesubject3").value= document.getElementById ("umesubject").value;
                    
document.forms[14].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/sortquestions?method=execute"
document.forms[14].submit(); 
}return true;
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
<%

int tTotalValue = 0;
int tTotalScore = 0;
int ptotalscore = 0;

String[] subjects  = {"Mathematics", "English", "Verbal Aptitude", "Quantitative Aptitude", "Social Science", "Computer"};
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
try {
if (null != user2){
quest1  = report21.getMyPerformanceReport(user2.getId());
Iterator it1001 = quest1.iterator();
for (int i=0; it1001.hasNext(); i++ ){   
UserAnswerHistoryTO userAnswerHistoryTO = (UserAnswerHistoryTO)it1001.next();
//history[i] = userAnswerHistoryTO ;
 if (null != userAnswerHistoryTO.getAnswer13()){
if (userAnswerHistoryTO.getAnswer13().equals("ube") || userAnswerHistoryTO.getAnswer13().equals("UBE")){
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

if (userAnswerHistoryTO.getAnswer5().equals("Account") || userAnswerHistoryTO.getAnswer5().equals("Account")){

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
<% try {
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

            final JFreeChart chart = ChartFactory.createBarChart3D(user2.getFullName()+" Performance Pattern So Far",   "Prep. Practice For Year 2014/2015/2016 based on Universal Tertiary Matriculation Examination", "Score Range", dataset, PlotOrientation.VERTICAL, true, true, false);

            final CategoryPlot plot = chart.getCategoryPlot();
           CategoryAxis xAxis = (CategoryAxis)plot.getDomainAxis();
           xAxis.setCategoryLabelPositions(CategoryLabelPositions.UP_45);
            plot.setForegroundAlpha(0.5f);
          //  plot.setRangeGridLinePaint(new Color(200, 231, 236));
            chart.setBackgroundPaint(new Color(249, 231, 236));
            chart.getTitle().setPaint(Color.blue);
 
     
 
     
try {
           
                final ChartRenderingInfo info = new ChartRenderingInfo(new StandardEntityCollection());
                final File file1 = new File("/usr/local/jboss/server/default/deploy/newcgfnspostutme.war/html/images/historyutmechart.png");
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

<%
    DefaultPieDataset pieDataset = new DefaultPieDataset();
     double ps1=0.0, ps2=0.0, ps3=0.0, ps4=0.0, ps5=0.0, ps6=0.0, ps7=0.0, ps8=0.0, ps9=0.0, ps10=0.0, ps11=0.0;
     String statusscore = "Poor in ", statusscoreE = "Poor in ", statusscoreC = "Poor in ", statusscoreP = "Poor in ", statusscoreB = "Poor in ", statusscoreEc = "Poor in ", statusscoreG = "Poor in ", statusscoreCo = "Poor in ", statusscoreGo = "Poor in ", statusscoreA = "Poor in ", statusscoreL = "Poor in " ;
    if( tScore[0] != 0){
    ps1 = (double)lscore[0]/tScore[0]*100;
     if (ps1 >= 50 )statusscore = "Good in ";
     if (ps1 < 50 && ps1 >= 40  )statusscore = "Fair in ";

    }
    pieDataset.setValue(statusscore + "Mathematics", new Double(ps1));
    if( tScore[1] != 0){

    ps2 = (double)lscore[1]/tScore[1]*100;
 if (ps2 >= 50 )statusscoreE = "Good in ";
     if (ps2 < 50 && ps2 >= 40  )statusscoreE = "Fair in ";

  }
    pieDataset.setValue(statusscoreE + "English", new Double(ps2)); 
    if( tScore[2] != 0){

    ps3 = (double)lscore[2]/tScore[2]*100;
 if (ps3 >= 50 )statusscoreC = "Good in ";
     if (ps3 < 50 && ps3 >= 40  )statusscoreC = "Fair in ";

}
 pieDataset.setValue(statusscoreC + "Verbal Aptitude", new Double(ps3));
    if( tScore[3] != 0){

    ps4 = (double)lscore[3]/tScore[3]*100;
 if (ps4 >= 50 )statusscoreP = "Good in ";
     if (ps4 < 50 && ps4 >= 40  )statusscoreP = "Fair in ";

}
    pieDataset.setValue(statusscoreP + "Quantitative Aptitude", new Double(ps4));
    if( tScore[4] != 0){

    ps5 = (double)lscore[4]/tScore[4]*100;
 if (ps5 >= 50 )statusscoreB = "Good in ";
     if (ps5 < 50 && ps5 >= 40  )statusscoreB = "Fair in ";

}
 pieDataset.setValue(statusscoreB + "Social Studies", new Double(ps5));
    if( tScore[5] != 0){

    ps6 = (double)lscore[5]/tScore[5]*100;
 if (ps6 >= 50 )statusscoreEc = "Good in ";
     if (ps6 < 50 && ps6 >= 40  )statusscoreEc = "Fair in ";

}
    pieDataset.setValue(statusscoreEc + "Computer Studies", new Double(ps6));
 

     PiePlot plot = new PiePlot(pieDataset); 

    JFreeChart chart = ChartFactory.createPieChart("Score Pie Chart Advice in %",pieDataset,true,true,false);
 try {
                final ChartRenderingInfo info1 = new 
              ChartRenderingInfo(new StandardEntityCollection()); 
                final File file1 = new File("/usr/local/jboss/server/default/deploy/newcgfnspostutme.war/html/images/piechart.png");
                ChartUtilities.saveChartAsPNG(file1, chart, 420, 450, info1);
            } catch (Exception e) {
                out.println(e);
            }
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
		                    <td colspan="8">&nbsp;</td>
                  </tr>
		      <!-- tr>
		         <td valign="top"  colspan="7"><div align="center"><IMG SRC="<%= request.getContextPath()%>/html/images/piechart.png" WIDTH="380" HEIGHT="400" BORDER="0" USEMAP="#chart">
		           </div></td><td>  <IMG SRC="<%= request.getContextPath()%>/html/images/historyutmechart.png" WIDTH="600" HEIGHT="400" BORDER="0" USEMAP="#chart"></td><br/><td width="5%"></td> 
                    </tr -->             
		      </table>
		                <table width="100%" border="0">
                          <tr>
                            <td colspan="3">Welcome to <font color="green">BASIC Schools Exams Simulation</font>. Change Examination Module </td>
                          </tr>
                                   

                          <tr>
                            <td width="2%">
                          <tr><td><span></span></td>
                            <td width="98%" colnspan="3"><table width="100%"  border="0" bgcolor="#CCCCCC">
                          <tr>
                            <td width="1%">&nbsp;</td>
                            <td width="45%">All Total Questions Attempted: </td>
                            <td width="27%"><font color="red"><%=tTotalValue%></font></td>
                            <td width="27%" rowspan="3"><!-- a href="http://selfnigeria.org/contact_self.php"><img src="<%= request.getContextPath()%>/html/images/icm.jpg" --></a></td>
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
                            <td> <!-- Scholarship to Study ICM, UK Courses sponsored by SELF Foundation --> </td>
</tr>
                     </table></td></tr>
                         
                            <div align="center">
    <h3>&nbsp;</h3>
  </div> 
                              <div>                              </div>                              <div>
               <table width="100%" border="0">
                          <tr>
                            <td width="4%">&nbsp;</td>
                            <td width="56%">Welcome to Universal Basic Education (UBE) Study Screen for Basic 1 - 3 Module Home . Change Examination Module </td>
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
              <html:form action="newcgfnspostutme/specifyquestions"> <table align="left" >
		          <tr align="right"><td width="985"><div align="center">
                        <table width="973" height="171" align="center"  >


                          <tr> 
                            <td width="13" rowspan="2">&nbsp;</td> 
                            <td width="143" align="left"><div align="left"><strong>Please Select Subject </strong></div></td>
                            <td width="641" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject" onclick="showDiv1()">
                                                        <html:option value="">--Choose a Subject--</html:option>
                                                  <html:option value="Mathematics">Mathematics</html:option>
                                                  <html:option value="English">English</html:option>
                                                  <%-- html:option value="Chemistry">General Papers</html:option>
                                                  <html:option value="Physics">Verbal Aptitude</html:option>
                                                  <html:option value="Quantitative Aptitude">Quantitative Aptitude</html:option --%>


                                                  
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
                                <td colspan="2"><a href="http://applications.applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/nhome" ></a></td>
                              </tr> 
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
                           

    <div id="Mathematics" style="DISPLAY:none"> 
									    
<html:form action ="newcgfnspostutme/specifyquestions1" method ="Post" enctype="multipart/form-data" onsubmit="return copySub1();">
											  <table width="808" style="border-style:dotted; ">  
                                    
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
                                              if(pri.equals("PRI1-3")){
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><a href="<%= request.getContextPath() %>/portlet_action/newcgfnspostutme/daboutquerynow?idd=<%=lessonsEquationTO11.getId()%>" >
					        <img src="<%= request.getContextPath() %>/html/images/quesbutton1.gif" width="60" /></a><%=st%></html:option>
                                              <%}}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub1();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>

                       <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Mathematics Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr>
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3"><a href="javascript:show('mathsDes');javascript:hide('dfraction');javascript:hide('dfraction1');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:hide('add');javascript:hide('div');javascript:hide('ldiv');">Roman Numerals Numbers </a><br/>
             <a href="javascript:show('dMult1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:hide('add');javascript:hide('div');javascript:hide('ldiv');">Multiplication (Part 1) </a><br/>
           <a href="javascript:show('dfraction1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:hide('add');javascript:hide('div');javascript:hide('ldiv');">Decimals and fractions (Part 1) </a><br/>
           <a href="javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dMult1');javascript:show('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:hide('add');javascript:hide('div');javascript:hide('ldiv');">Subtraction (Part 1) </a><br/>
           <a href="javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dMult1');javascript:hide('dSub1');javascript:show('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:hide('add');javascript:hide('div');javascript:hide('ldiv');">Addition and Subtraction  </a><br/>
           <a href="javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:show('ord');javascript:hide('fac');javascript:hide('add');javascript:hide('div');javascript:hide('ldiv');">Order of Operations  </a><br/>
           <a href="javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:show('fac');javascript:hide('add');javascript:hide('div');javascript:hide('ldiv');">Factoring in Mathematics  </a><br/>
           <a href="javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:show('add');javascript:hide('div');javascript:hide('ldiv');">Elementary Addition  </a><br/>
           <a href="javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:hide('add');javascript:show('div');javascript:hide('ldiv');">Division  </a><br/>
           <a href="javascript:hide('dfraction1');javascript:hide('mathsDes');javascript:hide('dfraction');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:hide('add');javascript:hide('div');javascript:show('ldiv');">Long Division  </a><br/>

           <a href="javascript:show('dfraction');javascript:hide('mathsDes');javascript:hide('dfraction1');javascript:hide('dMult1');javascript:hide('dSub1');javascript:hide('AddSub');javascript:hide('ord');javascript:hide('fac');javascript:hide('add');javascript:hide('div');javascript:hide('ldiv');">Decimals and fractions (Part 2) </a>
</td>
<td></td>
</tr></table></td></tr>


<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="mathsDes" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/UlJMW-0VuV8" frameborder="0" allowfullscreen></iframe></div>
<div id ="dfraction" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/ejs_tRqnGLs" frameborder="0" allowfullscreen></iframe></div>
<div id ="dfraction1" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/do_IbHId2Os" frameborder="0" allowfullscreen></iframe></div>
<div id ="dMult1" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/7kb4FNRozCM" frameborder="0" allowfullscreen></iframe><br/><br/><iframe width="500" height="300" src="//www.youtube.com/embed/0UNunJOsIFM" frameborder="0" allowfullscreen></iframe><br/><br/>      <iframe width="500" height="300" src="//www.youtube.com/embed/RVYwunbpMHA" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="dSub1" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/Y6M89-6106I" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="AddSub" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/5juto2ze8Lg" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="ord" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/dAgfnK528RA" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="fac" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/3zTS3SOcr5U" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="add" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/mAvuom42NyY" frameborder="0" allowfullscreen></iframe></div></td>
 <div id ="div" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/KGMf314LUc0" frameborder="0" allowfullscreen></iframe>   </div>
 <div id ="ldiv" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/LGqBQrUYua4" frameborder="0" allowfullscreen></iframe> </div>
 </td> 

</tr></table><td></td></tr>

                </table></html:form></div>


                 <div id="English" style="DISPLAY:none"> 
<html:form action ="newcgfnspostutme/specifyquestions2" method ="Post" enctype="multipart/form-data" onsubmit="return copySub2();">

											  <table width="808" style="border-style:dotted; ">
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
 String pri = lessons2.getLessonDescription().trim();
                                              if(pri.equals("PRI1-3")){

                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub2();" >
		 			        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/html/images/headvs.gif" /><h2><font color="blue">Mathematics Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
</h2>                       </td></tr>
<tr> 
                  <td valign="top" width="100"></td>
                  <td width="100%"  valign="top" colspan="1"><table width="100%"> <tr><td colspan="3">
           <a href="javascript:show('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruit');javascript:hide('eshapes');">Sounds of English </a><br/>
           <a href="javascript:hide('dMult11');javascript:show('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruit');javascript:hide('eshapes');">3 Letter Words: Phonics </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:show('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruit');javascript:hide('eshapes');">Blends </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:show('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruit');javascript:hide('eshapes');">Digraphs - Consonant Diagraphs- Making Sounds </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:show('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruit');javascript:hide('eshapes');">Digraphs - Consonant Diagraphs- Making Long Sounds </a><br/>
          
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:show('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruit');javascript:hide('eshapes');">Making Music  </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:show('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruit');javascript:hide('eshapes');">Long A Sounds  </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:show('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruit');javascript:hide('eshapes');">Other Sounds  </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:show('bpart');javascript:hide('owords');javascript:hide('ofruit');javascript:hide('eshapes');">Body Parts  </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:show('owords');javascript:hide('ofruit');javascript:hide('eshapes');">Opposite words  </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:show('ofruit');javascript:hide('eshapes');">Fruits  </a><br/>
           <a href="javascript:hide('dMult11');javascript:hide('dSub11');javascript:hide('AddSub1');javascript:hide('ord1');javascript:hide('ord12');javascript:hide('fac1');javascript:hide('add1');javascript:hide('div1');javascript:hide('bpart');javascript:hide('owords');javascript:hide('ofruit');javascript:show('eshapes');">Shapes  </a><br/>

     </td>
<td></td> 
</tr></table></td></tr> 

 
<tr><td colspan="2"><table width="100%"> <tr><td colspan="1">
<br/><div id ="dMult11" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/NzHVmX1pnc8" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="dSub11" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/LVabbIvDcc" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="AddSub1" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/R-3nQX8EE8o" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="ord1" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/XUoRQiZqI6E" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="ord12" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/qRVUULcS_xU" frameborder="0" allowfullscreen></iframe></div></td>

<div id ="fac1" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/q6LSxjSiu3w" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="add1" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/iRuoRzU0MPE" frameborder="0" allowfullscreen></iframe></div></td>
 <div id ="div1" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/DBIUeqkbCgI" frameborder="0" allowfullscreen></iframe><br/>
<iframe width="500" height="300" src="//www.youtube.com/embed/zAlX1V3lK5s" frameborder="0" allowfullscreen> </iframe>  </div>
<div id ="bpart" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/ot4mJ_qUNMY" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="owords" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/ZnKyhFaQxFw" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="ofruit" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/QxujWhIOeMc" frameborder="0" allowfullscreen></iframe></div></td>
<div id ="eshapes" style="DISPLAY:none " align="left"><iframe width="500" height="300" src="//www.youtube.com/embed/qq-Ic7iAgPQ" frameborder="0" allowfullscreen></iframe></div></td>

 </td> 

</tr></table><td></td></tr>



                </table></html:form></div>

  



<div id="Chemistry" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions3" method ="Post" enctype="multipart/form-data" onsubmit="return copySub3();">						 
											  <table width="808" style="border-style:dotted; ">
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
                </table></html:form></div>

<div id="Physics" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions4" method ="Post" enctype="multipart/form-data" onsubmit="return copySub4();">						 
											  <table width="808" style="border-style:dotted; ">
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
                </table></html:form></div>

<div id="Biology" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions5" method ="Post" enctype="multipart/form-data" onsubmit="return copySub5();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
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


<div id="Biology" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions6" method ="Post" enctype="multipart/form-data" onsubmit="return copySub6();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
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

<div id="Quantitative Aptitude" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions7" method ="Post" enctype="multipart/form-data" onsubmit="return copySub7();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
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
                 <div>
                           <%-- html:form action ="newcgfnspostutme/sortquestions" method ="Post" enctype="multipart/form-data" onsubmit="return copySub14();"> <tr><td></td>
                                <td width=""><strong>Please Click Here To Simulate Likely Questions For 50 2016 Examination</strong><html:hidden property="umesubject"  styleId="umesubject3" /><html:hidden property="section" value="UBE" styleId="section" /></td>
                                <td colspan="2"><a href="javascript:copySub14();" ><img src="<%=request.getContextPath() %>/html/images/pry.jpg"  /></a></td>
                              </tr></html:form --%>

                                     <tr> 
                              <td></td><td>Mental Maths Coaching</td>
                              <td colspan="2">  <a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/mentalhome"><img src="http://applications.oes.com.ng/flash/mental.jpg" ></a> 
                                                       </td>
                                     </tr> 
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
  
function hide(id)  
{  
          document.getElementById(id).style.display = 'none';  

  
}  

function showDiv1(){

var subj = document.getElementById('umesubject').value;

if(subj == 'Mathematics'){

show(subj);hide('English');hide('Literature');hide('Chemistry');hide('Physics');hide('Biology');hide('Quantitative Aptitude');



}

if(subj == 'English'){

show(subj);hide('Mathematics');hide('Chemistry');hide('Physics');hide('Biology');hide('Quantitative Aptitude');

}

if(subj == 'Chemistry'){

show(subj);hide('English');hide('Mathematics');hide('Physics');hide('Biology');hide('Quantitative Aptitude');
}

if(subj == 'Physics'){

show(subj);hide('English');hide('Chemistry');hide('Mathematics');hide('Biology');hide('Quantitative Aptitude');

}

if(subj == 'Biology'){

show(subj);hide('English');hide('Chemistry');hide('Physics');hide('Mathematics');hide('Quantitative Aptitude');
}

if(subj == 'Quantitative Aptitude'){

show(subj);hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Mathematics');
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



                   