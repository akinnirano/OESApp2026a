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

 



   
%>
    <%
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
<!-- Modal Structure -->
  <div id="modal1" class="modal">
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
    
  </div>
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
      <span class="card-title activator grey-text text-darken-4"> Cultural<i class="material-icons right">more_vert</i></span><a href="#"></a></p>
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
                                                 <option value="English1">English Language</option>
                                                  <option value="Mathematics1">General Mathematics</option>
                                                   <option value="Chemistry1">Basic Science</option>
                                                  <option value="Physics1">Basic Technology</option>
                                                  <option value="Biology1">Civic Education</option>
                                                   <option value="Economics1">Information Technology</option>
                                                  <option value="Commerce1">Physical Education</option>
                                                  <option value="History1">Social Studies</option>
                                                  
                            </select></td>
                        </tr> </table></div>
 <div id="Pri2" style="DISPLAY:none">
                        <table width="943"  align="left" style="border:dotted; border-bottom-color:#000099;" class="responsive-table card orange-grey lighten-4">    <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum  Subject </strong></div></td>
                            <td width="501" align="left">    <select class="teamNoticeBox" name="umesubject" id="umesubject4" onclick="showClass2()" >
                                               <option value="">--Choose a Subject in Primary 2--</option>
                                                  <option value="Mathematics2">General Mathematics</option>
                                                  <option value="English2">English Language</option>
                                                   <option value="Chemistry2">Basic Science</option>
                                                  <option value="Physics2">Basic Technology</option>
                                                  <option value="Biology2">Civic Education</option>
                                                   <option value="Economics2">Information Technology</option>
                                                  <option value="Commerce2">Physical Education</option>
                                                  <option value="History2">Social Studies</option>

                                                  
                            </select></td>
                        </tr></table> </div>


	  <div id="Pri3" style="DISPLAY:none" >
                        <table width="943"  align="left" style="border:dotted; border-bottom-color:#000099;" class="responsive-table card orange-grey lighten-4">    <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum Subject </strong></div></td>
                            <td width="501" align="left"><select class="teamNoticeBox" name="umesubject" id="umesubject3" onclick="showClass3()" >
                                                   <option value="none">--Choose a Subject in Primary 3--</option>
                                                 <option value="Mathematics3">General Mathematics</option>
                                                  <option value="English3">English Language</option>
                                                   <option value="Chemistry3">Basic Science</option>
                                                  <option value="Physics3">Basic Technology</option>
                                                  <option value="Biology3">Civic Education</option>
                                                   <option value="Economics3">Information Technology</option>
                                                  <option value="Commerce3">Physical Education</option>
                                                  <option value="History3">Social Studies</option>
                                                          
                            </select></td>
                        </tr></table> </div>
                    
                           
                             
                          
                             </html:form> 
  
                            
                            <div class="row clearfix">
                                   
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                                  <div id="optiondrop" style="DISPLAY:">
                           

     <div id="Mathematics" style="DISPLAY:none"> 
									    
<html:form action ="specifyquestions1.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub1();">
											  <div class="responsive-table card orange-grey lighten-4">  
                                    
                   <tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />

 
                                    <td><div align="left">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
<br/><div id ="mathsDes" style="DISPLAY:none " align="left" ><div class="youtube-player" data-id="UlJMW-0VuV8" style="width:426px; height: 240px;" ></div></div>
<div id ="dMult1" style="DISPLAY:none " align="left" ><div class="youtube-player" data-id="7kb4FNRozCM" style="width:426px; height: 240px;" ></div><br/><br/>
<div class="youtube-player" data-id="0UNunJOsIFM" style="width:426px; height: 240px;" ></div><br/><br/>
    <div class="youtube-player" data-id="RVYwunbpMHA" style="width:426px; height: 240px;" ></div> </div>
<div id ="dSub1" style="DISPLAY:none " align="left" ><div class="youtube-player" data-id="Y6M89-6106I" style="width:426px; height: 240px;" ></div></div>
<div id ="AddSub" style="DISPLAY:none " align="left" ><div class="youtube-player" data-id="5juto2ze8Lg" style="width:426px; height: 240px;" ></div></div>
<div id ="facp" style="DISPLAY:none " align="left" ><div class="youtube-player" data-id="qq-Ic7iAgPQ" style="width:426px; height: 240px;" ></div></div>
<div id ="add" style="DISPLAY:none " align="left" ><div class="youtube-player" data-id="mAvuom42NyY" style="width:426px; height: 240px;" ></div></div>
 <div id ="div" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="KGMf314LUc0" style="width:426px; height: 240px;" ></div>  </div>
