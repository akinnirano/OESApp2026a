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
   if (null != userP.getRoleUserFk()){
        rolename = userP.getRoleUserFk().getName(); 
}
 
 }catch(Exception e){
     e.printStackTrace();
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
    Iterator it31 = null;
    Iterator it24 = null;






    //Collection all5Users = report2.getAllUTMELessons();
  Collection allEquation = report22.getAllWaecMathematicsLessons();
   Collection allEnglish = report22.getAllWaecEnglishLessons();
   Collection allChemistry = report22.getAllWaecChemistryLessons();
   Collection allPhysics1 = report22.getAllWaecPhysicsLessons1();
   Collection allBiology = report22.getAllWaecBiologyLessons();
   Collection allGeography = report22.getAllWaecGeographyLessons();
   Collection allHistory = report22.getAllWaecHistoryLessons();
   Collection allBible = report22.getAllWaecBibleLessons();
   Collection allEconomics = report22.getAllWaecEconomicsLessons();
   Collection allGovernment = report22.getAllWaecGovernmentLessons();
   Collection allCommerce = report22.getAllWaecCommerceLessons();
   Collection allLiterature = report22.getAllWaecLiteratureLessons();
   Collection allAccount = report22.getAllWaecAccountLessons();
   Collection allAgric = report22.getAllWaecAgricultureLessons();



  

    System.out.println("the value of collection is "+ allEquation );
       
        if (null != allEquation){
             it1 = allEquation.iterator();
       }
      if (null != allEnglish){
             it2 = allEnglish.iterator();
       }

      if (null != allPhysics1 ){
             it4 = allPhysics1.iterator();
it24 = it4; 
       }
      if (null != allChemistry){
             it3 = allChemistry.iterator();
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

if (null != allEconomics){
             it9 = allEconomics.iterator();
       }
      if (null != allGovernment){
             it11 = allGovernment.iterator();
       }
     if (null != allCommerce){
             it12 = allCommerce.iterator();
       }
      if (null != allLiterature){
             it13 = allLiterature.iterator();
       }
      if (null != allAccount){
             it14 = allAccount.iterator();
       }

if (null != allAgric){
             it31 = allAgric.iterator();
       }

           session1.setAttribute("hometype", "olevel");
Users user2 = (Users)request.getSession().getAttribute("users");


   
%>
 



<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge">
    <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
    <title>O'Level Module | OES - Application Dashboard</title>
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
</head>
<%
Date date1 = new Date();
Calendar calendar = new GregorianCalendar();
calendar.setTime(date1);
int year1 = calendar.get(Calendar.YEAR);
int monthno =  calendar.get(Calendar.MONTH);
String sessionyear = "", term="";
Iterator it61=null;
Collection allLessou1 = new ArrayList();
int year2 =0;
if(monthno < 7){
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
     sessionyear = ""+year1+"/"+year2;

}catch(Exception e){
e.printStackTrace();
}
}




if(monthno >= 7 && monthno <= 12){
term = "term 1";
}

if(monthno >= 1 && monthno <= 4){
term = "term 2";
}

if(monthno >= 5 && monthno <= 6){
term = "term 3";
}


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
                <h2>SSS 1-3 CLASS MODULE INTERFACE</h2>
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
                           
                             <html:form action="specifyquestions.do"> 

                                <div class="row clearfix">

                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="email_address_2"><strong>Select Subject </strong></label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                          
                                                <html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject" onchange="showDiv1()">
                                                        <html:option value="">--Choose a Subject--</html:option>
                                                  <html:option value="Mathematics">Mathematics</html:option>
                                                  <html:option value="English">English</html:option>
                                                  <html:option value="Chemistry">Chemistry</html:option>
                                                  <html:option value="Economics">Economics</html:option>
                                                  <html:option value="Commerce">Commerce</html:option>

                                                  <html:option value="Physics">Physics</html:option>
                                                  <html:option value="Geography">Geography</html:option>
                                                  <html:option value="History">History</html:option>
                                                  <html:option value="Biology">Biology</html:option>
                                                  <html:option value="Government">Government</html:option>
                                                  <html:option value="Account">Accounting</html:option>
                                                  <html:option value="Agriculture">Agriculture</html:option>
                                       

                                                  
                            </html:select>     
                                        </div>
                                    </div>
                                </div>
                            <div class="row clearfix" id="year" style="DISPLAY: none">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label"><input type="radio" name="group1" value="Year"  onclick="hide('optiondrop');show('year');return true; " id="y">
                                             
                                        <label for="email_address_2">    <% String olevelvalue= "OLevel"; %>
                                  <html:hidden property="section" value="<%=olevelvalue%>" styleId="section" />
                                     <html:hidden property="queryType"  styleId="queryType" value="" />Select Examination Year </label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                         

                                    <td><div align="right">Select Examination Year </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="umeyear" styleId="umeyear">
                                                  <html:option value="">--Now Activated.--</html:option>
  		                                    <html:option value="2009">2009</html:option>
 		                                    <html:option value="20091">2009 Extension applicable to English Only</html:option>

                                               
 		                                    <html:option value="2010">2010</html:option>
                                               
		                                    <html:option value="2011">2011</html:option>
                                                  <html:option value="2012">2012</html:option>
                                                  <html:option value="2013">2013</html:option>
                                                  <html:option value="2014">2014</html:option>
                                                  <html:option value="2015">2015</html:option>
                                                  <html:option value="2016">2016</html:option>
                                                    </html:select></td>
                                     <td align="left"><a href="javascript:validateFormOnSubmit(this);" >
					        <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>                                            
                                        </div>
                                    </div>
                                </div></html:form>
                            <div class="row clearfix">
                                   
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                                  <div id="optiondrop" style="DISPLAY:">
                           

    
                                  <div id="Mathematics" style="DISPLAY:none"> 
									    
<html:form action ="specifyquestions1.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub1();">
    <div><html:hidden property="section" value="O'level" styleId="section" /> </div>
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
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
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
                                            <div  class="responsive"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="hide('week2tag1') ;hide('week2tag123456') ;hide('week2tag12345') ;hide('week2tag1234') ;hide('week2tag123') ;hide('week2tag12') ;hide('introductiontag1');hide('introductiontag');show('introductionvideo');return true;""><font color="blue">1. Quadratic Equations, Algebraic Processes </font> </a><br/>
<a href="#" onClick="hide('week2tag1') ;hide('week2tag123456') ;hide('week2tag12345') ;hide('week2tag1234') ;hide('week2tag123') ;hide('week2tag12') ;hide('introductiontag1');show('introductiontag');hide('introductionvideo');return true;""><font color="blue">2. Matrices and Determinant </font> </a><br/>
<a href="#" onClick="hide('week2tag1') ;hide('week2tag123456') ;hide('week2tag12345') ;hide('week2tag1234') ;hide('week2tag123') ;hide('week2tag12') ;show('introductiontag1');hide('introductiontag');hide('introductionvideo');return true;""><font color="blue">3. Trigonometry </font> </a><br/>
<a href="#" onClick="hide('week2tag1') ;hide('week2tag123456') ;hide('week2tag12345') ;hide('week2tag1234') ;hide('week2tag123') ;show('week2tag12') ;hide('introductiontag1');hide('introductiontag');hide('introductionvideo');return true;""><font color="blue">4. Indices </font> </a><br/>
                                              <a href="#"><font color="blue">5. Inequality, Probability and Statistics </font> </a><br/>
                                              <a href="#"><font color="blue">6. Bearing </font> </a><br/>
                                              <a href="#"><font color="blue">7. Mensuration </font> </a><br/>
                                              <a href="#"><font color="blue">8. Algebra </font> </a><br/>
                                              <a href="#"><font color="blue">9. Simultaneous Equation </font> </a><br/>
                                              <a href="#"><font color="blue">10. Number Numeration, Logarithms, Sets, Indices and Fraction </font> </a><br/>
                                              <a href="#"><font color="blue">11. Polynomials </font> </a><br/>


</td>
                       </tr>
                     </table></div>
  </td>

    <tr>
         <td colspan="2"><div id="introductionvideo" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/jgl5lkZVAiM" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/jpk-76h9o2o" frameborder="0" allowfullscreen></iframe></td>
           </tr>
            <tr>
             <td></td> 
             <td>&nbsp;</td> 
             <td></td>
           </tr>
            <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/O_U51DcDJ4c" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/ohZs6vnUuDc" frameborder="0" allowfullscreen></iframe></td>
           </tr>
         </table></div>
<div id="introductiontag" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="http://www.youtube.com/embed/lMtXsLpiOxk" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="http://www.youtube.com/embed/jZhfve_9vPs" frameborder="0" allowfullscreen></iframe></td>
           </tr> 
  <tr>
             <td></td> 
             <td>&nbsp;</td> 
             <td></td>
           </tr>
            <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/aKhhYguY0DQ" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="introductiontag1" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/y3XCqkFAB9o" frameborder="0" allowfullscreen></iframe>
</td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/KUIFwiVQ6qU" frameborder="0" allowfullscreen></iframe></td>
           </tr>
 
             <tr>
             <td></td> 
             <td>&nbsp;</td> 
             <td></td>
           </tr>
            <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/TXF0VzQesno" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/-0kO0TKJpMo" frameborder="0" allowfullscreen></iframe></td>
           </tr>
             <tr>
             <td></td> 
             <td>&nbsp;</td> 
             <td></td>
           </tr> 
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/mAZ_CmD4k28" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="" frameborder="0" allowfullscreen></iframe></td>
           </tr>

         </table></div>
<div id="week2tag12" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/Bb6n3jkx-wg" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/CkBM60e9v_8" frameborder="0" allowfullscreen></iframe></td>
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
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/REZ4r6cQBpo" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="week2tag1234" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/PjSAI0mOobg" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/V0V1AGlGN38" frameborder="0" allowfullscreen></iframe>
</td>
           </tr>
         </table></div>
<div id="week2tag12345" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/tmEn-Cb_lLw" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/nf9YCrmya9k" frameborder="0" allowfullscreen></iframe></td>
           </tr>
         </table></div>

<div id="week2tag123456" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/0UI2vbvaeOo" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
        </tr>


                </table></html:form></div>
                 <div id="English" style="DISPLAY:none"> 
<html:form action ="specifyquestions2.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub2();">
    <div><html:hidden property="section" value="O'level" styleId="section" /> </div>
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

<div id="Chemistry" style="DISPLAY:none"> 
			<html:form action ="specifyquestions3.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub3();">						 
                <div><html:hidden property="section" value="O'level" styleId="section" /> </div>
                <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
               <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
                
            
                <div class="row">
                <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
                <div class="col-sm">
                <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  > 
                                  <% for (; it3.hasNext(); ){    
                                    
                                     Lessons lessonsTO3 = (Lessons)it3.next();
                                    if (lessonsTO3.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO3);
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
                                      
                 <div class="responsive"><table width="100%" border="0">
                       <tr>
                         <td><a href="#" onClick="hide('week2tag1c'); hide('week2tag12345678c'); hide('week2tag1234567c') ;hide('week2tag123456c') ;hide('week2tag12345c') ;hide('week2tag1234c') ;hide('week2tag123c') ;hide('week2tag12c') ;hide('introductiontag1c');hide('introductiontagc');show('introductionvideoc');return true;""><font color="blue">1. Chemistry Lesson - 1 - What is Chemistry </font> </a><br/>
<a href="#" onClick="hide('week2tag1c'); hide('week2tag1234567c'); hide('week2tag12345678c'); hide('week2tag123456c') ;hide('week2tag12345c') ;hide('week2tag1234c') ;hide('week2tag123c') ;hide('week2tag12c') ;hide('introductiontag1c');show('introductiontagc');hide('introductionvideoc');return true;""><font color="blue">2. Chemistry Lesson - 2 - Matter Changing States</font> </a><br/>
<a href="#" onClick="hide('week2tag1c'); hide('week2tag1234567c'); hide('week2tag12345678c'); hide('week2tag123456c') ;hide('week2tag12345c') ;hide('week2tag1234c') ;hide('week2tag123c') ;hide('week2tag12c') ;show('introductiontag1c');hide('introductiontagc');hide('introductionvideoc');return true;""><font color="blue">3. Chemistry Lesson - 3 - Classifying Matter, Again! </font> </a><br/>
<a href="#" onClick="hide('week2tag1c'); hide('week2tag12345678c');  hide('week2tag1234567c') ;hide('week2tag123456c') ;hide('week2tag12345c') ;hide('week2tag1234c') ;hide('week2tag123c') ;show('week2tag12c') ;hide('introductiontag1c');hide('introductiontagc');hide('introductionvideoc');return true;""><font color="blue">4. Chemistry Lesson - 4 - Pure Substances </font> </a><br/>
                                          <a href="#" onClick="show('week2tag1c'); hide('week2tag12345678c'); hide('week2tag1234567c') ;hide('week2tag123456c') ;hide('week2tag12345c') ;hide('week2tag1234c') ;hide('week2tag123c') ;hide('week2tag12c') ;hide('introductiontag1c');hide('introductiontagc');hide('introductionvideoc');return true;""><font color="blue">4. Chemistry Lesson - 5 - Energy </font> </a><br/>
										  
										      <a href="#" onClick="hide('week2tag1c');  hide('week2tag12345678c'); hide('week2tag1234567c') ;hide('week2tag123456c') ;hide('week2tag12345c') ;hide('week2tag1234c') ;show('week2tag123c') ;hide('week2tag12c') ;hide('introductiontag1c');hide('introductiontagc');hide('introductionvideoc');return true;""><font color="blue">5. Chemistry Lesson - 6 - The Atom (not Adam) </font> </a><br/>
											  
											  <a href="#" onClick="hide('week2tag1c'); hide('week2tag12345678c'); hide('week2tag1234567c') ;hide('week2tag123456c') ;hide('week2tag12345c') ;show('week2tag1234c') ;hide('week2tag123c') ;hide('week2tag12c') ;hide('introductiontag1c');hide('introductiontagc');hide('introductionvideoc');return true;""><font color="blue">6. Chemistry Lesson - 7 - Ionic Bonds </font> </a><br/>
											  
											  <a href="#" onClick="hide('week2tag1c'); hide('week2tag12345678c'); hide('week2tag1234567c') ;hide('week2tag123456c') ;show('week2tag12345c') ;hide('week2tag1234c') ;hide('week2tag123c') ;hide('week2tag12c') ;hide('introductiontag1c');hide('introductiontagc');hide('introductionvideoc');return true;""><font color="blue">7. Chemistry Lesson - 8 - Covalent Bonds </font> </a><br/>
											  
		  <a href="#" onClick="hide('week2tag1c'); hide('week2tag12345678c'); hide('week2tag1234567c'); show('week2tag123456c'); hide('week2tag12345c'); hide('week2tag1234c') ; hide('week2tag123c') ; hide('week2tag12c') ; hide('introductiontag1c'); hide('introductiontagc'); hide('introductionvideoc'); return true;""> <font color="blue">9. Chemistry Lesson - 9 - Different Types of Chemical Bonds  </font> </a><br/>

                                              <a href="#" onClick="hide('week2tag1c'); hide('week2tag12345678c'); hide('week2tag123456c'); show('week2tag1234567c') ;hide('week2tag12345c') ;hide('week2tag1234c') ;hide('week2tag123c') ;hide('week2tag12c') ;hide('introductiontag1c');hide('introductiontagc');hide('introductionvideoc');return true;"">10. Chemistry Lesson - 10 - Chemical Reactions </font> </a><br/>
											  
                                             <a href="#" onClick="hide('week2tag1c'); hide('week2tag123456c'); show('week2tag12345678c');  hide('week2tag1234567c') ;hide('week2tag12345c') ;hide('week2tag1234c') ;hide('week2tag123c') ;hide('week2tag12c') ;hide('introductiontag1c');hide('introductiontagc');hide('introductionvideoc');return true;""><font color="blue">11. Converting Between Grams and Moles </font> </a><br/>


</td>
                       </tr>
                     </table>
                    </div>

    <tr>
         <td colspan="2"><div id="introductionvideoc" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/d8VWbv4I_js" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
          
         </table></div>
<div id="introductiontagc" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/Gj6weMW6Dfc" frameborder="0" allowfullscreen></iframe>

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
<div id="introductiontag1c" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/Sy-sMp8jdPk" frameborder="0" allowfullscreen></iframe></td> 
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
<div id="week2tag12c" style="display:none"><table width="100%" border="0">           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/ciVCBeqpiyw" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
<div id="week2tag1c" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/8U33HKEZ6jk" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td>&nbsp;</td>
           </tr>
         </table></div>
<div id="week2tag123c" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/CRNhJn4XIbk" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/STCrjxxRf-g" frameborder="0" allowfullscreen></iframe></td>
           </tr>
         </table></div>
<div id="week2tag1234c" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/CRNhJn4XIbk" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td>
</td>
           </tr>
         </table></div>
<div id="week2tag12345c" style="display:none"><table width="100%" border="0" controls="controls">
           <tr>
             <td> <iframe width="280" height="180" src="https://www.youtube.com/embed/SbaFYIhWm0c" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td>  </td>
           </tr>
         </table></div>

<div id="week2tag123456c" style="display:none"><table width="100%" border="0">
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/qE2jH5HtB-s" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 <div id="week2tag1234567c" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/spdE3oxklIg" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td></td>
           </tr>
         </table></div>
		 
		 	 <div id="week2tag12345678c" style="display:none"><table width="100%" border="0"> 
           <tr>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/aAWcCQB75d0" frameborder="0" allowfullscreen></iframe></td> 
             <td>&nbsp;</td>
             <td><iframe width="280" height="180" src="https://www.youtube.com/embed/9DL4-m8IMr8" frameborder="0" allowfullscreen></iframe></td>
           </tr>
         </table></div>
		 
</td><td width="47%"><font color="blue">For Collaboration and Contribution To Class, Kindly Tweet Here.</font> <br/><a class="twitter-timeline" href="https://twitter.com/hremsoft" data-widget-id="622907680483614720">Tweets by @hremsoft</a>
<script>!function(d,s,id){var js,fjs=d.getElementsByTagName(s)[0],p=/^http:/.test(d.location)?'http':'https';if(!d.getElementById(id)){js=d.createElement(s);js.id=id;js.src=p+"://platform.twitter.com/widgets.js";fjs.parentNode.insertBefore(js,fjs);}}(document,"script","twitter-wjs");</script>

</td>        </tr>
                </table></html:form></div>




<div id="Physics" style="DISPLAY:none"> 
			<html:form action ="specifyquestions4.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub4();">						 
                <div><html:hidden property="section" value="O'level" styleId="section" /> </div>
                <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
               <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
                
            
                <div class="row">
                <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
                <div class="col-sm">
                <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  >
                                  <% for (; it24.hasNext(); ){    
                                    
                                     Lessons lessonsTO4 = (Lessons)it24.next();
                                    if (lessonsTO4.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO4);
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
                                                 <div class="col-sm"><a href="javascript:copySub4();" >
                                                      <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                       
                                                         </div>
                                                    </div>
                                        </div></html:form></div>

<div id="Biology" style="DISPLAY:none"> 
			<html:form action ="specifyquestions5.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub5();">						 
                <div><html:hidden property="section" value="O'level" styleId="section" /> </div>
                <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
               <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
                
            
                <div class="row">
                <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
                <div class="col-sm">
                <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  >
                                  <% for (; it5.hasNext(); ){    
                                    
                                     Lessons lessonsTO5 = (Lessons)it5.next();
                                    if (lessonsTO5.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO5);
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
                                                 <div class="col-sm"><a href="javascript:copySub5();" >
                                                      <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                       
                                                         </div>
                                                    </div>
                                        </div></html:form></div>



<div id="Geography" style="DISPLAY:none"> 
			<html:form action ="specifyquestions6.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub6();">						 
                <div><html:hidden property="section" value="O'level" styleId="section" /> </div>
                <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
               <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
                
            
                <div class="row">
                <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
                <div class="col-sm">
                <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  >
                                  <% for (; it6.hasNext(); ){    
                                    
                                     Lessons lessonsTO6 = (Lessons)it6.next();
                                    if (lessonsTO6.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO6);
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
                                        </div></html:form></div>

<div id="History" style="DISPLAY:none"> 
		<html:form action ="specifyquestions7.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub7();">							 
            <div><html:hidden property="section" value="O'level" styleId="section" /> </div>
            <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
           <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
            
        
            <div class="row">
            <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
            <div class="col-sm">
            <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  >
                                  <% for (; it7.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it7.next();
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
                                                 <div class="col-sm"><a href="javascript:copySub7();" >
                                                      <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                       
                                                         </div>
                                                    </div>
                                        </div></html:form></div>


<div id="Bible" style="DISPLAY:none"> 
		<html:form action ="specifyquestions8.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub8();">							 
            <div><html:hidden property="section" value="O'level" styleId="section" /> </div>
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
                                                 <div class="col-sm"><a href="javascript:copySub8();" >
                                                      <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                       
                                                         </div>
                                                    </div>
                                        </div></html:form></div>

<div id="Economics" style="DISPLAY:none"> 
		<html:form action ="specifyquestions9.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub9();">							 
            <div><html:hidden property="section" value="O'level" styleId="section" /> </div>
            <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
           <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
            
        
            <div class="row">
            <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
            <div class="col-sm">
            <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  >
                                  <% for (; it9.hasNext(); ){    
                                    
                                     Lessons lessonsTO8 = (Lessons)it9.next();
                                    if (lessonsTO8.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO8);
                                            String st = lessonsTO8.getLessonTitle();
                                            String id = lessonsTO8.getId().toString();
 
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
                                        </div></html:form></div>


<div id="Commerce" style="DISPLAY:none"> 
		<html:form action ="specifyquestions10.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub10();">							 
                <div><html:hidden property="section" value="O'level" styleId="section" /> </div>
                <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
               <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
                
            
                <div class="row">
                <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
                <div class="col-sm">
                <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  >
                                  <% for (; it12.hasNext(); ){    
                                    
                                     Lessons lessonsTO9 = (Lessons)it12.next();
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
                                                 <div class="col-sm"><a href="javascript:copySub10();" >
                                                      <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                       
                                                         </div>
                                                    </div>
                                        </div></html:form></div>



<div id="Government" style="DISPLAY:none"> 
		<html:form action ="specifyquestions11.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub11();">							 
            <div><html:hidden property="section" value="O'level" styleId="section" /> </div>
            <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
           <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
            
        
            <div class="row">
            <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
            <div class="col-sm">
            <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  >
                                  <% for (; it11.hasNext(); ){    
                                    
                                     Lessons lessonsTO13 = (Lessons)it11.next();
                                    if (lessonsTO13.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO13);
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
                                        </div></html:form></div>

<div id="Account" style="DISPLAY:none"> 
		<html:form action ="specifyquestions12.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub12();">							 
            <div><html:hidden property="section" value="O'level" styleId="section" /> </div>
            <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
           <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
            
        
            <div class="row">
            <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
            <div class="col-sm">
            <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  >
                                  <% for (; it14.hasNext(); ){    
                                    
                                     Lessons lessonsTO13 = (Lessons)it14.next();
                                    if (lessonsTO13.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO13);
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
                                                 <div class="col-sm"><a href="javascript:copySub12();" >
                                                      <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                       
                                                         </div>
                                                    </div>
                                        </div></html:form></div>

<div id="Agriculture" style="DISPLAY:none"> 
		<html:form action ="specifyquestions13.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub13();">							 
            <div><html:hidden property="section" value="O'level" styleId="section" /> </div>
            <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
           <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
            
        
            <div class="row">
            <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
            <div class="col-sm">
            <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  >
                                  <% for (; it31.hasNext(); ){    
                                    
                                     Lessons lessonsTO31 = (Lessons)it31.next();
                                    if (lessonsTO31.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                              </html:select>    
                                            </div>    
                                        </div>
                                        <div class="row">
                                                <div class="col-sm">
                                                 <div class="col-sm"><a href="javascript:copySub13();" >
                                                      <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                       
                                                         </div>
                                                    </div>
                                        </div></html:form></div>

                        

<div id="Literature" style="DISPLAY:none"> 
		<html:form action ="specifyquestions14.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub13();">							 
            <div><html:hidden property="section" value="O'level" styleId="section" /> </div>
            <div><html:hidden property="umesubject"  styleId="umesubject2" /></div>
           <div> <html:hidden property="umeyear"  styleId="umeyear" value="" /></div>
            
        
            <div class="row">
            <div class="col-sm"><font color="blue" face="arial"> Select Topic</font></div>
            <div class="col-sm">
            <html:select  styleClass="myselect responsive" property="queryType" styleId="queryType"  >
                                  <% for (; it13.hasNext(); ){    
                                    
                                     Lessons lessonsTO31 = (Lessons)it13.next();
                                    if (lessonsTO31.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                                                 
                                              </html:select>    
                                            </div>    
                                        </div>
                                        <div class="row">
                                                <div class="col-sm">
                                                 <div class="col-sm"><a href="javascript:copySub13();" >
                                                      <button type="button" class="btn btn-primary m-t-15 waves-effect">SEARCH FOR QUESTIONS <i class="material-icons">send</i></button></a>
                                                                                       
                                                         </div>
                                                    </div>
                                        </div></html:form></div>

                        



</div>

                                                      
                                                      
                                                      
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

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');



}

if(subj == 'English'){

show(subj);hide('Literature');hide('Mathematics');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');



}

if(subj == 'Chemistry'){

show(subj);hide('Literature');hide('English');hide('Mathematics');hide('Physics');hide('Biology');hide('Geography');hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');



}

if(subj == 'Physics'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Mathematics');hide('Biology');hide('Geography');hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');



}

if(subj == 'Biology'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Mathematics');hide('Geography');hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');



}

if(subj == 'Geography'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Mathematics');hide('History');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');


}
if(subj == 'History'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');hide('Mathematics');hide('Economics');hide('Bible');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');


}
if(subj == 'Bible'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');hide('Mathematics');hide('History');hide('Economics');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');



}

if(subj == 'Economics'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Government');hide('Commerce');hide('Account');hide('Agriculture');


}

if(subj == 'Government'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Economics');hide('Commerce');hide('Account');hide('Agriculture');

}

if(subj == 'Commerce'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Economics');hide('Government');hide('Account');hide('Agriculture');


}



if(subj == 'Account'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Economics');hide('Government');hide('Agriculture');hide('Commerce');

}

if(subj == 'Agriculture'){

show(subj);hide('Literature');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Economics');hide('Government');hide('Account');hide('Commerce');


}

if(subj == 'Literature'){

show(subj);hide('Agriculture');hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Geography');;hide('History');hide('Mathematics');hide('Bible');hide('Economics');hide('Government');hide('Account');hide('Commerce');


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
