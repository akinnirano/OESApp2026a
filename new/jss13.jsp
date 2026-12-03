<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%> 
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean" %>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<%@ taglib uri="http://struts.apache.org/tags-logic" prefix="logic" %>

<%@ page language="java" %>
<%@ page contentType="text/html" %>
<%@ page pageEncoding="utf-8" %>
<%@ page errorPage="" %>


<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, com.hremsoft.frameworkbusinesslogic.frameworkaction.nurse.*,
 com.hremsoft.cgfns.controller.formbean.*,
com.hremsoft.oes.*" %>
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


<c:if test="${empty pk.lastName}">
    <c:redirect url="https://applications.oes.com.ng/OESWebApp/gview.do" />
  </c:if>

<c:if test="${!empty pk.lastName}">
<%
  HttpSession session1 = request.getSession();
 Users userP = (Users)session1.getAttribute("pk");

 // String host = "smtp.gmail.com"; 
    String from = "moderator@hremsoft.com";
        String to = "";
        String to1 = "";
 
     String host = "72.249.38.112";

%>
<%
 String user = (String)session1.getAttribute("USER"); 
String module = "";
  module = (String)session1.getAttribute("bundle");
 int userid = userP.getId().intValue();

Integer daysleft= (Integer)session1.getAttribute("daysleft");
DBFrameworkGeneralLogin  report22 = new DBFrameworkGeneralLogin();
 Date clockinDate = new Date();
 String  emailusernow = (String)request.getSession().getAttribute("instructoremail"); 
 String  emailusernow1 = (String)request.getSession().getAttribute("instructoremail1"); 

 Iterator it = null;
 Iterator it2 = null;

  Collection areaall = report22.getAllCommentOnLessons("OES-");
  

String rolename = "";
try{ 
        rolename = userP.getRoleUserFk().getName(); 
    }catch(Exception e){
             e.printStackTrace();
          
           }  
if(null == rolename) {
        rolename = userP.getStateOfOrigin(); 
}

  
   if (null != areaall ){
             it = areaall.iterator();
       }
   
    Iterator it1 = null;
    Iterator it21 = null;
    Iterator it3 = null;
    Iterator it4 = null;
    Iterator it5 = null;
    Iterator it6 = null;
    Iterator it7 = null;
    Iterator it8 = null;
    Iterator it9 = null;
    Iterator it11 = null;
        Iterator it10 = null;

    Iterator it12 = null;
    Iterator it13 = null;
    Iterator it14 = null;






    //Collection all5Users = report2.getAllUTMELessons();
   Collection allEquation = report22.getAllJSSMathematicsLessons();
   Collection allEnglish = report22.getAllJSSEnglishLanguageLessons();
   Collection allChemistry = report22.getAllJSSIntergratedScienceLessons();
   Collection allPhysics = report22.getAllJSSAgriculturalScienceLessons();
   Collection allIntroTech = report22.getAllJSSIntroductoryTechLessons();
   Collection allHome = report22.getAllJSSHomeEconomicsLessons();
   Collection allPhysical = report22.getAllJSSPhysicalEducationLessons();
   Collection allBusiness = report22.getAllJSSBusinessStudiesLessons();
 Collection allSocialS = report22.getAllJSSSocialStudiesLessons();
   Collection allCivilEdu = report22.getAllJSSCivilEducationLessons();
   Collection allComputer = report22.getAllJSSComputerScienceLessons();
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

String[] subjects  = {"Mathematics", "English", "Integrated Sciences", "Introductory Technology", "Social Studies", "Home Economics", "Computer Studies", "Agricultural Sciences", "Physical Education", "Business Studies", "Civil Education"};int[] lscore = new int[11];
int[] tScore = new int[11];
int[] aScore = new int[11];
UseranswerHistory[] history = new UseranswerHistory[11];
double[] judge = new double[11];
double[] position = new double[11];
double[] res = new double[11];

%><%
Collection quest1 ;
Users user2 = (Users)request.getSession().getAttribute("users");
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


try{
if (null != user2){
quest1  = report22.getMyPerformanceReport(user2.getId());
Iterator it1001 = quest1.iterator();
for (int i=0; it1001.hasNext(); i++ ){   
UseranswerHistory userAnswerHistoryTO = (UseranswerHistory)it1001.next();
//history[i] = userAnswerHistoryTO ;
//if (userAnswerHistoryTO.getAnswer13().equals("upe") || userAnswerHistoryTO.getAnswer13().equals("UPE")){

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

//}

}

}
 } catch (Exception e) {
                out.println(e);
            }


 String dateWorld = new Date().toString();
   Issue rolel = new Issue();  
 Date date1 = new Date();
Calendar calendar = new GregorianCalendar();
calendar.setTime(date1);
int year1 = calendar.get(Calendar.YEAR);
int monthno =  calendar.get(Calendar.MONTH);
String term = "";
Iterator it61=null;
Collection allLessou1 = new ArrayList();
String sessionyear="";
int year2 =0;
if(monthno >= 9 && monthno <= 12){
term = "term 1";
}

if(monthno >= 1 && monthno <= 4){
term = "term 2";
}

if(monthno >= 5 && monthno <= 7){
term = "term 3";
}
if(monthno < 8){
year2 = year1-1;
System.out.println("in the test"+year1+","+year2);
try {
sessionyear = ""+year2+"/"+year1;
   
}catch(Exception e){
e.printStackTrace();
}

}else{

year2 = year1+1;
System.out.println("in the test"+year1+","+year2);
try {
   sessionyear = ""+year2+"/"+year1;

}catch(Exception e){
e.printStackTrace();
}
}


%>


<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge">
    <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
    <title>JSS Module | OES - Application Dashboard</title>
    <!-- Favicon-->
    <link rel="icon" href="favicon.ico" type="image/x-icon">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css?family=Roboto:400,700&subset=latin,cyrillic-ext" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" type="text/css">

    <!-- Bootstrap Core Css -->
    <link href="<%= request.getContextPath() %>/new/plugins/bootstrap/css/bootstrap.css" rel="stylesheet">

    <!-- Waves Effect Css -->
    <link href="<%= request.getContextPath() %>/new/plugins/node-waves/waves.css" rel="stylesheet" />

    <!-- Animation Css -->
    <link href="<%= request.getContextPath() %>/new/plugins/animate-css/animate.css" rel="stylesheet" />

    <!-- Morris Chart Css-->
    <link href="<%= request.getContextPath() %>/new/plugins/morrisjs/morris.css" rel="stylesheet" />

    <!-- Custom Css -->
    <link href="<%= request.getContextPath() %>/new/css/style.css" rel="stylesheet">

    <script type="text/javascript" src="https://www.gstatic.com/charts/loader.js"></script>


    <!-- AdminBSB Themes. You can choose a theme from css/themes instead of get all themes -->
    <link href="<%= request.getContextPath() %>/new/css/themes/all-themes.css" rel="stylesheet" />

    <style>
        .responsive {
            width: 100%;
            height: auto;
          }
    </style>
<script>
function validateFormOnSubmit(theForm) {
var reason = "";
	
var comment= document.getElementById ("comment");if(comment.value  == "" )  { alert('Please enter your  comment');  return false;    }   

document.forms[0].action = "addcommentaction.do?method=execute";  
document.forms[0].submit();

  return true;
} 
 
 </script>
 
 <script>  
function validateFormOnSubmit(theForm) {

document.forms[0].action = "specifyquestions.do?method=execute"
document.forms[0].submit();

  return true;
} 


function copySub1() {


                    if (document.getElementById ("umesubject").value  == ""){
                         alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[1].action = "specifyquestions1.do?method=execute"
document.forms[1].submit(); 
}
return true;
}

function copySub2() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[2].action = "specifyquestions2.do?method=execute"
document.forms[2].submit(); 
}
return true;
}function copySub3() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[3].action = "specifyquestions3.do?method=execute"
document.forms[3].submit(); 
}
return true;
}function copySub4() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[4].action = "specifyquestions4.do?method=execute"
document.forms[4].submit(); 
}
return true;
}function copySub5() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[5].action = "specifyquestions5.do?method=execute"
document.forms[5].submit(); 
}
return true;
}function copySub6() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[6].action = "specifyquestions6.do?method=execute"
document.forms[6].submit(); 
}
return true;
}function copySub7() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[7].action = "specifyquestions7.do?method=execute"
document.forms[7].submit(); 
}
return true;
}function copySub8() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[8].action = "specifyquestions8.do?method=execute"
document.forms[8].submit(); 
}
return true;
}function copySub9() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[9].action = "specifyquestions9.do?method=execute"
document.forms[9].submit(); 
}
return true;
}function copySub10() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[10].action = "specifyquestions10.do?method=execute"
document.forms[10].submit(); 
}
return true;
}function copySub11() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[11].action = "specifyquestions11.do?method=execute"
document.forms[11].submit(); 
}
return true;
}function copySub12() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[12].action = "specifyquestions12.do?method=execute"
document.forms[12].submit(); 
}
return true;
}
function copySub13() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[13].action = "specifyquestions13.do?method=execute"
document.forms[13].submit(); 
}return true;
}

function copySub14() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {
                          alert('Please enter the Above'); return false; 


			  document.getElementById ("umesubject3").value= document.getElementById ("umesubject").value;
                    
document.forms[14].action = "sortquestions.do?method=execute"
document.forms[14].submit(); 
}return true;
}



</script>
<script type="text/javascript">
    google.charts.load('current', {'packages':['bar']});
    google.charts.setOnLoadCallback(drawChart);

    function drawChart() { 
      var data = google.visualization.arrayToDataTable([
        ['Subject', 'Total Score', 'Obtained Score'],
        ['<%=subjects[0]%>', <%=tScore[0]%>, <%=lscore[0]%>],
        ['<%=subjects[1]%>', <%=tScore[1]%>, <%=lscore[1]%>],
        ['<%=subjects[2]%>', <%=tScore[2]%>, <%=lscore[2]%>],
        ['<%=subjects[3]%>', <%=tScore[3]%>, <%=lscore[3]%>],
        ['<%=subjects[4]%>', <%=tScore[4]%>, <%=lscore[4]%>],
        ['<%=subjects[5]%>', <%=tScore[5]%>, <%=lscore[5]%>],
        ['<%=subjects[6]%>', <%=tScore[6]%>, <%=lscore[6]%>],
        ['<%=subjects[7]%>', <%=tScore[7]%>, <%=lscore[7]%>],
        ['<%=subjects[8]%>', <%=tScore[8]%>, <%=lscore[8]%>],
        ['<%=subjects[9]%>', <%=tScore[9]%>, <%=lscore[9]%>],
        ['<%=subjects[10]%>', <%=tScore[10]%>, <%=lscore[10]%>],
       
      ]);

      var options = {
        chart: {
          title: 'JSS Practice: Score History Performance',
          subtitle: 'Total Score, Total Obtained : 2018',
        },
        bars: 'horizontal' // Required for Material Bar Charts.
      };

      var chart = new google.charts.Bar(document.getElementById('barchart_material'));

      chart.draw(data, google.charts.Bar.convertOptions(options));
    }
  </script>