</td> 
</tr></table><td></td></tr>

                </table></html:form>   
     </div>


                 <div id="English" style="DISPLAY:none"> 
<html:form action ="specifyquestions2.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub2();">

											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h2><font color="blue">Nursery/Toddlers Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="dMult11" style="DISPLAY:none " align="left" class="video-container"><div class="youtube-player" data-id="hq3yfQnllfQ" style="width:426px; height: 240px;" ></div></div>
<div id ="dSub11" style="DISPLAY:none " align="left" ><div class="youtube-player" data-id="LVabbIvDcc" style="width:426px; height: 240px;" ></div></div>
<div id ="AddSub1" style="DISPLAY:none " align="left" ><div class="youtube-player" data-id="g0F1hYzX0qc" style="width:426px; height: 240px;" ></div></div>
<div id ="ord1" style="DISPLAY:none " align="left" ><div class="youtube-player" data-id="XUoRQiZqI6E" style="width:426px; height: 240px;" ></div></div>
<div id ="ord12" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="qRVUULcS_xU" style="width:426px; height: 240px;" ></div></div>

<div id ="fac1" style="DISPLAY:none " align="left" ><div class="youtube-player" data-id="q6LSxjSiu3w" style="width:426px; height: 240px;" ></div></div>
<div id ="add1" style="DISPLAY:none " align="left" ><div class="youtube-player" data-id="iRuoRzU0MPE" style="width:426px; height: 240px;" ></div></div>
 <div id ="div1" style="DISPLAY:none " align="left" ><div class="youtube-player" data-id="DBIUeqkbCgI" style="width:426px; height: 240px;" ></div><br/>
<div class="youtube-player" data-id="zAlX1V3lK5s" style="width: 500px; height: 281px;"> </div></div>
<div id ="bpart" style="DISPLAY:none " align="left" ><div class="youtube-player" data-id="ot4mJ_qUNMY" style="width:426px; height: 240px;" ></div></div>
<div id ="owords" style="DISPLAY:none " align="left" ><div class="youtube-player" data-id="ZnKyhFaQxFw" style="width:426px; height: 240px;" ></div></div>
<div id ="ofruitp" style="DISPLAY:none " align="left" ><div class="youtube-player" data-id="QxujWhIOeMc" style="width:426px; height: 240px;" ></div></div>

 </td> 

</tr></table><td></td></tr>



                </table></html:form>
                 </div>

  



<div id="Chemistry" style="DISPLAY:none"> 
			<html:form action ="specifyquestions3.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub3();">						 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />
 

                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h2><font color="blue">Nursery/Toddlers Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="mathsDesSen" style="DISPLAY:none " align="left" class="video-container"><div class="youtube-player" data-id="rukga1_qOuo" style="width:426px; height: 240px;" ></div><br/><br/>
<div class="youtube-player" data-id="rJ-QMgm65Yc" style="width:426px; height: 240px;" ></div></div>
<div id ="dMult1Sen" style="DISPLAY:none " align="left" class="video-container"><div class="youtube-player" data-id="IL4nArNhU-0" style="width:426px; height: 240px;" ></div><br/>
<br/><div class="youtube-player" data-id="7dhn_Siqwxo" style="width:426px; height: 240px;" ></div></div>
<div id ="dfraction1Sen" style="DISPLAY:none " align="left" class="video-container"><div class="youtube-player" data-id="tFoUuFq3vHw" style="width:426px; height: 240px;" ></div></div></td> 
</tr></table><td></td></tr>



                </table></html:form></div>

<div id="Physics" style="DISPLAY:none"> 
			<html:form action ="specifyquestions4.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub4();">						 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h2><font color="blue">Nursery/Toddler Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="mathsDesSN" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="UQthLMdsQak" style="width: 500px; height: 281px;">
