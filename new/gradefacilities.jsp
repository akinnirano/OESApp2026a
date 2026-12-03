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
 Facilities schdetails1 = (Facilities)request.getSession().getAttribute("facilitiespack"); 
 String codeschool = (String)request.getSession().getAttribute("codeschool"); 

 Iterator it = null;
 Iterator it6 = null;

 DBFrameworkGeneralLogin report3 = new DBFrameworkGeneralLogin();
  Collection areaall = report3.getAllRoles();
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
 Collection school11 = report3.getAllSchoolForExams();
 if (null != school11 ){
             it6 = school11.iterator();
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


document.forms[0].action = "updatefacilitiesaction.do?method=execute";  
document.forms[0].submit();

  return true;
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
     sessionyear = ""+year1+"/"+year2;

}catch(Exception e){
e.printStackTrace();
}
}




if(monthno >= 8 && monthno <= 12){
term = "term 1";
}

if(monthno >= 1 && monthno <= 4){
term = "term 2";
}

if(monthno >= 5 && monthno <= 7){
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
                <h2>UPDATE SCHOOL FACILITIES</h2>
            </div>

               
               
            <div class="row clearfix">
                <!-- Task Info --> 
                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                    <div class="card">
                        <div class="header">
                            <h2>Update School</h2><br/><br/>
<div><p>SAFETY CHECKLIST FOR RESUMPTION OF SCHOOLS</p>
<p>This safety check list for resumption of schools is an assessment tool for evaluators, schools owners and
management designed to do the following:
<ul><li>Determine whether the school meetsthe standard of safety recommended for resumption.</li>
<li>Assist school management objectively in assessing the level of school safety andsecurity;</li>
<li> Help school management in clearly identifying areas of weakness/improvement;</li>
<li> Serve as a centralized tracker of safety issues in schools;</li></ul> </p>
<p>The objective of the safety check list is to work towards whole school safety, reduce risk of harm and focus on
studentwell-being,which includes all aspects of hygiene, safety and security ofthe student. It is a good starting
point to assess the status of safety (similar to a health check-up).</p>
<p>Using the identified parameters of safety in this checklist, a school can clearly and objectively assessits areas of
strengths and weaknesses and identify concrete steps in addressing gaps. Such an assessment also helps
strengthen existing systems to make them more efficient and robust.
<ul><li> If the standards are met - the school marks "YES" in the column;</li>

<li>If the standards are not met it will mark "NO";</li>

<li> "NA" (Not Applicable) if the prescribed standard is not necessary to be complied by the school using this"
checklist.</li>
</ul></p></div> 
                            <ul class="header-dropdown m-r--5">
                                <li class="dropdown">
                                    <a href="javascript:void(0);" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">
                                        <i class="material-icons">more_vert</i>
                                    </a>
                                    <ul class="dropdown-menu pull-right">
                                        <li><a href="createsubject.do">Add Subject</a></li>
                                        <li><a href="createterm.do">Add Term</a></li>

                                    </ul>
                                </li>
                            </ul>
                        </div>
                                                 
                         <div class="body">

 <% if(null != userP.getState() && rolename.equals("Administrator")){ %> <a href="http://applications.oes.com.ng/OESWebApp/showschoolaction.do?codeschool=<%=userP.getParentName()%>&state=<%=userP.getState()%>" nk" class="btn btn-danger">SCHOOL SAFETY CHECKLIST : COVID-19 &raquo;</a> &nbsp;
<a href="http://applications.oes.com.ng/OESWebApp/showfacultyaction.do?codeschool=<%=userP.getParentName()%>"  class="btn btn-danger">FACILITY CHECKLIST : &raquo;</a>&nbsp;
<a href="http://applications.oes.com.ng/OESWebApp/showhealthaction.do?codeschool=<%=userP.getParentName()%>"  class="btn btn-danger">HEALTH CHECKLIST :&raquo;</a>&nbsp;
<a href="http://applications.oes.com.ng/OESWebApp/showtransportationaction.do?codeschool=<%=userP.getParentName()%>"  class="btn btn-danger">TRANSPORTATION CHECKLIST : &raquo;</a>&nbsp;<br/>
<hr/><a href="http://applications.oes.com.ng/OESWebApp/showvirtuallearningaction.do?codeschool=<%=userP.getParentName()%>"  class="btn btn-danger">VIRTUAL LEARNING CHECKLIST :&raquo;</a>&nbsp;
<a href="http://applications.oes.com.ng/OESWebApp/showcommunicationaction.do?codeschool=<%=userP.getParentName()%>"  class="btn btn-danger">COMMUNICATION TOOL CHECKLIST :&raquo;</a>&nbsp;<%}else{%>
<a href="http://applications.oes.com.ng/OESWebApp/showfacultyaction.do?codeschool=<%=codeschool %>"  class="btn btn-danger">FACILITY CHECKLIST : &raquo;</a>&nbsp;
<a href="http://applications.oes.com.ng/OESWebApp/showhealthaction.do?codeschool=<%=codeschool %>"  class="btn btn-danger">HEALTH CHECKLIST :&raquo;</a>&nbsp;
<a href="http://applications.oes.com.ng/OESWebApp/showtransportationaction.do?codeschool=<%=codeschool %>"  class="btn btn-danger">TRANSPORTATION CHECKLIST : &raquo;</a>&nbsp;<br/>
<hr/><a href="http://applications.oes.com.ng/OESWebApp/showvirtuallearningaction.do?codeschool=<%=codeschool %>"  class="btn btn-danger">VIRTUAL LEARNING CHECKLIST :&raquo;</a>&nbsp;
<a href="http://applications.oes.com.ng/OESWebApp/showcommunicationaction.do?codeschool=<%=codeschool %>"  class="btn btn-danger">COMMUNICATION TOOL CHECKLIST :&raquo;</a>&nbsp;
<a href="http://applications.oes.com.ng/OESWebApp/showschoolaction.do?codeschool=<%=codeschool %>" nk" class="btn btn-danger">SCHOOL SAFETY CHECKLIST : COVID-19 &raquo;</a> &nbsp;
<hr/>
                               <%}%>

 <div align="Center"> <br/><FONT COLOR="BLUE">FACILITIES GRADING</FONT> </div>
<% if (rolename.equals("Developer") || rolename.equals("Administrator")) {%>
                            <html:form  action="updatefacilitiesaction" enctype="multipart/form-data">
                              <div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">School</label>
                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line">
                                                <input type="text" name="school" value="<%=codeschool %>" class="form-control" placeholder="Enter School Name">
                                                <input type="hidden"  name="term" value="<%=term%>" >
                                                <input type="hidden"  name="sessionyear" value="<%=sessionyear %>" >
                                            </div>
                                        </div>
                                    </div>
                                </div> 
                         
                          <div><h3>Building /School Premises </h3><div>
     <input type="hidden"  name="schoolsafetyindicator" value="Building /School Premises" class="form-control">
<div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2"><div>1.  The School Building structure is stable, secured and in
good condition 
                   <input type="hidden"  name="sisStableSecure" value="The School Building structure is stable, secured and in good condition" class="form-control">
                             

 </div></label>
                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
<div><input type="radio"  name="gradeGivenOnStability"  value="Yes" id="Yes" /><label for="Yes">Yes</label><br>
<input type="radio"  name="gradeGivenOnStability" value="No" id="No" /><label for="No">No</label><br>
<input type="radio" name="gradeGivenOnStability" value="NA" id="NA" /><label for="NA">NA</label>
</div>
                                            </div>
                                        </div>
                                    </div>
                                </div>




                              <div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">2. Is there any public display of banners, posters to promote social distancing and orientate learners and
                                                        teachers on preventive measures  </label>
          <input type="hidden"  name="displaceBanner" value="Is there any public display of banners, posters to promote social distancing and orientate learners and teachers on preventive measures" class="form-control"> </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                             <div><input type="radio"  name="gradeGivenOnPublicity"  value="Yes" id="Yes1"><label for="Yes1">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnPublicity" value="No" id="No1"><label for="No1">No</label><br>
                                                    <input type="radio" name="gradeGivenOnPublicity" value="NA" id="NA1"><label for="NA1">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>



                                                   <div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">3. Has the school environment been fumigated, disinfected and decontaminated</label>
         <input type="hidden"  name="hasFumigated" value="Has the school environment been fumigated, disinfected and decontaminated"> 
                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                             <div><input type="radio"  name="gradeGivenOnFumigation"  value="Yes"  id="Yes2"><label for="Yes2">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnFumigation" value="No"  id="No2"><label for="No2">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnFumigation" value="NA"  id="NA2"><label for="NA2">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>




                                               <div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">4. There is a functional water system and adequate number of water taps for all students</label>
                  <input type="hidden"  name="hasFunctionalWater" value="There is a functional water system and adequate number of water taps for all students">
                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                             <div><input type="radio"  name="gradeGivenOnWater"  value="Yes" id="Yes3"><label for="Yes3">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnWater" value="No" id="No3"><label for="No3">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnWater" value="NA" id="NA3"><label for="NA3">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                                <div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">5. Waste is properly managed an disposed regularly</label>
                                   <input type="hidden"  name="hasWasteManageDispose" value="There is a functional water system and adequate number of water taps for all students">
 </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                             <div><input type="radio"  name="gradeGivenOnWasteManageDispose"  value="Yes" id="Yes4"><label for="Yes4">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnWasteManageDispose" value="No" id="No4"><label for="No4">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnWasteManageDispose" value="NA" id="NA4"><label for="NA4">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

<div><h3>Safety and Security </h3><div>
    <input type="hidden"  name="schoolSafetySecurityIndicator" value="Safety and Security">
                                                <div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">1.  The School is fenced with only one entrance and exit</label>
                           <input type="hidden"  name="isSchoolFenced" value="The School is fenced with only one entrance and exit">
         </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                             <div><input type="radio"  name="gradeGivenOnFence"  value="Yes" id="Yes6"> <label for="Yes6">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnFence" value="No" id="No6"> <label for="No6">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnFence" value="NA" id="NA6">  <label for="NA6">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>


                 <div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">2.    Entrance and Exit into the School premises is secured and well manned by a Security Personnel</label>
<input type="hidden"  name="gradeGivenOnEntrance" value="Entrance and Exit into the School premises is secured and well manned by a Security Personnel">

                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                                <div><input type="radio"  name="scoreGivenOnFence"  value="Yes" id="Yes7"> <label for="Yes7">Yes</label><br>
                                                    <input type="radio"  name="scoreGivenOnFence" value="No" id="No7"> <label for="No7">No</label><br>
                                                     <input type="radio"  name="scoreGivenOnFence" value="NA" id="NA7">  <label for="NA7">NA</label>
                                                  </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

            <div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">3. Hand Sanitiser, Hand Washing Basing with running water are available at the entrance into the school premises</label>
<input type="hidden"  name="hasHandSanitiser" value="Hand Sanitiser, Hand Washing Basing with running water are available at the entrance into the school premises">
                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                                 <div><input type="radio"  name="gradeGivenOnSanitiser"  value="Yes" id="Yes8"> <label for="Yes8">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnSanitiser" value="No" id="No8"> <label for="No8">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnSanitiser" value="NA" id="NA8">  <label for="NA8">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>


<div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">4. Are infrared thermometers provided for temperature checks at the Entrance into the school premises</label>
<input type="hidden"  name="hasInfrared" value="4. Are infrared thermometers provided for temperature checks at the Entrance into the school premises">
                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                                 <div><input type="radio"  name="gradeGivenOnInfraredThemometers"  value="Yes" id="Yes9"> <label for="Yes9">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnInfraredThemometers" value="No" id="No9"> <label for="No9">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnInfraredThemometers" value="NA" id="NA9">  <label for="NA9">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>


<div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">5.  Access to the School premises by visitors is controlled and monitored using a register</label>
<input type="hidden"  name="isEntranceControlled" value="4. Access to the School premises by visitors is controlled
and monitored using a register">
                                    </div> 
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                                 <div><input type="radio"  name="gradeGivenOnEntranceControlled"  value="Yes" id="Yes10"> <label for="Yes10">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnEntranceControlled" value="No" id="No10"> <label for="No10">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnEntranceControlled" value="NA" id="NA10">  <label for="NA10">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

  <div><h3>Classrooms, Halls & Laboratories </h3><div>
    <input type="hidden"  name="schoolClassroomIndicator" value="4. Are infrared thermometers provided for temperature checks at the Entrance into the school premises">
<div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">1.  The classrooms size are adequate, properly ventilated
and suitable for physical distancing</label>
<input type="hidden"  name="isSchoolClassroomAdequate" value="4. Are infrared thermometers provided for temperature checks at the Entrance into the school premises">
                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                                 <div><input type="radio"  name="gradeGivenOnClassroomAdequate"  value="Yes" id="Yes11"> <label for="Yes11">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnClassroomAdequate" value="No" id="No11"> <label for="No11">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnClassroomAdequate" value="NA" id="NA11">  <label for="NA11">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>



<div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">2.  The Hall is properly ventilated and suitable for physical
distancing</label>
<input type="hidden"  name="isHallVentilated" value="2.  The Hall is properly ventilated and suitable for physical
distancing">

                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                                 <div><input type="radio"  name="gradeGivenOnHallVentilation"  value="Yes" id="Yes12"> <label for="Yes12">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnHallVentilation" value="No" id="No12"> <label for="No12">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnHallVentilation" value="NA" id="NA12">  <label for="NA12">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>



<div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">3.There is provision of hand washing basing with running
water</label>
<input type="hidden"  name="hasHandWashingProvision" value="3.There is provision of hand washing basing with running
water">
                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                                 <div><input type="radio"  name="gradeGivenOnWashingProvision"  value="Yes" id="Yes13"> <label for="Yes13">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnWashingProvision" value="No" id="No13"> <label for="No13">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnWashingProvision" value="NA" id="NA13">  <label for="NA13">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>


<div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">4. There are hand sanitizers at strategic locations</label>
                                        <input type="hidden"  name="hasHandClassroomSanitizers" value="4. There are hand sanitizers at strategic locations">  </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                                 <div><input type="radio"  name="gradeGivenOnClassroomSanitizers"  value="Yes" id="Yes14"> <label for="Yes14">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnClassroomSanitizers" value="No" id="No14"> <label for="No14">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnClassroomSanitizers" value="NA" id="NA14">  <label for="NA14">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>


<div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">5. The Desk and Chairs are arranged to ensure 1-Metre
Spacing between Learners.</label>
<input type="hidden"  name="isDeskChairsArrangement" value="5. The Desk and Chairs are arranged to ensure 1-Metre
Spacing between Learners.">

                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                                 <div><input type="radio"  name="gradeGivenOnDeskChairs"  value="Yes" id="Yes15"> <label for="Yes15">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnDeskChairs" value="No" id="No15"> <label for="No15">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnDeskChairs" value="NA" id="NA15">  <label for="NA15">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>



<div><h3>Toilets </h3><div> 
    <input type="hidden"  name="schoolTolietIndicator" value="Toilets ">
<div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">1.  The school has separate functional toilets for boys and girls.</label>
                                        <input type="hidden"  name="isSchoolSeparateToliet" value="1.  The school has separate functional toilets for boys and girls. ">
                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                                 <div><input type="radio"  name="gradeGivenOnSeparateToliet"  value="Yes" id="Yes16"> <label for="Yes16">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnSeparateToliet" value="No" id="No16"> <label for="No16">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnSeparateToliet" value="NA" id="NA16">  <label for="NA16">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>


<div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">2. Number of toilets is in proportion to number of Students.</label>
                                    </div>
                                    <input type="hidden"  name="isNoOfTolietProportion" value="2. Number of toilets is in proportion to number of Students.">
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                                 <div><input type="radio"  name="gradeGivenOnTolietProportion"  value="Yes" id="Yes17"> <label for="Yes17">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnTolietProportion" value="No" id="No17"> <label for="No17">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnTolietProportion" value="NA" id="NA17">  <label for="NA17">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>


<div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">3. Hygiene of the toilets is maintained regularly.</label>
                                        <input type="hidden"  name="hasTolietHygene" value="3. Hygiene of the toilets is maintained regularly.">
                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                                 <div><input type="radio"  name="gradeGivenOnTolietHygene"  value="Yes" id="Yes18"> <label for="Yes18">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnTolietHygene" value="No" id="No18"> <label for="No18">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnTolietHygene" value="NA" id="NA18">  <label for="NA18">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>


<div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">4. The use of the toilets are monitored by designated individuals.</label>
                                        <input type="hidden"  name="isTolietMonitored" value="4. The use of the toilets are monitored by designated individuals.">
                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                                 <div><input type="radio"  name="gradeGivenOnTolietMonitored"  value="Yes" id="Yes19"> <label for="Yes19">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnTolietMonitored" value="No" id="No19"> <label for="No19">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnTolietMonitored" value="NA" id="NA19">  <label for="NA19">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>



<div><h3>Sport Facilities, Play Ground & Swimming Pool  </h3><div> 
    <input type="hidden"  name="schoolSportIndicator" value="Sport Facilities, Play Ground & Swimming Pool ">

<div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">1.  All Safety Instructions pertaining to use of equipments
and facilities are displayed prominently.</label>
    <input type="hidden"  name="isSchoolSafetyInstruction" value="1.  All Safety Instructions pertaining to use of equipments
    and facilities are displayed prominently.">

                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                                 <div><input type="radio"  name="gradeGivenOnSafetyInstruction"  value="Yes" id="Yes20"> <label for="Yes20">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnSafetyInstruction" value="No" id="No20"> <label for="No20">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnSafetyInstruction" value="NA" id="NA20">  <label for="NA20">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>



<div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">2. Special care, caution and continuous supervision of
sporting facilities, play ground and swimming pool.</label>
<input type="hidden"  name="isSpecialCare" value="2. Special care, caution and continuous supervision of
sporting facilities, play ground and swimming pool.">

                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                             <div><input type="radio"  name="gradeGivenOnSpecialCare"  value="Yes" id="Yes21">
                                                <label for="Yes21">Yes</label><br>
                                                <input type="radio"  name="gradeGivenOnSpecialCare" value="No" id="No21">
                                                   <label for="No21">No</label><br>
                                                   <input type="radio"  name="gradeGivenOnSpecialCare" value="NA" id="NA21">
                                                    <label for="NA21">NA</label>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

<div class="row clearfix"><br/><br/>
                                    <div class="col-lg-4 col-md-4 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">3.The facilities and equipments are safe, cleaned and
maintained regularly</label>
<input type="hidden"  name="hasFacilitiesSafety" value="2. Special care, caution and continuous supervision of
sporting facilities, play ground and swimming pool.">
                                    </div>
                                    <div class="col-lg-6 col-md-6 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line"> 
                                             <div><input type="radio"  name="gradeGivenOnFacilitiesSafety"  value="Yes" id="Yes22">
                                                   <label for="Yes22">Yes</label><br>
                                                   <input type="radio"  name="gradeGivenOnFacilitiesSafety" value="No"  id="No22">
                                                    <label for="No22">No</label><br>
                                                    <input type="radio"  name="gradeGivenOnFacilitiesSafety" value="NA"  id="NA22">
                                                     <label for="NA22">NA</label>
                                                 </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

         <% if (rolename.equals("Developer")  || rolename.equals("Administrator") ) {%>

                                <div class="row clearfix">
                                    <div class="col-lg-offset-2 col-md-offset-2 col-sm-offset-4 col-xs-offset-5">
                                      <a href="javascript:validateFormOnSubmit(this);" >  <button type="button" class="btn btn-primary m-t-15 waves-effect">UPDATE SCHOOL FACILITIES DETAILS <i class="material-icons">send</i></button> </a>
                                    </div><br/> </div>
<%}%>
                               
                            </html:form>
<%}else{%> Form will be opened to Portal Administrator. <%}%>
                        </div><br/>
                    </div>
                    </div>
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


<script>

function confirmation() {
	var answer = confirm("This profile will be lost forever! Are you sure you want to delete?");
	if (answer){
		alert("Deletion Process is on!")
	}
	else{
		alert("Thanks for not deleting!")
                  return false;
	}
}
</script>

  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>

</html>

</c:if>