</head>    <%
SchoolDetails schDetailPart = new SchoolDetails();
 try{
schDetailPart  = report22.getASchoolLocalGovernment(userP.getParentName());
 }catch(Exception e){
             e.printStackTrace();
          
           }
%>
<body class="theme-red">
    <!-- Page Loader
    <div class="page-loader-wrapper">
        <div class="loader">
            <div class="preloader">
                <div class="spinner-layer pl-red">
                    <div class="circle-clipper left">
                        <div class="circle"></div>
                    </div>
                    <div class="circle-clipper right">
                        <div class="circle"></div>
                    </div>
                </div>
            </div>
            <p>Please wait...</p>
        </div>
    </div>  -->
    <!-- #END# Page Loader -->
    <!-- Overlay For Sidebars -->
    <div class="overlay"></div>
    <!-- #END# Overlay For Sidebars -->
    <!-- Search Bar -->
    <div class="search-bar">
        <div class="search-icon">
            <i class="material-icons">search</i>
        </div>
        <input type="text" placeholder="START TYPING...">
        <div class="close-search">
            <i class="material-icons">close</i>
        </div>
    </div>
    <!-- #END# Search Bar -->
    <!-- Top Bar -->
    <nav class="navbar navbar-light bg-green bg-lighten-5 navbar-default" >
        <div class="container-fluid">

            <div class="navbar-header">
               
                <a href="dashboard.do"><img src="<%= request.getContextPath() %>/images/logo.png" width="150"  alt="User" /><font color="white">OES - Online Education System</font></a>
            </div>
            <div class="collapse navbar-collapse" id="navbar-collapse">
                <ul class="nav navbar-nav navbar-right">

                    <!-- Call Search
                    <li><a href="javascript:void(0);" class="js-search" data-close="true"><i class="material-icons">search</i></a></li>
 -->
                    <!-- #END# Call Search -->
                    <!-- Notifications -->
                    <li class="dropdown">
                        <a href="javascript:void(0);" class="dropdown-toggle" data-toggle="dropdown" role="button">
                            <i class="material-icons">users</i>

                            <i class="material-icons">notifications</i>
                            <!-- span class="label-count">7</span -->
                        </a>
                        <ul class="dropdown-menu">
                            <li class="header">NOTIFICATIONS</li>
                        <li class="body">
                                <ul class="menu">
                                    <li>
                                        <a href="javascript:void(0);">
                                            <div class="icon-circle bg-light-green">
                                                <i class="material-icons">person_add</i>
                                            </div>
                                            <div class="menu-info">
                                                <h4>12 new members joined</h4>
                                                <p>
                                                    <i class="material-icons">access_time</i> 
                                                </p>
                                            </div>
                                        </a>
                                    </li>
                                  </ul>
                            </li>
                            <li class="footer">
                                <a href="javascript:void(0);">View All Notifications</a>
                            </li>
                             
                        </ul>
<% if (rolename.equals("Developer") || rolename.equals("Administrator") || rolename.equals("Teacher") || rolename.equals("Prioprietor")  || rolename.equals("University-Administrator") ){ %>

                    <li class="pull-right"><a href="javascript:void(0);" class="js-right-sidebar" data-close="true"><i class="material-icons">more_vert</i></a></li>  
                             <%}%>
                    </li>
                    <!-- #END# Notifications
                    <!-- Tasks -->
     
                    <li class="dropdown">
                        <a href="javascript:void(0);" class="dropdown-toggle" data-toggle="dropdown" role="button">
                            <i class="material-icons">flag</i>
                            <!-- span class="label-count">9</span -->
                        </a>
                        <ul class="dropdown-menu">
                            <li class="header">TOTAL USERS</li>
                          
                            <li class="footer">
                                <a href="javascript:void(0);">View All Tasks</a>
                            </li>
                        </ul>
                    </li> 
            
                    <!-- #END# Tasks -->
 
                  <li>  <div class="image"  align="center"><br/><a href="#"><img src="<%= request.getContextPath() %>/images/ar/<%=schDetailPart.getTitle()%>" width="36"  alt="User" /><br/><font color="#fff" align="center"><b><%=schDetailPart.getSchoolName()%></b></font></a></div></li>

                </ul>
            </div>  
        </div>
    </nav>


    <!-- #Top Bar -->
    <section>
        <!-- Left Sidebar -->
       <aside id="leftsidebar" class="sidebar">
            <!-- User Info -->
            <div class="user-info">
                <div class="image">
                   <% if(null != userP.getPassportName()) {%>
                    <img src="<%= request.getContextPath() %>/images/<%=userP.getPassportName()%>" width="48" height="48" alt="User" />
<%}%>
                </div>
 <!-- div class="image">
                  
                    <img src="<%= request.getContextPath() %>/images/<%=userP.getPassportName()%>" width="48" height="48" alt="User" />

                </div -->

                <div class="info-container">
                    <div class="email" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Name: <%=userP.getFirstName()%> <%=userP.getLastName()%> </div> 
                    <div class="email">Email: <%=userP.getEmail()%></div>
                    <div class="email">Role: <%=rolename%>, Class: <%=userP.getSchoolClass()%></div>
                    <div class="btn-group user-helper-dropdown">
                        <i class="material-icons" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">keyboard_arrow_down</i>
                        <ul class="dropdown-menu pull-right">
<% if (rolename.equals("Developer") ||  rolename.equals("University-Administrator") ||  rolename.equals("Head of Department") ){ %>
                            <li><a href="newuserupdate.do"><i class="material-icons">person</i>Update Profile</a></li>
                            <li><a href="createrole.do"><i class="material-icons">perm_identity</i>Create Roles</a></li>

<% }%>
<% if (rolename.equals("Student") || rolename.equals("Parent") || rolename.equals("University-Student") ){ %>
                            <li><a href="newuserupdates.do"><i class="material-icons">person</i>Update Profile</a></li>
<% }%>
<% if (rolename.equals("Administrator") || rolename.equals("Proprietor")  || rolename.equals("Teacher") || rolename.equals("Lecturers")  || rolename.equals("University-Administrator") ){ %>
                            <li><a href="newuserupdatea.do"><i class="material-icons">person</i>Update Profile</a></li>
<% }%>
                            <li role="seperator" class="divider"></li>
                            <li><a href="referuser.do"><i class="material-icons">person_add</i>Refer a User</a></li>

                     <% if (rolename.equals("Developer") || rolename.equals("Administrator") || rolename.equals("Coordinator")  || rolename.equals("University-Administrator")){ %>
                            <li><a href="assignpin.do"><i class="material-icons">comment</i>Assign PIN</a></li>
                            <li><a href="attendance.do"><i class="material-icons">assignment_ind</i>Attendance List</a></li>


<% }%>
<% if (rolename.equals("Developer") || rolename.equals("University-Administrator") ){ %>
                            <li><a href="createsessionyear.do"><i class="material-icons">school</i>Add Session</a></li>
                            <li><a href="createterm.do"><i class="material-icons">school</i>Add Term</a></li>
                            <li><a href="addpin.do"><i class="material-icons">comment</i>Upload PIN</a></li>
                            <li><a href="addlesson.do"><i class="material-icons">comment</i>Create Lesson</a></li>
                            <li><a href="addquestion.do"><i class="material-icons">comment</i>Attach Questions</a></li>
                            <li><a href="assignpin.do"><i class="material-icons">comment</i>Assign PIN</a></li>
                            <li><a href="school0.do"><i class="material-icons">school</i>Select School</a></li>
<% }%>
                            <li role="seperator" class="divider"></li>
                            <li><a href="out.do"><i class="material-icons">input</i>Sign Out</a></li>
                        </ul> 
                    </div>
                </div>
            </div>
            <!-- #User Info -->  
            <!-- Menu -->
            <%
            ModuleClass moduleavailable = new ModuleClass();
            try{
              moduleavailable  = report22.getSchoolModuleDetail(userP.getParentName());
            }catch(Exception e){
                        e.printStackTrace();
                     
                      }
            %>

            <div class="menu"> 
                <ul class="list">
                    <li class="header">MAIN NAVIGATION <a  title="Clicking on this button will help the user in storing his or her attendance."  href="https://applications.oes.com.ng/OESWebApp/addattendanceaction.do?attendance=present&userid=<%=userP.getId()%>&schoolid=<%=userP.getSchoolName()%>&school=<%=userP.getParentName()%>&term=<%=term%>&session=<%=sessionyear%>"> <button>Attendance</button></a>OES-No: <%=userP.getIdentificationNumber()%></li>
<% if (rolename.equals("Developer") ){ %>

                    <li class="active">
                        <a href="https://applications.oes.com.ng/OESWebApp/dashboard.do" title="This interface is the dashboard interface.">
                            <i class="material-icons">home</i>
                            <span>Home</span> 
                        </a>
                    </li>
<% } %>