<br/><br/><div class="youtube-player" data-id="58y-gljBl3I" style="width: 500px; height: 281px;"><br/>
<br/><div class="youtube-player" data-id="8XXQKi9Pj3I" style="width: 500px; height: 281px;">

</div></div>
<div id ="dMult1SN" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="IL4nArNhU-0" style="width:426px; height: 240px;" ></div></div>
<div id ="dfraction1SN" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="tFoUuFq3vHw" style="width:426px; height: 240px;" ></div>
<div id ="dAnimal1SN" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="y5pSL83c1ck" style="width: 500px; height: 281px;">
<br/><br/><div class="youtube-player" data-id="0rKeFBQexbY" style="width: 500px; height: 281px;">

</div>
<div id ="dPlanet1SN" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="RJ2bQWH6GCM" style="width: 500px; height: 281px;">
<br/><br/><div class="youtube-player" data-id="gdl1qVTKQkU" style="width: 500px; height: 281px;">
<iframe width="500" height="300" src="//www.youtube.com/embed/" frameborder="0" allowfullscreen></iframe>

</div>
<div id ="dOcean1SN" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="z1pxmcE3S8k" style="width: 500px; height: 281px;">
<br/><br/><div class="youtube-player" data-id="Ngnkky9V-Do" style="width:426px; height: 240px;" ></div>

</td> 
</tr></table><td></td></tr>




                </table></html:form></div>
 
<div id="Mathematics1" style="DISPLAY:none"> 
			<html:form action ="specifyquestions5.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub5();">						 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic - Primary 1 </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h2><font color="blue">Basic 1 Mathematics Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="mathsDesPr1" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="e0dJWfQHF8Y" style="width:426px; height: 240px;" ></div>
<br/><br/><div class="youtube-player" data-id="j7WhRMvlQwo" style="width:426px; height: 240px;" ></div>
<br/><br/><div class="youtube-player" data-id="N0_TWQTrJ-k" style="width: 500px; height: 281px;"><%-- iframe width="500" height="300" src="//www.youtube.com/embed/" frameborder="0" allowfullscreen></iframe --%>
<br/><br/><div class="youtube-player" data-id="5W47G-h7myY" style="width: 500px; height: 281px;"><%-- iframe width="500" height="300" src="//www.youtube.com/embed/" frameborder="0" allowfullscreen></iframe --%></div>
<div id ="dfractionPr1" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="z1pxmcE3S8k" style="width:426px; height: 240px;" ></div>
<div id ="dfraction1Pr1" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="z1pxmcE3S8k" style="width:426px; height: 240px;" ></div>
<div id ="dMult1Pr1" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="7kb4FNRozCM" style="width:426px; height: 240px;" ></div><br/><br/><div class="youtube-player" data-id="0UNunJOsIFM" style="width:426px; height: 240px;" ></div><br/><br/> <div class="youtube-player" data-id="RVYwunbpMHA" style="width:426px; height: 240px;" ></div>    </div></td>
<div id ="dSub1Pr1" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="k5etrWdIY6o" style="width:426px; height: 240px;" ></div><br/><br/>
<br/><br/><div class="youtube-player" data-id="_n3KZR1DSEo" style="width:426px; height: 240px;" ></div>
<br/><br/><div class="youtube-player" data-id="HrxZWNu72WI" style="width:426px; height: 240px;" ></div>
</div></td>
<div id ="dAlgebraPr1" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="NybHckSEQBI" style="width:426px; height: 240px;" ></div></div>
<div id ="dStatisticsPr1" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="5C9LBF3b65s" style="width:426px; height: 240px;" ></div></div>

</td> 
</tr></table><td></td></tr>


                </table></html:form></div>




<div id="English1" style="DISPLAY:none"> 
			<html:form action ="specifyquestions6.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub6();">						 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h2><font color="blue">Primary 1 Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="dMult111" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="NzHVmX1pnc8" style="width:426px; height: 240px;" ></div></div></td>
<div id ="dSub111" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="LVabbIvDcc" style="width:426px; height: 240px;" ></div></div></td>
<div id ="AddSub11" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="R-3nQX8EE8o" style="width:426px; height: 240px;" ></div></div></td>
<div id ="ord11" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="XUoRQiZqI6E" style="width:426px; height: 240px;" ></div></div></td>
<div id ="ord121" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="qRVUULcS_xU" style="width:426px; height: 240px;" ></div></div></td>

