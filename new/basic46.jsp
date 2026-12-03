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
    Iterator it29 = null;
Iterator it30 = null;



Collection allPriEng1 = report22.getAllEnglish4Lessons();
Collection allPriEng2 = report22.getAllEnglish5Lessons();
Collection allPriEng3 = report22.getAllEnglish6Lessons();

Collection allPriBS1 = report22.getAllBasicScience4Lessons();
Collection allPriBS2 = report22.getAllBasicScience5Lessons();
Collection allPriBS3 = report22.getAllBasicScience6Lessons();

Collection allPriMt1 = report22.getAllGeneralMathematics4Lessons();
Collection allPriMt2 = report22.getAllGeneralMathematics5Lessons();
Collection allPriMt3 = report22.getAllGeneralMathematics6Lessons();

Collection allPriPE1 = report22.getAllPRIPhysicalEducation4Lessons();
Collection allPriPE2 = report22.getAllPRIPhysicalEducation5Lessons();
Collection allPriPE3 = report22.getAllPRIPhysicalEducation6Lessons();


Collection allPriCE1 = report22.getAllPRICivilEducation4Lessons();
Collection allPriCE2 = report22.getAllPRICivilEducation5Lessons();
Collection allPriCE3 = report22.getAllPRICivilEducation6Lessons();


Collection allPriCS1 = report22.getAllPRIComputerScience4Lessons();
Collection allPriCS2 = report22.getAllPRIComputerScience5Lessons();
Collection allPriCS3 = report22.getAllPRIComputerScience6Lessons();

Collection allPriBT1 = report22.getAllPRIBasicTech4Lessons();
Collection allPriBT2 = report22.getAllPRIBasicTech5Lessons();
Collection allPriBT3 = report22.getAllPRIBasicTech6Lessons();

Collection allPriSS1 = report22.getAllPRISocialStudies4Lessons();
Collection allPriSS2 = report22.getAllPRISocialStudies5Lessons();
Collection allPriSS3 = report22.getAllPRISocialStudies6Lessons();

Collection allPriES1 = report22.getAllPRIHomeEconomicsScience4Lessons();
Collection allPriES2 = report22.getAllPRIHomeEconomicsScience5Lessons();
Collection allPriES3 = report22.getAllPRIHomeEconomicsScience6Lessons();

Collection allPriAS1 = report22.getAllPRIAgriculturalScience4Lessons();
//Collection allPriAS2 = report22.getAllPRIAgriculturalScience5Lessons();
//Collection allPriAS3 = report22.getAllPRIAgriculturalScience6Lessons();

  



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
 //    if (null != allPriAS2){
 //            it29 = allPriAS2.iterator();
 //      }
 //     if (null != allPriAS3){
 //            it30 = allPriAS3.iterator();
 //      } 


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
    

    
    <script type="text/javascript" src="<%= request.getContextPath() %>/common/oesjavascript2.js"></script>

    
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
                            <a class="waves-effect waves-light btn modal-trigger white" href="javascript:show('modal1');hide('Pri3');"><font color="orange">Game Room</font></a><br/><br/>
<!-- Modal Structure -->
  <div id="modal1" class="modal">
    <div class="modal-content">
      <h4>Game Room For Children. </h4>
      <p>Ensure you have studied before playing the games. Each section you spent online is recorded.</p>
<table width="100%" border="0" style="border:dashed; border-bottom-color:#000099;" class="responsive-table card transparent lighten-4">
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
  
  <html:form action="specifyquestions.do" >
     <table width="100%" align="left" class="responsive-table card white-grey lighten-4">
<tr> 
                            <td width="13" rowspan="1">
<table width="100%" border="0" class="responsive-table card orange-grey lighten-4" align="center" >

    <td><a href="javascript:show('Pri4');hide('Pri5');hide('Pri6');"><img src="<%= request.getContextPath() %>/images/grade4.gif"  width="150" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:hide('Pri4');show('Pri5');hide('Pri6');"><img src="<%= request.getContextPath() %>/images/grade5.gif" width="150" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:hide('Pri4');hide('Pri5');show('Pri6');"><img src="<%= request.getContextPath() %>/images/grade6.jpg" width="150" /></a></td>
  </tr> 
