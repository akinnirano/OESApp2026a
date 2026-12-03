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

 

  Collection areaall = report22.getAllCommentOnLessons("OES-");
  

String rolename = "";
try{ 
   if (null != userP.getRoleUserFk()){
        rolename = userP.getRoleUserFk().getName(); 
}
 
 }catch(Exception e){
     e.printStackTrace();
 }

    Iterator it66 = null;
 
   if (null != areaall ){
             it66 = areaall.iterator();
       }
   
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





   Collection allNurseryLang = report22.getAllNurseryLanguageLessons();
   Collection allSensorial = report22.getAllNurserySensorialLessons();
   Collection allTodMath = report22.getAllNurseryMathLessons();
   Collection allToCultural = report22.getAllNurseryCulturalLessons();

Collection allPriEng1 = report22.getAllEnglish1Lessons();
Collection allPriEng2 = report22.getAllEnglish2Lessons();
Collection allPriEng3 = report22.getAllEnglish3Lessons();

Collection allPriBS1 = report22.getAllBasicScience1Lessons();
Collection allPriBS2 = report22.getAllBasicScience2Lessons();
Collection allPriBS3 = report22.getAllBasicScience3Lessons();

Collection allPriMt1 = report22.getAllGeneralMathematics1Lessons();
Collection allPriMt2 = report22.getAllGeneralMathematics2Lessons();
Collection allPriMt3 = report22.getAllGeneralMathematics3Lessons();

Collection allPriPE1 = report22.getAllPRIPhysicalEducation1Lessons();
Collection allPriPE2 = report22.getAllPRIPhysicalEducation2Lessons();
Collection allPriPE3 = report22.getAllPRIPhysicalEducation3Lessons();


Collection allPriCE1 = report22.getAllPRICivilEducation1Lessons();
Collection allPriCE2 = report22.getAllPRICivilEducation2Lessons();
Collection allPriCE3 = report22.getAllPRICivilEducation3Lessons();


Collection allPriCS1 = report22.getAllPRIComputerScience1Lessons();
Collection allPriCS2 = report22.getAllPRIComputerScience2Lessons();
Collection allPriCS3 = report22.getAllPRIComputerScience3Lessons();

Collection allPriBT1 = report22.getAllPRIBasicTech1Lessons();
Collection allPriBT2 = report22.getAllPRIBasicTech2Lessons();
Collection allPriBT3 = report22.getAllPRIBasicTech3Lessons();

Collection allPriSS1 = report22.getAllPRISocialStudies1Lessons();
Collection allPriSS2 = report22.getAllPRISocialStudies2Lessons();
Collection allPriSS3 = report22.getAllPRISocialStudies3Lessons();
  

      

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
if(monthno < 8){
year2 = year1-1;
System.out.println("in the test"+year1+","+year2);
try {
   allLessou1  = report22.getAllHealth(userP.getParentName(), ""+year2+"/"+year1);
   sessionyear = ""+year2+"/"+year1;
}catch(Exception e){
e.printStackTrace();
}

}else{

year2 = year1+1;
System.out.println("in the test"+year1+","+year2);
try {
   allLessou1  = report22.getAllHealth(userP.getParentName(), ""+year1+"/"+year2);
   sessionyear = ""+year1+"/"+year2;

}catch(Exception e){
e.printStackTrace();
}
}


if(monthno >= 8 && monthno <= 12){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teachers")){
term = "term 1";
} else {
term = "Semester 1";
}
}
if(monthno >= 1 && monthno <= 4){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teachers")){
term = "term 2";
}  else {
term = "Semester 2";
}
}

if(monthno >= 5 && monthno <= 7){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teachers")){
term = "term 3";
} else {
term = "Holiday Lecture";
}
}
 Subject role4 = new Subject();

Iterator it34 = null;
Iterator it321 = null;
Iterator it322 = null;
Iterator it323 = null;

Iterator it331 = null;
Iterator it351 = null;
Iterator it352 = null;
Iterator it353 = null;
Iterator it354 = null;
Iterator it355 = null;
Iterator it356 = null;
Iterator it357 = null;
Iterator it358 = null;
Iterator it359 = null;
Iterator it361 = null;
Iterator it362 = null;
Iterator it363 = null;
Iterator it364 = null;
Iterator it365 = null;
Iterator it366 = null;
Iterator it367 = null;
Iterator it368 = null;
Iterator it369 = null;
Iterator it371 = null;
Iterator it372 = null;
Iterator it373 = null;
Iterator it374 = null;
Iterator it375 = null;
Iterator it376 = null;
Iterator it377 = null;
Iterator it378 = null;
Iterator it379 = null;
Collection allLesson4 = new ArrayList();