<div id ="fac11" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="q6LSxjSiu3w" style="width:426px; height: 240px;" ></div></div></td>
<div id ="add11" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="iRuoRzU0MPE" style="width:426px; height: 240px;" ></div></div></td>
 <div id ="div11" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="DBIUeqkbCgI" style="width:426px; height: 240px;" ></div><br/>
<div class="youtube-player" data-id="zAlX1V3lK5s" style="width:426px; height: 240px;" ></div>  </div>
<div id ="bpart1" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ot4mJ_qUNMY" style="width:426px; height: 240px;" ></div></div></td>
<div id ="owords1" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ZnKyhFaQxFw" style="width:426px; height: 240px;" ></div></div></td>
<div id ="ofruit1" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="QxujWhIOeMc" style="width:426px; height: 240px;" ></div></div></td>
<div id ="eshapes1" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="qq-Ic7iAgPQ" style="width:426px; height: 240px;" ></div></div></td>
<div id ="eshapesNoun1" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="c292_2_W-hc" style="width:426px; height: 240px;" ></div>
<br/><br/><div class="youtube-player" data-id="GHWWQKUVqU4" style="width:426px; height: 240px;" ></div>  </div>
</div></td>

 </td> 

</tr></table><td></td></tr>
                </table></html:form></div>

<div id="Chemistry1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions7.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub7();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h2><font color="blue">Primary 1 Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="dMultSci111" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="gY9HG8zUgOE" style="width:426px; height: 240px;" ></div></div></td>
<div id ="dSubSci111" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="p51FiPO2_kQ" style="width:426px; height: 240px;" ></div></div></td>
<div id ="AddSubSci11" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="Z_eApyjB8sM" style="width:426px; height: 240px;" ></div></div></td>
<div id ="ordSci11" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="sW7fxGG9cEM" style="width:426px; height: 240px;" ></div></div></td>
<div id ="ordSci121" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="krKyo6eAk5E" style="width:426px; height: 240px;" ></div></div></td>

 </td> 

</tr></table><td></td></tr>

                </table></html:form></div>


<div id="Physics1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions8.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub8();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h2><font color="blue">Primary 1 Basic Technogy Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="dMultTec111" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ByLXZCP4ixc" style="width:426px; height: 240px;" ></div></div></td>
<div id ="dSubTec111" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div></td>
    </td> 

</tr></table><td></td></tr>       


                </table></html:form></div>

<!--    Civil Education   -->
<div id="Biology1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions9.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub9();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
								  
								  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h2><font color="blue">Primary 1 Civic Education Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="dSubTec111civ" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ByLXZCP4ixc" style="width:426px; height: 240px;" ></div></div></td>
<div id ="dMultTec111civ" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div></td>
<div id ="dMultTec112civ" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div></td>

    </td> 

</tr></table><td></td></tr>    
                </table></html:form></div>
				
<!--    Information Technology Education   -->

<div id="Economics1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions10.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub10();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h2><font color="blue">Basic 1 Information Technology on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="mathsDesPr1c" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="HrbQ6XvtLFo" style="width:426px; height: 240px;" ></div></div>
<div id ="dStatisticsPr1c" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="UlvmhKaOtbM" style="width:426px; height: 240px;" ></div></div>
<div id ="dAlgebraPr1c" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="_bwmLfKXTsY" style="width:426px; height: 240px;" ></div><br/><br/><div class="youtube-player" data-id="0UNunJOsIFM" style="width:426px; height: 240px;" ></div><br/><br/> <div class="youtube-player" data-id="RVYwunbpMHA" style="width:426px; height: 240px;" ></div>     </div></td>
</td> 
</tr></table><td></td></tr>

                </table></html:form></div>
				
				
				<!--    Physical Education   -->

<div id="Commerce1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions11.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub11();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
								  
								  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h3><font color="blue">Primary 1 Physical Education Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="dSubTec111phy" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ByLXZCP4ixc" style="width:426px; height: 240px;" ></div></div></td>