</table>
		       

 <div id="Pri4" style="DISPLAY:none"> <table width="100%"  align="left" > 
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
                        <table width="100%"  align="left" >    <tr> 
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
                        <table width="100%"  align="left" >    <tr> 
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
                            </td></tr>			
                                                   </table>                              </html:form>			
   		
   
                            <div class="row clearfix">
                                   
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                                  <div id="optiondrop" style="DISPLAY:">
                           

   
   

    <div id="Mathematics1" style="DISPLAY:none"> 
									    
<html:form action ="specifyquestions1.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub1();">
											  
    <table width="100%" style="border-style:dotted; ">  
                                    
                   <tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />

 
                                    <td><div align="left">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="queryType" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub1();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>


       	    


	            <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 4 Mathematics Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
                                                                                          </tr>
    <tr>
         <td colspan="2"><div id="4mathpri01" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="RayixNjlIJE" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="4mathpri02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
<div id="4mathpri03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="y3XCqkFAB9o" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
<div id="4mathpri04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Ldx1BBmTsF0" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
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
             <td><div class="youtube-player" data-id="9hZkk73nJ_Y" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="4mathpri07" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube-player" data-id="N0_TWQTrJ-k" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>
</td>
           </tr>
         </table></div>
<div id="4mathpri08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="VCkvIAiwpxA" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="4mathpri09" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><div class="youtube-player" data-id="BZ41Fh2MEVw" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td>
</td>
           </tr>
         </table></div>
<div id="4mathpri010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="YWHx0RsRNzI" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="4mathpri011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="OU87O69sTLM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="4mathpri012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="EDEj7O-ah_w" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="4mathpri013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="qfmTp8InjeY" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="4mathpri014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="vKXqzpz-G0s" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="4mathpri015" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="9OUTs00e-QM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="4mathpri016" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="v1jy6d3bRzE" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="4mathpri017" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="15likNwNMjk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></div></td>
           </tr>
         </table></div>

<div id="4mathpri018" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="2cg-Uc556-Q" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="4mathpri019" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="AsQ_uJDBrIU" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>

<div id="4mathpri020" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="AsQ_uJDBrIU" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
</td>        </tr>


                </table>
  </html:form>
    </div>


                 <div id="English1" style="DISPLAY:none"> 
<html:form action ="specifyquestions2" method ="Post" enctype="multipart/form-data" onsubmit="return copySub2();">

											  
    <table width="100%" style="border-style:dotted; ">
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
                                     <td align="left"><a href="javascript:copySub2();" >
		 			        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
	
	<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 4 English Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="e4p_Cd62cF0" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="4english02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="iL0dsiTf5QE" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
<div id="4english03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="udK8N-ZqSxM" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
<div id="4english04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="X-BxJWWyO0E" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
			  
								  
		 
</td></tr>	
			
							  
                </table>
  </html:form>
                 </div>
  


<div id="Chemistry1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions3" method ="Post" enctype="multipart/form-data" onsubmit="return copySub3();">							 
											  
                    <table width="100%" style="border-style:dotted; ">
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
                                     <td align="left"><a href="javascript:copySub3();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
								  
	<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 4 Basic Science Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="4basicspr02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
<div id="4basicspr03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="y3XCqkFAB9o" style="width:426px; height: 240px;" ></div></td>
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
<div id="4basicspr04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Bb6n3jkx-wg" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 <div id="4basicspr05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Bb6n3jkx-wg" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>							  
						
						<div id="4basicspr06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Bb6n3jkx-wg" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>							  
						
						<div id="4basicspr07" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Bb6n3jkx-wg" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>							  
						
						<div id="4basicspr08" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Bb6n3jkx-wg" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>							  
						
			
		</td></tr>	
			
							  
                </table>
  </html:form>
</div>


<div id="Physics1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions4" method ="Post" enctype="multipart/form-data" onsubmit="return copySub4();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub4();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
							  
	<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 4 Basic Technology Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="4btechnology02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
<div id="4btechnology03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="y3XCqkFAB9o" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
<div id="4btechnology04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Bb6n3jkx-wg" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>	
		
		
</td></tr>	
			
							  
                </table>
  </html:form>
</div>

<div id="Biology1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions5" method ="Post" enctype="multipart/form-data" onsubmit="return copySub5();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub5();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 4 Civic Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="4civicE02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
<div id="4civicE03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="y3XCqkFAB9o" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
<div id="4civicE04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Bb6n3jkx-wg" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>	
		
		
<div id="4civicE05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Bb6n3jkx-wg" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>	
		