try {
allLesson4 = report22.getAllQuestionsForSchoolSubject(userP.getParentName());
}catch(Exception e){
e.printStackTrace();
}


   if (null != allLesson4 ){
             it34 = allLesson4.iterator();
             it321 = allLesson4.iterator();
             it322 = allLesson4.iterator();
             it323 = allLesson4.iterator();
             it331 = allLesson4.iterator();
             it351 = allLesson4.iterator();
             it352 = allLesson4.iterator();
             it353 = allLesson4.iterator();
             it354 = allLesson4.iterator();
             it355 = allLesson4.iterator();
             it356 = allLesson4.iterator();
             it357 = allLesson4.iterator();
             it358 = allLesson4.iterator();
             it359 = allLesson4.iterator();
             it361 = allLesson4.iterator();
             it362 = allLesson4.iterator();
             it363 = allLesson4.iterator();
             it364 = allLesson4.iterator();             
it365 = allLesson4.iterator();
             it366 = allLesson4.iterator();             
it367 = allLesson4.iterator();
             it368 = allLesson4.iterator();
             it369 = allLesson4.iterator();
             it371 = allLesson4.iterator();
             it372 = allLesson4.iterator();
             it373 = allLesson4.iterator();
             it374 = allLesson4.iterator();             
it375 = allLesson4.iterator();
             it376 = allLesson4.iterator();             
it377 = allLesson4.iterator();
             it378 = allLesson4.iterator();
             it379 = allLesson4.iterator();

       }


SchoolDetails schDetailPart = new SchoolDetails();
 try{
schDetailPart  = report22.getASchoolLocalGovernment(userP.getParentName());
 }catch(Exception e){
             e.printStackTrace();
          
           }



%>
 



<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge">
    <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
    <title>Primary Module | OES - Application Dashboard</title>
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

    <!-- AdminBSB Themes. You can choose a theme from css/themes instead of get all themes -->
    <link href="<%= request.getContextPath() %>/new/css/themes/all-themes.css" rel="stylesheet" />
    
 <!-- link type="text/css" rel="stylesheet" href="<%= request.getContextPath() %>/common/materialize.min.css"  media="screen,projection"/ -->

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
</head>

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
               
                <a href="dashboard.do"><img src="<%= request.getContextPath() %>/images/logo.png" width="60"  alt="User" /><font color="white">OES - Online Education System</font></a>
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