<div id ="dMultTec111phy" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div></td>
<div id ="dMultTec211phy" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div></td>
<div id ="dMultTec311phy" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div></td>
<div id ="dMultTec411phy" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div></td>

    </td> 

</tr></table><td></td></tr> 
                </table></html:form></div>

<!--    Social Studies Education   -->

<div id="History1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions12.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub12();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
								  
								  	  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h3><font color="blue">Primary 1 Physical Education Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="dMultTec111ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ByLXZCP4ixc" style="width:426px; height: 240px;" ></div></div></td>
<div id ="dMultTec211ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div></td>
<div id ="dMultTec311ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div></td>
<div id ="dMultTec411ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div></td>
<div id ="dSubTec111ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div></td>

    </td> 

</tr></table><td></td></tr> 
                </table></html:form></div>

<div id="Mathematics2" style="DISPLAY:none"> 
			<html:form action ="specifyquestions13.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub13();">						 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h3><font color="blue">Basic 2 Mathematics Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="mathsDesPr2" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="e0dJWfQHF8Y" style="width:426px; height: 240px;" ></div><br/><br/><br/><br/></div>
<div id ="dfractionPr2" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="e0dJWfQHF8Y" style="width:426px; height: 240px;" ></div></div>
<div id ="dfraction1Pr2" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="do_IbHId2Os" style="width:426px; height: 240px;" ></div><%-- iframe width="500" height="300" src="//www.youtube.com/embed/do_IbHId2Os" frameborder="0" allowfullscreen></iframe --%></div>
<div id ="dMult1Pr2" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="7kb4FNRozCM" style="width:426px; height: 240px;" ></div><br/><br/><iframe width="500" height="300" src="//www.youtube.com/embed/0UNunJOsIFM" frameborder="0" allowfullscreen></iframe><br/><br/>  <div class="youtube-player" data-id="RVYwunbpMHA" style="width:426px; height: 240px;" ></div>  </div></td>
<div id ="dSub1Pr2" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="k5etrWdIY6o" style="width:426px; height: 240px;" ></div><iframe width="500" height="300" src="//www.youtube.com/embed/k5etrWdIY6o" frameborder="0" allowfullscreen></iframe><br/><br/>
<br/><br/><div class="youtube-player" data-id="_n3KZR1DSEo" style="width:426px; height: 240px;" ></div>
<br/><br/><div class="youtube-player" data-id="HrxZWNu72WI" style="width:426px; height: 240px;" ></div>
<br/><br/><div class="youtube-player" data-id="AAY1bsazcgM" style="width:426px; height: 240px;" ></div>


</div></td>
<div id ="dAlgebraPr2" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="NybHckSEQBI" style="width:426px; height: 240px;" ></div><br/><br/>
<div class="youtube-player" data-id="l3XzepN03KQ" style="width:426px; height: 240px;" ></div>
</div>
<div id ="dStatisticsPr2" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="5C9LBF3b65s" style="width:426px; height: 240px;" ></div></div>

</td> 
</tr></table><td></td></tr>

                </table></html:form></div>


<div id="English2" style="DISPLAY:none"> 
			<html:form action ="specifyquestions14.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub14();">						 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h3><font color="blue">Primary 2 Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="dMult1113" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="NzHVmX1pnc8" style="width:426px; height: 240px;" ></div></div></td>
<div id ="dSub1113" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="LVabbIvDcc" style="width:426px; height: 240px;" ></div></div></td>
<div id ="AddSub113" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="R-3nQX8EE8o" style="width:426px; height: 240px;" ></div></div></td>
<div id ="ord113" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="XUoRQiZqI6E" style="width:426px; height: 240px;" ></div></div></td>
<div id ="ord1213" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="qRVUULcS_xU" style="width:426px; height: 240px;" ></div></div></td>

<div id ="fac113" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="q6LSxjSiu3w" style="width:426px; height: 240px;" ></div></div></td>
<div id ="add113" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="iRuoRzU0MPE" style="width:426px; height: 240px;" ></div></div></td>
 <div id ="div113" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="DBIUeqkbCgI" style="width:426px; height: 240px;" ></div><br/>