<%-- if (rolename.equals("Developer") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teachers") ){ %>

                    <li>
                        <a href="bestbrains.do" title="This is designed for competition. This is scheduled to begin later this year.">
                            <i class="material-icons">layers</i>
                            <span>About OES Best Brains</span>
                        </a>
                    </li>
                  
<% } --%>
<% if ( null != moduleavailable.getWebadmin() ){ %>
    <% if ( moduleavailable.getWebadmin().equals("yes") ){ %>
<% if (rolename.equals("Developer")  || rolename.equals("Administrator")  ){ %>

    <li>
        <a href="javascript:void(0);" class="menu-toggle" title="This interface is use in provisioning and updating new school website.">
        <i class="material-icons">book</i>
            <span>School Web Administration<sup><font color="red">new</font></sup> </span>
        </a>
        <ul class="ml-menu"> 
             <li>
                <a href="manageproduct.do">-- Product/Service Management</a>
            </li>
               <li>
                <a href="managepost.do">-- Post Management</a>
            </li>                               
            <li>
                <a href="managesitecontent.do">-- Site Content Management</a>
            </li> 
           <% if (rolename.equals("Developer")){ %>
            <li>
                <a href="manageteachers.do">-- Teacher Request Management</a>
            </li>   
            <li>
                <a href="manageteacherviewer.do">-- Teacher Viewer Management</a>
            </li> 
            <%}%>                              
        </ul>
    </li>
<% }}} %>
<% if (rolename.equals("Student") ){ %>
    <% if ( null != moduleavailable.getLibrarymgmt() ){ %>
        <% if ( moduleavailable.getLibrarymgmt().equals("yes") ){ %>
 <li>
                                <a href="javascript:void(0);" class="menu-toggle" title="This interface leads you to the e-library interface.">
                                <i class="material-icons">book</i>
                                    <span>E-Library </span>
                                </a>
                                <ul class="ml-menu">
                                     <li>
                                        <a href="booksearch.do">-- Book Search</a>
                                    </li>

                                       <li>
                                        <a href="booklist.do">-- Book List</a>
                                    </li>   
                                  
                            
                                                                   
                                </ul>
                            </li>
                            <% }} %>

 <li>
                        <a href="javascript:void(0);" class="menu-toggle">
                            <i class="material-icons">calendar_today</i>
                            <span><%=userP.getParentName()%> School Curriculum </span> 
                        </a>
                        <ul class="ml-menu">
                            <li>
                                <a href="calenderview.do">--<%=userP.getParentName()%> School Calendar </a> 
                            </li>
                             <li>
                                <a href="schemeview.do">--<%=userP.getParentName()%> School Curriculum </a> 
                            </li> 
                      

                            <li>
                                <a href="schoolwork.do">--School Work</a> 
                            </li>
                      

                         </ul>
                 </li>
                  <li>
                        <a  href="javascript:void(0);" class="menu-toggle">
                            <i class="material-icons">forum</i>
                            <span>Student Collaboration Forum (SCF)</span>
                        </a>
                          <ul class="ml-menu">
   
                            <li> 
                                <a href="collaborate.do">--Collaborating forum</a> 
                            </li>

                     
                          </ul>
                    </li>

                             <%}%>



                             <% if ( null != moduleavailable.getPerformancemgmt() ){ %>
                                <% if ( moduleavailable.getPerformancemgmt().equals("yes") ){ %>
<% if (rolename.equals("Developer") || rolename.equals("Proprietor") || rolename.equals("Administrator")  || rolename.equals("Teachers") || rolename.equals("University-Administrator")  || !rolename.equals("University-Staff")  ){ %>
         
         <li class="active">
   <% if  (!rolename.equals("Parent") && !rolename.equals("Student") && !rolename.equals("University-Student")){ %>

                        <a href="javascript:void(0);" class="menu-toggle" title="The performance management is responsible for the coordination of academic activities and performance of the school academic work">
                            <i class="material-icons">school</i>

                            <span>Performance Management System </span> 
                        </a>
                             <%}%>

                            <ul class="ml-menu">

                         <% if (rolename.equals("Developer")){ %>

                             <li>
                                <a href="devuser.do" title="This interface helps in the creation of school admin user">--Create School Admin User</a>
                            </li>
                             <%}%>
<% if  (!rolename.equals("Student") && !rolename.equals("University-Student")){ %>
                

                              <li>
                                <a href="javascript:void(0);" class="menu-toggle" title="This interface helps in the creation every school academic work. Here, the curriculum manual and the scheme of work is can be created.">
                                   <% if( rolename.equals("University-Administrator")) { %>
 
                                      <span>University Management</span> 
                                    <%}else{%>
                                      <span>School Management</span> 
                                     <%}%>
                                </a> 
                                 <ul class="ml-menu">
                               
<% if (rolename.equals("Developer") ){ %>
                             <li>
                                <a href="devuser.do">--Create School Admin User</a>
                            </li> <li>
                                <a href="createschool.do">--Create School</a>
                            </li>
<%}%>

<% if( rolename.equals("University-Administrator")) { %>
    <li>
        <a href="createcollege.do">--Create College</a>
    </li>
                            <li>
                                <a href="createschool.do">--Create School</a>
                            </li>
                            <li>
                                <a href="createdepartment.do">--Create Department</a>
                            </li> 
                            <li>
                                <a href="createprogramme.do">--Create Programmes</a>
                            </li> 
                            <li>
                                <a href="createsubjecth.do">--Create Course</a>
                            </li> 
                            <li>
                                <a href="createteacher.do">--Create Faculty Members</a>
                            </li>
                            <li>
                                <a href="scheme.do">--Create Courses Scheme</a>
                            </li> 
                            
<%}else{%>
<li>
    <a href="createsubjecth.do">--Create Subject</a>
</li>  
<li>
    <a href="scheme.do">--Create Scheme of Work</a>
</li> 
<%}%>                                 
                            
                           
                       
                            <li>
                                <a href="createstudent.do">--Create User</a>
                            </li> 
                               <li>
                                <a href="createsubject.do">--Create Topic</a>
                            </li>    
                       
                            <li> 
                                <a href="collaboratetopic.do">--Collaborating Topic</a> 
                            </li>
    
<li>
                                <a href="createsession.do">--Create Year Session</a>
                            </li>
<li>
                                <a href="createterm.do">--Create Term</a>
                            </li>   
<li>
                                <a href="createsemesta.do">--Create Semesta</a>
                            </li>   
        <li>
                                <a href="lecture.do">--Teaching Management</a> 
                            </li>     
                             <li>
                                <a href="schoolwork.do">--School Work</a> 
                            </li>                        
       
                                </ul>
                            </li>

                                <% if ( null != moduleavailable.getLibrarymgmt() ){ %>
                                    <% if ( moduleavailable.getLibrarymgmt().equals("yes") ){ %>
                             <li>
                                <a href="javascript:void(0);" class="menu-toggle" title="This interface helps in the addition of school e-books.">
                                    <span>E-Library management</span>
                                </a> 
                                <ul class="ml-menu">
                                     <li>
                                        <a href="bookupload.do">-- Upload Books</a>
                                    </li>
                                    <li>
                                        <a href="ejournal.do">-- E-Journals Management<sup><font color="red">new</font></sup></a>
                                    </li>                                 
                                                                   
                                </ul>
                            </li>
                            <% }} %>
                            <% if ( null != moduleavailable.getOthermgmt() ){ %>
                                <% if ( moduleavailable.getOthermgmt().equals("yes") ){ %>

                              <li>
                                <a href="javascript:void(0);" class="menu-toggle" title="This interface helps in the creation of school tutorial assignment, test and examination. The full school assignment, testa and examination can be found on stakeholders relationship management..">
                                    <span>Test management</span>
                                </a>
                                <ul class="ml-menu">
                                     <li>
                                        <a href="assignment.do">-- Create Assignment</a>
                                    </li>
                                     <li>
                                        <a href="test.do">-- Create Test</a>
                                    </li>
                                     <li>
                                        <a href="exams.do">-- Create Examination</a>
                                    </li>
                                                                   
                                </ul>
                            </li>
                            <%}}%>
                            <% if ( null != moduleavailable.getResultmgmt() ){ %>
                                <% if ( moduleavailable.getResultmgmt().equals("yes") ){ %>
                            <li>
                                <a href="javascript:void(0);" class="menu-toggle" title="This interface is where all academic performance is being uploaded. An automated report sheet is generated.">
                                    <span>Result Academics Details</span>
                                </a>
                                <ul class="ml-menu">


                                     <li>
                                        <a href="reviewassignment.do">Review Assignment</a>
                                    </li>
                                     <li>
                                        <a href="reviewtest.do">Review Test</a>
                                    </li>
                                     <li>
                                        <a href="reviewexams.do">Review Examination</a>
                                    </li>
                                     <li>
                                        <a href="uploadreport.do" title="This interface is where all the results performance obtained is being uploaded.">Bulk Score Upload</a>
                                    </li>
                                     <li>
                                        <a href="continuous.do">Bulk Continuous Test Upload</a>
                                    </li>
                                   <li>
                                        <a href="examination.do">Bulk Examination Upload</a>
                                    </li>    
                                   <li>
                                        <a href="classtype.do" title="This interface helps in the creation of school classrooms.">Bulk Class Type Upload</a>
                                    </li>   
                                     <li>
                                        <a href="viewreport.do" title="This interface helps in viewing report sheet for the school.">View Report Sheet</a>
                                    </li>                                                    
                                </ul>
                            </li>
<%}}}%>
                        </ul>
                    </li>
<%}}}%>

