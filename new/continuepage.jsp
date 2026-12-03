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
com.hremsoft.oes.*, com.hremsoft.oes.Event" %>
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
 
    String host = "smtp.gmail.com";
final String username = "moderator@hremsoft.com";
      final String password = "20!Mod20A";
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
String multiAnswer="", answerReal="", answerRealValue="", email="", answer = "";
 Iterator it = null;
 Iterator it2 = null;

String comp = userP.getFullName();
String query= (String)request.getSession().getAttribute("query");  

String rolename = "";
try{ 
        rolename = userP.getRoleUserFk().getName(); 
    }catch(Exception e){
             e.printStackTrace();
          
           }  
if(null == rolename) {
        rolename = userP.getStateOfOrigin(); 
}

 String mathEmail = null, engEmail = null, chemEmail = null, phyEmail = null, bioEmail= null, ecoEmail=null, litEmail=null, geoEmail=null, comEmail=null, accEmail=null, compEmail = null, goveEmail=null, hisEmail=null, agrEmail=null;
  comp = userP.getFullName();
SchoolDetails schDetailPart = new SchoolDetails();
 try{
schDetailPart  = report22.getASchoolLocalGovernment(userP.getParentName());
 }catch(Exception e){
             e.printStackTrace();
          
           }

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


}else{

year2 = year1+1;
System.out.println("in the test"+year1+","+year2);

}
  
