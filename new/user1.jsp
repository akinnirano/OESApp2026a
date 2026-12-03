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
Collection allSubject = new ArrayList();
Integer daysleft= (Integer)session1.getAttribute("daysleft");
DBFrameworkGeneralLogin  report22 = new DBFrameworkGeneralLogin();
 Date clockinDate = new Date();
 String  emailusernow = (String)request.getSession().getAttribute("instructoremail"); 
 String  emailusernow1 = (String)request.getSession().getAttribute("instructoremail1"); 

 Iterator it = null;
 Iterator it1 = null;

 DBFrameworkGeneralLogin report3 = new DBFrameworkGeneralLogin();
  Collection areaall = report3.getAllRoles();
   Collection allSchool = report3.getAllSchoolForExams();
 
if (null != allSchool ){
             it1 = allSchool.iterator();
       }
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

Iterator it3 = null;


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

if(monthno >= 8 && monthno <= 12){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teachers")){
term = "term 1";
} else {
term = "Semester 1";
}
}
if(monthno >= 0 && monthno <= 3){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teachers")){
term = "term 2";
}  else {
term = "Semester 2";
}
}

if(monthno >= 4 && monthno <= 7){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teachers")){
term = "term 3";
} else {
term = "Semester 2";
}
}



%>


<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge">
    <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
    <title>Welcome To | School Assessment - Application Dashboard</title>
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

    <script>
function validateFormOnSubmit(theForm) {
var reason = "";
var rolename= document.getElementById ("rolename");if(rolename.value  == "" ){ alert('Please enter your role. '); return false; }  
	
var school= document.getElementById ("school");if(school.value  == "" )  { alert('Please enter your organisation');  return false;    }   

document.forms[0].action = "addstudentaction.do?method=execute";  
document.forms[0].submit();

  return true;
} 
 
 </script>

 <script src="https://www.google.com/recaptcha/api.js"></script>

</head>

<body class="theme-red">
    <!-- Page Loader -->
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
    </div>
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
    <%
SchoolDetails schDetailPart = new SchoolDetails();
 try{
schDetailPart  = report22.getASchoolLocalGovernment(userP.getParentName());
 }catch(Exception e){
             e.printStackTrace();
          
           }