<% if ( null != moduleavailable.getReportsheetmgmt() ){ %>
    <% if ( moduleavailable.getReportsheetmgmt().equals("yes") ){ %>
<% if (rolename.equals("Developer") || rolename.equals("Teachers") || rolename.equals("Parent") || rolename.equals("University-Administrator") || rolename.equals("University-Student") ){ %>
 <% if (!rolename.equals("University-Administrator") && !rolename.equals("University-Student")) { %> 
 <li  class="">
                        <a href="referral.do" title="This interface helps talking record of OES Marketing to the users. Anyone who markets OES can earn here whenever a new buyer make use of the OES-No">
                            <i class="material-icons">how_to_reg</i>                            
                            <span>Referral Management</span>
                        </a>               
                    </li>

<li  class="">
                        <a href="leave.do" title="This interface helps the parent to create a leave of absent for the student. ">
                            <i class="material-icons">beach_access</i>                            
                            <span><%=userP.getParentName()%> Student Absent Request</span>
                        </a>
                    </li>

                    <li  class="">
                        <a href="communicationlist.do">
                            <i class="material-icons">card_membership</i>                            
                            <span><%=userP.getParentName()%> Communication Book Update </span>
                        </a>
                    </li>
<%}%>
                 

<% if (!rolename.equals("University-Administrator") && !rolename.equals("University-Student") ) { %>

               <li  class="">
                        <a href="viewreport.do">
                            <i class="material-icons">card_membership</i>                            
                                        <span><%=userP.getFullName()%> Report Sheet </span>

                        </a>
                 </li>
<%}%>

<%}}}%>
<% if ( null != moduleavailable.getAugmentedmgmt() ){ %>
    <% if ( moduleavailable.getAugmentedmgmt().equals("yes") ){ %>
<% if (!rolename.equals("University-Administrator") && !rolename.equals("University-Student") ) { %>

    <li> 
       <a href="javascript:void(0);" class="menu-toggle">
           <i class="material-icons">widgets</i>
           <span>Augmented Reality </span>  
       </a>
       <ul class="ml-menu">
           <li>
               <a href="augment13.do">Augment Reality Apps for Basic 1-3</a> 
           </li>
           <li>
               <a href="augment46.do">Augment Reality Apps for Basic 4-6</a>
           </li>
           <li>
               <a href="augment79.do">Augment Reality Apps for Basic 7-9</a>
           </li>

           <li>
               <a href="augmentsss.do">Augment Reality Apps for SSS Classes</a>
           </li>
          
                                   </ul>
   </li>
<%}}}%>
<% if ( null != moduleavailable.getOthermgmt() ){ %>
    <% if ( moduleavailable.getOthermgmt().equals("yes") ){ %>
        <% if (!rolename.equals("University-Administrator") && !rolename.equals("University-Student") ) { %>

<li>
    <a href="javascript:void(0);" class="menu-toggle">
        <i class="material-icons">swap_calls</i>
        <span>Pasted Question Module</span> 
    </a>
    <ul class="ml-menu">
        <li>
            <a href="pry13.do">-- Pry 1 - 3</a> 
        </li>
        <li>
            <a href="entrance46.do">-- Entrance Exams to Secondary</a>
        </li>
        <li>
            <a href="jss13.do">-- JSSE</a>
        </li>

        <li>
            <a href="sss13.do">-- SSSE</a>
        </li>
         <li>
            <a href="utme13.do">-- UTME</a>
        </li>
   
        <li>
            <a href="sat.do">-- Scholastic Attitude Test</a> 
        </li>

         <li>
            <a href="babcock.do">-- Babcock University Entrance</a>
        </li>
        <%}}}%>
<% if (rolename.equals("Developer")   ||  rolename.equals("") || rolename.equals("Proprietor")  || rolename.equals("Teachers")  || rolename.equals("University-Administrator")  || rolename.equals("University-Student") ){ %>
<% if(schDetailPart.getSchooltype().equals("Regular")){%>
<% if (!rolename.equals("University-Administrator") && !rolename.equals("University-Student") ) { %>

<li  class="">
                        <a href="referral.do">
                            <i class="material-icons">how_to_reg</i>                            
                            <span>Referral Management</span>
                        </a>
                    </li>
<%}%>
<%}%>

 <li>
                                <a href="javascript:void(0);" class="menu-toggle">
                                <i class="material-icons">book</i>
                                    <span>E-Library </span>
                                </a>
                                <ul class="ml-menu">
                                     <li>
                                        <a href="booksearch.do">-- Book Search</a>
                                    </li>
                                       <li>
                                        <a href="booklist.do">-- Book List</a>
                                    </li>                               
                                                                   
                                </ul>
                            </li>

 <li>
                        <a href="javascript:void(0);" class="menu-toggle">
                            <i class="material-icons">calendar_today</i>
                            <span><%=userP.getParentName()%> School Curriculum </span> 
                        </a>
                        <ul class="ml-menu">
                            <li>
                                <a href="calenderview.do">--<%=userP.getParentName()%> School Calendar </a> 
                            </li>
                             <li>
                                <a href="schemeview.do">--<%=userP.getParentName()%> School Curriculum </a> 
                            </li> 
                      

                            <li>
                                <a href="schoolwork.do">--School Work</a> 
                            </li>
                      

                         </ul>
                 </li>
                  <li>
                        <a  href="javascript:void(0);" class="menu-toggle">
                            <i class="material-icons">forum</i>
                            <span>Student Collaboration Forum (SCF)</span>
                        </a>
                          <ul class="ml-menu">
   
                            <li> 
                                <a href="collaborate.do">--Collaborating forum</a> 
                            </li>

                     
                          </ul>
                    </li>

                <% if (schDetailPart.getSchooltype().equals("Regular") && rolename.equals("Student") ) { %>


                     <li>
        <a href="javascript:void(0);" class="menu-toggle">
                            <i class="material-icons">bookmarks</i>
                            <span>My <%=userP.getParentName()%> Online Classes</span>
                        </a>
                        <ul class="ml-menu">

                            <li>
                                <a href="javascript:void(0);" class="menu-toggle">
                                    <span>Basic Classes (UBE)</span>
                                </a>
                                <ul class="ml-menu">

                                    <li>
                                        <a href="classwork1.do">Classwork: Basic (1-3)</a>
                                   
                                    </li>
                                    <li>
                                        <a href="classwork2.do">Classwork: Basic (4-6)</a>
                                    </li>
                                    <li>
                                        <a href="classwork3.do">Classwork: Basic (7-9) / JSS</a>
                                    </li>
                               </ul>
                            </li>


                            <li>
                                <a href="javascript:void(0);" class="menu-toggle">
                                    <span>Senior Secondary Classes (UPE)</span>
                                </a>
                                <ul class="ml-menu">
                                     <li>
                                        <a href="classwork4.do">Senior Secondary Schools (1-3)</a>
                                    </li>

                                                                   
                                </ul>
                            </li>
     
 <% if(schDetailPart.getSchooltype().equals("Business")){%>
                                   <li>
                                        <a href="schemeview.do">Classwork: Module 1</a>
                                   
                                    </li>
                    <%}%>     </ul>
 
                    </li>                  
 <%}%> 
 <% if ( null != moduleavailable.getFinancialmgmt() ){ %>
    <% if ( moduleavailable.getFinancialmgmt().equals("yes") ){ %> 
<% if(schDetailPart.getSchooltype().equals("Regular") && rolename.equals("Student")){%>

                     <li>
                        <a href="javascript:void(0);" class="menu-toggle">
                            <i class="material-icons">bookmarks</i>
                            <span>General Online E-Learning Classes</span>
                        </a>
                        <ul class="ml-menu">
                            <li>
                                <a href="javascript:void(0);" class="menu-toggle">
                                    <span>Basic Classes (UBE)</span>
                                </a>
                                <ul class="ml-menu">
                                    <li>
                                        <a href="basic13.do">Basic (1-3)</a>
                                   
                                    </li>
                                    <li>
                                        <a href="basic46.do">Basic (4-6)</a>
                                    </li>
                                    <li>
                                        <a href="basic79.do">Basic (7-9) / JSS Classes</a>
                                    </li>
                                </ul>
                            </li>

                            <li>
                                <a href="javascript:void(0);" class="menu-toggle">
                                    <span>Senior Secondary Classes (UPE)</span>
                                </a>
                                <ul class="ml-menu">
                                     <li>
                                        <a href="senior13.do">Senior Secondary Schools (1-3)</a>
                                    </li>

                                                                   
                                </ul>
                            </li>
                        </ul>
                    </li>
                
                        
                           
                           </ul>
<%}}}%>
<%}%>

                    </li>



                    <% if ( null != moduleavailable.getInventorymgmt() ){ %>
                        <% if ( moduleavailable.getInventorymgmt().equals("yes") ){ %>            
                

<% if (rolename.equals("Developer")   || rolename.equals("Proprietor") || rolename.equals("University-Logistics")  ){ %>
 <li>
  <a  href="javascript:void(0);" class="menu-toggle">
                            <i class="material-icons">description</i>
                            <span>Inventory Management System</span>
                        </a>
                                <ul class="ml-menu">
                                   <li>
                                <a href="createcategory.do">--Create Category Management</a> </li>
                                  <li>
                                <a href="createstock.do">--Create Stock Management</a> </li>

                                             <li>
                                <a href="createrequisition.do">--Stock Requisition Management</a> </li>                              
                                                                   
                                </ul>
                            </li>

<%}}}%> 