%>
<%
Collection collectall = new ArrayList();
int sizeq = 0, scoreObtained =0;
Lessons  lesson = new Lessons();
 Collection less = (Collection)request.getSession().getAttribute("question");
   
   //  Question[] quest = less.getTheQuestions(); 
          if(null != less){
	sizeq = less.size();   //length;
		
            
                               
                 lesson = (Lessons)request.getSession().getAttribute("lesson"); 
                  scoreObtained = (Integer)request.getSession().getAttribute("scoreobtained"); 
                 System.out.println("the value of the scoreObtained is" + scoreObtained);
                 int sizeh = sizeq/2;
                }
            String subject = "Successful Result Report on OES ..!";
     String msgText = "<i>Dear Teacher!</i><br><br>";
        msgText += "<b>We hope you are having a wonderful day!</b><br>";
        msgText += "<font color=red>Your candidate " +userP.getFirstName() + " " +userP.getLastName()+ " with email address "+ userP.getEmail() + ".  <br/><br/>After practising on OES, the system marked your candidate and it was observed that his / her score is: "+ scoreObtained +" correct marks out of " +sizeq +" total questions.<br/>" +"<br/>The lesson topic treated is: " +lesson.getLessonTitle()+".</font>";
         msgText += "<br><br>Regards, <br>Online Exams Moderator,<br><b>Hremsoft OES Limited.</b>";

           try{

              if(lesson.getLessonIntro().trim().equals("WMQ") || lesson.getLessonIntro().trim().equals("JMQ")){
              mathEmail = userP.getTheInviteesFk().getEmail2().trim();
              email = mathEmail;
                }
if(lesson.getLessonIntro().trim().equals("WEQ") || lesson.getLessonIntro().trim().equals("JEQ")){
             engEmail = userP.getTheInviteesFk().getEmail3().trim();
              email = engEmail;
                }
if(lesson.getLessonIntro().trim().equals("WCQ") || lesson.getLessonIntro().trim().equals("JCQ")){
              chemEmail = userP.getTheInviteesFk().getEmail4().trim();
              email = chemEmail;
                }
if(lesson.getLessonIntro().trim().equals("WPQ") || lesson.getLessonIntro().trim().equals("JPQ")){
              phyEmail = userP.getTheInviteesFk().getEmail5().trim();
              email = phyEmail;
                }
if(lesson.getLessonIntro().trim().equals("WBQ") || lesson.getLessonIntro().trim().equals("JB1Q")){
              bioEmail = userP.getTheInviteesFk().getEmail6().trim();
              email = bioEmail;
                }
if(lesson.getLessonIntro().trim().equals("WE1Q") || lesson.getLessonIntro().trim().equals("JE1Q")){
              ecoEmail = userP.getTheInviteesFk().getEmailName2().trim();
              email = ecoEmail;
                }
if(lesson.getLessonIntro().trim().equals("WC1Q") || lesson.getLessonIntro().trim().equals("JCOQ")){
              comEmail = userP.getTheInviteesFk().getEmailName3().trim();
              email = comEmail;
                }
if(lesson.getLessonIntro().trim().equals("WHQ") || lesson.getLessonIntro().trim().equals("JHQ")){
              hisEmail = userP.getTheInviteesFk().getEmailName4().trim();
              email = hisEmail;
                }
if(lesson.getLessonIntro().trim().equals("WLQ") || lesson.getLessonIntro().trim().equals("JLQ")){
              hisEmail = userP.getTheInviteesFk().getEmailName5().trim();
              email = litEmail;
                }
if(lesson.getLessonIntro().trim().equals("WECCCE") || lesson.getLessonDescription().trim().equals("Computer")){
              compEmail = userP.getTheInviteesFk().getEmailName6().trim();
              email = compEmail;
                }    
     
           try{ 
                 email= emailusernow;
                 to = email;
                       
           
            report22.sendEmail(username, password, emailusernow, subject, msgText);
              
             }catch(Exception e){
             e.printStackTrace();
          
           }
}catch(Exception e){
             e.printStackTrace();
          
           }

     String msgText1 = "<i>Dear Instructor!</i><br><br>";
        msgText1 += "<b>We hope you are having a wonderful day!</b><br>";
        msgText1 += "<font color=red>Your candidate " +userP.getFirstName() + " " +userP.getLastName()+ " with email address "+ userP.getEmail() + ".  <br/><br/>After practising on OES, the system marked your candidate and it was observed that his / her score is: "+ scoreObtained +" correct marks out of " +sizeq +" total questions.<br/>" +"<br/>The lesson topic treated is: " +lesson.getLessonTitle()+".</font>";
         msgText1 += "<br><br>Regards, <br>Online Exams Moderator,<br><b>Hremsoft OES Limited.</b>";

               try{ 
                 email= emailusernow;
                 to = email;
        
           
            report22.sendEmail(username, password, emailusernow, subject, msgText1);
             }catch(Exception e){
             e.printStackTrace();
          
           }

  String msgText2 = "<i>Dear Instructor!</i><br><br>";
        msgText2 += "<b>We hope you are having a wonderful day!</b><br>";
        msgText2 += "<font color=red>Your candidate " +userP.getFirstName() + " " +userP.getLastName()+ " with email address "+ userP.getEmail() + ".  <br/><br/>After practising on OES, the system marked your candidate and it was observed that his / her score is: "+ scoreObtained +" correct marks out of " +sizeq +" total questions.<br/>" +"<br/>The lesson topic treated is: " +lesson.getLessonTitle()+".</font>";
         msgText2 += "<br><br>Regards, <br>Online Exams Moderator,<br><b>Hremsoft OES Limited.</b>";

            try{ 
              
         email= emailusernow1;
                 to = email;
                       
           
            report22.sendEmail(username, password, emailusernow1, subject, msgText2);

 }catch(Exception e){
             e.printStackTrace();
          
           }

%>

<%


String[] strYear  = {"Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"};
int[] lscore = new int[12];
int[] tScore = new int[12];
int[] aScore = new int[12];
double[] judge = new double[12];
double[] position = new double[12];
double[] res = new double[12];

