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
}
function copySub4() {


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

			  document.getElementById ("umesubject3").value= document.getElementById ("umesubject").value;
var valuenow =document.getElementById ("umesubject").value;
var valuenow1 =document.getElementById ("section").value;

                                              alert('Please enter  Above '+valuenow+ " and "+ valuenow1); 

document.forms[12].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/sortquestions?method=execute"
document.forms[12].submit(); 
}
return true;
}

function copySub14() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject3").value= document.getElementById ("umesubject").value;
                    
document.forms[14].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/sortquestions?method=execute"
document.forms[14].submit(); 
}return true;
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
    Iterator it11 = null;
    Iterator it12 = null;
    Iterator it13 = null;
    Iterator it10 = null;






   FrameworkLoginLogicUTME12 report2 = new FrameworkLoginLogicUTME12();
   //Collection all5Users = report2.getAllUTMELessons();
   Collection allEquation = report2.getAllJSSMathematicsLessons();
   Collection allEnglish = report2.getAllJSSEnglishLanguageLessons();
   Collection allChemistry = report2.getAllJSSIntergratedScienceLessons();
   Collection allPhysics = report2.getAllJSSAgriculturalScienceLessons();
   Collection allIntroTech = report2.getAllJSSIntroductoryTechLessons();
   Collection allHome = report2.getAllJSSHomeEconomicsLessons();
   Collection allPhysical = report2.getAllJSSPhysicalEducationLessons();
   Collection allBusiness = report2.getAllJSSBusinessStudiesLessons();
 Collection allSocialS = report2.getAllJSSSocialStudiesLessons();
   Collection allCivilEdu = report2.getAllJSSCivilEducationLessons();
   Collection allComputer = report2.getAllJSSComputerScienceLessons();
  // Collection allAccounting = report2.getAllUTMEAccountingLessons();
 // Collection allAgriculture = report2.getAllUTMEAgricultureLessons();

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

      if (null != allIntroTech){
             it5 = allIntroTech.iterator();
       }
      if (null != allHome){
             it6 = allHome.iterator();
       }

      if (null != allPhysical){
             it7 = allPhysical.iterator();
       }
      if (null != allBusiness){
             it8 = allBusiness.iterator();
       }

   if (null != allSocialS ){
             it9 = allSocialS.iterator();
       }
if (null != allComputer ){
             it10 = allComputer.iterator();
       }
if (null != allCivilEdu ){
             it11 = allCivilEdu.iterator();
       }

         session1.setAttribute("hometype", "jss");


%>

<%

int tTotalValue = 0;
int tTotalScore = 0;
int ptotalscore = 0;

String[] subjects  = {"Mathematics", "English", "Integrated Sciences", "Introductory Technology", "Social Studies", "Home Economics", "Computer Studies", "Agricultural Sciences", "Physical Education", "Business Studies", "Civil Education"};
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
if (userAnswerHistoryTO.getAnswer5().equals("Mathematics")){

totalScoreExpected1 = totalScoreExpected1 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore1 = realscore1 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[0]=totalScoreExpected1;
lscore[0]= realscore1;

}

if (userAnswerHistoryTO.getAnswer5().equals("English")){

totalScoreExpected2 = totalScoreExpected2 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore2 = realscore2 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[1]=totalScoreExpected2;
lscore[1]= realscore2;



}

if (userAnswerHistoryTO.getAnswer5().equals("Integrated")){

totalScoreExpected3 = totalScoreExpected3 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore3 = realscore3 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[2]=totalScoreExpected3;
lscore[2]= realscore3;


}

if (userAnswerHistoryTO.getAnswer5().equals("Introductory")){

totalScoreExpected4 = totalScoreExpected4 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore4 = realscore4 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[3]=totalScoreExpected4;
lscore[3]= realscore4;
tTotalValue +=  totalScoreExpected4;
tTotalScore += realscore4;

}