<div class="youtube-player" data-id="zAlX1V3lK5s" style="width:426px; height: 240px;" ></div>  </div>
<div id ="bpart13" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ot4mJ_qUNMY" style="width:426px; height: 240px;" ></div></div></td>
<div id ="owords13" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ZnKyhFaQxFw" style="width:426px; height: 240px;" ></div></div></td>
<div id ="ofruit13" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="Z5ZLOCpM4N0" style="width:426px; height: 240px;" ></div></div></td>
<div id ="eshapes13" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="qq-Ic7iAgPQ" style="width:426px; height: 240px;" ></div></div></td>
<div id ="eshapesNoun13" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="c292_2_W-hc" style="width:426px; height: 240px;" ></div>
<br/><br/><div class="youtube-player" data-id="GHWWQKUVqU4" style="width:426px; height: 240px;" ></div>  </div>
</div></td>

 </td> 

</tr></table><td></td></tr>
                </table></html:form></div>
				
				<!--    Basic Science 2 Education   -->


<div id="Chemistry2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions15.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub15();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
				
					<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h3><font color="blue">Primary 2 Basic Science Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="p2dMultSci111" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="gY9HG8zUgOE" style="width:426px; height: 240px;" ></div></div></td>
<div id ="p2dSubSci111" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="p51FiPO2_kQ" style="width:426px; height: 240px;" ></div></div></td>
<div id ="p2AddSubSci11" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="Z_eApyjB8sM" style="width:426px; height: 240px;" ></div></div></td>
<div id ="p2ordSci11" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="sW7fxGG9cEM" style="width:426px; height: 240px;" ></div></div></td>
<div id ="p2ordSci121" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="krKyo6eAk5E" style="width:426px; height: 240px;" ></div></div></td>

 </td> 

</tr></table><td></td></tr>			  
                </table></html:form></div>


<!--    Basic Tech Studies Education  2 -->

<div id="Physics2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions16.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub16();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
								  
								  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h3><font color="blue">Primary 1 Basic Technogy Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="p2dMultTec111" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ByLXZCP4ixc" style="width:426px; height: 240px;" ></div></div>
<div id ="p2dSubTec111" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>
    </td> 

</tr></table><td></td></tr> 
                </table></html:form></div>


<!--    Civic Studies Education  2 -->

<div id="Biology2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions17.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub17();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
								  
								    <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h3><font color="blue">Primary 2 Civic Education Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="p2dMultTec111civ" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ByLXZCP4ixc" style="width:426px; height: 240px;" ></div></div>
<div id ="p2dSubTec111civ" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>
<div id ="p2dMultTec112civ" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>

    </td> 

</tr></table><td></td></tr>  
                </table></html:form></div>


<!--    Computer Studies Education  2 -->

<div id="Economics2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions18.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub18();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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

								  
<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h3><font color="blue">Basic 2 Information Technology on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="p2mathsDesPr1c" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="HrbQ6XvtLFo" style="width:426px; height: 240px;" ></div></div>
<div id ="p2dStatisticsPr1c" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="UlvmhKaOtbM" style="width:426px; height: 240px;" ></div></div>
<div id ="p2dAlgebraPr1c" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="_bwmLfKXTsY" style="width:426px; height: 240px;" ></div><br/><br/><div class="youtube-player" data-id="0UNunJOsIFM" style="width:426px; height: 240px;" ></div><br/><br/> <div class="youtube-player" data-id="RVYwunbpMHA" style="width:426px; height: 240px;" ></div>     </div></td>
</td> 
</tr></table><td></td></tr>

		  
                </table></html:form></div>

<!--    Physical Studies Education  2 -->


<div id="Commerce2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions19.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub19();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
	

				  	  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h3><font color="blue">Primary 2 Health & Physical Education Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="p2d2MultTec111ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ByLXZCP4ixc" style="width:426px; height: 240px;" ></div></div>
<div id ="p2d2MultTec111ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>
<div id ="p2d2MultTec211ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>
<div id ="p2d2MultTec311ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>
<div id ="p2d2MultTec411ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>

    </td> 

</tr></table><td></td></tr> 									  
                </table></html:form></div>


<div id="History2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions20.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub20();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
								  
								    <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h3><font color="blue">Primary 2 Physical Education Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="p2dMultTec111ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ByLXZCP4ixc" style="width:426px; height: 240px;" ></div></div>