%><%--
Score[] quest1 ;
if (null != lesson){
quest1  = report22.getSchoolScoreLessonQuestion(lesson.getLessonTitle().trim(), userP.getId());


Collection colExpected = report22.getSchoolTotalLessonQuestion(lesson.getId(), userP.getId());
Event[] event1 = new Event[colExpected.size()];
%><%
//DecimalFormat df1 = new DecimalFormat("#");
Iterator bit11 = colExpected.iterator();
int countScore1 = 0;
int ctScore1 = 0;
int coScore1 = 0;
double countD1 = 0.0;
double countValue1= 0.0;


if (null != colExpected ){
 for (int po=0; bit11.hasNext(); po++){
             Event lesson2 = (Event)bit11.next();
			    event1[po] =lesson2; 


 }
}			

 for (int pf = 0; pf<12; pf++){

if (null != event1 && null != quest1){
   
 

             for (int pf1 = 0; pf1<event1.length; pf1++){
                         String[] dt = event1[pf1].getStartDate().split(" ");
                                   if ( dt[5].equals("2016") ){
                              if (new java.util.Date(event1[pf1].getStartDate()).getMonth() == pf ){

			         ctScore1 = ctScore1 + new Integer(event1[pf1].getName()).intValue();
					
                    			 }

			
			 }
}

			       for (int p=0; p<quest1.length; p++){


             			  if ((new java.util.Date(quest1[p].getTimeCompleted()).getMonth() == pf)){

			         countScore1 = countScore1 + quest1[p].getScore().intValue();
					
					countValue1 = countValue1 + 1.0;
                    			 }

			
			 }
          


}
 lscore[pf] = countScore1;
      tScore[pf] = ctScore1;
      countScore1 = 0;
ctScore1 =0;
       position[pf]= countValue1;
judge[pf] = ((double)tScore[pf]/(position[pf]*2.0));
}

       

}

%>
<%
         //   final double[][] data = new double[][]{   {210, 300, 320, 265, 299},   {200, 304, 201, 201, 340}   };
            DefaultCategoryDataset dataset = new DefaultCategoryDataset();
      for (int p=0; p<strYear.length; p++){
             
             dataset.setValue(lscore[p], "Actual Score Obtained", strYear[p]);
            dataset.setValue(tScore[p], "Total Estimated Score", strYear[p]);
			
	  }
                                           module = (String)request.getSession().getAttribute("module"); 
                                         String  query4 = (String)request.getSession().getAttribute("query"); 

                                String  year = (String)request.getSession().getAttribute("year"); 
                                String valulesson = "";
                               if (null != year && "" != year ){
                                  valulesson =  "Score History in year " +year + " on module " +module+ " for " +query4 + " Subject";
                                } else {
                                   if(null != lesson){
                                  valulesson = "Score History on Topic " +lesson.getLessonTitle();
                                          }else{
                                valulesson = "Score History on 2014 Simulated Exams";

                                         }
                                 }
 
           // final CategoryDataset dataset = DatasetUtilities.createCategoryDataset(countCtnIn, "", product);

            final JFreeChart chart = ChartFactory.createBarChart3D(
                    comp + "  " +  valulesson, "Practice Year 2012/2013", "Score", dataset, PlotOrientation.VERTICAL, true, true, false);

            final CategoryPlot plot = chart.getCategoryPlot();
            plot.setForegroundAlpha(0.5f);
          //  plot.setRangeGridLinePaint(new Color(200, 231, 236));
            chart.setBackgroundPaint(new Color(249, 231, 236));
            chart.getTitle().setPaint(Color.blue);
 
     
 
     

            try {
                final ChartRenderingInfo info = new ChartRenderingInfo(new StandardEntityCollection());
                final File file1 = new File("\\images\\areachart.png");
                ChartUtilities.saveChartAsPNG(file1, chart, 900, 600, info);
            } catch (Exception e) {
                out.println(e);
            }

--%>




<!DOCTYPE html>
<html>
 
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge">
    <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
    <title>Report Sheet | OES Student Report - Application </title>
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

          .myselect {
            width: 100%;
            overflow: hidden;
            text-overflow: ellipsis;
           }
    </style>