if (userAnswerHistoryTO.getAnswer5().equals("SocialStu")){

totalScoreExpected5 = totalScoreExpected5 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore5 = realscore5 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[4]=totalScoreExpected5;
lscore[4]= realscore5;


}


if (userAnswerHistoryTO.getAnswer5().equals("Home")){

totalScoreExpected6 = totalScoreExpected6 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore6 = realscore6 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[5]=totalScoreExpected6;
lscore[5]= realscore6;


}

if (userAnswerHistoryTO.getAnswer5().equals("Computer Studies")){

totalScoreExpected7 = totalScoreExpected7 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore7 = realscore7 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[6]=totalScoreExpected7;
lscore[6]= realscore7;


}

if (userAnswerHistoryTO.getAnswer5().equals("Agricultural Science")){

totalScoreExpected8 = totalScoreExpected8 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore8 = realscore8 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[7]=totalScoreExpected8;
lscore[7]= realscore8;


}

if (userAnswerHistoryTO.getAnswer5().equals("Physical Education")){

totalScoreExpected9 = totalScoreExpected9 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore9 = realscore9 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[8]=totalScoreExpected9;
lscore[8]= realscore9;


}

if (userAnswerHistoryTO.getAnswer5().equals("Business Studies")){

totalScoreExpected10 = totalScoreExpected10 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore10 = realscore10 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[9]=totalScoreExpected10;
lscore[9]= realscore10;


}