<% if ( null != moduleavailable.getFinancialmgmt() ){ %>
    <% if ( moduleavailable.getFinancialmgmt().equals("yes") ){ %>  

 <% if (rolename.equals("Developer")   || rolename.equals("Proprietor") || rolename.equals("University-Finance")  ){ %>

 <li   class="">
                        <a href="javascript:void(0);" class="menu-toggle">
                            <i class="material-icons">important_devices</i>
                            <span>Financial Management System </span> 
                        </a>
                                 <ul class="ml-menu">
 

                            <li>          

                                 <a href="javascript:void(0);" class="menu-toggle">
                                    <span>--LPO Management</span>
                                </a> 
                                <ul class="ml-menu">
                                <li>
                                <a href="createlpo.do">--LPO System Expenditure</a> </li>

                                             <li>
                                <a href="createexpenditure.do">--Expenditure System</a> </li>
                                 </ul>
                            </li>

    



<li>

                                 <a href="javascript:void(0);" class="menu-toggle">
                                    <span>--Income Management</span>
                                </a>   
                                <ul class="ml-menu">
                                <li>
                                <a href="createincome.do">--Invoice Generation</a> 
                                 </li>

                                  <li>
                                <a href="createsales.do">--Sales Management</a> </li>

                                 </ul>
                            </li>


                      <li>

                                 <a href="javascript:void(0);" class="menu-toggle">
                                    <span>--School Fees Management</span>
                                </a>   
                                <ul class="ml-menu">
                                <li>
                                <a href="outstanding.do">--Outstanding School Fees</a> </li>

                                <li>
                                <a href="bulkoutstanding.do">--Bulk Outstanding School Fees</a> </li>


                                 </ul>
                            </li>     

                       </ul>
                    </li>   
                
 <%}%>    
 <% if (rolename.equals("Developer")   || rolename.equals("Proprietor") || rolename.equals("University-Finance")  ){ %>

 <li   class="">
                        <a href="javascript:void(0);" class="menu-toggle">
                            <i class="material-icons">wrap_text</i>
                            <span>E-Invoicing Management System </span> 
                        </a>
                                 <ul class="ml-menu">
   <% if (rolename.equals("Developer") || rolename.equals("Proprietor") ){ %>

                            <li> 
                                <a href="createservice.do">--Create Services</a> 
                            </li>
<%}%>
                            <li>

     <% if (rolename.equals("Developer") || rolename.equals("Proprietor") ){ %>

                            <li> 
                                <a href="createinvoice.do">--Create Invoice</a> 
                            </li>
<%}%>

                           

                          </ul>
                    </li>
                
 <%}}}%>  
              
                </ul>
            </div>
        

    <!-- #Menu -->
            <!-- Footer -->
            <div class="legal">
                <div class="copyright">
                    &copy; 2023 <a href="javascript:void(0);">OES Suit - Hremsoft OES</a>.
                </div>
                <div class="version">
                    <b>Version: </b> 2.3.0
                </div>
            </div>
            <!-- #Footer -->
        </aside>
        <!-- #END# Left Sidebar -->
        <!-- Right Sidebar -->
        <aside id="rightsidebar" class="right-sidebar">
            <ul class="nav nav-tabs tab-nav-right" role="tablist">
                <li role="presentation" class="active">Stakeholder's Relationship Management </li>
                <li role="presentation"><a href="out.do"><i class="material-icons">input</i>Sign Out</a></li>
            </ul>
            <div class="tab-content">
                <div role="tabpanel" class="tab-pane fade in active in active" id="skins">
                    <ul class="demo-choose-skin">
                 <!--   class="active"  -->     
                 <% if ((rolename.equals("Developer") || rolename.equals("Federal Admin")) ){%>
                    <% if ( null != moduleavailable.getCensusmgmt() ){ %>
                        <% if ( moduleavailable.getCensusmgmt().equals("yes") ){ %>
                            <li data-theme="red">
                            <div class="red"></div>
                            <span><a href="spopulation.do">Students Population Dispersion</a></span>
                        </li>
                         <li data-theme="blue">
                            <div class="blue"></div>
                            <span><a href="stpopulation.do">No of Students in State Schools</a></span> 
                        </li>
                       <li data-theme="blue">
                            <div class="blue"></div>
                            <span><a href="stspopulation.do">Students Score in State Schools</a></span>
                        </li>
       
                        <li data-theme="blue">
                            <div class="blue"></div>
                            <span><a href="stpopulation.do">No of Students in State Schools</a></span>
                        </li>
                        <%}}}%>

                      <% if (!( rolename.equals("University-Administrator") || rolename.equals("Adiministrator")) ){%>
                        <% if ( null != moduleavailable.getHealthmgmt() ){ %>
                            <% if ( moduleavailable.getHealthmgmt().equals("yes") ){ %>
                         <!-- li data-theme="red">
                            <div class="red"></div>
                            <span><a href="sca.do">Student Career Advice (SCA)</a></span>
                        </li -->
                        <li data-theme="pink">
                            <div class="pink"></div>
                            <span><a href="health.do">Health Management</a></span>
                        </li>
<%}}}%>
                      <% if (!( rolename.equals("University-Administrator") || rolename.equals("University-Student")) ){%>
                        <% if ( null != moduleavailable.getCommunicaitonmgmt() ){ %>
                            <% if ( moduleavailable.getCommunicaitonmgmt().equals("yes") ){ %>
                        <li data-theme="pink">
                            <div class="pink"></div>
                            <span>Communication Book Management</span>
                     <ul><li>
                         <a href="communication1.do"> - Nursery Schools</a>
                         </li>
                         <li><a href="communication.do"> - Pry/Others Schools</a></li>
                          </ul>
                        </li>
                         <li data-theme="pink">
                            <div class="pink"></div>
                            <span><a href="transportation.do">School Bus Management</a></span>
                        </li>
                        <%}}}%>
                      <% if (!( rolename.equals("University-Administrator") || rolename.equals("University-Student")) ){%>
                        <% if ( null != moduleavailable.getCommunicaitonmgmt() ){ %>
                            <% if ( moduleavailable.getCommunicaitonmgmt().equals("yes") ){ %>
                        <li data-theme="pink">
                            <div class="pink"></div>
                            <span><a href="mm.do">Motivation Management</a></span>
                        </li>
                                              <%}}}%>

                      <% if (!( rolename.equals("University-Administrator") || rolename.equals("University-Student")) ){%>
                        <% if ( null != moduleavailable.getTeachingmgmt() ){ %>
                            <% if ( moduleavailable.getTeachingmgmt().equals("yes") ){ %>
                        <li data-theme="purple">
                            <div class="purple"></div>
                            <span><a href="lecture.do">Teaching Management </a></span>
                        </li>
 <%}}}else{%>

                   <li data-theme="purple">
                            <div class="purple"></div>
                            <span><a href="lecture1.do">Lecturer Teaching Management </a></span>
                        </li>
<%}%>
<% if ( null != moduleavailable.getIssueemgmt() ){ %>
    <% if ( moduleavailable.getIssueemgmt().equals("yes") ){ %>
                        <li data-theme="deep-purple">
                            <div class="deep-purple"></div>
                            <span><a href="im.do">Issue Management</a> </span>
                        </li>
                    <%}}%>
              
                        <% if ( null != moduleavailable.getExcursionmgmt() ){ %>
                            <% if ( moduleavailable.getExcursionmgmt().equals("yes") ){ %>
                        <li data-theme="orange">
                            <div class="orange"></div>
                            <span><a href="excursion.do">Excursion Management</a></span>
                        </li>
                        <%}}%>

                        <% if ( null != moduleavailable.getAccommadationmgmt() ){ %>
                            <% if ( moduleavailable.getAccommadationmgmt().equals("yes") ){ %>
                     <li data-theme="deep-orange">
                            <div class="deep-orange"></div>
                            <span><a href="accommodation.do">Accommodation Management</a></span>
                        </li>
                        <%}}%>

                        <% if ( null != moduleavailable.getReceptmgmt() ){ %>
                            <% if ( moduleavailable.getReceptmgmt().equals("yes") ){ %>
                           <li data-theme="brown">
                            <div class="brown"></div>
                            <span><a href="helpdesk.do">Reception Desk Management</a></span>
                        </li>
                        <%}}%>

                        <% if ( null != moduleavailable.getReceptmgmt() ){ %>
                            <% if ( moduleavailable.getReceptmgmt().equals("yes") ){ %>
                        <li data-theme="brown">
                            <div class="brown"></div>
                            <span><a href="security.do">Gate Pass Security Management</a></span>
                        </li>
                        <%}}%>

                        <% if ( null != moduleavailable.getCurriculumgmt() ){ %>
                            <% if ( moduleavailable.getCurriculumgmt().equals("yes") ){ %>
                          <li data-theme="amber">
                                <div class="amber"></div>
                                <span><a href="scheme.do">Curriculum Management</a></span>
                            </li>
                            <%}}%>

        <% if (!( rolename.equals("University-Administrator") || rolename.equals("University-Student")) ){%>
            <% if ( null != moduleavailable.getPickupmgmt() ){ %>
                <% if ( moduleavailable.getPickupmgmt().equals("yes") ){ %>
                          <li data-theme="black">
                            <div class="black"></div>
                            <span><a href="pickup.do">Pickup Management</a></span>
                        </li> 
                        <%}}%>
                        <% if ( null != moduleavailable.getAccountmgmt() ){ %>
                            <% if ( moduleavailable.getAccountmgmt().equals("yes") ){ %>
                        <li data-theme="grey">
                            <div class="grey"></div>
                            <span><a href="payroll.do">Payroll Management</a></span>
                        </li>
                        <%}}%>

                        <% if ( null != moduleavailable.getLevelmgmt() ){ %>
                            <% if ( moduleavailable.getLevelmgmt().equals("yes") ){ %>
                         <li data-theme="purple">
                            <div class="purple"></div>
                            <span><a href="classarm.do">Level Arm Management</a></span>
                        </li>
                        <%}}%>

                        <% if ( null != moduleavailable.getClassmgmt() ){ %>
                            <% if ( moduleavailable.getClassmgmt().equals("yes") ){ %>
                        <li data-theme="cyan">
                            <div class="cyan"></div>
                            <span><a href="account.do" >Account Management</a></span>
                        </li>

<%}}}else{%>
                   <li data-theme="blue">
                            <div class="blue"></div>
                            <span><a href="account.do" >Account Management</a></span>
                        </li>
               
<%}%>