<%}%>
<% if (rolename.equals("Student") || rolename.equals("Parent") || rolename.equals("University-Student") ){ %>
                            <li><a href="newuserupdates.do"><i class="material-icons">person</i>Update Profile</a></li>
<% }%>
<% if (rolename.equals("Administrator") || rolename.equals("Proprietor")  || rolename.equals("Teacher") || rolename.equals("Lecturer")  || rolename.equals("University-Administrator") ){ %>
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
                <h2>BASIC 1-3 CLASS MODULE INTERFACE (Welcome to Universal Basic Education (UBE) Study Screen for Basic 1 - 3 Module Home . Change Examination Module 
)</h2>
            </div>

               
               
            <div class="row clearfix">
                <!-- Task Info -->
                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                    <div class="card">
                        <div class="header">
                            <h2>SELECT YOUR SUBJECT</h2>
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
                             <a class="waves-effect waves-light btn modal-trigger white" href="javascript:show('modal1');hide('Pri3');"><font color="orange">Game Room</font></a><br/><br/>

<html:form action="specifyquestions.do">
<table width="100%" border="0" class="responsive-table card orange-grey lighten-4" >
  <tr>
 <td><a href="javascript:show('Nur');hide('Pri1');hide('Pri2');hide('Pri3');"><img src="<%= request.getContextPath() %>/images/preschool.gif" width="150" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:show('Pri1');hide('Pri2');hide('Pri3');hide('Nur');"><img src="<%= request.getContextPath() %>/images/grade1.gif"  width="150" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:show('Pri2');hide('Pri1');hide('Pri3');hide('Nur');"><img src="<%= request.getContextPath() %>/images/grade2.gif" width="150" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:show('Pri3');hide('Pri2');hide('Pri1');hide('Nur');"><img src="<%= request.getContextPath() %>/images/grade3.gif" width="150" /></a></td>
  </tr> 
</table>
  
  <div id="Nur" style="DISPLAY:none"> 
      <table width="943"  align="left" style="border:dotted; border-bottom-color:#000099;" class="responsive-table card orange-grey lighten-4"> 

               <tr>
                   <td><a href="javascript:show('Mathematics');hide('English');hide('Chemistry');hide('Physics');">
                         <div class="card">
                        <div class="card-image waves-effect waves-block waves-light">
                         <img src="<%= request.getContextPath() %>/images/mathkk.jpg" width="200" class="activator" />   
                         </div>
                         <div class="card-content">
                           <span class="card-title activator grey-text text-darken-4">Mathematics<i class="material-icons right">more_vert</i></span>
                           <p><a href="#" >                   
                                <html:hidden property="umesubject"  styleId="umesubject" />
                           </a></p>
                        </div>
                    <div class="card-reveal">
                        <span class="card-title grey-text text-darken-4">Course Objective(s)<i class="material-icons right">close</i></span>
                        <p>This is the foundation of Mathematics. Helps with the Identification of Numbers and simple operations.</p>
                    </div> 
                   </a>
                 </td>
                              <td>&nbsp;</td>
    <td><a href="javascript:hide('Mathematics');show('English');hide('Chemistry');hide('Physics');">
            <div class="card-image waves-effect waves-block waves-light">
            <img src="<%= request.getContextPath() %>/images/english.png"  width="200" class="activator" /></div>
          <div class="card-content">
              <span class="card-title activator grey-text text-darken-4"> English<i class="material-icons right">more_vert</i></span>
              <p><a href="#"><html:hidden property="umesubject"  styleId="umesubject" /></a></p>
           </div>
          <div class="card-reveal">
         <span class="card-title grey-text text-darken-4">Course Objective(s)<i class="material-icons right">close</i></span>
         <p>This is the foundation of English. This lesson teaches child on how to identify, pronuouce and read words.</p>
         </div>
            </div>
         </a></td>
<td>&nbsp;</td>

    <td><a href="javascript:hide('Mathematics');hide('English');show('Chemistry');hide('Physics');">
    <div class="card-image waves-effect waves-block waves-light">
        <img src="<%= request.getContextPath() %>/images/sensorial.jpg" width="200" class="activator"/>
     </div>
     <div class="card-content">
      <span class="card-title activator grey-text text-darken-4">Sensorial<i class="material-icons right">more_vert</i></span><a href="#"></a></p>
    </div>
    <div class="card-reveal">
      <span class="card-title grey-text text-darken-4">Course Objective(s)<i class="material-icons right">close</i></span><p>The purpose and aim of Sensorial work is for the child to acquire clear, conscious, information and to be able to then make classifications in his environment.</p>
    </div>
         <html:hidden property="umesubject"  styleId="umesubject" /></a></td>
<td>&nbsp;</td>

    <td><a href="javascript:hide('Mathematics');hide('English');hide('Chemistry');show('Physics');">
    <div class="card-image waves-effect waves-block waves-light">
        <img src="<%= request.getContextPath() %>/images/culture.jpg" width="210"  class="activator"/>
    </div>
    <div class="card-content">
      <span class="card-title activator grey-text text-darken-4"> Science<i class="material-icons right">more_vert</i></span><a href="#"></a></p>
    </div>
    <div class="card-reveal">
      <span class="card-title grey-text text-darken-4">Course Objective(s)<i class="material-icons right">close</i></span>
      <p>The Cultural area of the Montessori classroom covers a variety of subjects. Geography, Science, Botany, Zoology, and History are included. Art and Music are also considered a part of the Cultural Area of the classroom.</p>
    </div>
        <html:hidden property="umesubject"  styleId="umesubject" /></a></td>
  </tr>

 </table></div>
  
   <div id="Pri1" style="DISPLAY:none"> 
       <table width="943"  align="left" style="border:dotted; border-bottom-color:#000099;" class="responsive-table card orange-grey lighten-4"> 
                          <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum Subject </strong></div></td>
                            <td width="501" align="left">
                             <select class="teamNoticeBox" name="umesubject" id="umesubject1" onclick="showClass1()" >
                                                    <option value="none">--Choose a Subject in Primary 1--</option>
                                                 <option value="English1">ENGLISH LANGUAGE</option>
                                                  <option value="Mathematics1">MATHEMATICS</option>
                                                   <option value="Chemistry1">SCIENCE</option>
                                                  <option value="Physics1">FRENCH</option>
                                                  <option value="Biology1">FINE/CULTURAL ART</option>
                                                   <option value="Economics1">COMPUTER STUDIES</option>
                                                  <option value="Commerce1">YORUBA LANGUAGE</option>
                                                  <option value="History1">SOCIAL STUDIES/GEOGRAPHY/ HISTORY</option>
                                                   <option value="CRK1">CHRISTIAN RELIGIOUS KNOWLEGDE</option>
                                                  <option value="CR1">CREATIVE WRITING</option>

                                                  
                            </select></td>
                        </tr> </table></div>
 <div id="Pri2" style="DISPLAY:none">
                        <table width="943"  align="left" style="border:dotted; border-bottom-color:#000099;" class="responsive-table card orange-grey lighten-4">    <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum  Subject </strong></div></td>
                            <td width="501" align="left">    <select class="teamNoticeBox" name="umesubject" id="umesubject4" onclick="showClass2()" >
                                               <option value="">--Choose a Subject in Primary 2--</option>
                                                  <option value="Mathematics2">MATHEMATICS</option>
                                                  <option value="English2">ENGLISH LANGUAGE</option>
                                                   <option value="Chemistry2">SCIENCE</option>
                                                  <option value="Physics2">FRENCH</option>
                                                  <option value="Biology2">FINE/CULTURAL ART</option>
                                                   <option value="Economics2">COMPUTER STUDIES</option>
                                                  <option value="Commerce2">YORUBA LANGUAGE</option>
                                                  <option value="History2">SOCIAL STUDIES/GEOGRAPHY/ HISTORY</option>
                                                   <option value="CRK2">CHRISTIAN RELIGIOUS KNOWLEGDE</option>
                                                  <option value="CR2">CREATIVE WRITING</option>
                                                  
                            </select></td>
                        </tr></table> </div>


	  <div id="Pri3" style="DISPLAY:none" >
                        <table width="943"  align="left" style="border:dotted; border-bottom-color:#000099;" class="responsive-table card orange-grey lighten-4">    <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum Subject </strong></div></td>
                            <td width="501" align="left"><select class="teamNoticeBox" name="umesubject" id="umesubject3" onclick="showClass3()" >
                                                   <option value="none">--Choose a Subject in Primary 3--</option>
                                                 <option value="Mathematics3">MATHEMATICS</option>
                                                  <option value="English3">ENGLISH LANGUAGE</option>
                                                   <option value="Chemistry3">CREATIVE WRITING</option>
                                                  <option value="Physics3">FRENCH</option>
                                                  <option value="Biology3">FINE/CULTURAL ART</option>
                                                   <option value="Economics3">COMPUTER STUDIES</option>
                                                  <option value="Commerce3">PHYSICAL & HEALTH EDUCATION</option>
                                                  <option value="History3">SOCIAL STUDIES/GEOGRAPHY/ HISTORY</option>
                                                   <option value="CRK3">CHRISTIAN RELIGIOUS KNOWLEGDE</option>
                                                  <option value="CR3">CREATIVE WRITING</option>                                                          
                            </select></td>
                        </tr></table> </div>
                    
                           
                             
                          
                             </html:form> 
  
                            
                            <div class="row clearfix">
                                   
                                    <div class="col-lg-8 col-md-8 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                                  <div id="optiondrop" style="DISPLAY:">
                           

     <div id="Mathematics" style="DISPLAY:none"> 
									    
<html:form action ="specifyquestions1.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub1();">
	 <table width="944" class="responsive-table card orange-grey lighten-4">  
                                    
                   <tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />

 
                                    <td><div align="left">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it1.hasNext(); ){    
                                    
                                    Lessons lessonsEquation11 = (Lessons)it1.next();
                                    if (lessonsEquation11.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsEquation11);
                                            String st = lessonsEquation11.getLessonTitle();
                                            String id = lessonsEquation11.getId().toString();
                                            String pri = lessonsEquation11.getLessonDescription().trim();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><a href="<%= request.getContextPath() %>/portlet_action/daboutquerynow?idd=<%=lessonsEquation11.getId()%>" >
					        <img src="<%= request.getContextPath() %>/images/quesbutton1.gif" width="60" /></a><%=st%></html:option>
                                               <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub1();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

                    
</table></td></tr>
 
  <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %>, <%=sessionyear %>, ACADEMIC SCHEME<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it331.hasNext(); ){    
                                     role4 = (Subject)it331.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("NUMBER - WORK")  && role4.getArmClass().startsWith("Nursery2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction?code=<%=role4.getSubjectCode() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>
                            </div>

</table><td></td></tr>

                </table></html:form>   
     </div>


                 <div id="English" style="DISPLAY:none"> 
<html:form action ="specifyquestions2.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub2();">

											   <table width="986" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it2.hasNext(); ){    
                                    
                                    Lessons lessons2 = (Lessons)it2.next();
                                    if (lessons2.getTheQuestionFk().size() != 0 || lessons2.getTheQuestionFk().size() == 0 ){
                                    session1.setAttribute("equation11", lessons2 );
                                            String st = lessons2.getLessonTitle();
                                            String id = lessons2.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                           
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub2();" >
		 			        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                   </tr>
 </table></td></tr> 

 
</table><td></td></tr>

 <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC SCHEME<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it321.hasNext(); ){    
                                     role4 = (Subject)it321.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("LETTER WORK")  && role4.getArmClass().startsWith("Nursery2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction?code=<%=role4.getSubjectCode() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>
                            </div>

                </table></html:form>
                 </div>

  



<div id="Chemistry" style="DISPLAY:none"> 
			<html:form action ="specifyquestions3.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub3();">						 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />
 

                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it3.hasNext(); ){    
                                    
                                     Lessons lessons3 = (Lessons)it3.next();
                                    if (lessons3.getTheQuestionFk().size() != 0){ 
                                    session1.setAttribute("equation11", lessons3);
                                            String st = lessons3.getLessonTitle();
                                            String id = lessons3.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub3();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
</table><td></td></tr>

 <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it322.hasNext(); ){    
                                     role4 = (Subject)it322.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("SENSORIAL")  && role4.getArmClass().startsWith("Nursery2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction?code=<%=role4.getSubjectCode() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>
   </div>
                </table></html:form></div>

<div id="Physics" style="DISPLAY:none"> 
			<html:form action ="specifyquestions4.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub4();">						 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it4.hasNext(); ){    
                                    
                                     Lessons lessons4 = (Lessons)it4.next();
                                    if (lessons4.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons4);
                                            String st = lessons4.getLessonTitle();
                                            String id = lessons4.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub4();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

</table></td></tr>

 <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it323.hasNext(); ){    
                                     role4 = (Subject)it323.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("SCIENCE")  && role4.getArmClass().startsWith("Nursery2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction?code=<%=role4.getSubjectCode() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</table><td></td></tr>




                </table></html:form></div>
 
<div id="Mathematics1" style="DISPLAY:none"> 
			<html:form action ="specifyquestions5.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub5();">						 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic - Primary 1 </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it11.hasNext(); ){    
                                    
                                     Lessons lessons5 = (Lessons)it11.next();
                                    if (lessons5.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons5);
                                            String st = lessons5.getLessonTitle();
                                            String id = lessons5.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub5();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

</table></td></tr>
 
 <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it351.hasNext(); ){    
                                     role4 = (Subject)it351.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("MATHEMATICS")  && role4.getArmClass().startsWith("Primary1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction?code=<%=role4.getSubjectCode() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</table><td></td></tr>


                </table></html:form></div>




<div id="English1" style="DISPLAY:none"> 
			<html:form action ="specifyquestions6.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub6();">						 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it5.hasNext(); ){    
                                    
                                     Lessons lessons5 = (Lessons)it5.next();
                                    if (lessons5.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation5", lessons5);
                                            String st = lessons5.getLessonTitle();
                                            String id = lessons5.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub6();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

</table></td></tr> 

  <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it352.hasNext(); ){    
                                     role4 = (Subject)it352.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("ENGLISH LANGUAGE")  && role4.getArmClass().startsWith("Primary1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction?code=<%=role4.getSubjectCode() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</table><td></td></tr>
                </table></html:form></div>

<div id="Chemistry1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions7.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub7();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it8.hasNext(); ){    
                                    
                                     Lessons lessons8 = (Lessons)it8.next();
                                    if (lessons8.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons8);
                                            String st = lessons8.getLessonTitle();
                                            String id = lessons8.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub7();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
</table></td></tr> 

  <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it353.hasNext(); ){    
                                     role4 = (Subject)it353.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("SCIENCE")  && role4.getArmClass().startsWith("Primary1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction?code=<%=role4.getSubjectCode() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</table><td></td></tr>

                </table></html:form></div>


<div id="Physics1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions8.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub8();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it23.hasNext(); ){    
                                    
                                     Lessons lessons7 = (Lessons)it23.next();
                                    if (lessons7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons7);
                                            String st = lessons7.getLessonTitle();
                                            String id = lessons7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub8();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
</table></td></tr> 
<div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it354.hasNext(); ){    
                                     role4 = (Subject)it354.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("FRENCH")  && role4.getArmClass().startsWith("Primary1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction?code=<%=role4.getSubjectCode() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

 
</table><td></td></tr>       


                </table></html:form></div>

<!--    Civil Education   -->
<div id="Biology1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions9.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub9();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it17.hasNext(); ){    
                                    
                                     Lessons lessons17 = (Lessons)it17.next();
                                    if (lessons17.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons17);
                                            String st = lessons17.getLessonTitle();
                                            String id = lessons17.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub9();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
				
</table></td></tr> 

 <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it355.hasNext(); ){    
                                     role4 = (Subject)it355.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("FINE/CULTURAL ART")  && role4.getArmClass().startsWith("Primary1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction?code=<%=role4.getSubjectCode() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</table><td></td></tr>    
                </table></html:form></div>
				
<!--    Information Technology Education   -->

<div id="Economics1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions10.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub10();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it20.hasNext(); ){    
                                    
                                     Lessons lessons20 = (Lessons)it20.next();
                                    if (lessons20.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons20);
                                            String st = lessons20.getLessonTitle();
                                            String id = lessons20.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub10();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

</table></td></tr>

<div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it356.hasNext(); ){    
                                     role4 = (Subject)it356.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("COMPUTER")  && role4.getArmClass().startsWith("Primary1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction?code=<%=role4.getSubjectCode() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</table><td></td></tr>

                </table></html:form></div>
				
				
				<!--    Physical Education   -->

<div id="Commerce1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions11.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub11();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it14.hasNext(); ){    
                                    
                                     Lessons lessons14 = (Lessons)it14.next();
                                    if (lessons14.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation14", lessons14);
                                            String st = lessons14.getLessonTitle();
                                            String id = lessons14.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub11();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
				</table></td></tr> 

 <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it357.hasNext(); ){    
                                     role4 = (Subject)it357.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("YORUBA LANGUAGE")  && role4.getArmClass().startsWith("Primary1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction?code=<%=role4.getSubjectCode() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</table><td></td></tr> 
                </table></html:form></div>

<!--    Social Studies Education   -->

<div id="History1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions12.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub12();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it26.hasNext(); ){    
                                    
                                     Lessons lessons7 = (Lessons)it26.next();
                                    if (lessons7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation26", lessons7);
                                            String st = lessons7.getLessonTitle();
                                            String id = lessons7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub12();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
</table></td></tr> 
<div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it358.hasNext(); ){    
                                     role4 = (Subject)it358.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("SOCIAL STUDIES/GEOGRAPHY/ HISTORY")  && role4.getArmClass().startsWith("Primary1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction?code=<%=role4.getSubjectCode() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

 
</table><td></td></tr> 
                </table></html:form></div>

<div id="Mathematics2" style="DISPLAY:none"> 
			<html:form action ="specifyquestions13.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub13();">						 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it12.hasNext(); ){    
                                    
                                     Lessons lessons12 = (Lessons)it12.next();
                                    if (lessons12.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation12", lessons12);
                                            String st = lessons12.getLessonTitle();
                                     String id = lessons12.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub13();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

</table></td></tr>
 <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it359.hasNext(); ){    
                                     role4 = (Subject)it359.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("MATHEMATICS")  && role4.getArmClass().startsWith("Primary2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div> </div>

</table><td></td></tr>

                </table></html:form></div>


<div id="English2" style="DISPLAY:none"> 
			<html:form action ="specifyquestions14.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub14();">						 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it6.hasNext(); ){    
                                    
                                     Lessons lessons6 = (Lessons)it6.next();
                                    if (lessons6.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation6", lessons6);
                                            String st = lessons6.getLessonTitle();
                                            String id = lessons6.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub14();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

</table></td></tr> 
<div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it361.hasNext(); ){    
                                     role4 = (Subject)it361.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("ENGLISH LANGUAGE")  && role4.getArmClass().startsWith("Primary2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

 
</table><td></td></tr>
                </table></html:form></div>
				
				<!--    Basic Science 2 Education   -->


<div id="Chemistry2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions15.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub15();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it9.hasNext(); ){    
                                    
                                     Lessons lessons8 = (Lessons)it9.next();
                                    if (lessons8.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons8);
                                            String st = lessons8.getLessonTitle();
                                            String id = lessons8.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub15();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
				
</table></td></tr> 

 <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it362.hasNext(); ){    
                                     role4 = (Subject)it362.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("SCIENCE")  && role4.getArmClass().startsWith("Primary2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</table><td></td></tr>			  
                </table></html:form></div>


<!--    Basic Tech Studies Education  2 -->

<div id="Physics2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions16.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub16();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it24.hasNext(); ){    
                                    
                                     Lessons lessons7 = (Lessons)it24.next();
                                    if (lessons7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons7);
                                            String st = lessons7.getLessonTitle();
                                            String id = lessons7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub16();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
</table></td></tr> 
<div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it363.hasNext(); ){    
                                     role4 = (Subject)it363.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("FRENCH")  && role4.getArmClass().startsWith("Primary2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</table><td></td></tr> 
                </table></html:form></div>


<!--    Civic Studies Education  2 -->

<div id="Biology2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions17.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub17();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it18.hasNext(); ){    
                                    
                                     Lessons lessons17 = (Lessons)it18.next();
                                    if (lessons17.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons17);
                                            String st = lessons17.getLessonTitle();
                                            String id = lessons17.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub17();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
</table><td></td></tr>  
<div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it364.hasNext(); ){    
                                     role4 = (Subject)it364.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("FINE/CULTURAL ART")  && role4.getArmClass().startsWith("Primary2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

                </table></html:form></div>


<!--    Computer Studies Education  2 -->

<div id="Economics2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions18.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub18();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it21.hasNext(); ){    
                                    
                                     Lessons lessons20 = (Lessons)it21.next();
                                    if (lessons20.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons20);
                                            String st = lessons20.getLessonTitle();
                                            String id = lessons20.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub18();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

								  
</table></td></tr>
<div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it365.hasNext(); ){    
                                     role4 = (Subject)it365.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("COMPUTER")  && role4.getArmClass().startsWith("Primary2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>


</table><td></td></tr>

		  
                </table></html:form></div>

<!--    Physical Studies Education  2 -->


<div id="Commerce2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions19.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub19();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it15.hasNext(); ){    
                                    
                                     Lessons lessons14 = (Lessons)it15.next();
                                    if (lessons14.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation14", lessons14);
                                            String st = lessons14.getLessonTitle();
                                            String id = lessons14.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub19();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
	

</table></td></tr> 

 <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it366.hasNext(); ){    
                                     role4 = (Subject)it366.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("YORUBA LANGUAGE")  && role4.getArmClass().startsWith("Primary2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</table><td></td></tr> 									  
                </table></html:form></div>


<div id="History2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions20.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub20();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it27.hasNext(); ){    
                                    
                                     Lessons lessons7 = (Lessons)it27.next();
                                    if (lessons7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation26", lessons7);
                                            String st = lessons7.getLessonTitle();
                                            String id = lessons7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub20();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
</table></td></tr> 

 <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it367.hasNext(); ){    
                                     role4 = (Subject)it367.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("SOCIAL STUDIES/GEOGRAPHY/ HISTORY")  && role4.getArmClass().startsWith("Primary2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</table><td></td></tr> 
                </table></html:form></div>


<div id="Mathematics3" style="DISPLAY:none"> 
			<html:form action ="specifyquestions21.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub21();">						 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it13.hasNext(); ){    
                                    
                                     Lessons lessons13 = (Lessons)it13.next();
                                    if (lessons13.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons13);
                                            String st = lessons13.getLessonTitle();
                                            String id = lessons13.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub21();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

</table></td></tr>
  <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it368.hasNext(); ){    
                                     role4 = (Subject)it368.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("MATHEMATICS")  && role4.getArmClass().startsWith("Primary3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>
 </div>


</table><td></td></tr>
                </table></html:form></div>


<div id="English3" style="DISPLAY:none"> 
			<html:form action ="specifyquestions22.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub22();">						 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it7.hasNext(); ){    
                                    
                                     Lessons lessons7 = (Lessons)it7.next();
                                    if (lessons7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation7", lessons7);
                                            String st = lessons7.getLessonTitle();
                                            String id = lessons7.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub22();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>



</table></td></tr> 

 <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it369.hasNext(); ){    
                                     role4 = (Subject)it369.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("ENGLISH LANGUAGE")  && role4.getArmClass().startsWith("Primary3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</table><td></td></tr>

                </table></html:form></div>






<div id="Chemistry3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions23.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub23();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it10.hasNext(); ){    
                                    
                                     Lessons lessons8 = (Lessons)it10.next();
                                    if (lessons8.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons8);
                                            String st = lessons8.getLessonTitle();
                                            String id = lessons8.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub23();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  				
</table></td></tr> 

 <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it371.hasNext(); ){    
                                     role4 = (Subject)it371.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("CREATIVE WRITING")  && role4.getArmClass().startsWith("Primary3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</table><td></td></tr>			  
                </table></html:form></div>





<div id="Physics3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions24.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub24();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it25.hasNext(); ){    
                                    
                                     Lessons lessons7 = (Lessons)it25.next();
                                    if (lessons7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons7);
                                            String st = lessons7.getLessonTitle();
                                            String id = lessons7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub24();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
</table></td></tr> 
<div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it372.hasNext(); ){    
                                     role4 = (Subject)it372.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("FRENCH")  && role4.getArmClass().startsWith("Primary3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

 
</table><td></td></tr> 

                </table></html:form></div>



<div id="Biology3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions25.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub25();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it19.hasNext(); ){    
                                    
                                     Lessons lessons17 = (Lessons)it19.next();
                                    if (lessons17.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons17);
                                            String st = lessons17.getLessonTitle();
                                            String id = lessons17.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub25();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
</table></td></tr> 
<div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it373.hasNext(); ){    
                                     role4 = (Subject)it373.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("FINE/CULTURAL ART")  && role4.getArmClass().startsWith("Primary3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</table><td></td></tr>  

                </table></html:form></div>

<div id="Economics3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions27.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub27();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it22.hasNext(); ){    
                                    
                                     Lessons lessons20 = (Lessons)it22.next();
                                    if (lessons20.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons20);
                                            String st = lessons20.getLessonTitle();
                                            String id = lessons20.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub27();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
                      
</table></td></tr> 

 <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it374.hasNext(); ){    
                                     role4 = (Subject)it374.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("COMPUTER")  && role4.getArmClass().startsWith("Primary3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</table><td></td></tr> 				  							  
								  				  

                </table></html:form></div>



<div id="Commerce3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions28.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub28();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it16.hasNext(); ){    
                                    
                                     Lessons lessons14 = (Lessons)it16.next();
                                    if (lessons14.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation14", lessons14);
                                            String st = lessons14.getLessonTitle();
                                            String id = lessons14.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub28();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
			
</table></td></tr>
<div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it369.hasNext(); ){    
                                     role4 = (Subject)it369.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("PHYSICAL")  && role4.getArmClass().startsWith("Primary3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</table><td></td></tr>
                </table></html:form></div>



<div id="History3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions29.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub29();">							 
											   <table width="944" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it28.hasNext(); ){    
                                    
                                     Lessons lessons7 = (Lessons)it28.next();
                                    if (lessons7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation26", lessons7);
                                            String st = lessons7.getLessonTitle();
                                            String id = lessons7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub29();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
				
</table></td></tr> 
<div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CALENDAR<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it375.hasNext(); ){    
                                     role4 = (Subject)it375.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("SOCIAL STUDIES/GEOGRAPHY/ HISTORY")  && role4.getArmClass().startsWith("Primary3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

 
</table><td></td></tr> 
                </table></html:form> </div>
          


                                  
                                                      
                                        </div>
                                    </div>
                                </div>
                           


                   
                        </div>
                    </div>    <!-- #END# body div -->
</div>
</div>

                <!-- #END# Task Info -->
                           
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



<script type="text/javascript">

 
 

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


function showClass1(){


var subj = document.getElementById('umesubject1').value;

//alert("subj1 "+subj);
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


  }

function showClass2(){


var subj = document.getElementById('umesubject4').value;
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

 }

function showClass3(){


var subj = document.getElementById('umesubject3').value;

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

 }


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

document.forms[0].action = "specifyquestions.do?method=execute"
document.forms[0].submit();

  return true;
} 


function copySub1() {
                     document.getElementById ("umesubject").value  = 'Mathematics';

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[1].action = "specifyquestions1.do?method=execute"
document.forms[1].submit(); 
return true;
}

function copySub2() {
                   document.getElementById ("umesubject").value  = 'English';


			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[2].action = "specifyquestions2.do?method=execute"
document.forms[2].submit(); 
return true;
}function copySub3() {
                     document.getElementById ("umesubject").value  = 'Sensorial';

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[3].action = "specifyquestions3.do?method=execute"
document.forms[3].submit(); 
return true;
}function copySub4() {
                     document.getElementById ("umesubject").value  = 'Culture';
                     

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[4].action = "specifyquestions4.do?method=execute"
document.forms[4].submit(); 
return true;
}
function copySub5() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[5].action = "specifyquestions5.do?method=execute"
document.forms[5].submit(); 
}
return true;
}function copySub6() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[6].action = "specifyquestions6.do?method=execute"
document.forms[6].submit(); 
}
return true;
}function copySub7() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[7].action = "specifyquestions7.do?method=execute"
document.forms[7].submit(); 
}
return true;
}function copySub8() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[8].action = "specifyquestions8.do?method=execute"
document.forms[8].submit(); 
}
return true;
}function copySub9() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[9].action = "specifyquestions9.do?method=execute"
document.forms[9].submit(); 
}
return true;
}function copySub10() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[10].action = "specifyquestions10.do?method=execute"
document.forms[10].submit(); 
}
return true;
}function copySub11() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[11].action = "specifyquestions11.do?method=execute"
document.forms[11].submit(); 
}
return true;
}function copySub12() {


                      if (document.getElementById ("umesubject1").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject1").value;
                    
document.forms[12].action = "specifyquestions12.do?method=execute"
document.forms[12].submit(); 
}
return true;
}
function copySub13() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[13].action = "specifyquestions13.do?method=execute"
document.forms[13].submit(); 
}return true;
}
function copySub14() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {
                          alert('Please enter the Above'); return false; 


			  document.getElementById ("umesubject3").value= document.getElementById ("umesubject4").value;
                    
document.forms[14].action = "sortquestions.do?method=execute"
document.forms[14].submit(); 
}return true;
}
function copySub15() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[15].action = "specifyquestions15.do?method=execute"
document.forms[15].submit(); 
}return true;
}

function copySub16() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[16].action = "specifyquestions16.do?method=execute"
document.forms[16].submit(); 
}return true;
}

function copySub17() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[17].action = "specifyquestions17.do?method=execute"
document.forms[17].submit(); 
}return true;
}

function copySub18() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[18].action = "specifyquestions18.do?method=execute"
document.forms[18].submit(); 
}return true;
}

function copySub19() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[19].action = "specifyquestions19.do?method=execute"
document.forms[19].submit(); 
}return true;
}
function copySub20() {


                      if (document.getElementById ("umesubject4").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject4").value;
                    
document.forms[20].action = "specifyquestions20.do?method=execute"
document.forms[20].submit(); 
}return true;
}
function copySub21() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[21].action = "specifyquestions21.do?method=execute"
document.forms[21].submit(); 
}return true;
}

function copySub22() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[22].action = "specifyquestions22.do?method=execute"
document.forms[22].submit(); 
}return true;
}

function copySub23() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[23].action = "specifyquestions22.do?method=execute"
document.forms[23].submit(); 
}return true;
}

function copySub24() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[24].action = "specifyquestions22.do?method=execute"
document.forms[24].submit(); 
}return true;
}

function copySub25() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[25].action = "specifyquestions22.do?method=execute"
document.forms[25].submit(); 
}return true;
}

function copySub26() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[26].action = "specifyquestions22.do?method=execute"
document.forms[26].submit(); 
}return true;
}


function copySub27() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[27].action = "specifyquestions22.do?method=execute"
document.forms[27].submit(); 
}return true;
}