<script>
function validateFormOnSubmit(theForm) {
var reason = "";
	
var comment= document.getElementById ("comment");if(comment.value  == "" )  { alert('Please enter your  comment');  return false;    }   

document.forms[0].action = "addreportaction.do?method=execute";  
document.forms[0].submit();

  return true;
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
                <h2 >STUDENT REPORT MANAGEMENT</h2>
            </div>

               
               
            <div class="row clearfix">
                <!-- Task Info -->
                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                    <div class="card">
                        <div class="header">
                            <h2>Generate Report Details</h2>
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
                       <table width="100%"> <tr>
                            <td colspan="2"><h3>Result Score Obtained </h3></td>
                          </tr>
                          <tr>
                            <td colspan="2" class="responsive" ><font size="+1" color="blue">Total Result Score =  <%=scoreObtained %>
                             out of <%=sizeq%> questions.</font> </td> 
                          </tr>
                              
                          </table>   
                        <html:form action="checkcontinue.do" ><table width="" border="0">
                          
<% 
request.getSession().removeAttribute("scoreobtained"); 
  %>
                          <tr>
                            <td class="dateFormat" colspan="3"  class="responsive"></td>
                          </tr>
                          <tr>
                            <td colspan="3"  class="responsive">&nbsp;</td>
                          </tr>
                          <tr>
                            <td colspan="3"  class="responsive"><strong><h2><font color="#FF0000">Answers To Questions With Explanations </h2></strong><hr/></td>
                          </tr>
                          

                         <% int i = 1 ;
        	          it = less.iterator();
	                 	%>
 
                          <% for (; it.hasNext(); ){  
                          Question questionTO = (Question)it.next();
                          %> 
                          <%-- c:forEach var ="resultList" items="${question}" --%>
                          <% answer ="answer" + i; %>
                          <% System.out.println("the value of i = "+i); %>
                          <% QuestionSubmit sAns = (QuestionSubmit)session1.getAttribute("answerquestion"); System.out.println("the value of i = "+sAns.getAnswer1()); String anC = questionTO.getTheAnswerFk().getAnswer();%>
                          <tr>
                            <td colspan="2"><strong><%= i%>.<%-- =questionTO.getId()--%></strong>&nbsp;&nbsp;<%=questionTO.getQuestion()%><br/>
                                <br/></td><%if (i == 1){%><%if (!sAns.getAnswer1().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                          <%if (i == 2){%><%if (!sAns.getAnswer2().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 3){%><%if (!sAns.getAnswer3().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 4){%><%if (!sAns.getAnswer4().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 5){%><%if (!sAns.getAnswer5().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 6){%><%if (!sAns.getAnswer6().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 7){%><%if (!sAns.getAnswer7().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 8){%><%if (!sAns.getAnswer8().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 9){%><%if (!sAns.getAnswer9().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 10){%><%if (!sAns.getAnswer10().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                         <%if (i == 11){%><%if (!sAns.getAnswer11().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                          <%if (i == 12){%><%if (!sAns.getAnswer12().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 13){%><%if (!sAns.getAnswer13().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 14){%><%if (!sAns.getAnswer14().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 15){%><%if (!sAns.getAnswer15().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 16){%><%if (!sAns.getAnswer16().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 17){%><%if (!sAns.getAnswer17().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 18){%><%if (!sAns.getAnswer18().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 19){%><%if (!sAns.getAnswer19().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 20){%><%if (!sAns.getAnswer20().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 21){%><%if (!sAns.getAnswer21().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                          <%if (i == 22){%><%if (!sAns.getAnswer22().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 23){%><%if (!sAns.getAnswer23().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 24){%><%if (!sAns.getAnswer24().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 25){%><%if (!sAns.getAnswer25().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 26){%><%if (!sAns.getAnswer26().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 27){%><%if (!sAns.getAnswer27().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 28){%><%if (!sAns.getAnswer28().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 29){%><%if (!sAns.getAnswer29().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 30){%><%if (!sAns.getAnswer30().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 31){%><%if (!sAns.getAnswer31().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                          <%if (i == 32){%><%if (!sAns.getAnswer32().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 33){%><%if (!sAns.getAnswer33().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 34){%><%if (!sAns.getAnswer34().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 35){%><%if (!sAns.getAnswer35().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 36){%><%if (!sAns.getAnswer36().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 37){%><%if (!sAns.getAnswer37().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 38){%><%if (!sAns.getAnswer38().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 39){%><%if (!sAns.getAnswer39().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 40){%><%if (!sAns.getAnswer40().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 41){%><%if (!sAns.getAnswer41().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                          <%if (i == 42){%><%if (!sAns.getAnswer42().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 43){%><%if (!sAns.getAnswer43().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 44){%><%if (!sAns.getAnswer44().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 45){%><%if (!sAns.getAnswer45().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 46){%><%if (!sAns.getAnswer46().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 47){%><%if (!sAns.getAnswer47().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 48){%><%if (!sAns.getAnswer48().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 49){%><%if (!sAns.getAnswer49().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 50){%><%if (!sAns.getAnswer50().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 51){%><%if (!sAns.getAnswer51().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                          <%if (i == 52){%><%if (!sAns.getAnswer52().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 53){%><%if (!sAns.getAnswer53().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 54){%><%if (!sAns.getAnswer54().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 55){%><%if (!sAns.getAnswer55().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 56){%><%if (!sAns.getAnswer56().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 57){%><%if (!sAns.getAnswer57().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 58){%><%if (!sAns.getAnswer58().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 59){%><%if (!sAns.getAnswer59().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 60){%><%if (!sAns.getAnswer60().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 61){%><%if (!sAns.getAnswer61().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                          <%if (i == 62){%><%if (!sAns.getAnswer62().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 63){%><%if (!sAns.getAnswer63().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 64){%><%if (!sAns.getAnswer64().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 65){%><%if (!sAns.getAnswer65().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 66){%><%if (!sAns.getAnswer66().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 67){%><%if (!sAns.getAnswer67().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 68){%><%if (!sAns.getAnswer68().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 69){%><%if (!sAns.getAnswer69().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 70){%><%if (!sAns.getAnswer70().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        
                      <%if (i == 71){%><%if (!sAns.getAnswer71().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                          <%if (i == 72){%><%if (!sAns.getAnswer72().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 73){%><%if (!sAns.getAnswer73().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 74){%><%if (!sAns.getAnswer74().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 75){%><%if (!sAns.getAnswer75().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 76){%><%if (!sAns.getAnswer76().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 77){%><%if (!sAns.getAnswer77().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 78){%><%if (!sAns.getAnswer78().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 79){%><%if (!sAns.getAnswer79().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 80){%><%if (!sAns.getAnswer80().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                         
                        <%if (i == 81){%><%if (!sAns.getAnswer81().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                          <%if (i == 82){%><%if (!sAns.getAnswer82().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 83){%><%if (!sAns.getAnswer83().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 84){%><%if (!sAns.getAnswer84().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 85){%><%if (!sAns.getAnswer85().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 86){%><%if (!sAns.getAnswer86().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 87){%><%if (!sAns.getAnswer87().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 88){%><%if (!sAns.getAnswer88().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 89){%><%if (!sAns.getAnswer89().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 90){%><%if (!sAns.getAnswer90().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                   
                     <%if (i == 91){%><%if (!sAns.getAnswer91().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                          <%if (i == 92){%><%if (!sAns.getAnswer92().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 93){%><%if (!sAns.getAnswer93().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 94){%><%if (!sAns.getAnswer94().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 95){%><%if (!sAns.getAnswer95().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 96){%><%if (!sAns.getAnswer96().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 97){%><%if (!sAns.getAnswer97().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 98){%><%if (!sAns.getAnswer98().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 99){%><%if (!sAns.getAnswer99().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 100){%><%if (!sAns.getAnswer100().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                   
                       <%if (i == 101){%><%if (!sAns.getAnswer101().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                          <%if (i == 102){%><%if (!sAns.getAnswer102().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 103){%><%if (!sAns.getAnswer103().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 104){%><%if (!sAns.getAnswer104().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 105){%><%if (!sAns.getAnswer105().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 106){%><%if (!sAns.getAnswer106().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 107){%><%if (!sAns.getAnswer107().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 108){%><%if (!sAns.getAnswer108().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 109){%><%if (!sAns.getAnswer109().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 110){%><%if (!sAns.getAnswer110().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                   
                     <%if (i == 111){%><%if (!sAns.getAnswer111().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                          <%if (i == 112){%><%if (!sAns.getAnswer112().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 113){%><%if (!sAns.getAnswer113().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 114){%><%if (!sAns.getAnswer114().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                     <%if (i == 115){%><%if (!sAns.getAnswer115().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 116){%><%if (!sAns.getAnswer116().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                      <%if (i == 117){%><%if (!sAns.getAnswer117().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                       <%if (i == 118){%><%if (!sAns.getAnswer118().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 119){%><%if (!sAns.getAnswer119().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        <%if (i == 120){%><%if (!sAns.getAnswer120().equals(anC)){%><td><img src="<%= request.getContextPath() %>/images/twrong.jpg" width="20"/></td><%}else{%><td><img src="<%= request.getContextPath() %>/images/tickcorrect.jpg" width="20"/></td><%}%><%}%>
                        </tr>
                          <tr>
                            <td colspan="3"><span class="style13 responsive">Your Selected 
                              Answer:</span> <span>
                                <html:text property="<%=answer%>" styleClass="responsive" />
                                </span><br/>
                              <br/></td>
                          </tr>
                          <tr>
                            <td colspan="3"><span class="style13">Correct Ans:</span><font 
color="#3399FF"><%=questionTO.getTheAnswerFk().getAnswer()%> </font></td>
                          </tr>

                    <%
						  // QuestionSubmit sAns = (QuestionSubmit)session2.getAttribute("answerquestion");
						   System.out.println("the value of i = "+ sAns); 
                            System.out.println("the value of i = "+ questionTO.getTheAnswerFk().getAnswer());
        if (questionTO.getTheAnswerFk().getAnswer().equals(sAns)){
		                           

		%>
                          <tr>
                            
                            <td colspan="3"><font 
color="#3399FF">You can further check our Explanation!!! </font></td></<tr>
                            <%}else{%>
                            <tr><td colspan="3"><font 
color="#3399F0">Kindly check our Explanation!!! </font></td><tr>
                            <%}%>
                          
                          </tr>
                          <tr>
                            <td colspan="3" class="responsive"><span class="style13">Explanation:</span> <font color="#9900CC"><%=questionTO.getTheAnswerFk().getReasons()%><br/>  
                            </font></td>
                           
                          </tr>
<% if (!(null==questionTO.getTheAnswerFk().getAnsPic()   )){  %><tr>
   <td colspan="3"  class="responsive" >
         <img src="<%= request.getContextPath() %>/images/<%=questionTO.getTheAnswerFk().getAnsPic()%>" class="responsive" />
         <hr/></td></tr>
                          <% questionTO = null; }%>
                          <%i = ++i;%>
                          <%}%>
                          <%-- /c:forEach --%>
                          <tr>
                            <td width="127">&nbsp;</td>
                            <td width="389">&nbsp;</td>
                            <td width="389">&nbsp;</td>
                          </tr>
                        </table>
                       
                        
                         </html:form>
                        </div>
                    </div>
</div>
</div>

<%-- div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                    <div class="card">
                        <div class="header">
                            <h2>Comment List Management</h2>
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
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>
                                            <th>#</th>
                                            <th>Comments</th>
                                            <th>Service</th>
                                            <th>Created By</th>
                                            <th>Date</th>


                                          
                                        </tr>
 
                                        </thead>
                                    <tbody>
                              <%  int i=0; for (; it.hasNext(); ){    
                                    i++;
                                     Comments rolel = (Comments)it.next();
                                     String[] str1 = null;
                                    if (null != rolel ){
                                           String str = rolel.getEventname();
                                       //    String[] strp = str.split("/");
                                        //         str1 = strp;
                                    %>
                                        <tr>
                                            <td class=" "><%=i %></td>

                                            <td class=" "><strong><%=rolel.getComment() %></strong></td>
                                           <td class=" "><%=str %></td>
                                             <td class=" "><%=rolel.getUser3().getFullName() %></td>
                                             <td class=" "><%=rolel.getDate() %></td>
                                      <td class=" last"><a href="#"><font color="red">Delete</font></a> | <a href="#">Edit</a>  
                                        </tr> <%}}%>
                                        </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div --%> 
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