if (userAnswerHistoryTO.getAnswer5().equals("Civic Education")){

totalScoreExpected11 = totalScoreExpected11 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore11 = realscore11 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[10]=totalScoreExpected11;
lscore[10]= realscore11;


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

            final JFreeChart chart = ChartFactory.createBarChart3D(user2.getFullName()+" Study and Analysis Pattern So Far",
                   "Practice For Year 2014/2015 based on Junior Secondary School Exams", "Subjects", dataset, PlotOrientation.VERTICAL, true, true, false);

            final CategoryPlot plot = chart.getCategoryPlot();
           CategoryAxis xAxis = (CategoryAxis)plot.getDomainAxis();
           xAxis.setCategoryLabelPositions(CategoryLabelPositions.UP_45);
            plot.setForegroundAlpha(0.5f);
          //  plot.setRangeGridLinePaint(new Color(200, 231, 236));
            chart.setBackgroundPaint(new Color(249, 231, 236));
            chart.getTitle().setPaint(Color.blue);
 
     
 
     

            try {
                final ChartRenderingInfo info = new ChartRenderingInfo(new StandardEntityCollection());
                final File file1 = new File("/usr/local/jboss/server/default/deploy/newcgfnspostutme.war/html/images/historychart.png");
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
    ps1 = (double)((double)lscore[0]/(double)tScore[0])*100;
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
 pieDataset.setValue(statusscoreC + "Integrated Sciences", new Double(ps3));
    if( tScore[3] != 0){

    ps4 = (double)lscore[3]/tScore[3]*100;
 if (ps4 >= 50 )statusscoreP = "Good in ";
     if (ps4 < 50 && ps4 >= 40  )statusscoreP = "Fair in ";

}
    pieDataset.setValue(statusscoreP + "Introductory Technology", new Double(ps4));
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
    pieDataset.setValue(statusscoreEc + "Home Economics", new Double(ps6));
    if( tScore[6] != 0){

    ps7 = (double)lscore[6]/tScore[6]*100;
 if (ps7 >= 50 )statusscoreG = "Good in ";
     if (ps7 < 50 && ps7 >= 40  )statusscoreG = "Fair in ";

}
 pieDataset.setValue(statusscoreG + "Computer Studies", new Double(ps7));
    if( tScore[7] != 0){

    ps8 = (double)lscore[7]/tScore[7]*100;
 if (ps8 >= 50 )statusscoreCo = "Good in ";
     if (ps8 < 50 && ps8 >= 40  )statusscoreCo = "Fair in ";

}
    pieDataset.setValue(statusscoreCo + "Agricultural Sciences", new Double(ps8));
    if( tScore[8] != 0){

    ps9 = (double)lscore[8]/tScore[8]*100;
 if (ps9 >= 50 )statusscoreGo = "Good in ";
     if (ps9 < 50 && ps9 >= 40  )statusscoreGo = "Fair in ";

}
pieDataset.setValue(statusscoreGo + "Physical Education", new Double(ps9));
    if( tScore[9] != 0){

    ps10 = (double)lscore[9]/tScore[9]*100;
 if (ps10 >= 50 )statusscoreA = "Good in ";
     if (ps10 < 50 && ps10 >= 40  )statusscoreA = "Fair in ";

}
 pieDataset.setValue(statusscoreA + "Business Studies", new Double(ps10));
    if( tScore[10] != 0){

    ps11 = (double)lscore[10]/tScore[10]*100;
 if (ps11 >= 50 )statusscoreL = "Good in ";
     if (ps11 < 50 && ps11 >= 40  )statusscoreL = "Fair in ";

}
    pieDataset.setValue(statusscoreL + "Civil Education", new Double(ps11));

     PiePlot plot = new PiePlot(pieDataset); 

    JFreeChart chart = ChartFactory.createPieChart("Score Pie Chart Advice in %",pieDataset,true,true,false);
 try {
                final ChartRenderingInfo info1 = new 
              ChartRenderingInfo(new StandardEntityCollection()); 
                final File file1 = new File("/usr/local/jboss/server/default/deploy/newcgfnspostutme.war/html/images/piechartjss.png");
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
                  </tr><tr>
		    	         <td valign="top"  colspan="7"><div align="center"><IMG SRC="<%= request.getContextPath()%>/html/images/piechartjss.png" WIDTH="380" HEIGHT="400" BORDER="0" USEMAP="#chart">
   </div></td><td>   <IMG SRC="<%= request.getContextPath()%>/html/images/historychart.png" WIDTH="600" HEIGHT="400" BORDER="0" USEMAP="#chart"></td><br/></td> 
                    </tr>         
		      </table>
		                <table width="100%" border="0">
                          <tr>
                            <td width="4%">&nbsp;</td>
                            <td width="70%">Welcome to Junior Secondary School (JSS) Exams Simulation For Universal Basic Education. </td>
                            <td width="26%">&nbsp;</td>
                          </tr>
                           <tr><td></td><td colnspan="3"><table width="100%"  border="0" bgcolor="#CCCCCC">
                          <tr>
                            <td>&nbsp;</td>
                            <td>All Total Questions Attempted in JSS Module: </td>
                            <td><font color="red"><%=tTotalValue%></font></td>
                          </tr>
<tr>
                            <td>&nbsp;</td>
                            <td>All total scores obtained cutting across all subjects: </td>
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
                            <td><font color="red"><%=ptotalscore%>pt(s).</font></td>
                          </tr>
                     </table></td></tr>
                         <tr>
                            <td colspan="3"> <div align="left"><hr/>
    <h2><font color="blue">Career Management & Advice </font> </h2><br/>


<%if (ps1 >= 40 && ps2 >= 40 && ps3 >= 40 && ps4 >= 40){ %>
    <tr>
                                <td>&nbsp;</td>
                                <td width="900"><strong>Best Career Course: <h2>Science Class</h2></strong></td>
                              </tr>

<% }%>
<%if (ps1 <= 40 && ps4 >= 40 && ps2 >= 40 && ps6 >= 40 && ps7 >= 40){ %>
     <tr>
                                <td>&nbsp;</td>
                                <td width="900"><strong>Best Career Course:  <h2>Social Class</h2></strong></td>
                              </tr>

<% }%>
<%if (ps1 <= 40 && ps2 >= 40 && ps3 >= 40 && ps5 >= 40){ %>
     <tr>
                                <td>&nbsp;</td>
                                <td width="900"><strong>Best Career Course:  <h2>Art Class</h2></strong></td>
                              </tr>

<% }%>

 <tr>
                               
                                <td width="986" colspan="3"><strong><strong><h3>Best Career Course: <h3><h2>No Course Suggested because of poor performance in all subjects. Try to improve your score.</h2></strong><hr/></strong></td>
                              </tr>
<br/><br/><br/><br/>

  </div> 
                              <div>                              </div>                              <div>

<%
try{
DeductionsTO deduct2 = new DeductionsTO();
String owner = "General"+"/"+"JSS"+"/"+user2.getId();
DeductionsTO deduct = new DeductionsTO();
DeductionsTO deduct3 = new DeductionsTO();

   FrameworkReportsLogic123 report223 = new FrameworkReportsLogic123();

         try
          {
        deduct = report223.getAllUsersCheck(owner);
         }
         catch (Exception e)
         {
         e.printStackTrace();
          }

if (null != deduct.getDueDate()){
     deduct.setDueDate(user2.getCountryOfOrigin()+"/"+user2.getStateOfOrigin()+"/"+user2.getLocalGoverment()+"/"+new Date());
 deduct.setAmount(""+tTotalScore);
 deduct.setReason(""+tTotalValue);
 deduct.setMonthAffected(owner);


                 try
          {
  hremLocal = report21.getHRLocal();

          hremLocal.updateDeductionsByTO(deduct);
         }
         catch (Exception e)
         {
             e.printStackTrace();
           }
      }else{

 deduct3.setDueDate(user2.getCountryOfOrigin()+"/"+user2.getStateOfOrigin()+"/"+user2.getLocalGoverment()+"/"+new Date());
 deduct3.setAmount(""+tTotalScore);
 deduct3.setReason(""+tTotalValue);
 deduct3.setMonthAffected(owner);

  hremLocal = report21.getHRLocal();

                 try
          {
          deduct2 = hremLocal.createDeductionsByTO(deduct3);
         }
         catch (Exception e)
         {
             e.printStackTrace();
           }
   
}

}catch(Exception e){
e.printStackTrace();
}
%>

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
                                                  <html:option value="Integrated">Basic Science</html:option>
                                                  <html:option value="Introductory">Basic Technology</html:option>

                                                  <html:option value="SocialStu">Social Studies</html:option>
                                                  <html:option value="Home">Home Economics</html:option>

                                                  <html:option value="Computer">Computer Studies</html:option>
                                                  <html:option value="Agric">Agricultural Sciences</html:option>
                                                  <html:option value="Physical">Physical Education</html:option>
                                                  <html:option value="Business">Business Studies</html:option>
                                                  <html:option value="Civil">Civic Education</html:option>
                                                  

                                                  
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
                                  <tr><html:hidden property="section" value="JSS" styleId="section" />
                                     <html:hidden property="queryType"  styleId="queryType" value="" />

                                    <td><div align="right">Select Examination Year </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="umeyear" styleId="umeyear">
                                                  <html:option value="">--Now Activated.--</html:option>
 

                                                  <html:option value="2010">2010</html:option>
                                                  <html:option value="B2010">2010 B Option</html:option>

		                                     <html:option value="2011">2011</html:option>
                                                  <html:option value="B2011">2011 B Option</html:option>

                                                  <html:option value="2012">2012</html:option>
                                                  <html:option value="B2012">2012 B Option</html:option>

                                                  <html:option value="2013">2013</html:option>
                                                  <html:option value="B2013">2013 B Option</html:option>
                                                   <html:option value="2014">2014</html:option>
                                                  <html:option value="B2014">2014 B Option</html:option>
                                                     <html:option value="2015">2015</html:option>
                                                  <html:option value="B2015">2015 B Option</html:option>
                                                 

                                                    </html:select></td>
                                     <td align="left"><a href="javascript:validateFormOnSubmit(this);" >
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
                         <td><a href="#" onClick="hide('week2tag1') ;hide('week2tag123456') ;hide('week2tag12345') ;hide('week2tag1234') ;hide('week2tag123') ;hide('week2tag12') ;hide('introductiontag1');hide('introductiontag');show('introductionvideo');return true;""><font color="blue">1. Base System </font> </a><br/>
<a href="#" onClick="hide('week2tag1') ;hide('week2tag123456') ;hide('week2tag12345') ;hide('week2tag1234') ;hide('week2tag123') ;hide('week2tag12') ;hide('introductiontag1');show('introductiontag');hide('introductionvideo');return true;""><font color="blue">2. Law of Indicies </font> </a><br/>
<a href="#" onClick="hide('week2tag1') ;hide('week2tag123456') ;hide('week2tag12345') ;hide('week2tag1234') ;hide('week2tag123') ;hide('week2tag12') ;show('introductiontag1');hide('introductiontag');hide('introductionvideo');return true;""><font color="blue">3. Factorisation </font> </a><br/>
<a href="#" onClick="hide('week2tag1') ;hide('week2tag123456') ;hide('week2tag12345') ;hide('week2tag1234') ;hide('week2tag123') ;show('week2tag12') ;hide('introductiontag1');hide('introductiontag');hide('introductionvideo');return true;""><font color="blue">4. Simultaneous Equation </font> </a><br/>
                                              <a href="#"><font color="blue">5. Mensuration </font> </a><br/>
                                              <a href="#"><font color="blue">6. Geometry </font> </a><br/>
                                              <a href="#"><font color="blue">7. Trigonometry </font> </a><br/>
                                              <a href="#"><font color="blue">8. Similarities </font> </a><br/>
                                            


</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="introductionvideo" style="display:none"><table width="100%" border="0">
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
<div id="introductiontag" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/Bb6n3jkx-wg" frameborder="0" allowfullscreen></iframe></td> 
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
<div id="introductiontag1" style="display:none"><table width="100%" border="0">
           <tr>
             <td>
</td> 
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
<div id="week2tag12" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td></td>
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
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="week2tag1234" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="week2tag12345" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="week2tag123456" style="display:none"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
</td><td width="47%"><font color="blue">For Collaboration and Contribution To Class, Kindly Tweet Here.</font> <br/><a class="twitter-timeline" href="https://twitter.com/hremsoft" data-widget-id="622907680483614720">Tweets by @hremsoft</a>
<script>!function(d,s,id){var js,fjs=d.getElementsByTagName(s)[0],p=/^http:/.test(d.location)?'http':'https';if(!d.getElementById(id)){js=d.createElement(s);js.id=id;js.src=p+"://platform.twitter.com/widgets.js";fjs.parentNode.insertBefore(js,fjs);}}(document,"script","twitter-wjs");</script>

</td>        </tr>


                </table></html:form></div>

 <div id="English" style="DISPLAY:none"> 
<html:form action ="newcgfnspostutme/specifyquestions2" method ="Post" enctype="multipart/form-data" onsubmit="return copySub2();">

											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UPE" styleId="section" />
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


<div id="Integrated" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions3" method ="Post" enctype="multipart/form-data" onsubmit="return copySub3();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="JSS" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it3.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO3 = (LessonsTO)it3.next();
                                    if (lessonsTO3.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation12", lessonsTO3);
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

<div id="Introductory" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions4" method ="Post" enctype="multipart/form-data" onsubmit="return copySub4();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="JSS" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it5.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO5 = (LessonsTO)it5.next();
                                    if (lessonsTO5.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation13", lessonsTO5);
                                            String st = lessonsTO5.getLessonTitle();
                                            String id = lessonsTO5.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub4();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>

<div id="SocialStu" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions5" method ="Post" enctype="multipart/form-data" onsubmit="return copySub5();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="JSS" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it9.hasNext(); ){    
                                  
                                     LessonsTO lessonsTO5 = (LessonsTO)it9.next();
                                    if (lessonsTO5.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation14", lessonsTO5);
                                                String id = "", st="";
                                            st = lessonsTO5.getLessonTitle();
                                             id = lessonsTO5.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub5();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>
<div id="Home" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions6" method ="Post" enctype="multipart/form-data" onsubmit="return copySub6();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="JSS" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it6.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO6 = (LessonsTO)it6.next();
                                    if (lessonsTO6.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation15", lessonsTO6);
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

<div id="Computer" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions7" method ="Post" enctype="multipart/form-data" onsubmit="return copySub7();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="JSS" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it10.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO9 = (LessonsTO)it10.next();
                                    if (lessonsTO9.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation11", lessonsTO9);
                                            String st = lessonsTO9.getLessonTitle();
                                            String id = lessonsTO9.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub7();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>

<div id="Agric" style="DISPLAY:none"> 
			<html:form action ="newcgfnspostutme/specifyquestions8" method ="Post" enctype="multipart/form-data" onsubmit="return copySub8();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="JSS" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it4.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO4 = (LessonsTO)it4.next();
                                    if (lessonsTO4.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation18", lessonsTO4);
                                            String st = lessonsTO4.getLessonTitle();
                                            String id = lessonsTO4.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub8();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>

<div id="Physical" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions9" method ="Post" enctype="multipart/form-data" onsubmit="return copySub9();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="JSS" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it7.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO16 = (LessonsTO)it7.next();
                                    if (lessonsTO16.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation16", lessonsTO16);
                                            String st = lessonsTO16.getLessonTitle();
                                            String id = lessonsTO16.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub9();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>




<div id="Business" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions10" method ="Post" enctype="multipart/form-data" onsubmit="return copySub10();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="JSS" styleId="section" />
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
                                     <td align="left"><a href="javascript:copySub10();" >
					        <img src="<%= request.getContextPath() %>/html/images/search.gif"  /></a></td>
                                  </tr>
                </table></html:form></div>



<div id="Civil" style="DISPLAY:none"> 
		<html:form action ="newcgfnspostutme/specifyquestions11" method ="Post" enctype="multipart/form-data" onsubmit="return copySub11();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="JSS" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it11.hasNext(); ){    
                                    
                                     LessonsTO lessonsTO13 = (LessonsTO)it11.next();
                                    if (lessonsTO13.getTheQuestionTOs().length != 0){
                                    session2.setAttribute("equation17", lessonsTO13);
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


<html:form action ="newcgfnspostutme/sortquestions" method ="Post" enctype="multipart/form-data" onsubmit="return copySub13();"> <tr><td></td>
                                <td width=""><strong>Please Click Here To Simulate Likely Questions For 2015 Examination</strong><html:hidden property="umesubject"  styleId="umesubject3" /><html:hidden property="section" value="JSS" styleId="section" /></td>
                                <td colspan="2"><a href="javascript:copySub13();" ><img src="<%=request.getContextPath() %>/html/images/buttonlikejss.jpg"  /></a></td>
                              </tr></html:form>


 
</div>
          </td>
                                <td><div id="topics" style="DISPLAY:none"><table width="100%" border="0" >
          <tr><td><table width="808" style="border-style:dotted; ">
<tr><td colspan="2">&nbsp;</td></tr>
              <tr>
                 <td width="475"><h3>Subjects Available: Click here to see Syllabus Topics (University Entrance Examination (JSS))</h3><br/><br/>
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
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Integerated Science Syllabus Topics </div></td>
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
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Agricultural Science Syllabus Topics </div></td>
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
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Introductory Technology Syllabus Topics </div></td>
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
              <td colspan="2" ><div align="left" class="breadcrumbs style14 style15">Home Economics Syllabus Topics </div></td>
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
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Physcial Education Syllabus Topics </div></td>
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
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Business Studies Syllabus Topics </div></td>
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
              <td colspan="2" ><div align="left" class="breadcrumbs style14 style15">Social Studies Syllabus Topics </div></td>
			  </tr>          
                          <% //int number = 0; %>
                              <% for (; it9.hasNext(); ){  
                                    
                                    LessonsTO lessonsEconomicsTO = (LessonsTO)it9.next();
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
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Computer Studies Syllabus Topics </div></td>
			  </tr>
                    	                
                          <% //int number = 0; %>
                              <% for (; it10.hasNext(); ){  
                                    
                                    LessonsTO lessonsTO11 = (LessonsTO)it10.next();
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
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Civil Studies Syllabus Topics </div></td>
			  </tr>
                    	                
                          <% //int number = 0; %>
                              <% for (; it11.hasNext(); ){  
                                    
                                    LessonsTO lessonsTO13 = (LessonsTO)it11.next();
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

		<span class="right">Powered By: <a href="http://hremsoft.com">Hremsoft Online Exams Simulation Limited </a>		</span>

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

show(subj);hide('English');hide('Integrated');hide('Agric');hide('SocialStu');hide('Introductory');;hide('Home');hide('Physical');hide('Business');hide('Civil');hide('Computer');



}

if(subj == 'English'){

show(subj);hide('Mathematics');hide('Integrated');hide('Agric');hide('SocialStu');hide('Introductory');;hide('Home');hide('Physical');hide('Business');hide('Civil');hide('Computer');



}

if(subj == 'Integrated'){

show(subj);hide('English');hide('Mathematics');hide('Agric');hide('SocialStu');hide('Introductory');;hide('Home');hide('Physical');hide('Business');hide('Civil');hide('Computer');



}

if(subj == 'Agric'){

show(subj);hide('English');hide('Mathematics');hide('Integrated');hide('SocialStu');hide('Introductory');hide('Home');hide('Physical');hide('Business');hide('Civil');hide('Computer');



}

if(subj == 'SocialStu'){

show(subj);hide('English');hide('Mathematics');hide('Agric');hide('Integrated');hide('Introductory');hide('Home');hide('Physical');hide('Business');hide('Civil');hide('Computer');



}

if(subj == 'Introductory'){

show(subj);hide('English');hide('Mathematics');hide('Agric');hide('Integrated');hide('SocialStu');hide('Home');hide('Physical');hide('Business');hide('Civil');hide('Computer');


}
if(subj == 'Home'){

show(subj);hide('English');hide('Mathematics');hide('Agric');hide('SocialStu');hide('Introductory');hide('Integrated');hide('Physical');hide('Business');hide('Civil');hide('Computer');


}
if(subj == 'Physical'){

show(subj);hide('English');hide('Mathematics');hide('Agric');hide('SocialStu');hide('Introductory');hide('Home');hide('Integrated');hide('Business');hide('Civil');hide('Computer');

}

if(subj == 'Business'){

show(subj);hide('English');hide('Mathematics');hide('Agric');hide('SocialStu');hide('Introductory');hide('Home');hide('Physical');hide('Integrated');hide('Civil');hide('Computer');


}

if(subj == 'Civil'){

show(subj);hide('English');hide('Mathematics');hide('Agric');hide('SocialStu');hide('Introductory');;hide('Home');hide('Physical');hide('Business');hide('Integrated');hide('Computer');

}

if(subj == 'Computer'){

show(subj);hide('English');hide('Mathematics');hide('Agric');hide('SocialStu');hide('Introductory');;hide('Home');hide('Physical');hide('Business');hide('Civil');hide('Integrated');


}


}




//-->  
</script>  
<script type="text/JavaScript">  


function selectValue(){


  document.getElementById("Mathematics").style.display = '';
 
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
  document.getElementById("Mathematics").style.display = 'none';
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
  document.getElementById("Mathematics").style.display = 'none';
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
  document.getElementById("Mathematics").style.display = 'none';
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
  document.getElementById("Mathematics").style.display = 'none';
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
  document.getElementById("Mathematics").style.display = 'none';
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
  document.getElementById("Mathematics").style.display = 'none';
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
  document.getElementById("Mathematics").style.display = 'none';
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
  document.getElementById("Mathematics").style.display = 'none';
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
  document.getElementById("Mathematics").style.display = 'none';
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
  document.getElementById("Mathematics").style.display = 'none';
 


 }

</script>  



                   