<div id ="p2dMultTec211ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>
<div id ="p2dMultTec311ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>
<div id ="p2dMultTec411ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>
<div id ="p2dSubTec111ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>

    </td> 

</tr></table><td></td></tr> 
                </table></html:form></div>


<div id="Mathematics3" style="DISPLAY:none"> 
			<html:form action ="specifyquestions21.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub21();">						 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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

<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h2><font color="blue">Basic 3 Mathematics Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="mathsDesPr3" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="e0dJWfQHF8Y" style="width:426px; height: 240px;" ></div> <br/><br/><div class="youtube-player" data-id="j7WhRMvlQwo" style="width:426px; height: 240px;" ></div><br/><br/><div class="youtube-player" data-id="5W47G-h7myY" style="width:426px; height: 240px;" ></div></div>
<div id ="dfractionPr3" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="IwW0GJWKH98" style="width:426px; height: 240px;" ></div> </div>
<div id ="dfraction1Pr3" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="do_IbHId2Os" style="width:426px; height: 240px;" ></div></div>
<div id ="dMult1Pr3" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="7kb4FNRozCM" style="width:426px; height: 240px;" ></div> <br/><br/><div class="youtube-player" data-id="0UNunJOsIFM" style="width:426px; height: 240px;" ></div><br/><br/> <div class="youtube-player" data-id="RVYwunbpMHA" style="width:426px; height: 240px;" ></div>    </div></td>
<div id ="dSub1Pr3" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="k5etrWdIY6o" style="width:426px; height: 240px;" ></div>
<br/><br/>
<br/><br/><div class="youtube-player" data-id="_n3KZR1DSEo" style="width:426px; height: 240px;" ></div> 
<br/><br/><div class="youtube-player" data-id="AAY1bsazcgM" style="width:426px; height: 240px;" ></div></div></td>
<div id ="dAlgebraPr3" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="NybHckSEQBI" style="width:426px; height: 240px;" ></div> <br/><br/>
<div class="youtube-player" data-id="l3XzepN03KQ" style="width:426px; height: 240px;" ></div> <br/><br/>
<div class="youtube-player" data-id="LDIiYKYvvdA" style="width:426px; height: 240px;" ></div> 
</div>
<div id ="dStatisticsPr3" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="5C9LBF3b65s" style="width:426px; height: 240px;" ></div> </div>

</td> 
</tr></table><td></td></tr>
                </table></html:form></div>


<div id="English3" style="DISPLAY:none"> 
			<html:form action ="specifyquestions22.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub22();">						 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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



<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h2><font color="blue">Primary 3 Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<div id ="p3dSub1113" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="LVabbIvDcc" style="width:426px; height: 240px;" ></div></div></td>
<div id ="p3AddSub113" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="R-3nQX8EE8o" style="width:426px; height: 240px;" ></div></div></td>
<div id ="p3ord113" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="XUoRQiZqI6E" style="width:426px; height: 240px;" ></div></div></td>
<div id ="p3ord1213" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="qRVUULcS_xU" style="width:426px; height: 240px;" ></div></div></td>

<div id ="p3owords13" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ZnKyhFaQxFw" style="width:426px; height: 240px;" ></div></div></td>
<div id ="p3ofruit13" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="Z5ZLOCpM4N0" style="width:426px; height: 240px;" ></div></div></td>
<div id ="p3eshapesNoun13" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="c292_2_W-hc" style="width:426px; height: 240px;" ></div>
<br/><br/><div class="youtube-player" data-id="GHWWQKUVqU4" style="width:426px; height: 240px;" ></div>  </div>
</div></td>

 </td> 

</tr></table><td></td></tr>

                </table></html:form></div>






<div id="Chemistry3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions23.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub23();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
								  
								  				
					<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h2><font color="blue">Primary 3 Basic Science Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="p3dMultSci111" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="gY9HG8zUgOE" style="width:426px; height: 240px;" ></div></div></td>
<div id ="p3dSubSci111" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="p51FiPO2_kQ" style="width:426px; height: 240px;" ></div></div></td>
<div id ="p3AddSubSci11" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="Z_eApyjB8sM" style="width:426px; height: 240px;" ></div></div></td>
<div id ="p3ordSci11" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="sW7fxGG9cEM" style="width:426px; height: 240px;" ></div></div></td>
<div id ="p3ordSci121" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="krKyo6eAk5E" style="width:426px; height: 240px;" ></div></div></td>

 </td> 