<div id="4civicE06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Bb6n3jkx-wg" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>	
		
							</td></tr>	
			
							  
                </table></html:form></div>

<div id="Economics1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions6" method ="Post" enctype="multipart/form-data" onsubmit="return copySub6();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub6();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 4 Information Technology Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="AkFi90lZmXA" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="4InforTech02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="kSSY1jzpARE" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
<div id="4InforTech03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="ihir0h5Kht0" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
<div id="4InforTech04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="T1hMP4crgs" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>	
		
		
<div id="4InforTech05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="yYA5DP_zPu0" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- --></td>
           </tr>
         </table></div>	
		
</td></tr>	
			
							  
                </table></html:form></div>
	
								  

<div id="Commerce1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions7" method ="Post" enctype="multipart/form-data" onsubmit="return copySub7();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub7();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue"> Basic 4 Physical Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="4PyhEdu02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
<div id="4PyhEdu03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="y3XCqkFAB9o" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
<div id="4PyhEdu04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Bb6n3jkx-wg" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>	
		
	</td></tr>		  
							  
								  
                </table></html:form></div>
<div id="History1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions8" method ="Post" enctype="multipart/form-data" onsubmit="return copySub8();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub8();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
								  
								  
                   <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue"> Basic 4 Social Studies Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="4SocStud02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
<div id="4SocStud03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="y3XCqkFAB9o" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
<div id="4SocStud04" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Bb6n3jkx-wg" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>	
		
  

<div id="4SocStud05" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Bb6n3jkx-wg" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>	

<div id="4SocStud06" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Bb6n3jkx-wg" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>	
		 
		 
		</td></tr>		  
						  
								  
                </table>
                </html:form>
                                    </div>
                                
<div id="Home1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions9" method ="Post" enctype="multipart/form-data" onsubmit="return copySub9();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub9();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
			
							  
                </table></html:form></div>
<div id="Agric1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions10" method ="Post" enctype="multipart/form-data" onsubmit="return copySub10();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub10();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 4 Agricultural Science Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="4AgriScie02" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
<div id="4AgriScie03" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="y3XCqkFAB9o" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
		 
		 
		 </td></tr>		  
		  
								  
								  
                </table></html:form></div>
<div id="Mathematics2" style="DISPLAY:none"> 
			<html:form action ="specifyquestions11" method ="Post" enctype="multipart/form-data" onsubmit="return copySub11();">						 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType3">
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
                                     <td align="left"><a href="javascript:copySub11();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 5 Mathematics Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="ujEGPx_BlNU" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="5mathG002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="iI9uYdTzO3g" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
<div id="5mathG003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="igoGDE5hLjw" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 

<div id="5mathG004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="_xrDNNF8BfA" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="N0_TWQTrJ-k" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="OU87O69sTLM" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="10dTx1Zy_4w" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="kWkKGYWWGqQ" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="q2AsmvD__2o" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="z5W_qve5jt4" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="r8c8z_k-3vs" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="qDtv2kLYjeY" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="IJXqecg8Sh8" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="XU8KIZ6s2o0" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0015" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="NQsaz-AsRZA" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0016" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="uydzT_WiRz4" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0017" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="8ZsEYKN0ht8" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0018" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="fKmFHRrkFuQ" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0019" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="rqy01xzVwvA" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0020" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="D8dA4pE5hEY" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0021" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="9LJflR2TPis" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0022" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="rkd-Vs_gTyc" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="5mathG0023" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lRYvtHyoDP0" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
</td></tr>		  

</table></html:form></div>

<div id="English2" style="DISPLAY:none"> 
			<html:form action ="specifyquestions12" method ="Post" enctype="multipart/form-data" onsubmit="return copySub12();">						 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub12();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 

                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 5 English Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="mEDMXZFfqfo" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="5EngL002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lgJ0dJUfglQ" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
		</td></tr>		  
						  
                </table></html:form></div>

<div id="Chemistry2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions13" method ="Post" enctype="multipart/form-data" onsubmit="return copySub13();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub13();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  

<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 5 Basic Science Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="5BasicSS002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  
<div id="5BasicSS003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="5BasicSS004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="5BasicSS005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="5BasicSS006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="5BasicSS007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         

		</td></tr>		  
				  
				  
								  
                </table></html:form></div>

