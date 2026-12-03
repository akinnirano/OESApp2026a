<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%> 
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean" %>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<%@ taglib uri="http://struts.apache.org/tags-logic" prefix="logic" %>

<%@ page language="java" %>
<%@ page contentType="text" %>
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
        rolename = userP.getRoleUserFk().getName(); 
    }catch(Exception e){
             e.printStackTrace();
          
           }  
if(null == rolename) {
        rolename = userP.getStateOfOrigin(); 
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
 //   Iterator it29 = null;
//Iterator it30 = null;


Collection allJEng1 = report22.getAllJSSEnglishLanguageLessons();
Collection allJEng2 = report22.getAllJSSEnglishLanguage2Lessons();
Collection allJEng3 = report22.getAllJSSEnglishLanguage3Lessons();

Collection allJBS1 = report22.getAllJSSIntergratedScienceLessons();
Collection allJBS2 = report22.getAllJSSIntergratedScience2Lessons();
Collection allJBS3 = report22.getAllJSSIntergratedScience3Lessons();

Collection allJMt1 = report22.getAllJSSMathematicsLessons();
Collection allJMt2 = report22.getAllJSSMathematics2Lessons();
Collection allJMt3 = report22.getAllJSSMathematics3Lessons();

Collection allJPE1 = report22.getAllJSSPhysicalEducationLessons();
Collection allJPE2 = report22.getAllJSSPhysicalEducation2Lessons();
Collection allJPE3 = report22.getAllJSSPhysicalEducation3Lessons();


Collection allJCE1 = report22.getAllJSSCivilEducationLessons();
Collection allJCE2 = report22.getAllJSSCivilEducation2Lessons();
Collection allJCE3 = report22.getAllJSSCivilEducation3Lessons();


Collection allJCS1 = report22.getAllJSSComputerScienceLessons();
Collection allJCS2 = report22.getAllJSSComputerScience2Lessons();
Collection allJCS3 = report22.getAllJSSComputerScience3Lessons();

Collection allJBT1 = report22.getAllJSSIntroductoryTechLessons();
Collection allJBT2 = report22.getAllJSSIntroductoryTech2Lessons();
Collection allJBT3 = report22.getAllJSSIntroductoryTech3Lessons();

Collection allJSS1 = report22.getAllJSSSocialStudiesLessons();
Collection allJSS2 = report22.getAllJSSSocialStudies2Lessons();
Collection allJSS3 = report22.getAllJSSSocialStudies3Lessons();

Collection allJES1 = report22.getAllJSSHomeEconomicsLessons();
Collection allJES2 = report22.getAllJSSHomeEconomics2Lessons();
Collection allJES3 = report22.getAllJSSHomeEconomics3Lessons();

Collection allJAS1 = report22.getAllJSSAgriculturalScienceLessons();
Collection allJAS2 = report22.getAllJSSAgriculturalScience2Lessons();
Collection allJAS3 = report22.getAllJSSAgriculturalScience3Lessons();

Collection allJBS11 = report22.getAllJSSBusinessStudiesLessons();
Collection allJBS22 = report22.getAllJSSBusinessStudies2Lessons();
Collection allJBS33 = report22.getAllJSSBusinessStudies3Lessons();


 
  

    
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
   //  if (null != allJAS2){
   //          it29 = allJAS2.iterator();
   //    }
  //    if (null != allJAS3){
   //          it30 = allJAS3.iterator();
  //     } 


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
    <script type="text/javascript" src="https://code.jquery.com/jquery-2.1.1.min.js"></script>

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

<style>
    .youtube-player {
        position: relative;
        padding-bottom: 56.23%;
        /* Use 75% for 4:3 videos */
        height: 0;
        overflow: hidden;
        max-width: 100%;
        background: #000;
        margin: 5px;
    }
    
    .youtube-player iframe {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        z-index: 100;
        background: transparent;
    }
    
    .youtube-player img {
        bottom: 0;
        display: block;
        left: 0;
        margin: auto;
        max-width: 100%;
        width: 100%;
        position: absolute;
        right: 0;
        top: 0;
        border: none;
        height: auto;
        cursor: pointer;
        -webkit-transition: .4s all;
        -moz-transition: .4s all;
        transition: .4s all;
    }
    
    .youtube-player img:hover {
        -webkit-filter: brightness(75%);
    }
    
    .youtube-player .play {
        height: 72px;
        width: 72px;
        left: 50%;
        top: 50%;
        margin-left: -36px;
        margin-top: -36px;
        position: absolute;
        background: url("//i.imgur.com/TxzC70f.png") no-repeat;
        cursor: pointer;
    }

</style>
    
    <script type="text/javascript" src="<%= request.getContextPath() %>/common/oesjavascript3.js"></script>

    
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
                <h2>BASIC 4-6 CLASS MODULE INTERFACE</h2>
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
                            <a class="waves-effect waves-light btn modal-trigger white" href="javascript:show('modal3');hide('Pri3');"><font color="orange">Game Room</font></a><br/><br/>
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
    
  </div>  
  <html:form action="specifyquestions.do" >
 <table width="100%" border="0" class="responsive-table card orange-grey lighten-4" >

    <td><a href="javascript:show('Jss1');hide('Jss2');hide('Jss3');"><img src="<%= request.getContextPath() %>/images/jss1.gif"  width="250" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:hide('Jss1');show('Jss2');hide('Jss3');"><img src="<%= request.getContextPath() %>/images/jss2.gif" width="250" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:hide('Jss1');hide('Jss2');show('Jss3');"><img src="<%= request.getContextPath() %>/images/jss3.png" width="250" /></a></td>
  </tr> 
</table>
		       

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
                            </html:form>  		
   
                            <div class="row clearfix">
                                   
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                                  <div id="optiondrop" style="DISPLAY:">
                           

   
   
  
  <div id="English1" style="DISPLAY:none"> 
<html:form action ="specifyquestions2.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub2();">

											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it5.hasNext(); ){    
                                    
                                    Lessons lessons2 = (Lessons)it5.next();
                                    if (lessons2.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons2 );
                                            String st = lessons2.getLessonTitle();
                                            String id = lessons2.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub1();" >
		 			        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
							  
							  
	
 <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior SS 1</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="show('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">1. Letter Writting </font> </a><br/>
						 
 <a href="#" onClick="hide('eng0001') ;show('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">2. Part of Speech </font> </a><br/>

 <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;show('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">3. Adverbials and Tenses </font> </a><br/>

 <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;show('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">4. Active and Passive Verbs</font> </a><br/>

 <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;show('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">5. Introduction to Literature </font> </a><br/>

  <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;show('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">6. Poetry Types and features </font> </a><br/>
                                            
 <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;show('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">   7.   JSS-CUR -English:Writing:  Letter Writing: Features of Informal and Formal Letters   </font></a> <br/>

         
              <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;show('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">      8.      JSS-CUR -English: Grammatical Accuracy: Parts of Speech: Nouns, Verbs and Adjectives </font></a><br/>  
         
             <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;show('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">      9.     JSS-CUR -English: Grammatical Accuracy: Parts of Speech: Adverbs, Conjunctions and Prepositions </font></a><br/>  
         
            <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');show('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">     10.      JSS-CUR -English: Grammatical Accuracy: Adverbials and Tenses</font></a><br/>   
         
              <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');show('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">     11.      JSS-CUR -English: Grammatical Accuracy:Active and Passive Verbs</font></a><br/>   
         
              <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');show('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">     12.      JSS-CUR -English: Literature:Introduction to Literature</font></a><br/>  
         
             <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;show('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">    13.       JSS-CUR -English: Literature:Introduction to Folktales</font></a><br/>   
         
             <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;show('eng00014') ;hide('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">     14.      JSS-CUR -English: Literature:IIntroduction to myths and legends</font></a><br/>   
         
              <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;show('eng00015') ;hide('eng00016') ;hide('eng00017');return true;"><font color="blue">   15.        JSS-CUR -English: Literature :Prose: Types and features</font></a><br/>  
         
           <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;show('eng00016') ;hide('eng00017');return true;"><font color="blue">      16.     JSS-CUR -English: Literature Poetry Types and features</font></a><br/>  
         
             <a href="#" onClick="hide('eng0001') ;hide('eng0002') ;hide('eng0003') ;hide('eng0004') ;hide('eng0005') ;hide('eng0006') ;hide('eng0007') ;hide('eng0008') ;hide('eng0009');hide('eng00010');hide('eng00011');hide('eng00012') ;hide('eng00013') ;hide('eng00014') ;hide('eng00015') ;hide('eng00016') ;show('eng00017');return true;"><font color="blue">    17.       JSS-CUR -English: Literature: Drama: Types and Features</font></a><br/> 

</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td><div id="eng0001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="_8I2Y-i7Qq4" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></div></td>
           </tr>
          
            
         </table></div>
<div id="eng0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="FDbhU8Dhy_k" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td> 
           </tr>
          </table></div>
<div id="eng0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="OWu9duAZs5o" style="width:426px; height: 240px;" ></div>
               </td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
             <tr> 
             <td></td> 
             <td>&nbsp;</td> 
             <td></td>
           </tr>
          

         </table></div>
<div id="eng0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="BlaZS7eUAgo" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="eng0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="2EdMKqOpbJU" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="eng0006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="2EdMKqOpbJU" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>  
           </tr>
         </table></div>
<div id="eng0007" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube-player" data-id="gwqtjZX8Gzg" ></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="nrfvikfqPVg" ></td>
           </tr>
         </table></div>
<div id="eng0008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="CzHotHaXGk0" ></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="eng0009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="rIHWuvB16HQ" ></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 <div id="eng00010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="F03w-vOV-xw" ></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table>
		 </div><div id="eng00011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="JSNyaGA-ek0" ></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="eng00012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Yv7pbdkq3g8" ></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="eng00013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="IeOwyImG-EY" ></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="eng00014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="y0wnvDUsB7Q" ></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="eng00015" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="AsJko91QjgE" ></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="eng00016" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="HuQExU-1SrA" ></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="eng00017" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="AsJko91QjgE" ></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>


</td>        </tr>






                </table></html:form></div>

  	
 <div id="Mathematics1" style="DISPLAY:none"> 
									    
<html:form action ="specifyquestions1.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub1();">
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
                                    
                                    Lessons lessonsEquationTO11 = (Lessons)it11.next();
                                    if (lessonsEquationTO11.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsEquationTO11);
                                            String st = lessonsEquationTO11.getLessonTitle();
                                            String id = lessonsEquationTO11.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                     </html:select></td>
                                      <td width="391" align="left"><a href="#"  onClick="javascript:copySub2();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
  </tr>


                   <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>


 <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Mathematics Classrooms on OES For Junior Secondary  School JSS 1</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="show('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">1.  JSS-CUR -Mathematics: Number And Numeration: Whole Numbers</a><br/>
<a href="#"  onClick="hide('mth001');show('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">2. JSS-CUR -Mathematics: Number And Numeration: LCM </a><br/>


          <a href="#"  onClick="hide('mth001');hide('mth002');show('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">3. JSS-CUR -Mathematics: Number And Numeration:HCF</a><br/>
             			 
			<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');show('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">4. JSS-CUR -Mathematics: Number And Numeration:Counting in Base 2</a><br/>
             
			<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');show('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">5. JSS-CUR -Mathematics: Number And Numeration:Conversion of base 10 numerals to binary numbers</a><br/>
             
	<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');show('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">6. JSS-CUR -Mathematics: Number And Numeration:Fractions</a><br/>
            <a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');show('mth006');show('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">7. JSS-CUR -Mathematics: Basic Operations:Addition and subtraction</a><br/>
         <a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');show('mth007');show('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">8. JSS-CUR -Mathematics: Basic Operations:Addition and subtraction of fractions</a><br/>
      <a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');show('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">9. JSS-CUR -Mathematics: Basic Operations:Multiplications and Divisions of fractions</a><br/>
             
		<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');show('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">10. JSS-CUR -Mathematics: Basic Operations:Estimation</a><br/>
             
<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">11. JSS-CUR -Mathematics: Basic Operations:Approximation</a><br/>
             
		<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">JSS-CUR -Mathematics: Basic Operations:Addition of numbers in base 2 numerals </a><br/>
             
		<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">JSS-CUR -Mathematics: Basic Operations: Subtraction of numbers in base 2 numerals</a><br/>
      <a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">JSS-CUR -Mathematics: Basic Operations: Multiplication of numbers in base 2 numerals</a><br/>
      <a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">JSS-CUR -Mathematics: Algebra Processes: Use of Symbols</a><br/>
             
		<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">JSS-CUR -Mathematics: Algebra Processes: Simplification of algebraic expressions</a><br/>
             
<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">JSS-CUR -Mathematics: Algebra Processes: Simple equations </a><br/>
             
			<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">JSS-CUR -Mathematics: Mensurtion And Geometry: Plain Shapes</a><br/>
             
	<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">JSS-CUR -Mathematics: Mensurtion And Geometry: Three dimensional figures</a><br/>
             
			<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">JSS-CUR -Mathematics: Mensurtion And Geometry: Construction</a><br/>
             
			<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">JSS-CUR -Mathematics: Mensurtion And Geometry: Angles</a><br/>
          <a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">JSS-CUR -Mathematics: Everyday Statistics: Need for statistic</a><br/>
             
<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">JSS-CUR -Mathematics: Everyday Statistics: Data collection</a><br/>

<a href="#"  onClick="hide('mth001');hide('mth002');hide('mth003');hide('mth004');hide('mth005');hide('mth006');hide('mth007');hide('mth008');hide('mth009');hide('mth0010');hide('mth0011');hide('mth0012');hide('mth0013');hide('mth0014');hide('mth0015');hide('mth0016');
hide('mth0017');hide('mth0018');hide('mth0019');hide('mth0020');hide('mth0021');hide('mth0022');hide('mth0023');hide('mth0024');">JSS-CUR -Mathematics: Everyday Statistics:  Data presentation</a><br/>			 
			 

</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="mth001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="T5Qf0qSSJFI" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
 <div id="mth002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="z5vlj06Ex0U" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>         
  <div id="mth003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="rAnhIZPDzlY" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="0qjEkh3P9RE" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="0qjEkh3P9RE" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="kjpTbbFzuE4" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="WICowAtK9U0" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="jXTSbGd6HtU" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="uMTqaEbXQ6k" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth0010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Nl3pQJmF8wg" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth0011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="EyiC6cGjIhg" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth0012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="xBz81ivCQC4" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth0013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="w1wioqYGzSw" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
    <div id="mth0014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="dizMtVGocG8" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth0015" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Tm98lnrlbMA" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth0016" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="1DgDt6gCUKs" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth0017" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="9DxrF6Ttws4" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth0018" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="9Zt0IK7Jmk8" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
   <div id="mth0019" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="qne4ne2HW0w" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth0020" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="nTbVoMR3-YY" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth0021" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="v-9gaPEEWUY" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth0022" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="yxXsPc0bphQE" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
     <div id="mth0023" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="hJ3gKGHhIjE" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>           </tr> 
         </table></div>
  <div id="mth0024" style="display:none"><table width="100%" border="0">
           <tr>
             <td width="34%"><div class="youtube-player" data-id="qKPhtBIsyIY" style="width:426px; height: 240px;" ></div></td>
             <td width="27%">&nbsp;</td>
             <td width="39%"></td>           
           </tr> 
         </table></div>




</td></tr></td>
                       </tr>
      

                </table></html:form></div>
	
				<div id="Chemistry1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions3.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub3();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it8.hasNext(); ){    
                                    
                                     Lessons lessonsTO8 = (Lessons)it8.next();
                                    if (lessonsTO8.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO8);
                                            String st = lessonsTO8.getLessonTitle();
                                            String id = lessonsTO8.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub3();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

	  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
 <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic Science Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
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
  
 <a href="#"  onClick="javascript:hide('basic001');hide('basic002');hide('basic003');hide('basic004');hide('basic005');javascript:hide('basic006');javascript:hide('basic007');javascript:show('basic008');javascript:hide('basic009');">JSS-CUR -Basic Science:You And Energy: Forces  </a><br/>
  
  <a href="#"  onClick="javascript:hide('basic001');hide('basic002');hide('basic003');hide('basic004');hide('basic005');javascript:hide('basic006');javascript:hide('basic007');javascript:hide('basic008');javascript:show('basic009');"> JSS-CUR -Basic Science:Science And Development: Science and development</a><br/>         
  
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="basic001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="ckNyo_WMHF8" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></div></td>
           </tr>
                    </table></div>
<div id="basic002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="V0lQ3ljjl40" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></div></td>
           </tr> 
         </table></div>
<div id="basic003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="_OdNKc2cAMU" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></div></td>
           </tr> 
 
         </table></div>
<div id="basic004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="IqV5L66EP2E" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></div></td>
           </tr> 
 
         </table></div>
<div id="basic005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="STFC6_wzwEE" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></div></td>
           </tr> 
 
         </table></div>
<div id="basic006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="4Z7D6IQDB30" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></div></td>
           </tr> 
 
         </table></div>
<div id="basic007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="F3SEhwWyDGY" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></div></td>
           </tr> 
 
         </table></div>

<div id="basic008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="WwMiB30vh4o" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></div></td>
           </tr> 
 
         </table></div>

<div id="basic009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="fzAqWjQwba0" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>

                </table></html:form></div>
				
				


<div id="Physics1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions4.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub4();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it23.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it23.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub4();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic Technology Classrooms on OES For Junior Secondary School JSS 1</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
        
                       <tr>
                         <td><a href="#"  onClick="javascript:show('btech001');hide('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');">JSS-CUR -Basic Technology:Understanding Basic Technology: Understanding Technology</a><br/>
             
			<a href="#"  onClick="javascript:show('btech001');hide('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');"> JSS-CUR -Basic Technology:Safety: Safety Guidelines </a><br/>
           
		<a href="#"  onClick="javascript:show('btech001');hide('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');">JSS-CUR -Basic Technology:Safety: Workshop Safety </a><br/>
           
		   <a href="#"  onClick="javascript:show('btech001');hide('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');"> JSS-CUR -Basic Technology:Materials And Processing: Properties of Materials </a><br/>
           
		  <a href="#"  onClick="javascript:show('btech001');hide('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');"> JSS-CUR -Basic Technology:Materials And Processing: Building Materials   
          </a><br/>
            
			<a href="#"  onClick="javascript:show('btech001');hide('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');">JSS-CUR -Basic Technology:Drawing Practice: Drawing Instruments and Materials </a><br/>
  
 <a href="#"  onClick="javascript:show('btech001');hide('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');"> JSS-CUR -Basic Technology:Drawing Practice: Board Practice   </a><br/>
  
 <a href="#"  onClick="javascript:show('btech001');hide('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');">JSS-CUR -Basic Technology:Drawing Practice: Freehand Sketching  </a><br/>
  
  <a href="#"  onClick="javascript:show('btech001');hide('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');"> JSS-CUR -Basic Technology:Tools, Machines And Processes: Woodwork Hand Tools  </a><br/>         
  
 <a href="#"  onClick="javascript:show('btech001');hide('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');"> JSS-CUR -Basic Technology:Tools, Machines And Processes: Metal Work Hand Tools </a><br/>         
  
 <a href="#"  onClick="javascript:show('btech001');hide('btech002');hide('btech003');hide('btech004');hide('btech005');javascript:hide('btech006');javascript:hide('btech007');javascript:hide('btech008');javascript:hide('btech009');"> JSS-CUR -Basic Technology:Tools, Machines And Processes: Maintenance of Tools and Machines  </a><br/>         
  







</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="btech001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="HCi8rRfIw-8" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!-- div class="youtube" id="jpk-76h9o2o" ></div--> </td>
           </tr>
                    </table></div>
<div id="btech002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="VRWRmIEHr3A" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
<div id="btech003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="opN-c7hajY" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
<div id="btech004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="BHZALtqAjeM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
<div id="btech005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="GOG06A04p14" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
<div id="btech006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="60UVFr1nuDo" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
<div id="btech007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="8fGckJEx0aQ" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
<div id="btech008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Cbt7zTSei6U" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
<div id="btech009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="ZJVWEVrS39g" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
</td>
        </tr>

                </table></html:form></div>


<div id="Biology1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions5.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub5();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it17.hasNext(); ){    
                                    
                                     Lessons lessonsTO17 = (Lessons)it17.next();
                                    if (lessonsTO17.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO17);
                                            String st = lessonsTO17.getLessonTitle();
                                            String id = lessonsTO17.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub5();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Civic Education Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="javascript:hide('cedu001');hide('cedu002');hide('cedu003');hide('cedu004');hide('cedu005');hide('cedu006');show('cedu007');">JSS-CUR -Civic Education:Our values:National Values</a><br/>
             
	<a href="javascript:hide('cedu001');hide('cedu002');hide('cedu003');hide('cedu004');hide('cedu005');hide('cedu006');show('cedu007');">JSS-CUR -Civic Education:Our values:National Values: Honesty </a><br/>
         <a href="javascript:hide('cedu001');hide('cedu002');hide('cedu003');hide('cedu004');hide('cedu005');hide('cedu006');show('cedu007');">JSS-CUR -Civic Education:Our values:National Values: Cooperation</a><br/>
           <a href="javascript:hide('cedu001');hide('cedu002');hide('cedu003');hide('cedu004');hide('cedu005');hide('cedu006');show('cedu007');">JSS-CUR -Civic Education:Our values:National Values: Self Reliance</a><br/>
         <a href="javascript:hide('cedu001');hide('cedu002');hide('cedu003');hide('cedu004');hide('cedu005');hide('cedu006');show('cedu007');">JSS-CUR -Civic Education:Citizenship: Citizenship</a><br/>
            <a href="javascript:hide('cedu001');hide('cedu002');hide('cedu003');hide('cedu004');hide('cedu005');hide('cedu006');show('cedu007');">JSS-CUR -Civic Education:Citizenship: Rights and Duties of Citizens</a><br/>
          <a href="javascript:hide('cedu001');hide('cedu002');hide('cedu003');hide('cedu004');hide('cedu005');hide('cedu006');show('cedu007');">JSS-CUR -Civic Education:National Consciousness And Identity: Objects for National Consciousness</a><br/>
         </td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="cedu001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="cedu002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

<div id="cedu003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

<div id="cedu004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

<div id="cedu005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

<div id="cedu006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

<div id="cedu007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div></td>
        </tr>
								  
                </table></html:form></div>
				
				
<div id="Economics1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions6" method ="Post" enctype="multipart/form-data" onsubmit="return copySub6();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it20.hasNext(); ){    
                                    
                                     Lessons lessonsTO20 = (Lessons)it20.next();
                                    if (lessonsTO20.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO20);
                                            String st = lessonsTO20.getLessonTitle();
                                            String id = lessonsTO20.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub6();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Information Technology on OES For Junior Secondary School JSS 1</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">

             <tr>
  <td>
  

<a href="#"  onClick="javascript:hide('IT001');hide('IT002');hide('IT003');hide('IT004');hide('IT005');"> JSS-CUR -Information Technology:Basic Computer Operations And Concepts: Historical Development of Computers </a><br/>
				  
				  
  <a href="#"  onClick="javascript:hide('IT001');hide('IT002');hide('IT003');hide('IT004');hide('IT005');">  JSS-CUR -Information Technology:Basic Computer Operations And Concepts: Data Processing </a><br/>
  
  
  <a href="#" onClick="javascript:hide('IT001');hide('IT002');hide('IT003');hide('IT004');hide('IT005');">JSS-CUR -Information Technology:Basic Computer Operations And Concepts: Computer Ethics </a><br/>
  
  
 <a href="#" onClick="javascript:hide('IT001');hide('IT002');hide('IT003');hide('IT004');hide('IT005');">JSS-CUR - Information Technology:Basic Computer Operations And Concepts:Computer Problem Solving Skills </a><br/>
  
  
  <a href="#"  onClick="javascript:hide('IT001');hide('IT002');hide('IT003');hide('IT004');hide('IT005');">JSS-CUR -Information Technology:Basic Knowledge Of Information Technology : Applications of IT in Everyday Life </a><br/>


           
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="IT001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="DwsKeoXOa9I" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
                    </table></div>
<div id="IT002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="S9Pt2OrlyU4" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
<div id="IT003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="ojiv-rRRDNw" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
<div id="IT004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
<div id="IT005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="JG_pea_aqpQ" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr>
 
         </table></div></td>
        </tr>	  
								  
                </table></html:form></div>

<div id="Commerce1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions7.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub7();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it14.hasNext(); ){    
                                    
                                     Lessons lessonsTO14 = (Lessons)it14.next();
                                    if (lessonsTO14.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation14", lessonsTO14);
                                            String st = lessonsTO14.getLessonTitle();
                                            String id = lessonsTO14.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub7();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Physical & Health Education Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:hide('phe001');hide('phe002');hide('phe003');hide('phe004');hide('phe005');hide('phe006');hide('phe007')hide('phe008');">JSS-CUR -Physical and Health Education:Basic Human Movement: Physical Fitness and Body Conditioning Programme </a><br/>
				  
				  
	<a href="#"  onClick="javascript:hide('phe001');hide('phe002');hide('phe003');hide('phe004');hide('phe005');hide('phe006');hide('phe007');hide('phe008');hide('phe009');">JSS-CUR -Physical and Health Education:Basic Human Movement: Recreation, Leisure and Dance Activities </a><br/>
	
	
				  
  <a href="#"  onClick="javascript:hide('phe001');hide('phe002');hide('phe003');hide('phe004');hide('phe005');hide('phe006');hide('phe007');hide('phe008');">JSS-CUR -Physical and Health Education:Athletics (Track and Field)</a><br/>
  
  
<a href="#"  onClick="javascript:hide('phe001');hide('phe002');hide('phe003');hide('phe004');hide('phe005');hide('phe006');hide('phe007');hide('phe008');">JSS-CUR -Physical and Health Education:Ball games - Soccer - Volleyball</a><br/>



  <a href="#"  onClick="javascript:hide('phe001');hide('phe002');hide('phe003');hide('phe004');hide('phe005');hide('phe006');hide('phe007');hide('phe008');">JJSS-CUR -Physical and Health Education:Sports And Games:Contact and Non-Contact Sports</a><br/>
  
  
  
  <a href="#"  onClick="javascript:hide('phe001');hide('phe002');hide('phe003');hide('phe004');hide('phe005');hide('phe006');hide('phe007');hide('phe008');">JSS-CUR -Physical and Health Education:Health Education:Personal, school and community health</a><br/>
  
  
  
  <a href="#"  onClick="javascript:hide('phe001');hide('phe002');hide('phe003');hide('phe004');hide('phe005');hide('phe006');hide('phe007');hide('phe008');">JSS-CUR -Physical and Health Education:Health Education:Food, Nutrition and Health</a><br/>
  
  
  
  <a href="#"  onClick="javascript:hide('phe001');hide('phe002');hide('phe003');hide('phe004');hide('phe005');hide('phe006');hide('phe007');hide('phe008');">JSS-CUR -Physical and Health Education:Health Education:Pathogens, Diseases and their prevention </a><br/>
 </td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="phe001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="R4BNW_tveeo" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
                    </table></div>
<div id="phe002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
<div id="phe003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="7oJjjJka3Po" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
<div id="phe004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="3MPoIsZFBMQ" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
<div id="phe005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="1M-T5yzkeBs" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
<div id="phe006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="rrLne6YVaBQ" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
<div id="phe007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="YimuIdEZSNY" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
<div id="phe008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="XQkYIpCmTDw" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>

</td>
        </tr>
								 
                </table></html:form></div>
				
				
				<div id="History1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions8.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub8();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it26.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it26.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub8();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
	<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Social Studies Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');hide('sos004');hide('sos005');hide('sos006');hide('sos007');hide('sos008');hide('sos009');hide('sos010');">JSS-CUR -Social Studies:History of Nigerian Social Studies Education</a><br/>
				  
				  
	
<a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');hide('sos004');hide('sos005');hide('sos006');hide('sos007');hide('sos008');hide('sos009');hide('sos010');">JSS-CUR -Social Studies:Family As The Basic Unit Of Society:Family as A Primary Social Group</a><br/>

<a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');hide('sos004');hide('sos005');hide('sos006');hide('sos007');hide('sos008');hide('sos009');hide('sos010');">JSS-CUR -Social Studies:Family As The Basic Unit Of Society:The Consequences of Large/Small Family Size</a><br/>

<a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');hide('sos004');hide('sos005');hide('sos006');hide('sos007');hide('sos008');hide('sos009');hide('sos010');">JSS-CUR -Social Studies:Culture And Social Values:Meaning and Characteristics of Culture</a><br/>

<a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');hide('sos004');hide('sos005');hide('sos006');hide('sos007');hide('sos008');hide('sos009');hide('sos010');">JSS-CUR -Social Studies:Culture And Social Values:Similarities and Differences among Cultures in Nigeria</a><br/>

<a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');hide('sos004');hide('sos005');hide('sos006');hide('sos007');hide('sos008');hide('sos009');hide('sos010');">JSS-CUR -Social Studies:Culture And Social Values:Agents and Processes of Socialization</a><br/>

<a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');hide('sos004');hide('sos005');hide('sos006');hide('sos007');hide('sos008');hide('sos009');hide('sos010');"> JSS-CUR -Social Studies:Culture And Social Values:Road Safety Club as an Agent of Socialization</a><br/>

<a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');hide('sos004');hide('sos005');hide('sos006');hide('sos007');hide('sos008');hide('sos009');hide('sos010');">JSS-CUR -Social Studies:Social And Health Issues:Common Social Problems in Nigeria</a><br/>
<a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');hide('sos004');hide('sos005');hide('sos006');hide('sos007');hide('sos008');hide('sos009');hide('sos010');">JSS-CUR -Social Studies:Social And Health Issues:Ways of Solving the Common Social Problems in Nigeria</a><br/>

<a href="#"  onClick="javascript:hide('sos001');hide('sos002');hide('sos003');hide('sos004');hide('sos005');hide('sos006');hide('sos007');hide('sos008');hide('sos009');hide('sos010');">JSS-CUR -Social Studies:Social And Health Issues:Our Roles in Promoting Safety in Our Community</a><br/>
</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="sos001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="sos002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="sos003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div><div id="sos004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div><div id="sos005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div><div id="sos006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div><div id="sos007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

<div id="sos008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="sos009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

<div id="sos0010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
</td>
        </tr>			  
								  
                </table></html:form></div>

		
		
		<div id="Home1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions9.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub9();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it1.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it1.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub9();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
	<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Home Economics Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:hide('hoe001');hide('hoe002');hide('hoe003');hide('hoe004');hide('hoe005');">JSS-CUR -Home Economics: Family Living And Resource Management: Puberty, Adolescence, Sexually Transmitted Infections (STIs), HIV/AIDS and Human Rights</a><br/>
				  
		<a href="#"  onClick="javascript:hide('hoe001');hide('hoe002');hide('hoe003');hide('hoe004');hide('hoe005');">JSS-CUR -Home Economics: Family Living And Resource Management: Family Needs, Goals and Standards</a><br/>
				  
				  <a href="#"  onClick="javascript:hide('hoe001');hide('hoe002');hide('hoe003');hide('hoe004');hide('hoe005');">JSS-CUR -Home Economics: Clothing And Textile: Production of Clothing and Household Articles/Crafts</a><br/>
				  
				  <a href="#"  onClick="javascript:hide('hoe001');hide('hoe002');hide('hoe003');hide('hoe004');hide('hoe005');">JSS-CUR -Home Economics:Home Management: Production of Cleaning Agents, Deodorants and Cosmetics</a><br/>
				  
				  <a href="#"  onClick="javascript:hide('hoe001');hide('hoe002');hide('hoe003');hide('hoe004');hide('hoe005');">JSS-CUR -Home Economics:Food And Nutrition: Healthy Feeding and Eating Practices</a><br/>
				  </td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="hoe001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="hoe002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="hoe003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="hoe004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="hoe005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>	  
								  
								  
                </table></html:form></div>



			<div id="Agric1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions10.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub10();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it4.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it4.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub10();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
	<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Agriculture Science Classrooms on OES For Junior Secondary School JSS 1</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>                   <td colspan="3"><table width="100%" border="0">
                       <tr>
                         <td><a href="#"  onClick="javascript:hide('ags001');hide('ags002');hide('ags003');hide('ags004');hide('ags005');">JSS-CUR -Agriculture:Concept And Medium Of Agricultural Production:Importance and Forms of Agriculture</a><br/>
				  
		<a href="#"  onClick="javascript:hide('ags001');hide('ags002');hide('ags003');hide('ags004');hide('ags005');">JSS-CUR -Agriculture:Concept And Medium Of Agricultural Production:Classes and Uses of Crops</a><br/>
				  
				  <a href="#"  onClick="javascript:hide('ags001');hide('ags002');hide('ags003');hide('ags004');hide('ags005');">JSS-CUR -Agriculture:Concept And Medium Of Agricultural Production:Classes and Uses of Farm Animals</a><br/>
				  
				  <a href="#"  onClick="javascript:hide('ags001');hide('ags002');hide('ags003');hide('ags004');hide('ags005');">JSS-CUR -Agriculture:Concept And Medium Of Agricultural Production:Methods of Weed and Pests Control</a><br/>
				  
				  <a href="#"  onClick="javascript:hide('ags001');hide('ags002');hide('ags003');hide('ags004');hide('ags005');">JSS-CUR -Agriculture:Concept And Medium Of Agricultural Production:Factors of Agricultural Production </a><br/>
				  
		</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="ags001" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="twGev010Zwc" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
                    </table></div>
<div id="ags002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="tI4MCIZJPxs" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
<div id="ags003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="I-EPNYket8o" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
<div id="ags004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="EEzIbNLtWXs" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>
<div id="ags005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="j9m025vBpjU" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr> 
 
         </table></div>

</td>
        </tr>
						  							  
								  
								  						  
								  
			  
								  
								  
                </table></html:form></div>	
				
<div id="Mathematics2" style="DISPLAY:none"> 
			<html:form action ="specifyquestions11.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub11();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it12.hasNext(); ){    
                                    
                                     Lessons lessonsTO12 = (Lessons)it12.next();
                                    if (lessonsTO12.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation12", lessonsTO12);
                                            String st = lessonsTO12.getLessonTitle();
                                            String id = lessonsTO12.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub11();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
				<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Mathematics Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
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
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Algebraic Processes: Graphs
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');"> JSS-CUR - Mathematics:Mensuration And Geometry: Plane figures/ Shapes</a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Mensuration And Geometry: Plane figures/ Shapes
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Mensuration And Geometry:. Bearing</a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Mensuration And Geometry: Construction</a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Everyday Statistics: Data presentation</a><br/>
		<a href="#"  onClick="javascript:hide('setmaths01');hide('setmaths02');hide('setmaths03');hide('setmaths04');hide('setmaths05');hide('setmaths06');hide('setmaths07');hide('setmaths08');hide('setmaths09');hide('setmaths10');hide('setmaths11');hide('setmaths12');hide('setmaths13');hide('setmaths14');hide('setmaths15');">JSS-CUR - Mathematics:Everyday Statistics: Probability</a><br/>
		</td>
                       </tr>
                     </table>
  </td>

    <tr>
         <td colspan="2"><div id="setmaths01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="   Gl-3BrwpawA" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><!--div class="youtube" id="jpk-76h9o2o" ></div--> </td>
           </tr>
                    </table></div>
<div id="setmaths02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="o4GO7w_1qBo" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="setmaths03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id=" mUkRgGFKv2k" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="setmaths04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id=" fd-E18EqSVk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="setmaths05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="sEU5uaf-Tu4" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="setmaths06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="w8htNTIH32g" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="setmaths07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="nLRItl4Bvso" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>

<div id="setmaths08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id=" 0X-bMeIN53I" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="setmaths09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="6CFE60iP2Ug" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="setmaths10" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="B-68wZYvL-Y" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>

<div id="setmaths11" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="D6NrFhLSmiI" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="setmaths12" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="BhfSZCob2kw" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="setmaths13" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="1q2MMOnFQHA" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="setmaths14" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="eGRhCNWcHSk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="setmaths15" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="3ER8OkqBdpE" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>

</td>
        </tr>			  
                </table></html:form></div>
				
				
<div id="English2" style="DISPLAY:none"> 
			<html:form action ="specifyquestions12.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub12();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it6.hasNext(); ){    
                                    
                                     Lessons lessonsTO6 = (Lessons)it6.next();
                                    if (lessonsTO6.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation6", lessonsTO6);
                                            String st = lessonsTO6.getLessonTitle();
                                            String id = lessonsTO6.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub12();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
			<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">English Language Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="pDJ7lqxBBXo" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!-- div class="youtube" id="jpk-76h9o2o" ></div --> </td>
           </tr>
                    </table></div> 
<div id="seteng02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="FDbhU8Dhy_k" style="width:426px; height: 240px;" ></div></td>   
             <td>&nbsp;</td>
             <td> <!-- div class="youtube" id="jpk-76h9o2o" ></div --> </td>
           </tr> 
 
         </table></div>
<div id="seteng03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id=" HIzdoiYM_fA " style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>

<div id="seteng04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id=" yEgNbPZMhaA" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>

<div id="seteng05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id=" p22xjpIruQ4" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>

<div id="seteng06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="  AUCeEa7QS-8" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>

<div id="seteng07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>

<div id="seteng08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="jUbVH20qW0A" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>

<div id="seteng09" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="KnDeFlOiedw" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>

<div id="seteng10" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="ODEYFSx18dA" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>

<div id="seteng11" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id=" bDpW1sHrBaU" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>

<div id="seteng12" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="fb9sgxzOQ3w" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
 


</td>
        </tr>	  
	           </table></html:form></div>



				<div id="Chemistry2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions13.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub13();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic: Basic Tech: </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it9.hasNext(); ){    
                                    
                                     Lessons lessonsTO8 = (Lessons)it9.next();
                                    if (lessonsTO8.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO8);
                                            String st = lessonsTO8.getLessonTitle();
                                            String id = lessonsTO8.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub13();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                              <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic Science Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="6nkLP2zVx5c" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!-- div class="youtube" id="jpk-76h9o2o" ></div -->  </td>
           </tr>
                    </table></div>
<div id="setbasicscience02" style="display:none"><table width="100%" border="0">
           <tr> 
             <td><div class="youtube-player" data-id="mRzxTzKIsp8" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!-- div class="youtube" id="jZhfve_9vPs" ></div --> </td>
           </tr> 
 
         </table></div>
<div id="setbasicscience03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="pDK2p1QbPKQ" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>  <!-- div class="youtube" id="jZhfve_9vPs" ></div --> </td>
           </tr> 
 
         </table></div>
<div id="setbasicscience04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="k4b3oxO0WqE" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!-- div class="youtube" id="jZhfve_9vPs" ></div -->  </td>
           </tr> 
 
         </table></div>
<div id="setbasicscience05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="TnNixMosUIo" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!-- div class="youtube" id="jZhfve_9vPs" ></div --> </td>
           </tr> 
 
         </table></div>
<div id="setbasicscience06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="2WRy1ekd2eU" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!-- div class="youtube" id="jZhfve_9vPs" ></div -->  </td>
           </tr> 
 
         </table></div>

</td>
        </tr>		  
                </table></html:form></div>


			


<div id="Physics2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions14.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub14();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it24.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it24.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub14();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
			 <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="pbasictechnology002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="pbasictechnology003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="pbasictechnology004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="pbasictechnology005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="pbasictechnology006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="pbasictechnology007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="pbasictechnology008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>		  
                </table></html:form></div>	


<div id="Biology2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions15.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub15();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it18.hasNext(); ){    
                                    
                                     Lessons lessonsTO17 = (Lessons)it18.next();
                                    if (lessonsTO17.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO17);
                                            String st = lessonsTO17.getLessonTitle();
                                            String id = lessonsTO17.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub15();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
		<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Civic Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="bsetciviceducation002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation0010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation0011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation0012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="bsetciviceducation0013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>
             
                </table></html:form></div>
				
				<div id="Economics2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions16.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub16();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it21.hasNext(); ){    
                                    
                                     Lessons lessonsTO20 = (Lessons)it21.next();
                                    if (lessonsTO20.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO20);
                                            String st = lessonsTO20.getLessonTitle();
                                            String id = lessonsTO20.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub16();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr><tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Information Technology Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="jsetinformation002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation0010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation0011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jsetinformation0012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>	
							  
                </table></html:form></div>

<div id="Commerce2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions17.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub17();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it27.hasNext(); ){    
                                    
                                     Lessons lessonsTO14 = (Lessons)it27.next();
                                    if (lessonsTO14.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation14", lessonsTO14);
                                            String st = lessonsTO14.getLessonTitle();
                                            String id = lessonsTO14.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub17();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Phyisical and Health Education Classrooms on OES For Junior SS 2</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="cphysicaledu002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cphysicaledu003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cphysicaledu004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cphysicaledu005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cphysicaledu006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cphysicaledu007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>
								  
                </table></html:form></div>

<div id="History2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions18.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub18();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it27.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it27.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub18();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Social Studies Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="hsocials002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="hsocials003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="hsocials004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="hsocials005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="hsocials006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="hsocials007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
</td>
        </tr>
              </table></html:form></div>
				
			
<div id="Home2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions19.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub19();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it2.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it2.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub19();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
	<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Home Economics Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="jhomee002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jhomee003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

<div id="jhomee004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
</td>
        </tr> 
								  
                </table></html:form></div>	
				
				<%-- div id="Agric2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions20.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub20();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it4.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it4.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub20();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                      <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Agriculture Science Classrooms on OES For Junior Secondary School JSS 1 </font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="jagsc002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 

 
<div id="jagsc003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
<div id="jagsc004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
<div id="jagsc005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
<div id="jagsc006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
<div id="jagsc007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 

         </table></div></td>
        </tr>
								  
                </table></html:form></div --%>
				
<div id="Mathematics3" style="DISPLAY:none"> 
			<html:form action ="specifyquestions21.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub21();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it13.hasNext(); ){    
                                    
                                     Lessons lessonsTO13 = (Lessons)it13.next();
                                    if (lessonsTO13.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO13);
                                            String st = lessonsTO13.getLessonTitle();
                                            String id = lessonsTO13.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub21();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
							
                                  </tr>
								  
								  
	<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior Secondary School JSS 3</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="RgklPQ8rbkg" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jpk-76h9o2o" ></div--> </td>
           </tr>
                    </table></div>
<div id="jgeneralmat0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="_e5GEw8BJPA" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id=" hUiox5ZMJb0" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="yT3jh2aZN68" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="JeVSmq1Nrpw" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" ></div--.> </td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat0006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id=" PYrgjMubh-c" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat0007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="AezZPfMWVjE" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat0008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="bAerID24QJ0" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat0009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="MRrOglQbL_Y" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat00010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id=" CdAjCXqyThY" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat00011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="06fih7gWpdc" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat00012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id=" lwweyhC-FnE" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat00013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="MmG6AAZNlq0" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat00014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="_dE1zDbFAbQ " style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="jgeneralmat00015" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="0ZKtsUkrgFQ" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
</td>
        </tr>		  
								  
								  
                </table></html:form></div>
				
<div id="English3" style="DISPLAY:none"> 
			<html:form action ="specifyquestions22.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub22();">						 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it7.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it7.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation7", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub22();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                       <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior Secondary School JSS 3</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="JSNyaGA-ek0" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jpk-76h9o2o" ></div--> </td>
           </tr>
                    </table></div>
<div id="eengjjj0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="sN5H7YTo_IQ" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!--div class="youtube" id="jZhfve_9vPs" ></div--> </td>
           </tr> 
 
         </table></div>
<div id="eengjjj0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id=" s8fqGQXhrrU" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td> <!-- div class="youtube" id="jZhfve_9vPs" ></div --> </td>
           </tr> 
 
         </table></div>
</td>
        </tr>	  							  
					  
                </table></html:form></div>


<div id="Chemistry3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions23.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub23();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it10.hasNext(); ){    
                                    
                                     Lessons lessonsTO8 = (Lessons)it10.next();
                                    if (lessonsTO8.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO8);
                                            String st = lessonsTO8.getLessonTitle();
                                            String id = lessonsTO8.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub23();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic Science Classrooms on OES For Junior Secondary School JSS 3</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="cbasicjjj0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj0006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj0007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj0008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj0009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj00010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj00011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cbasicjjj00012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
</td>
        </tr>		  
                </table></html:form></div>



<div id="Physics3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions24.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub24();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it25.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it25.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub24();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
		<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic Technology Classrooms on OES For Junior Secondary School JSS 3</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
</td>
        </tr>		  
								  
                </table></html:form></div>



<div id="Biology3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions25.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub25();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it19.hasNext(); ){    
                                    
                                     Lessons lessonsTO17 = (Lessons)it19.next();
                                    if (lessonsTO17.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO17);
                                            String st = lessonsTO17.getLessonTitle();
                                            String id = lessonsTO17.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub25();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="bcivejjj0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="bcivejjj0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="bcivejjj0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="bcivejjj0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="bcivejjj0006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="bcivejjj0007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
</td>
        </tr>				  							  
				  
                </table></html:form></div>


							  
								  
				

<div id="Economics3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions26.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub26();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it22.hasNext(); ){    
                                    
                                     Lessons lessonsTO20 = (Lessons)it22.next();
                                    if (lessonsTO20.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO20);
                                            String st = lessonsTO20.getLessonTitle();
                                            String id = lessonsTO20.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub26();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
	<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="einfotechjjj0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="einfotechjjj0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="einfotechjjj0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="einfotechjjj0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="einfotechjjj0006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="einfotechjjj0007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="einfotechjjj0008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>	  
                </table></html:form></div>





<div id="Commerce3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions27.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub27();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it16.hasNext(); ){    
                                    
                                     Lessons lessonsTO14 = (Lessons)it16.next();
                                    if (lessonsTO14.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation14", lessonsTO14);
                                            String st = lessonsTO14.getLessonTitle();
                                            String id = lessonsTO14.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub27();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Physical & Health Education Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="cpejjj0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cpejjj0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cpejjj0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cpejjj0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cpejjj0006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cpejjj0007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cpejjj0008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cpejjj0009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="cpejjj00010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>			  							  							  
	
                </table></html:form> </div>



<div id="History3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions28.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub28();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it28.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it28.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub28();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
	<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>

<div id="jjjsos0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jjjsos0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jjjsos0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jjjsos0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jjjsos0006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jjjsos0007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jjjsos0008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jjjsos0009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jjjsos00010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
</td>
        </tr>			  							  
							  
                </table></html:form></div>



<div id="Home3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions29.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub29();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it3.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it3.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub29();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">English Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="jjjhome0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jjjhome0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

<div id="jjjhome0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

<div id="jjjhome0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

<div id="jjjhome0006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jjjhome0007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>

</td>
        </tr>			  
								  
                </table></html:form></div>



<%-- div id="Agric3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions30.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub30();">							 
											  <table width="808" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
                                  <% for (; it30.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it30.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="#"  onClick="javascript:copySub30();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Agriculture Science Classrooms on OES For Junior Secondary School JSS 2</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jpk-76h9o2o" style="width:426px; height: 240px;" ></div></td>
           </tr>
                    </table></div>
<div id="jjjagric0002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jjjagric0003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jjjagric0004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
<div id="jjjagric0005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><div class="youtube-player" data-id="jZhfve_9vPs" style="width:426px; height: 240px;" ></div></td>
           </tr> 
 
         </table></div>
</td>
        </tr>
								  
                </table></html:form></div --%>
 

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





<script type="text/JavaScript">  
 
  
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
</c:if>