function copySub28() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[28].action = "specifyquestions22.do?method=execute"
document.forms[28].submit(); 
}return true;
}



function copySub30() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[29].action = "specifyquestions22.do?method=execute"
document.forms[29].submit(); 
}return true;
}

function copySub30() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[30].action = "specifyquestions22.do?method=execute"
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
            for(var i=0,j=els.size(); i<j; i++)
                if(re.test(els[i].className))a.push(els[i]);
            return a;
        }
        var videos = getElementsByClassName(document.body,"youtube");
    }
    else {
        var videos = document.getElementsByClassName("youtube");
    }

    var nb_videos = videos.size(); 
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

<script>

    /* Light YouTube Embeds by @labnol */
    /* Web: http://labnol.org/?p=27941 */

    document.addEventListener("DOMContentLoaded",
        function() {
            var div, n,
                v = document.getElementsByClassName("youtube-player");
            for (n = 0; n < v.length; n++) {
                div = document.createElement("div");
                div.setAttribute("data-id", v[n].dataset.id);
                div.innerHTML = labnolThumb(v[n].dataset.id);
                div.onclick = labnolIframe;
                v[n].appendChild(div);
            }
        });

    function labnolThumb(id) {
        var thumb = '<img src="https://i.ytimg.com/vi/ID/hqdefault.jpg">',
            play = '<div class="play"></div>';
        return thumb.replace("ID", id) + play;
    }

    function labnolIframe() {
        var iframe = document.createElement("iframe");
        var embed = "https://www.youtube.com/embed/ID?autoplay=1";
        iframe.setAttribute("src", embed.replace("ID", this.dataset.id));
        iframe.setAttribute("frameborder", "0");
        iframe.setAttribute("allowfullscreen", "1");
        this.parentNode.replaceChild(iframe, this);
    }

</script>