<div id="Physics2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions14" method ="Post" enctype="multipart/form-data" onsubmit="return copySub14();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub14();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 5 Basic Technology Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="5BasicT002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  
<div id="5BasicT003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="5BasicT004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="5BasicT005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="5BasicT006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="5BasicT007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         

	</td></tr>		  
				  
								  
                </table></html:form></div>
<div id="Biology2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions15" method ="Post" enctype="multipart/form-data" onsubmit="return copySub15();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub15();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 5 Civic Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="5CivicED002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  
<div id="5CivicED003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="5CivicED004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="5CivicED005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="5CivicED006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="5CivicED007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="5CivicED008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         																  
		</td></tr>		  
						  								  
								  
								  
								  
				 </table></html:form></div>

<div id="Economics2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions16" method ="Post" enctype="multipart/form-data" onsubmit="return copySub16();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub16();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 5 Information Technology Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="5InfoT002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  
<div id="5InfoT003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
					  
	  </td></tr>		  

								  
                </table></html:form></div>

<div id="Commerce2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions17" method ="Post" enctype="multipart/form-data" onsubmit="return copySub17();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
                                  <% for (; it15.hasNext(); ){    
                                    
                                     Lessons lessonsTO14 = (Lessons)it15.next();
                                    if (lessonsTO14.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation14", lessonsTO14);
                                            String st = lessonsTO14.getLessonTitle();
                                            String id = lessonsTO14.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub17();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 5 Information Technology Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="5PEducA002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  
<div id="5PEducA003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="5PEducA004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>

<div id="5PEducA005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
 
 <div id="5PEducA006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
        </td></tr>		  
 					  								  
		

                </table></html:form></div>
<div id="History2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions18" method ="Post" enctype="multipart/form-data" onsubmit="return copySub18();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub18();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 5 Social Studies Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="5SocSTUD002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  
<div id="5SocSTUD003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="5SocSTUD004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>

<div id="5SocSTUD005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
 
 			  
			</td></tr>		  
					  
								  
		
								  
								  
                </table></html:form></div>

<div id="Home2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions19" method ="Post" enctype="multipart/form-data" onsubmit="return copySub19();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub19();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 5 Home Economics Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="5HomEcoN002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  
<div id="5HomEcoN003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="5HomEcoN004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>

<div id="5HomEcoN005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
 </td></tr>		  

 			  
	
								  
								  
                </table></html:form></div>

<%-- div id="Agric2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions20" method ="Post" enctype="multipart/form-data" onsubmit="return copySub20();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
                                  <% for (; it29.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it29.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation26", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
  
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub20();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 5 Agricultural Science Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="5AGicC002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  
<div id="5AGicC003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
</td></tr>		  
								  
								  
                </table></html:form></div --%>

<div id="Mathematics3" style="DISPLAY:none"> 
			<html:form action ="specifyquestions21" method ="Post" enctype="multipart/form-data" onsubmit="return copySub21();">						 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub21();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>









<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 6 Mathematics Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="QjsINqOdTd0" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="6math6G002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="v6oJ5rw9mys" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
<div id="6math6G003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="0uZiqk_ZdcA" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 

<div id="6math6G004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="jdi19vsEv6c" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="YWHx0RsRNzI" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="ZGpqSoiCxfA" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="f2eZ0Dbh1U0" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="9vy7pnqRbZQ" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G009" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="zsv7bYSrzMU" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0010" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="o4DcyY2c5FQ" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0011" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="At5atF4mKiU" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0012" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="6mopAgqjkVM" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0013" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="1dqAOKdJmRI" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0014" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMhy4wfZSts" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0015" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="TkXxn0bJ4r0" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0016" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="ih-Jny73DUg" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0017" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lvekW79pJjk" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0018" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="xBj4dqgGb1s" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0019" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="zUAFXd2nbvA" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0020" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="6lF1Kz6c2r4" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0021" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="2cg-Uc556-Q" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0022" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="7BsI1Htvr-Q" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
		 
<div id="6math6G0024" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="aXmfQLC8ju4" style="width:426px; height: 240px;" ></div>
</td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
 


         </table></div>
	
</td></tr>	
					 </table></html:form></div>


<div id="English3" style="DISPLAY:none"> 
			<html:form action ="specifyquestions22" method ="Post" enctype="multipart/form-data" onsubmit="return copySub22();">						 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub22();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 6 English Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="NzHVmX1pnc8" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="6Elanguage002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="WRpXiqBRudI" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  								  
								  
 <div id="6Elanguage003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="HLx1R39kc38" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6Elanguage004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="Fo2cSioY6wI" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6Elanguage005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="vSNs2oAkXA8" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6Elanguage006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="QlZXd-m6Pdw" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6Elanguage007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="pGOYlbXbN0o" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6Elanguage008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="OhtjqpVeLkk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div></td></tr>	
         
						
      
								  
                </table></html:form></div>




<div id="Chemistry3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions23" method ="Post" enctype="multipart/form-data" onsubmit="return copySub23();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub23();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 6 Basic Science Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="6BSciencE002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  
<div id="6BSciencE003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6BSciencE004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6BSciencE005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6BSciencE006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6BSciencE007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6BSciencE008" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
							</td></tr>									  
								  
 
								  
								  							  
								  
								  
								  
								  
								  
								  
								  
								  
					 </table></html:form></div>


<div id="Physics3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions24" method ="Post" enctype="multipart/form-data" onsubmit="return copySub24();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub24();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
	<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 6 Basic Technology Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="6BTechnology002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  
<div id="6BTechnology003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6BTechnology004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6BTechnology005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6BTechnology006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         

																	  
								  
								  							  
								  
				</td></tr>		  
				  
								  
								  
								  
								  
					 </table></html:form></div>



<div id="Biology3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions24" method ="Post" enctype="multipart/form-data" onsubmit="return copySub25();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub25();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 6 Civic Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="6CivCC002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  
<div id="6CivCC003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
					  
								  
								  							  
								  
				</td></tr>		  
				  
								  						  
								  				  
								  
								  
                </table></html:form></div>

<div id="Economics3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions26" method ="Post" enctype="multipart/form-data" onsubmit="return copySub26();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub26();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 6 Information Technology Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="6INFoTEH002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  
<div id="6INFoTEH003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6INFoTEH004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6INFoTEH005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6INFoTEH006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         

																	  
								  
								  							  
								  
				</td></tr>		  
				  
								  									
								  
								  
								  
                </table></html:form></div>




<div id="Commerce3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions27" method ="Post" enctype="multipart/form-data" onsubmit="return copySub27();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub27();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 6 Physical Education Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="6PHYEEDu002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  
<div id="6PHYEEDu003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6PHYEEDu004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6PHYEEDu005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6PHYEEDu006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6PHYEEDu007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
																	  
								  
								  							  
								  
				</td></tr>		  
				  
								  				  
								  
                </table></html:form></div>



<div id="History3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions28" method ="Post" enctype="multipart/form-data" onsubmit="return copySub28();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub28();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 6 Social Studies Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="6SSocialS002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  
<div id="6SSocialS003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6SSocialS004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6SSocialS005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6SSocialS006" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6SSocialS007" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
																	  
								  
								  							  
								  
				</td></tr>		  
				  
								  				  								 			  
								  
								  
								  
                </table></html:form></div>



<div id="Home3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions29" method ="Post" enctype="multipart/form-data" onsubmit="return copySub29();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub29();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 6 Home Economics Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="6HEcoSS002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  
<div id="6HEcoSS003" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6HEcoSS004" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
<div id="6HEcoSS005" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
  							  
								  							  
								  
				</td></tr>		  
							  
								  
                </table></html:form></div>


<%-- div id="Agric3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions30" method ="Post" enctype="multipart/form-data" onsubmit="return copySub30();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="UBE" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox"  property="queryType" style="word-wrap:break-word;width:100%;" styleId="queryType">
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
                                     <td align="left"><a href="javascript:copySub30();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <img src="<%= request.getContextPath() %>/images/headvs.gif" /><h2><font color="blue">Basic 6 Agricultural Science Classrooms on OES For Universal Basic Education</font>: <font color="red">Check Through</font>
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
             <td><div class="youtube-player" data-id="jgl5lkZVAiM" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
                    </table></div>
<div id="6agRRICC002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr> 
 
         </table></div>
         
								  
<div id="6agRRICC002" style="display:none"><table width="100%" border="0">
           <tr>
             <td><div class="youtube-player" data-id="lMtXsLpiOxk" style="width:426px; height: 240px;" ></div></td> 
             <td>&nbsp;</td>
             <td><!-- div class="youtube" id="CkBM60e9v_8" style="width:300px; height: 151px;"></div- -->                                                                                   </div></td>
           </tr> 
 
         </table></div>
         
						  
				</td></tr>		  
						  
                </table></html:form></div  --%>
 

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