%>
  <!-- Top Bar -->
    <nav class="navbar navbar-light bg-green bg-lighten-5">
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
<% if (rolename.equals("Developer") || rolename.equals("Administrator") || rolename.equals("Teacher") || rolename.equals("Prioprietor") ){ %>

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
                    <div class="email">Role: <%=rolename%></div>
                    <div class="btn-group user-helper-dropdown">
                        <i class="material-icons" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">keyboard_arrow_down</i>
                        <ul class="dropdown-menu pull-right">
<% if (rolename.equals("Developer")){ %>
                            <li><a href="newuserupdate.do"><i class="material-icons">person</i>Update Profile</a></li>
                            <li><a href="createrole.do"><i class="material-icons">perm_identity</i>Create Roles</a></li>

<% }%>
<% if (rolename.equals("Student") || rolename.equals("Parent") ){ %>
                            <li><a href="newuserupdates.do"><i class="material-icons">person</i>Update Profile</a></li>
<% }%>
<% if (rolename.equals("Administrator")){ %>
                            <li><a href="newuserupdatea.do"><i class="material-icons">person</i>Update Profile</a></li>
<% }%>
                            <li role="seperator" class="divider"></li>
                            <li><a href="referuser.do"><i class="material-icons">person_add</i>Refer a User</a></li>

                     <% if (rolename.equals("Developer") || rolename.equals("Administrator") || rolename.equals("Coordinator")){ %>
                            <li><a href="assignpin.do"><i class="material-icons">comment</i>Assign PIN</a></li>
                            <li><a href="attendance.do"><i class="material-icons">assignment_ind</i>Attendance List</a></li>


<% }%>
<% if (rolename.equals("Developer") ){ %>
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
                <h2>USER MANAGEMENT</h2>  <br/><br/><a href="listallstudent.do"><button>List All Application User</button></a>
            </div>

               
               
            <div class="row clearfix">
                <!-- Task Info -->
                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">  
                    <div class="card">
                        <div class="header">
                            <h2>Create User</h2>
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
                            <html:form action ="oesadmin" method ="Post" enctype="multipart/form-data" >
                             <table border="0"cellpadding="3" cellspacing="" bgcolor='' focus="username">

<tr>
    <td colspan="3" ><div align="center"><h2><font>User's Information Registration </font></h2></div></td>
    </tr>

	<tr>
                           <td colspan="3" align="right"><div align="left">All Information on this Interface is important. However, you can choose to leave out your parent and instructor email address.</div></td>
                           </tr>
                          <tr>
							<tr>
                           <td colspan="3" align="right" bgcolor="#CCCCCC"><div align="left">All Information on this Interface is important.</div></td>
                           </tr>
                          <tr>
                            <td width="336" align="right"><sup><font color="red"><strong>*</strong></font></sup>First Name:</td>
                            <td colspan="2" align="left"><html:text styleClass="teamNoticeBox" property="firstName" styleId="firstName" /></td>
                          </tr>
                          <tr>
                            <td align="right" class=""> <sup><font color="red"><strong>*</strong></font></sup>Last Name:</td>
                            <td colspan="3" align="left"><html:text styleClass="teamNoticeBox" property="lastName" styleId="lastName" />                          </tr>
                          
                          <tr>
                            <td align="right">Guardian Email:</td>
                            <td colspan="1" align="left"><html:text styleClass="teamNoticeBox" property="emailAddress" styleId="emailAddress" /></td>
                            <td align="left"><div class="monthCalBodyDayItem">It is advisable to enter your email or someone email close to you here. If you lose your password, you can use this email to find it.<div></td>
          
                          </tr>
                           <tr>
                            <td align="right"><sup><font color="red"></font></sup>Instructor Email:</td>
                            <td colspan="1" align="left"><html:text styleClass="teamNoticeBox" property="instructor" styleId="instructor"/> </td>
                            <td width="370" align="left"><a href="javascript:show('addemail')" >Click Here To Assign Teachers To Receive Emails For Subjects</a></td>
                          </tr>
 <tr>
                            <td align="right" class=""> Role Assignment:</td>
                            <td colspan="2"><select name="rolename">
                                <option value="Student">Student</option>
                                <option value="University-Student">University Student</option>
                                <option value="Teacher">Teacher</option>
                                <option value="Lecturer">Lecturer</option>
                                <option value="Administrator">Administrator</option>
                                <option value="University-Administrator">University Administrator</option>
                                <option value="Facilitator">Facilitator</option>
                                <option value="Director">Training Coordinator</option>
                                <option value="State Admin">State Administrator</option>
                                <option value="Fed Admin">Federal Administrator</option>
                                </select></td>
                          </tr>
                           <tr>
                            <td align="center" colspan="3" ><div id="addemail" style="DISPLAY:none" align="center"> 
<table width="50%" border="0" align="center">
  <tr>
    <td colspan="2" > <div align="center" ><strong>Class Teachers Emails To Receive Feedback Emails On This Student </strong></div></td>
  </tr>
  <tr>
    <td width="40%"><div align="right">Mathematics:</div></td>
    <td width="60%"><input name= "mathsemail" /></td>
  </tr>
  <tr>
    <td><div align="right">English:</div></td>
    <td><input name= "englishemail" /></td>
  </tr>
  <tr>
    <td><div align="right">Chemistry:</div></td>
    <td><input name= "chemistryemail" /></td>
  </tr>
  <tr>
    <td><div align="right">Physics:</div></td>
    <td><input name= "physicsemail" /></td>
  </tr>
  <tr>
    <td><div align="right">Biology:</div></td> 
    <td><input name= "biologyemail" /></td>
  </tr>
  <tr>
    <td><div align="right">Economics:</div></td>
    <td><input name= "economicsemail" /></td>
  </tr>
  <tr>
    <td><div align="right">Commerce:</div></td>
    <td><input name= "commerceemail" /></td>
  </tr>
  <tr>
    <td><div align="right">History:</div></td>
    <td><input name= "historyemail" /></td>
  </tr>
  <tr>
    <td><div align="right">Literature:</div></td>
    <td><input name= "literaturemail" /></td>
  </tr>
 <tr>
    <td><div align="right">Computer:</div></td>
    <td><input name= "computeremail" /></td>
  </tr>
</table>
                            </div></td>
                          </tr>
                          <tr>
                            <td align="right">
                            <sup><font color="red"></font></sup>Parent Email:</td>
                            <td colspan="2" align="left"><input class="teamNoticeBox" name="parent" id="parent1"/></td>
                          </tr>
                          
                          <tr>
                            <td align="right" class=""> Sex:</td>
                            <td colspan="2"><html:select styleClass="teamNoticeBox" property="sex">
                                <html:option value="Male">Male</html:option>
                                <html:option value="Female">Female</html:option>
                                </html:select></td>
                          </tr>
					      <tr>
                          <td align="right"><sup><font color="red"><strong>*</strong></font></sup>Telephone Number:</td>
                          <td width="72" align="left"><html:text property = "phone" styleClass="teamNoticeBox"  styleId="phone"/></td>
                          <td width="370" align="left" class="monthCalBodyDayItem">International Phone Format e.g (2348023238832) without + </td>
					      </tr>
                        <tr>
                           <td colspan="3" align="right" bgcolor="#CCCCCC"><div align="left">Demography Details: It is important for better support on education reports. The more you select an area the more focus administrators attach to that area.  </div></td>
                           </tr>  
                          
                         <tr>
                            <td align="right" class=""> <sup><font color="red"><strong>*</strong></font></sup>Student Class:</td>
                            <td colspan="2"><html:select styleClass="teamNoticeBox" property="schoolClass" styleId="schoolClass">
                                   <html:option value="Pry1">Pry 1 / Basic 1</html:option>
                                <html:option value="Pry2">Pry 2 / Basic 2</html:option>
                                <html:option value="Pry3">Pry 3 / Basic 3</html:option>
                             <html:option value="Pry4">Pry 4 / Basic 4</html:option>
                                <html:option value="Pry5">Pry 5 / Basic 5</html:option>
                                <html:option value="Pry6">Pry 6 / Basic 6</html:option>
                                <html:option value="JSS1">JSS 1 / Basic 7</html:option>
                                <html:option value="JSS2">JSS 2 / Basic 8</html:option>
                                <html:option value="JSS3">JSS 3 / Basic 9</html:option>
                                <html:option value="SSS1">SSS 1 </html:option>
                                <html:option value="SSS2">SSS 2 </html:option>
                                 <html:option value="SSS3">SSS 3 </html:option> 
                                <html:option value="UTME">UTME Prep. Class</html:option>
                                <html:option value="Post-UTME">Post-UTME Prep. Class</html:option>
                                <html:option value="Coaching">Out of School Prep Coaching Class</html:option>
                                <html:option value="Module 1">Training School Module 1</html:option>
                                <html:option value="Module 2">Training School Module 2</html:option>
                                <html:option value="Module 3">Training School Module 3</html:option>
                                <html:option value="Module 4">Training School Module 4</html:option>
                                <html:option value="Undergraduate">University Undergraduate</html:option>
                                <html:option value="PG-MSc">University MSc. Post-Graduate </html:option>
                                <html:option value="PG-PhD">University PhD. Post-Graduate </html:option>
                                <html:option value="PG-MPhi">University MPh. Post-Graduate </html:option>
                                <html:option value="Diploma">Diploma</html:option>
                                <html:option value="Lecturers">Lecturers</html:option>
                                <html:option value="Non-Teaching Staff">Non-Teaching Staff</html:option>
                                <html:option value="Administrator">Administrator</html:option>

                                </html:select></td> 
                          </tr>
                          <tr>
                            <td align="right"><sup><font color="red"><strong>*</strong></font></sup>Class Name:</td>
				<td align="left"><html:select  styleClass="teamNoticeBox" property="schoolName" >
                                <html:option value="Class A">Class A</html:option>
                                <html:option value="Class B">Class B</html:option>
                                <html:option value="Class C">Class C</html:option>
                                <html:option value="Class D">Class D</html:option>
                                <html:option value="Class E">Class E</html:option>
                                
                                
                                </html:select> </td>
                          </tr>

                   <tr>
                            <td align="right" class=""> State:</td>
                            <td colspan="2"><select name="state">
                             <option value="Abia">Abia State</option>
                                <option value="Kaduna">Kaduna State</option>
                                <option value="Adamawa">Yola State</option>
                                <option value="Anambra">Anambra State</option>
                                <option value="Sokoto ">Sokoto State</option>
                                <option value="Osun">Osun State</option>
                                <option value="Ekiti">Ekiti State</option>
                                <option value="Kwara">Kwara State</option>
                                <option value="Lagos">Lagos State</option>
                                <option value="Kastina">Kastina State</option>
                                <option value="Ondo">Ondo State</option>
                                <option value="FCT">FCT State</option>
                                <option value="Bauchi">Bauchi State</option>
                                <option value="Bayesa">Bayesa State</option>
                                <option value="Kano">Kano State</option>
                                <option value="Zamfara">Zamfara State</option>
                                <option value="Enugu">Enugu State</option>
                                <option value="Gomebe">Gombe State</option
                                <option value="Akwa ibom">Akwaibom State</option>
                                <option value="Imo">Imo State</option>
                                <option value="Jigawa">Jigawa State</option>
                                <option value="Rivers">Rivers State</option>
                                <option value="Benue">Benue State</option>
                                <option value="Borno">Borno State</option>
                                <option value="Cross river">Cross river State</option>
                                <option value="Delta">Delta State</option>
                                <option value="Ebonyi">Ebonyi State</option>
                                <option value="Kebbi">Kebbi State</option>
                                <option value="Kogi">Kogi State</option>
                                <option value="Kwara">Kwara State</option>
                                <option value="Nassarawa">Nassarawa State</option>
                                <option value="Niger">Niger State</option>
<option value="Taraba">Taraba State</option>
<option value="Oyo">Oyo State</option>
<option value="Ogun">Ogun State</option>
<option value="Plateau">Plateau State</option>  
                            <option value="Taraba">Taraba State</option>




                                </select></td>
                          </tr>       
                           <tr>
                               <td><div align="right">Select The School To Attach Student</div></td>
                                    <td><select class="teamNoticeBox" name="schoolacro" id="parentName1">
                                  <% for (; it1.hasNext(); ){    
                                    
                                    SchoolDetails lessonsEquationTO11 = (SchoolDetails)it1.next();
                                            String st = lessonsEquationTO11.getSchoolName();
                                            String acro = lessonsEquationTO11.getCodeSchool();

                                    %>
                                               
                                                   <option value="<%=acro%>"><%=st%></option>
                                              <%}%>                                                         
                                             </select></td>					     
                        </tr>
                     

                         <tr>
                           <td colspan="3" align="right" bgcolor="#CCCCCC"><div align="left">Login Details: Login Details: Your username & password should not have space in it. Please note this. In case you forget your username and password, kindly check your mail. </div></td>
                           </tr>
      

       
                         <tr>
                         <td colspan="3">&nbsp;</td>
                         </tr>
	
	
          
                         <tr>
                         <td align="right"><sup><font color="red"><strong>***</strong></font></sup>Username:</td>
                         <td colspan="2" align="left"><html:text styleClass="teamNoticeBox" property="username" styleId="username1" /> </td>
                         </tr>
                         <tr>
                         <td align="right"><sup><font color="red"><strong>***</strong></font></sup>Password:</td>
                         <td colspan="2" align="left"><html:password styleClass="teamNoticeBox"  property="password" styleId="password1" /></td>
                         </tr>
                         <tr>
                         <td align="right"><sup><font color="red"><strong>***</strong></font></sup>Password Again:</td>
                         <td colspan="2" align="left"><html:password styleClass="teamNoticeBox" property="passwordAgain" styleId="passwordAgain1" /></td>
                        </tr>
      
                          <tr> 
                            <td height="20"></td>
                            <td colspan="2"><div class="g-recaptcha" data-sitekey="6Ld5GwcUAAAAAAZL8kRk8vo95RuX27HJ3deJaeFF"></div><br/></td>
                          </tr>   
                          
                          <tr> 
                            <td height="20"></td>
                            <td colspan="2"><html:submit>Submit Teachers/Students Details</html:submit>
</td>
                          </tr>
                        </table>
                 </html:form>
                        </div>
                    </div>
</div>
</div>

<div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                    <div class="card">
                        <div class="header">
                            <h2>Student List Management</h2>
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
                            <div class="table-responsive">
                                                            </div>
                        </div>
                    </div>
                </div>
                <!-- #END# Task Info -->
                           </div>
        </div>
    </section>

  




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

if(subj == 'comment'){

show(subj);

} 
if(subj == 'addschool'){

show(subj);hide('addteacher');hide('addassignment');hide('addquestion');hide('addattach')

} 

if(subj == 'addteacher'){

show(subj);hide('addschool');hide('addassignment');hide('addquestion');hide('addattach')

}

if(subj == 'addassignment'){

show(subj);hide('addschool');hide('addteacher');hide('addquestion');hide('addattach')

}

if(subj == 'addquestion'){

show(subj);hide('addschool');hide('addassignment');hide('addteacher');hide('addattach')

}


if(subj == 'addattach'){

show(subj);hide('addschool');hide('addassignment');hide('addquestion');hide('addteacher')

}



$('#username1').focusout(function(){

 var username = document.getElementById('username1').value;
alert("the username: "+username);

$.ajax({
        type: "POST",
        url: "checkuserup.do",
        data: {username: username},
        dataType: 'json',
       success: function (data, status) {
             

                                   if(data){
                                   alert("You cannot use this Username. It is available on the system. Please, try to start or end your username with a number and capital case. Avoid empty username and password. " );

                                     }else{
                                   alert("Thanks! You can continue using this username and password. Please try to avoid empty space. If you don't your username and password may behave irrationally. Thank you." );

                                   }


         
                      }, 
		  error: function (xhr, desc, err) {
  		  console.log(xhr);
                  console.warn(xhr.responseText);
		  console.log("Desc: " + desc + "\nErr:" + err);
 		 }
   	 });    
	});



</script>


  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>

</html>

</c:if>