</tr></table><td></td></tr>			  
                </table></html:form></div>





<div id="Physics3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions24.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub24();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
								  
								    
								  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h2><font color="blue">Primary 3 Basic Technogy Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="p2dMultTec111" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ByLXZCP4ixc" style="width:426px; height: 240px;" ></div></div></td>
<div id ="p2dSubTec111" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div></td>
    </td> 

</tr></table><td></td></tr> 

                </table></html:form></div>



<div id="Biology3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions25.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub25();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
								  
								  
								    <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h2><font color="blue">Primary 2 Civic Education Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="p3dMultTec111civ" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ByLXZCP4ixc" style="width:426px; height: 240px;" ></div></div>
<div id ="p3dSubTec111civ" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>
<div id ="p3dSubTec112civ" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>

    </td> 

</tr></table><td></td></tr>  

                </table></html:form></div>

<div id="Economics3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions27.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub27();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
	<tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h3><font color="blue">Primary 3 Physical Education Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="p3dMultTec111ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ByLXZCP4ixc" style="width:426px; height: 240px;" ></div></div>
<div id ="p3dSubTec111ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>
<div id ="p3dSubTec211ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>
<div id ="p3dSubTec311ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>
<div id ="p3dSubTec411ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>

    </td> 

</tr></table><td></td></tr> 				  							  
								  				  

                </table></html:form></div>



<div id="Commerce3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions28.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub28();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
								  
								  <tr><td colspan="2"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h2><font color="blue">Basic 3 Health & Physical Education  on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="p31mathsDesPr1c" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="CNMyh5OyfGE" style="width:426px; height: 240px;" ></div></div>
<div id ="p31dStatisticsPr1c" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="UlvmhKaOtbM" style="width:426px; height: 240px;" ></div></div>
<div id ="p31dAlgebraPr1c" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="_bwmLfKXTsY" style="width:426px; height: 240px;" ></div><br/><br/><div class="youtube-player" data-id="0UNunJOsIFM" style="width:426px; height: 240px;" ></div><br/><br/> <div class="youtube-player" data-id="RVYwunbpMHA" style="width:426px; height: 240px;" ></div>     </div>
</td> 
</tr></table><td></td></tr>
                </table></html:form></div>



<div id="History3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions29.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub29();">							 
											   <table width="100%" class="responsive-table card orange-grey lighten-4"> 
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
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
								  
								  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs1.gif" /><h2><font color="blue">Primary 2 Physical Education Classrooms on OES For UBE</font>: <font color="red">Check Through</font>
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
<br/><div id ="p3dMultTec111ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="ByLXZCP4ixc" style="width:426px; height: 240px;" ></div></div>
<div id ="p3dSubTec111ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>
<div id ="p3dSubTec211ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>
<div id ="p3dSubTec311ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>
<div id ="p3dSubTec411ss" style="DISPLAY:none " align="left"><div class="youtube-player" data-id="wMOpMka6PJI" style="width:426px; height: 240px;" ></div></div>

    </td> 

</tr></table><td></td></tr> 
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
                    
document.forms[23].action = "specifyquestions23.do?method=execute"
document.forms[23].submit(); 
}return true;
}

function copySub24() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[24].action = "specifyquestions24.do?method=execute"
document.forms[24].submit(); 
}return true;
}

function copySub25() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[25].action = "specifyquestions25.do?method=execute"
document.forms[25].submit(); 
}return true;
}

function copySub26() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[26].action = "specifyquestions26.do?method=execute"
document.forms[26].submit(); 
}return true;
}


function copySub27() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[27].action = "specifyquestions27.do?method=execute"
document.forms[27].submit(); 
}return true;
}

function copySub28() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[28].action = "specifyquestions28.do?method=execute"
document.forms[28].submit(); 
}return true;
}



function copySub30() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[29].action = "specifyquestions29.do?method=execute"
document.forms[29].submit(); 
}return true;
}

function copySub30() {


                      if (document.getElementById ("umesubject3").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject3").value;
                    
document.forms[30].action = "specifyquestions30.do?method=execute"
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