<% if ( null != moduleavailable.getAccountmgmt() ){ %>
    <% if ( moduleavailable.getAccountmgmt().equals("yes") ){ %>
 <li data-theme="blue">
                            <div class="blue"></div>
                            <span><a href="account.do" >Account Management</a></span>
                        </li>
                        <%}}%>

                        <% if ( null != moduleavailable.getCalendermgmt() ){ %>
                            <% if ( moduleavailable.getCalendermgmt().equals("yes") ){ %>
                          <li data-theme="light-green">
                            <div class="light-green"></div>
                            <span><a href="calender.do">Academic Calender Management</a></span>
                        </li>
                        <%}}%>

                        <% if ( null != moduleavailable.getAttendancemgmt() ){ %>
                            <% if ( moduleavailable.getAttendancemgmt().equals("yes") ){ %>
                        <li data-theme="teal">
                            <div class="teal"></div>
                            <span><a href="attendance.do" >Attendance Management</a></span>
                        </li>
                        <%}}%>

                        <% if ( null != moduleavailable.getReportsheetmgmt() ){ %>
                            <% if ( moduleavailable.getReportsheetmgmt().equals("yes") ){ %>
                        <li data-theme="green">
                            <div class="green"></div>
                            <span><a href="report.do" >Report Management</a></span>
                        </li>
                        <%}}%>

                        <% if ( null != moduleavailable.getLeadmgmt() ){ %>
                            <% if ( moduleavailable.getLeadmgmt().equals("yes") ){ %>
                           <li data-theme="indigo">
                            <div class="indigo"></div>
                            <span><a href="cm.do">Contact/Lead Management</a> </span>
                        </li>
                        <!-- li data-theme="lime">
                            <div class="lime"></div>
                            <span>Best Brain Reports</span>
                        </li>
                        <li data-theme="yellow">
                            <div class="yellow"></div>
                            <span>Event Management</span>
                        </li -->
                        <%}}%>
                        <% if ( null != moduleavailable.getCensusmgmt() ){ %>
                            <% if ( moduleavailable.getCensusmgmt().equals("yes") ){ %>
                        <li data-theme="blue-grey">
                            <div class="blue-grey"></div>
                            <span><a href="leave.do">Leave Management</a></span>
                        </li>
                        <%}}%>

                    </ul>
                </div>
                <div role="tabpanel" class="tab-pane fade" id="settings">
                    <div class="demo-settings">
                        <p>GENERAL SETTINGS</p>
                        <ul class="setting-list">
                            <li>
                                <span>Report Panel Usage</span>
                                <div class="switch">
                                    <label><input type="checkbox" checked><span class="lever"></span></label>
                                </div>
                            </li>
                            <li>
                                <span>Email Redirect</span>
                                <div class="switch">
                                    <label><input type="checkbox"><span class="lever"></span></label>
                                </div>
                            </li>
                        </ul>
                        <p>SYSTEM SETTINGS</p>
                        <ul class="setting-list">
                            <li>
                                <span>Notifications</span>
                                <div class="switch">
                                    <label><input type="checkbox" checked><span class="lever"></span></label>
                                </div>
                            </li>
                            <li>
                                <span>Auto Updates</span>
                                <div class="switch">
                                    <label><input type="checkbox" checked><span class="lever"></span></label>
                                </div>
                            </li>
                        </ul>
                        <p>ACCOUNT SETTINGS</p>
                        <ul class="setting-list">
                            <li>
                                <span>Offline</span>
                                <div class="switch">
                                    <label><input type="checkbox"><span class="lever"></span></label>
                                </div>
                            </li>
                            <li>
                                <span>Location Permission</span>
                                <div class="switch">
                                    <label><input type="checkbox" checked><span class="lever"></span></label>
                                </div>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </aside>
        <!-- #END# Right Sidebar -->
    </section>
    <section class="content">
        <div class="container-fluid">
            <div class="block-header">
                <h2>JSS 1-3 CLASS MODULE INTERFACE</h2>
            </div>

               
               
            <div class="row clearfix">
                <!-- Task Info -->
                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                    <div class="card">
                        <div class="header">
                            <h2>Subject Management & Performance Summary</h2>
                            <ul class="header-dropdown m-r--5">
                                <li class="dropdown">
                                    <a href="javascript:void(0);" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">
                                        <i class="material-icons">more_vert</i>
                                    </a>
                                    <ul class="dropdown-menu pull-right">
                                        <li><a href="javascript:void(0);">Action</a></li>

                                    </ul>
                                </li>
                            </ul>
                        </div>
                                                 
                         <div class="body">



                             <html:form action="specifyquestions.do"> 

                                <div class="row clearfix responsive">

                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="email_address_2"><strong>Please Select Subject </strong></label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                          
                                                <html:select styleClass="teamNoticeBox responsive" property="umesubject" styleId="umesubject" onchange="showDiv1()">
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
                                                  <html:option value="Civil">Civic Education</html:option></html:select>
                                           
                                        </div>
                                    </div>
                                </div>
                            <div class="row clearfix responsive" id="year" style="DISPLAY: none">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label responsive"><input type="radio" name="group1" value="Year"  onclick="hide('optiondrop');show('year');return true; " id="y">
                                        <label for="email_address_2">
                                                 <html:hidden property="section" value="JSS" styleId="section" />
                                     <html:hidden property="queryType"  styleId="queryType" value="" />Select Examination Year </label>
                                    </div>
                                    <div class="col-lg-6 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                         

                                    <td><div align="right">Select Examination Year </div></td>
                                    <td><html:select styleClass="teamNoticeBox responsive" property="umeyear" styleId="umeyear">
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
					        <button type="button" class="btn btn-primary m-t-15 waves-effect responsive">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>                                            
                                        </div>
                                    </div>
                                </div></html:form>
                             
                           

    
         <div id="Mathematics" style="DISPLAY:none" class="responsive"> 
									    
            <html:form action ="specifyquestions1.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub1();">
            <div><html:hidden property="section" value="UPE" styleId="section" /> </div>
            <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
           <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
            
     
            <div class="row">
            <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
            <div class="col-sm">
            <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  > 
                                  <% for (; it1.hasNext(); ){    
                                    
                                    Lessons lessonsEquationTO11 = (Lessons)it1.next();
                                    if (lessonsEquationTO11.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsEquationTO11);
                                            String st = lessonsEquationTO11.getLessonTitle();
                                            String id = lessonsEquationTO11.getId().toString();
 
                                    %>
                                              
                                                  <option value="<%=id%>"><%=st%></option>
                                              <%}}%>                                                         
                                              </html:select>        
                                            </div>
                                            </div>
                                            <div class="row">
                                                                                 <div class="col-sm">
                                                                                     <div class="col-sm"><a href="javascript:copySub1();" >
                                                                                         <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                           
                                                                                         </div>
                                                                                 </div>
                                            </div>

     <div  class="responsive">
                    <!-- div id="barchart_material"></div -->
                     </div> 
                  
   
                               <div  class="responsive"><table width="100%" border="0">
                         <div><a href="#" onClick="hide('week2tag1') ;hide('week2tag123456') ;hide('week2tag12345') ;hide('week2tag1234') ;hide('week2tag123') ;hide('week2tag12') ;hide('introductiontag1');hide('introductiontag');show('introductionvideo');return true;""><font color="blue">1. Base System </font> </a><br/>
<a href="#" onClick="hide('week2tag1') ;hide('week2tag123456') ;hide('week2tag12345') ;hide('week2tag1234') ;hide('week2tag123') ;hide('week2tag12') ;hide('introductiontag1');show('introductiontag');hide('introductionvideo');return true;""><font color="blue">2. Law of Indicies </font> </a><br/>
<a href="#" onClick="hide('week2tag1') ;hide('week2tag123456') ;hide('week2tag12345') ;hide('week2tag1234') ;hide('week2tag123') ;hide('week2tag12') ;show('introductiontag1');hide('introductiontag');hide('introductionvideo');return true;""><font color="blue">3. Factorisation </font> </a><br/>
<a href="#" onClick="hide('week2tag1') ;hide('week2tag123456') ;hide('week2tag12345') ;hide('week2tag1234') ;hide('week2tag123') ;show('week2tag12') ;hide('introductiontag1');hide('introductiontag');hide('introductionvideo');return true;""><font color="blue">4. Simultaneous Equation </font> </a><br/>
                                              <a href="#"><font color="blue">5. Mensuration </font> </a><br/>
                                              <a href="#"><font color="blue">6. Geometry </font> </a><br/>
                                              <a href="#"><font color="blue">7. Trigonometry </font> </a><br/>
                                              <a href="#"><font color="blue">8. Similarities </font> </a><br/>
                                            


                         </div>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="introductionvideo" style="DISPLAY:none" class="responsive"></div>
<div id="introductiontag" style="DISPLAY:none" class="responsive"><table width="100%" border="0">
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
<div id="introductiontag1" style="DISPLAY:none" class="responsive"><table width="100%" border="0">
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
<div id="week2tag12" style="DISPLAY:none" class="responsive"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="week2tag1" style="DISPLAY:none" class="responsive"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="week2tag123" style="DISPLAY:none" class="responsive"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="week2tag1234" style="DISPLAY:none" class="responsive"><table width="100%" border="0"> 
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="week2tag12345" style="DISPLAY:none" class="responsive"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="week2tag123456" style="DISPLAY:none" class="responsive"><table width="100%" border="0">
           <tr>
             <td></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
</td><td width="100%"><font color="blue">For Collaboration and Contribution To Class, Kindly Tweet Here.</font> <br/><a class="twitter-timeline" href="https://twitter.com/hremsoft" data-widget-id="622907680483614720">Tweets by @hremsoft</a>
<script>!function(d,s,id){var js,fjs=d.getElementsByTagName(s)[0],p=/^http:/.test(d.location)?'http':'https';if(!d.getElementById(id)){js=d.createElement(s);js.id=id;js.src=p+"://platform.twitter.com/widgets.js";fjs.parentNode.insertBefore(js,fjs);}}(document,"script","twitter-wjs");</script>

</td>        </tr>


                </table></html:form></div></div>

 <div id="English" style="DISPLAY:none" class="responsive"> 
<html:form action ="specifyquestions2.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub2();">

<div><html:hidden property="section" value="UPE" styleId="section" /> </div>
<div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
<div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>


<div class="row">
<div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
<div class="col-sm">
<html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  > 
                                  <% for (; it2.hasNext(); ){    
                                    
                                    Lessons lessons2 = (Lessons)it2.next();
                                    if (lessons2.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons2 );
                                            String st = lessons2.getLessonTitle();
                                            String id = lessons2.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                            </html:select>    
                                            </div>    
                                        </div>
                                        <div class="row">
                                                <div class="col-sm">
                                                 <div class="col-sm"><a href="javascript:copySub2();" >
                                                      <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                       
                                                         </div>
                                                    </div>
                                        </div>
                                        </html:form></div>


<div id="Integrated" style="DISPLAY:none" class="responsive"> 
			<html:form action ="specifyquestions3" method ="Post" enctype="multipart/form-data" onsubmit="return copySub3();">						 

            <div><html:hidden property="section" value="UPE" styleId="section" /> </div>
            <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
            <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
            
            
            <div class="row">
            <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
            <div class="col-sm">
            <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  > 
                                  <% for (; it3.hasNext(); ){    
                                    
                                     Lessons lessonsTO3 = (Lessons)it3.next();
                                    if (lessonsTO3.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation12", lessonsTO3);
                                            String st = lessonsTO3.getLessonTitle();
                                            String id = lessonsTO3.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                              </html:select>        
                                            </div>
                                            </div>
                                            <div class="row">
                                                                                 <div class="col-sm">
                                                                                     <div class="col-sm"><a href="javascript:copySub3();" >
                                                                                         <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                           
                                                                                         </div>
                                                                                 </div>
                                            </div>
                </table></html:form></div>

<div id="Introductory" style="DISPLAY:none" class="responsive"> 
			<html:form action ="specifyquestions4.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub4();">						 

            <div><html:hidden property="section" value="UPE" styleId="section" /> </div>
            <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
            <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
            
            
            <div class="row">
            <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
            <div class="col-sm">
            <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  > 
                                  <% for (; it5.hasNext(); ){    
                                    
                                     Lessons lessonsTO5 = (Lessons)it5.next();
                                    if (lessonsTO5.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation13", lessonsTO5);
                                            String st = lessonsTO5.getLessonTitle();
                                            String id = lessonsTO5.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                              </html:select>        
                                            </div>
                                            </div>
                                            <div class="row">
                                                                                 <div class="col-sm">
                                                                                     <div class="col-sm"><a href="javascript:copySub4();" >
                                                                                         <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                           
                                                                                         </div>
                                                                                 </div>
                                            </div>
                                           </html:form></div>

<div id="SocialStu" style="DISPLAY:none" class="responsive"> 
			<html:form action ="specifyquestions5" method ="Post" enctype="multipart/form-data" onsubmit="return copySub5();">						 

            <div><html:hidden property="section" value="UPE" styleId="section" /> </div>
            <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
            <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
            
            
            <div class="row">
            <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
            <div class="col-sm">
            <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  > 
                                  <% for (; it9.hasNext(); ){    
                                  
                                     Lessons lessonsTO5 = (Lessons)it9.next();
                                    if (lessonsTO5.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation14", lessonsTO5);
                                                String id = "", st="";
                                            st = lessonsTO5.getLessonTitle();
                                             id = lessonsTO5.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                              </html:select>        
                                            </div>
                                            </div>
                                            <div class="row">
                                                                                 <div class="col-sm">
                                                                                     <div class="col-sm"><a href="javascript:copySub5();" >
                                                                                         <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                           
                                                                                         </div> 
                                                                                 </div>
                                            </div> 
                                           </html:form></div>

<div id="Home" style="DISPLAY:none" class="responsive"> 
			<html:form action ="specifyquestions6.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub6();">						 
            <div><html:hidden property="section" value="UPE" styleId="section" /> </div>
            <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
            <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
            
            
            <div class="row">
            <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
            <div class="col-sm">
            <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  > 
                                  <% for (; it6.hasNext(); ){    
                                    
                                     Lessons lessonsTO6 = (Lessons)it6.next();
                                    if (lessonsTO6.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation15", lessonsTO6);
                                            String st = lessonsTO6.getLessonTitle();
                                            String id = lessonsTO6.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                              </html:select>        
                                            </div>
                                            </div>
                                            <div class="row">
                                                                                 <div class="col-sm">
                                                                                     <div class="col-sm"><a href="javascript:copySub6();" >
                                                                                         <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                           
                                                                                         </div> 
                                                                                 </div>
                                            </div> 
                                           </html:form></div>

<div id="Computer" style="DISPLAY:none" class="responsive"> 
		<html:form action ="specifyquestions7.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub7();">							 
        <div><html:hidden property="section" value="UPE" styleId="section" /> </div>
        <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
        <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
        
        
        <div class="row">
        <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
        <div class="col-sm">
        <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  > 
                                  <% for (; it10.hasNext(); ){    
                                    
                                     Lessons lessonsTO9 = (Lessons)it10.next();
                                    if (lessonsTO9.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO9);
                                            String st = lessonsTO9.getLessonTitle();
                                            String id = lessonsTO9.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                              </html:select>        
                                            </div>
                                            </div>
                                            <div class="row">
                                                                                 <div class="col-sm">
                                                                                     <div class="col-sm"><a href="javascript:copySub7();" >
                                                                                         <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                           
                                                                                         </div> 
                                                                                 </div>
                                            </div> 
                                           </html:form></div>

<div id="Agric" style="DISPLAY:none" class="responsive"> 
			<html:form action ="specifyquestions8.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub8();">						 
            <div><html:hidden property="section" value="UPE" styleId="section" /> </div>
            <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
            <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
            
            
            <div class="row">
            <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
            <div class="col-sm">
            <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  > 
                                  <% for (; it4.hasNext(); ){    
                                    
                                     Lessons lessonsTO4 = (Lessons)it4.next();
                                    if (lessonsTO4.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation18", lessonsTO4);
                                            String st = lessonsTO4.getLessonTitle();
                                            String id = lessonsTO4.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                              </html:select>        
                                            </div>
                                            </div>
                                            <div class="row">
                                                                                 <div class="col-sm">
                                                                                     <div class="col-sm"><a href="javascript:copySub8();" >
                                                                                         <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                           
                                                                                         </div> 
                                                                                 </div>
                                            </div> 
                                           </html:form></div>

<div id="Physical" style="DISPLAY:none" class="responsive"> 
		<html:form action ="specifyquestions9.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub9();">							 
        <div><html:hidden property="section" value="UPE" styleId="section" /> </div>
        <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
        <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
        
        
        <div class="row">
        <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
        <div class="col-sm">
        <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  > 
                                  <% for (; it7.hasNext(); ){    
                                    
                                     Lessons lessonsTO16 = (Lessons)it7.next();
                                    if (lessonsTO16.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation16", lessonsTO16);
                                            String st = lessonsTO16.getLessonTitle();
                                            String id = lessonsTO16.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                              </html:select>        
                                            </div>
                                            </div>
                                            <div class="row">
                                                                                 <div class="col-sm">
                                                                                     <div class="col-sm"><a href="javascript:copySub9();" >
                                                                                         <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                           
                                                                                         </div> 
                                                                                 </div>
                                            </div> 
                                           </html:form></div>




<div id="Business" style="DISPLAY:none" class="responsive"> 
		<html:form action ="specifyquestions10.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub10();">							 
        <div><html:hidden property="section" value="UPE" styleId="section" /> </div>
        <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
        <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
        
        
        <div class="row">
        <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
        <div class="col-sm">
        <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  > 
                                  <% for (; it8.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it8.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                              </html:select>        
                                            </div>
                                            </div>
                                            <div class="row">
                                                                                 <div class="col-sm">
                                                                                     <div class="col-sm"><a href="javascript:copySub10();" >
                                                                                         <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                           
                                                                                         </div> 
                                                                                 </div>
                                            </div> 
                                           </html:form></div>



<div id="Civil" style="DISPLAY:none" class="responsive"> 
		<html:form action ="specifyquestions11.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub11();">							 
        <div><html:hidden property="section" value="UPE" styleId="section" /> </div>
        <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
        <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
        
        
        <div class="row">
        <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
        <div class="col-sm">
        <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  > 
                                  <% for (; it11.hasNext(); ){    
                                    
                                     Lessons lessonsTO13 = (Lessons)it11.next();
                                    if (lessonsTO13.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation17", lessonsTO13);
                                            String st = lessonsTO13.getLessonTitle();
                                            String id = lessonsTO13.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                              </html:select>        
                                            </div>
                                            </div>
                                            <div class="row">
                                                                                 <div class="col-sm">
                                                                                     <div class="col-sm"><a href="javascript:copySub11();" >
                                                                                         <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                           
                                                                                         </div> 
                                                                                 </div>
                                            </div> 
                                           </html:form></div>


<html:form action ="sortquestions" method ="Post" enctype="multipart/form-data" onsubmit="return copySub13();"> <tr><td></td><br/><br/>
                                <td width=""> <!-- strong>Please Click Here To Simulate Likely Questions For 2019 Examination</strong --> <html:hidden property="umesubject"  styleId="umesubject3" /><html:hidden property="section" value="JSS" styleId="section" /></td>
                                <td colspan="2"> <!-- a href="javascript:copySub13();" ><button type="button" class="btn btn-primary m-t-15 waves-effect">2019 LIKELY QUESTIONS <i class="material-icons">send</i></button --> </a></td>
                              </tr></html:form>


 
</div>
          </td>
                                <td><div id="topics" style="DISPLAY:none" class="responsive"><table width="100%" border="0" >
          <tr><td><table  style="border-style:dotted;" class="responsive">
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
                                    
                                    Lessons lessonsEquationTO11 = (Lessons)it1.next();
                                    if (lessonsEquationTO11.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsEquationTO11);
                                           

                                    %>
        <tr align="right">
          <td width="50%"  valign="top" class="style16"><div align="left" class="descr" id= "Mathematics"><a href='<%= request.getContextPath() %>/aboutquerynow.do?idd=<%=lessonsEquationTO11.getId()%>' onmouseover="javascript:show('mathsDes');" onmouseout="javascript:hide('mathsDes');"><font color="blue"> <%=lessonsEquationTO11.getLessonTitle()%> </font></a></div></td>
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
    <div id ="engl" style="DISPLAY:none" class="responsive"><table width="100%">
                      <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">English Syllabus Topics </div></td>
			  </tr>
                    	                
                          <% //int number = 0; %>
                              <% for (; it2.hasNext(); ){  
                                    
                                    
                                    Lessons lessonsTO2 = (Lessons)it2.next();
                                    if (lessonsTO2.getTheQuestionFk().size() != 0){

                                    session1.setAttribute("english", lessonsTO2);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "English"><a href='<%= request.getContextPath() %>/aboutquerynow.do?idd=<c:out value="${english.id}"/>' onmouseover="javascript:show('englDes');" onmouseout="javascript:hide('englDes');"><font color="blue"><%=lessonsTO2.getLessonTitle()%></font></a></div></td> 
                   <td width="50%"><div id ="englDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><%=lessonsTO2.getLessonDescription()%></td>
                </tr>
              </table> 
          </div></td> </tr>
                    
                        
                    <%}}%>
                    </table></div>
<div id ="chem" style="DISPLAY:none" class="responsive"><table width="100%">
                   
                    	   <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Integerated Science Syllabus Topics </div></td>
			  </tr>                
                          <% //int number = 0; %>
                              <% for (; it3.hasNext(); ){  
                                    
                                   Lessons lessonsTO3 = (Lessons)it3.next();
                                    if (lessonsTO3.getTheQuestionFk().size() != 0){

                                    session1.setAttribute("chemistry", lessonsTO3);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Chemistry"><a href='<%= request.getContextPath() %>/aboutquerynow.do?idd=<c:out value="${chemistry.id}"/>' onmouseover="javascript:show('chemDes');" onmouseout="javascript:hide('chemDes');"><font color="blue"><%=lessonsTO3.getLessonTitle()%></font></a></div></td> 
                    <td width="50%"><div id ="chemDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><%=lessonsTO3.getLessonDescription()%></td>
                </tr>
              </table> 
          </div></td></tr>
                    
                        
                    <%}}%>
                    </table></div><div id ="phys" style="DISPLAY:none" class="responsive"><table width="100%">
                      <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Agricultural Science Syllabus Topics </div></td>
			  </tr>
                    	                
                          <% //int number = 0; %>
                              <% for (; it4.hasNext(); ){  
                                    
                                     Lessons lessonsTO4 = (Lessons)it4.next();
                                    if (lessonsTO4.getTheQuestionFk().size() != 0){

                                    session1.setAttribute("physics", lessonsTO4);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Physics"><a href='<%= request.getContextPath() %>/aboutquerynow.do?idd=<c:out value="${physics.id}"/>' onmouseover="javascript:show('physDes');" onmouseout="javascript:hide('physDes');"><font color="blue"><c:out value="${physics.lessonTitle}" /></font></a></div></td> 
                      <td width="50%"><div id ="physDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${physics.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td></tr>
                    
                        
                    <%}}%>
                    </table></div><div id ="biol" style="DISPLAY:none" class="responsive"><table width="100%">
                     <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Introductory Technology Syllabus Topics </div></td>
			  </tr>
                    	                
                          <% //int number = 0; %>
                              <% for (; it5.hasNext(); ){  
                                    
                                      Lessons lessonsTO5 = (Lessons)it5.next();
                                    if (lessonsTO5.getTheQuestionFk().size() != 0){

                                    session1.setAttribute("biology", lessonsTO5);
                                 
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Biology"><a href='<%= request.getContextPath() %>/aboutquerynow.do?idd=<c:out value="${biology.id}"/>' onmouseover="javascript:show('biolDes');" onmouseout="javascript:hide('biolDes');"><font color="blue"><c:out value="${biology.lessonTitle}" /></font></a></div></td> 
                      <td width="50%"><div id ="biolDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${biology.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td></tr>
                    
                        
                    <%}}%>
                    </table></div><div id ="geog" style="DISPLAY:none" class="responsive"><table width="100%">
                    <tr align="right" class="dailyCalBodyTime">
              <td colspan="2" ><div align="left" class="breadcrumbs style14 style15">Home Economics Syllabus Topics </div></td>
			  </tr>
                    	                
                          <% //int number = 0; %>
                              <% for (; it6.hasNext(); ){  
                                    
                                     Lessons lessonsTO6= (Lessons)it6.next();
                                    if (lessonsTO6.getTheQuestionFk().size() != 0){

                                    session1.setAttribute("geography", lessonsTO6);
                                   
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Geography"><a href='<%= request.getContextPath() %>/aboutquerynow.do?idd=<c:out value="${geography.id}"/>' onmouseover="javascript:show('geogDes');" onmouseout="javascript:hide('geogDes');"><font color="blue"><c:out value="${geography.lessonTitle}" /></font></a></div></td> 
                      <td width="50%"><div id ="geogDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${geography.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td></tr>
                    
                        
                    <%}}%>
                    </table></div><div id ="hist" style="DISPLAY:none" class="responsive"><table width="100%">
                   
                    	 <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Physcial Education Syllabus Topics </div></td>
			  </tr>                
                          <% //int number = 0; %>
                              <% for (; it7.hasNext(); ){  
                                    
                                     
                                    Lessons lessonsTO7= (Lessons)it7.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){

                                    session1.setAttribute("history", lessonsTO7);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "History"><a href='<%= request.getContextPath() %>/aboutquerynow.do?idd=<c:out value="${history.id}"/>' onmouseover="javascript:show('histDes');" onmouseout="javascript:hide('histDes');"><font color="pink"><c:out value="${history.lessonTitle}" /></font></a></div></td> 
                      <td width="50%"><div id ="histDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${history.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td></tr>
                    
                        
                    <%}}%>
                    </table></div><div id ="bibl" style="DISPLAY:none" class="responsive"><table width="100%">
                  <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Business Studies Syllabus Topics </div></td>
			  </tr>  
                    	                
                          <% //int number = 0; %>
                              <% for (; it8.hasNext(); ){  
                                    
                                    Lessons lessonsTO8 = (Lessons)it8.next();
                                    if (lessonsTO8.getTheQuestionFk().size() != 0){

                                    session1.setAttribute("bible", lessonsTO8);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Bible"><a href='<%= request.getContextPath() %>/aboutquerynow.do?idd=<c:out value="${bible.id}"/>' onmouseover="javascript:show('biblDes');" onmouseout="javascript:hide('biblDes');"><font color="red"><c:out value="${bible.lessonTitle}" /></font></a></div></td> 
                      <td width="50%"><div id ="biblDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${bible.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td></tr>
                    
                        
                    <%}}%>
                    </table></div><div id ="econ" style="DISPLAY:none" class="responsive"><table width="100%">
                   
                    	      <tr align="right" class="dailyCalBodyTime">
              <td colspan="2" ><div align="left" class="breadcrumbs style14 style15">Social Studies Syllabus Topics </div></td>
			  </tr>          
                          <% //int number = 0; %>
                              <% for (; it9.hasNext(); ){  
                                    
                                    Lessons lessonsEconomicsTO = (Lessons)it9.next();
                                    if (lessonsEconomicsTO.getTheQuestionFk().size() != 0){

                                    session1.setAttribute("economics", lessonsEconomicsTO );
                           
                                      System.out.println("the value of collection is "+ lessonsEconomicsTO);

                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Economics"><a href='<%= request.getContextPath() %>/aboutquerynow.do?idd=<c:out value="${economics.id}"/>' onmouseover="javascript:show('econDes');" onmouseout="javascript:hide('econDes');"><font color="blue">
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
                    </table></div><div id ="comm" style="DISPLAY:none" class="responsive"><table width="100%">
                    <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Computer Studies Syllabus Topics </div></td>
			  </tr>
                    	                
                          <% //int number = 0; %>
                              <% for (; it10.hasNext(); ){  
                                    
                                    Lessons lessonsTO11 = (Lessons)it10.next();
                                    if (lessonsTO11.getTheQuestionFk().size() != 0){

                                    session1.setAttribute("commerce1", lessonsTO11);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Literature"><a href='<%= request.getContextPath() %>/aboutquerynow.do?idd=<c:out value="${commerce1.id}"/>' onmouseover="javascript:show('commDes');" onmouseout="javascript:hide('commDes');"><c:out value="${commerce1.lessonTitle}" /></a></div></td> 
                     <td width="50%"><div id ="commDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${commerce1.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td> </tr>
                    
                        
                    <%}}%>
                    </table></div><div id="gove" style="DISPLAY:none" class="responsive"><table width="100%">
                    <tr align="right" class="dailyCalBodyTime">
              <td colspan="2"  ><div align="left" class="breadcrumbs style14 style15">Civil Studies Syllabus Topics </div></td>
			  </tr>
                    	                
                          <% //int number = 0; %>
                              <% for (; it11.hasNext(); ){  
                                    
                                    Lessons lessonsTO13 = (Lessons)it11.next();
                                    if (lessonsTO13.getTheQuestionFk().size() != 0){

                                    session1.setAttribute("government", lessonsTO13);
                                  
                                    %>
                    <tr align="right">
                        <td width="50%" colspan="2" valign="top" class="style16"><div align="left" class="descr" id= "Government"><a href='<%= request.getContextPath() %>/aboutquerynow.do?idd=<c:out value="${government.id}"/>' onmouseover="javascript:show('goveDes');" onmouseout="javascript:hide('goveDes');"><font color="violet"><c:out value="${government.lessonTitle}" /></font></a></div></td> 
                     <td width="50%"><div id ="goveDes" style="DISPLAY:none " align="left">
            <table width="100%" border="0" style="border:thin; border-color:#006600; background-color:#CCCCCC">
                <tr>
                  <td><c:out value="${government.lessonDescription}" /></td>
                </tr>
              </table> 
          </div></td> </tr>
                    
                        
                    <%}}%>
                    </table></div>      
                                                      
                                                      
                                                      
                                        </div>
                                    </div>
                                </div>
                           


                   
                        </div>
                    </div>    <!-- #END# body div -->
</div>
</div>

                <!-- #END# Task Info -->
                           </div>
        </div>
    </section>

    <!-- Jquery Core Js -->





    <script src="<%= request.getContextPath() %>/new/plugins/jquery/jquery.min.js"></script>

    <!-- Bootstrap Core Js -->
    <script src="<%= request.getContextPath() %>/new/plugins/bootstrap/js/bootstrap.js"></script>

    <!-- Select Plugin Js -->
    <script src="<%= request.getContextPath() %>/new/plugins/bootstrap-select/js/bootstrap-select.js"></script>

    <!-- Slimscroll Plugin Js -->
    <script src="<%= request.getContextPath() %>/new/plugins/jquery-slimscroll/jquery.slimscroll.js"></script>

    <!-- Waves Effect Plugin Js -->
    <script src="<%= request.getContextPath() %>/new/plugins/node-waves/waves.js"></script>

    <!-- Jquery CountTo Plugin Js -->
    <script src="<%= request.getContextPath() %>/new/plugins/jquery-countto/jquery.countTo.js"></script>

    <!-- Morris Plugin Js -->
    <script src="<%= request.getContextPath() %>/new/plugins/raphael/raphael.min.js"></script>
    <script src="<%= request.getContextPath() %>/new/plugins/morrisjs/morris.js"></script>


    <!-- Sparkline Chart Plugin Js -->
    <script src="<%= request.getContextPath() %>/new/plugins/jquery-sparkline/jquery.sparkline.js"></script>

    <!-- Custom Js -->
    <script src="<%= request.getContextPath() %>/new/js/admin.js"></script>

<!-- script src="https://cdnjs.cloudflare.com/ajax/libs/slideout/1.0.1/slideout.min.js"></script -->




    <!-- Custom Js -->
    <script src="<%= request.getContextPath() %>/new/js/pages/ui/animations.js"></script>


    <!-- Demo Js -->
    <script src="<%= request.getContextPath() %>/new/js/demo.js"></script>



  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>

</html>

</c:if>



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
