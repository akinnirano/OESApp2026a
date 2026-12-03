<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%> 
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean" %>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<%@ taglib uri="http://struts.apache.org/tags-logic" prefix="logic" %>

<%@ page language="java" %>
<%@ page contentType="text/html" %>
<%@ page pageEncoding="utf-8" %> 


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
  if ("1".equals(String.valueOf(session1.getAttribute("oesLocalAdmin")))) {
%>
<jsp:forward page="adminhome.jsp"/>
<%
    return;
  }
  String earlyRole = "";
  try {
    if (userP.getRoleUserFk() != null && userP.getRoleUserFk().getName() != null) {
      earlyRole = userP.getRoleUserFk().getName();
    }
  } catch (Exception ignoredRole) {}
  if ("Parent".equals(earlyRole)) {
%>
<jsp:forward page="parenthome.jsp"/>
<%
    return;
  }
  if ("Student".equals(earlyRole) || "University-Student".equals(earlyRole)) {
%>
<jsp:forward page="studenthome.jsp"/>
<%
    return;
  }
  if ("Teacher".equals(earlyRole) || "Teachers".equals(earlyRole)) {
%>
<jsp:forward page="teacherhome.jsp"/>
<%
    return;
  }
    String from = "info@oes.com.ng";
        String to = "";
        String to1 = "";
 
     String host = "65.99.217.242";

%>
<%
 String user = (String)session1.getAttribute("USER"); 
String module = "";
  module = (String)session1.getAttribute("bundle");
 int userid = userP.getId().intValue();
final String username = "info@ideaex.org";//change accordingly
      final String password = "cielawid2020";//change accordingly
Boolean boolSession =new Boolean("false");
boolSession = (Boolean)session1.getAttribute("isSessionVisited");

Integer daysleft= (Integer)session1.getAttribute("daysleft");
DBFrameworkGeneralLogin  report22 = new DBFrameworkGeneralLogin();
//Collection userfriend = report22.getAllSuggestedUsersDAlumn(userP.getSchoolClass(), "General");
 Date clockinDate = new Date();
 String  emailusernow = (String)request.getSession().getAttribute("instructoremail"); 
 String  emailusernow1 = (String)request.getSession().getAttribute("instructoremail1"); 
System.out.println("the first email: " +emailusernow);
System.out.println("the first email: " +emailusernow1);
if (null == userP.getDescriptionOfOrganisation()){
userP.setDescriptionOfOrganisation("Student"); 
}

  String msgText = "<i>Dear Instructor!</i><br><br>";
        msgText += "<b>We hope you are having a wonderful day and thanks for permitting your student to use OES Module for learning!</b><br>";
        msgText += "<font color=black>Your candidate " +userP.getFirstName() + " " +userP.getLastName()+ " with email address "+ userP.getEmail() + "  has clock in into the OES application system.</font>";
         msgText += "<br><br>Regards, <br>Online Exams Moderator,<br><b>HOES Limited.</b>";
 String rolename = "Student";
try{ 
        rolename = userP.getRoleUserFk().getName(); 
    }catch(Exception e){
             e.printStackTrace();
          
           }  
if(null == rolename) {
        rolename = userP.getStateOfOrigin(); 
}

if (null != emailusernow && boolSession == null ){

try{ 
                 String email= emailusernow;
                 to = email;
                       
           
                 String subject = "Attendance Report on OES ..!";
            report22.sendEmail(username, password, emailusernow, subject, msgText);
              
             }catch(Exception e){
             e.printStackTrace();
          
           }  
boolSession = new Boolean("true");
request.getSession().setAttribute("isSessionVisited", boolSession);

}
      String msgText1 = "<i>Dear Parent!</i><br><br>";
        msgText1 += "<b>We hope you are having a wonderful day and thanks for permitting your Child to use OES Module for learning!</b><br>";
        msgText1 += "<font color=red>Your candidate " +userP.getFirstName() + " " +userP.getLastName()+ " with email address "+ userP.getEmail() + "  has clock in into the OES application system.</font>";
         msgText1 += "<br><br>Regards, <br>Online Exams Moderator,<br><b>HOES Limited.</b>";

if (null != emailusernow1 && boolSession == null ){

            try{ 
                 String email1= emailusernow1;
                 to1 = email1;

            String subject = "Attendance Report on OES..!";
            report22.sendEmail(username, password, to1, subject, msgText1);
 
               System.out.println("Message Send.....");
             }catch(Exception e){
             e.printStackTrace();
          
           }
boolSession = new Boolean("true");
request.getSession().setAttribute("isSessionVisited", boolSession);
}



Collection userfriend = report22.getAllOESSchoolStudents("General", userP.getParentName() );
SchoolDetails schDetailPart = new SchoolDetails();
 try{
schDetailPart  = report22.getASchoolLocalGovernment(userP.getParentName());
 }catch(Exception e){
             e.printStackTrace();
          
           }

          int schoolpopulation = userfriend.size(); 

          ModuleClass moduleavailable = new ModuleClass();
          try{
            moduleavailable  = report22.getSchoolModuleDetail(userP.getParentName());
          }catch(Exception e){
                      e.printStackTrace();
                   
                    }

  String oesClassic = request.getParameter("classic");
  boolean oesSchoolAdmin = "Administrator".equals(rolename)
      || "Proprietor".equals(rolename)
      || "Prioprietor".equals(rolename)
      || "University-Administrator".equals(rolename);
  if (oesSchoolAdmin && !"1".equals(oesClassic)) {
%>
<jsp:forward page="adminhome.jsp"/>
<%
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
   <link type="text/css" rel="stylesheet" media="all" href="<%= request.getContextPath() %>/common/oeschat/oeschat.css" />
    <script src="https://cdn.pubnub.com/sdk/javascript/pubnub.4.21.7.js"></script>
    <script src="https://code.jquery.com/jquery-1.10.1.min.js"></script>
    <script src="https://cdn.zingchart.com/zingchart.min.js"></script>
    <script type="text/javascript" src="https://www.gstatic.com/charts/loader.js"></script>
        <link rel="stylesheet" href="<%=request.getContextPath() %>/bootstrap/styleform.css">
        <style>
            .responsive {
                width: 100%;
                height: auto;
              }
        </style>
 <style>

.tooltip {
  position: relative;
  display: inline-block;
  border-bottom: 1px dotted black;
}

.tooltip .tooltiptext {
  visibility: hidden;
  width: 200px;
  background-color: #1C5D1C;
  color: #fff;
  text-align: center;
  border-radius: 6px;
  padding: 5px 0;


  /* Position the tooltip */
  position: absolute;
  top: 100%;
  left: 50%;
  margin-left: -100px;
}

.tooltip .tooltiptext::after1 {
  content: " ";
  position: absolute;
  top: 100%; /* At the bottom of the tooltip */
  left: 50%;
  margin-left: -5px;
  border-width: 5px;
  border-style: solid;
  border-color: green transparent transparent transparent;
  z-index: 99999;

}

.tooltip .tooltiptext::after {
  content: " ";
  position: absolute;
  bottom: 100%;  /* At the top of the tooltip */
  left: 50%;
  margin-left: -5px;
  border-width: 5px;
  border-style: solid;
  border-color: transparent transparent black transparent;
}

.tooltip{
opacity: 1 !important;
} 

.tooltip:hover .tooltiptext {
  z-index: 999999999999;
  visibility: visible;

}
.zbuttontext {
    position: relative;
    z-index: 99999;
}
</style>
<%

int tTotalValue = 0;
int tTotalScore = 0;
int ptotalscore = 0;

String[] subjects  = {"Mathematics", "English", "Chemistry", "Physics", "Biology", "Economics", "Geography", "Commerce", "Government", "Accounting", "Literature"};
int[] lscore = new int[11];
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
 if (null != userAnswerHistoryTO.getAnswer13()){
if (userAnswerHistoryTO.getAnswer13().equals("upe") || userAnswerHistoryTO.getAnswer13().equals("UPE")){
if (userAnswerHistoryTO.getAnswer5().equals("Mathematics") || userAnswerHistoryTO.getAnswer5().equals("mathematics")){

totalScoreExpected1 = totalScoreExpected1 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore1 = realscore1 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[0]=totalScoreExpected1;
lscore[0]= realscore1;


}

if (userAnswerHistoryTO.getAnswer5().equals("English") || userAnswerHistoryTO.getAnswer5().equals("english")){

totalScoreExpected2 = totalScoreExpected2 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore2 = realscore2 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[1]=totalScoreExpected2;
lscore[1]= realscore2;


}

if (userAnswerHistoryTO.getAnswer5().equals("chemistry") || userAnswerHistoryTO.getAnswer5().equals("Chemistry")){

totalScoreExpected3 = totalScoreExpected3 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore3 = realscore3 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[2]=totalScoreExpected3;
lscore[2]= realscore3;


}

if (userAnswerHistoryTO.getAnswer5().equals("Physics")|| userAnswerHistoryTO.getAnswer5().equals("physics")){

totalScoreExpected4 = totalScoreExpected4 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore4 = realscore4 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[3]=totalScoreExpected4;
lscore[3]= realscore4;

}

if (userAnswerHistoryTO.getAnswer5().equals("Biology") || userAnswerHistoryTO.getAnswer5().equals("biology")){

totalScoreExpected5 = totalScoreExpected5 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore5 = realscore5 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[4]=totalScoreExpected5;
lscore[4]= realscore5;


}


if (userAnswerHistoryTO.getAnswer5().equals("Economics") || userAnswerHistoryTO.getAnswer5().equals("economics")){

totalScoreExpected6 = totalScoreExpected6 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore6 = realscore6 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[5]=totalScoreExpected6;
lscore[5]= realscore6;


}

if (userAnswerHistoryTO.getAnswer5().equals("Geography") || userAnswerHistoryTO.getAnswer5().equals("geography")){

totalScoreExpected7 = totalScoreExpected7 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore7 = realscore7 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[6]=totalScoreExpected7;
lscore[6]= realscore7;


}

if (userAnswerHistoryTO.getAnswer5().equals("Commerce") || userAnswerHistoryTO.getAnswer5().equals("commerce")){

totalScoreExpected8 = totalScoreExpected8 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore8 = realscore8 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[7]=totalScoreExpected8;
lscore[7]= realscore8;


}

if (userAnswerHistoryTO.getAnswer5().equals("Government") || userAnswerHistoryTO.getAnswer5().equals("government")){

totalScoreExpected9 = totalScoreExpected9 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore9 = realscore9 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[8]=totalScoreExpected9;
lscore[8]= realscore9;


}

if (userAnswerHistoryTO.getAnswer5().equals("Account") || userAnswerHistoryTO.getAnswer5().equals("Account")){

totalScoreExpected10 = totalScoreExpected10 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore10 = realscore10 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[9]=totalScoreExpected10;
lscore[9]= realscore10;


}

if (userAnswerHistoryTO.getAnswer5().equals("Literature") || userAnswerHistoryTO.getAnswer5().equals("literature")){

totalScoreExpected11 = totalScoreExpected11 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore11 = realscore11 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[10]=totalScoreExpected11;
lscore[10]= realscore11;

}

}
}

}

}
 } catch (Exception e) {
                out.println(e);
            }

%>



<%
int tTotalValue1 = 0;
int tTotalScore1 = 0;
int ptotalscore1 = 0;

String[] subjects1  = {"Mathematics", "English", "Chemistry", "Physics", "Biology", "Economics", "Geography", "Commerce", "Government", "Accounting", "Agriculture"};
int[] lscore1 = new int[11];
int[] tScore1 = new int[11];
int[] aScore1 = new int[11];
UseranswerHistory[] history1 = new UseranswerHistory[11];
double[] judge1 = new double[11];
double[] position1 = new double[11];
double[] res1 = new double[11];

%><%
String questitle = "Login Interface";
Collection quest11 ;
Users user21 = (Users)request.getSession().getAttribute("users");



 String dateWorld = new Date().toString();
   ClassTypeModule rolel = new ClassTypeModule();  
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
if(monthno < 7){
year2 = year1-1;
System.out.println("in the test1.. "+monthno );

System.out.println("in the test1"+year1+","+year2);
try {
   sessionyear = ""+year1+"/"+year2;

}catch(Exception e){
e.printStackTrace();
}

}else{

year2 = year1+1;

System.out.println("in the test2"+year1+","+year2);
try {
   sessionyear = ""+year1+"/"+year2;


}catch(Exception e){
e.printStackTrace();
}
}
if(monthno >= 7 && monthno <= 12){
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

if(monthno >= 5 && monthno <= 6){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teachers")){
term = "term 3";
} else {
term = "Holiday Lecture";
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



Iterator outstanding = null;
OutstandingBalance outstandingbill = new OutstandingBalance();
Collection collectBill = new ArrayList();
 try{
collectBill = report22.getAllOutstandingBalance1(userP.getIdentificationNumber(), userP.getParentName(), term, sessionyear );
 }catch(Exception e){
             e.printStackTrace();
          
           }

outstanding = collectBill.iterator();
double outstandBill = 0.0;
double balanceleft = 0.0;

double outstandBalance = 0.0;

for (; outstanding.hasNext(); ){ 
   
   OutstandingBalance outBal = (OutstandingBalance)outstanding.next();
  if (null != outBal.getSchoolfees()){
  outstandBill = outstandBill + outBal.getSchoolfees();
}
  if (null != outBal.getAmountPaid()){
  outstandBalance = outstandBalance + outBal.getAmountPaid();
}
 
}
balanceleft = outstandBill - outstandBalance;


//report

Collection schstats = new ArrayList();
int schno =0, schstudentno =0; 
 try{
schstats = report22.getAllSchool();
 }catch(Exception e){
             e.printStackTrace();
          
           }

schno = schstats.size();
int schcount = 0, schcount1 = 0, schcount2 = 0;
Collection schstudentstats = new ArrayList();


 try{
schstudentstats = report22.getAllSchoolStudent();
 }catch(Exception e){
             e.printStackTrace();
          
           }

schstudentno = schstudentstats.size();
Iterator itSud = schstudentstats.iterator();

for(;itSud.hasNext(); ){
 Users userval =  (Users)itSud.next();
if(null != userval.getSchoolClass()){
if(userval.getSchoolClass().startsWith("Primary")){
  ++schcount ;
}

if(userval.getSchoolClass().startsWith("JSS")){
  ++schcount1 ;
}

if(userval.getSchoolClass().startsWith("SSS")){
  ++schcount2 ;
}

}

}


Iterator it612=null;
if (null != schstats ){
            it612 = schstats.iterator();
      }
int schoolnum =  0;
for (int pp=0; it612.hasNext(); pp++){
        SchoolDetails rolels = (SchoolDetails)it612.next();
        System.out.print(userP.getParentName().trim());
        if (null != rolels){
            if( rolels.getCodeSchool().trim().equals(userP.getParentName().trim())){
                ++schoolnum;
                System.out.print(schoolnum);

            }
        }
                                      
}

%>  
 <script language="javascript">
    function markAttendance() {
      var xhr = new XMLHttpRequest();
      xhr.open("POST", "https://applications.oes.com.ng/OESWebApp/addattendanceaction.do?attendance=present/<%=userP.getSchoolClass()%>/<%=questitle%>&userid=<%=userP.getId()%>&schoolid=<%=userP.getSchoolName()%>&school=<%=userP.getParentName()%>&term=<%=term%>&session=<%=sessionyear%>", true);
      xhr.send(null);
      /* ignore result */
    }
  </script>


    
</head>

<body class="theme-red"  onload="markAttendance();">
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
    <nav class="navbar navbar-light bg-green bg-lighten-5 navbar-default"  style="overflow-x:auto;">
        <div class="container-fluid">
  
            <div class="navbar-header">
               
                <a href="https://applications.oes.com.ng/OESWebApp/dashboard.do"><img src="<%= request.getContextPath() %>/images/logo.png" width="60"  alt="User" /><font color="white"> Online Education System</font></a>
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
<% if (rolename.equals("Developer") || rolename.equals("Administrator") || rolename.equals("Prioprietor")  || rolename.equals("University-Administrator")  || rolename.equals("Federal Admin") || rolename.equals("State Admin") ){ %>

                    <li class="pull-right"><a href="javascript:void(0);" class="js-right-sidebar" data-close="true" 
><i class="material-icons">more_vert</i></a></li>  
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
<% if (rolename.equals("Developer") ||  rolename.equals("University-Administrator") ||  rolename.equals("Head of Department") ||  rolename.equals("State Admin")   ||  rolename.equals("Federal Admin") ){ %>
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
          
  <div class="menu"> 
                <ul class="list">
                    <li class="header">MAIN NAVIGATION <a  title="Clicking on this button will help the user in storing his or her attendance."  href="https://applications.oes.com.ng/OESWebApp/addattendanceaction.do?attendance=present&type=Attendance_SignIn&role=<%=rolename%>&userid=<%=userP.getId()%>&schoolid=<%=userP.getSchoolName()%>&school=<%=userP.getParentName()%>&term=<%=term%>&session=<%=sessionyear%>"><button>Attendance</button></a>OES-No: <%=userP.getIdentificationNumber()%></li>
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
                <h2>DASHBOARD</h2>

            </div>
<div>
<input type="hidden" name="channel" value="ch_<%=userP.getParentName()%>" id="channel1" /> <input type="hidden" name="channel2" value="" id="channel2" /> <input type="hidden" name="username" value="<%=userP.getUsername()%>" id="user" /><input type="hidden" name="username1" value="" id="chatpartner" /> </strong></div>
            </div>
            <!-- Widgets --> 
<% if(rolename.equals("Student") || rolename.equals("University-Student")) {%>

<% if(!userP.getParentName().equals("BBS") && !(userP.getSchoolClass().equals("JSS1ENTRANCEEXAMS") || userP.getSchoolClass().equals("JSS2ENTRANCEEXAMS") || userP.getSchoolClass().equals("JSS3ENTRANCEEXAMS") || userP.getSchoolClass().equals("SSS1ENTRANCEEXAMS") || userP.getSchoolClass().equals("SSS2ENTRANCEEXAMS") || userP.getSchoolClass().equals("SSS3ENTRANCEEXAMS") || userP.getSchoolClass().equals("PAST Questions"))) { %>

                <div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <a href="myclassroomlesson.do"><div class="info-box bg-cyan hover-expand-effect">
                        <div class="icon"><img src="<%= request.getContextPath() %>/assets/classroom.jpg" width="80" height="100"/>
                        </div>
                        <div class="content">
                            <div class="text">MY CLASSROOM</div>
                            <div class="number count-to" data-from="0" data-to="56" data-speed="1000" data-fresh-interval="20"></div>
                        </div> 
                         
                    </div></a>
                        
                </div>

                <div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <a href="mytestroom.do"><div class="info-box bg-light-green hover-expand-effect">
                        <div class="icon"><img src="<%= request.getContextPath() %>/assets/test.jpg" width="80" height="100"/>
                        </div>
                        <div class="content">
                            <div class="text">MY TEST ROOM</div>
                            <div class="number count-to" data-from="0" data-to="56" data-speed="1000" data-fresh-interval="20"></div>
                        </div> 
                    </div></a>
                </div> 
               <div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <a href="myexamsroom.do"><div class="info-box bg-pink hover-expand-effect">
                        <div class="icon"><img src="<%= request.getContextPath() %>/images/question/exams.png" width="80" height="100"/>
                        </div>
                        <div class="content">
                            <div class="text">TERMINAL EXAMINATION ROOM</div>
                            <div class="number count-to" data-from="0" data-to="56" data-speed="1000" data-fresh-interval="20"></div>
                        </div> 
                    </div></a>
                </div>
               <div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <a href="mylaboratoryrooms.do"><div class="info-box bg-red hover-expand-effect">
                        <div class="icon"><img src="<%= request.getContextPath() %>/assets/classroom.jpg" width="80" height="100"/>
                        </div>
                        <div class="content">
                            <div class="text">MY LABORATORY ROOM</div>
                            <div class="number count-to" data-from="0" data-to="56" data-speed="1000" data-fresh-interval="20"></div>
                        </div> 
                    </div></a>
                </div> 
<%}%>

<% if(!userP.getParentName().equals("BBS") && (userP.getSchoolClass().equals("JSS1ENTRANCEEXAMS") || userP.getSchoolClass().equals("JSS2ENTRANCEEXAMS") || userP.getSchoolClass().equals("JSS3ENTRANCEEXAMS") || userP.getSchoolClass().equals("SSS1ENTRANCEEXAMS") || userP.getSchoolClass().equals("SSS2ENTRANCEEXAMS") || userP.getSchoolClass().equals("SSS3ENTRANCEEXAMS"))) { %>
               <div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <a href="entranceexamination.do"><div class="info-box bg-light-blue hover-expand-effect">
                        <div class="icon"><img src="<%= request.getContextPath() %>/images/question/exams.png" width="80" height="100"/>
                        </div>
                        <div class="content">
                            <div class="text">ENTRANCE EXAMINATION ROOM</div>
                            <div class="number count-to" data-from="0" data-to="56" data-speed="1000" data-fresh-interval="20"></div>
                        </div> 
                    </div></a>
                </div>

<%}%>

<% if(userP.getParentName().equals("BBS")) { %>
               <div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <a href="bbsexamination.do"><div class="info-box bg-light-blue hover-expand-effect">
                        <div class="icon"><img src="<%= request.getContextPath() %>/images/question/exams.png" width="80" height="100"/>
                        </div>
                        <div class="content">
                            <div class="text">OES BEST BRAINS EXAMINATION ROOM</div>
                            <div class="number count-to" data-from="0" data-to="56" data-speed="1000" data-fresh-interval="20"></div>
                        </div> 
                    </div></a>
                </div>

<%}%>
          
<%}%>
<% if(rolename.equals("Developer")) {%>
  <div class="row clearfix">
                <div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <div class="info-box bg-pink hover-expand-effect">
                        <div class="icon">
                            <i class="material-icons">person_add</i>
                        </div>
                        <div class="content">
                            <div class="text">ALL USERS IN SCHOOL</div>
                            <div class="number count-to" data-from="0" data-to="5255" data-speed="15" data-fresh-interval="20"><%= schstudentno %></div>
                             
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <div class="info-box bg-cyan hover-expand-effect">
                        <div class="icon">
                            <i class="material-icons">person_add</i>
                        </div>
                        <div class="content"> 
                            <div class="text">TOTAL PRIMARY USERS</div>
                            <div class="number count-to" data-from="0" data-to="56" data-speed="1000" data-fresh-interval="20"><%= schcount %></div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <div class="info-box bg-light-green hover-expand-effect">
                        <div class="icon">
                            <i class="material-icons">person_add</i>
                        </div>
                        <div class="content">
                            <div class="text">TOTAL JSS SECONDARY USERS</div>
                            <div class="number count-to" data-from="0" data-to="43" data-speed="1000" data-fresh-interval="20"><%= schcount1 %></div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <div class="info-box bg-orange hover-expand-effect">
                        <div class="icon">
                            <i class="material-icons">person_add</i>
                        </div>
                        <div class="content">
                            <div class="text">EXTERNAL STUDENTS SECONDARY USERS</div>
                            <div class="number count-to" data-from="0" data-to="225" data-speed="1000" data-fresh-interval="20"><%= schcount2 %></div>
                        </div>
                    </div>
                </div>
 <div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <div class="info-box bg-orange hover-expand-effect">
                        <div class="icon">
                          <i class="material-icons">home</i>
                        </div>
                        <div class="content">
                            <div class="text">TOTAL SCHOOLS</div>
                            <div class="number count-to" data-from="0" data-to="99" data-speed="1000" data-fresh-interval="20"><%=schoolnum %></div>
                        </div>
                    </div>
                </div>
             <div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <div class="info-box bg-light-green hover-expand-effect">
                        <div class="icon">
                            <i class="material-icons">forum</i>
                        </div>
                        <div class="content">
                            <div class="text">TOTAL COLLABORATORS</div>
                            <div class="number count-to" data-from="0" data-to="43" data-speed="1000" data-fresh-interval="20"></div>
                        </div>
                    </div>
                </div>

<div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <div class="info-box bg-pink hover-expand-effect">
                        <div class="icon">
                            <i class="material-icons">help</i>
                        </div>
                        <div class="content">
                            <div class="text">QUESTIONS WITH ANSWERS</div>
                            <div class="number count-to" data-from="0" data-to="125" data-speed="15" data-fresh-interval="20"></div>
                        </div>
                    </div>
                </div>
            </div> 
<%}%>
<% if(rolename.equals("University-Administrator")) {%>
            <div class="row clearfix">
                <div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <div class="info-box bg-pink hover-expand-effect">
                        <div class="icon">
                            <i class="material-icons">person_add</i>
                        </div>
                        <div class="content">
                            <div class="text">ALL USERS</div>
                            <div class="number count-to" data-from="0" data-to="5255" data-speed="15" data-fresh-interval="20"><%= schoolpopulation %></div>
                        </div>
                    </div>
                </div>
 <div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <div class="info-box bg-orange hover-expand-effect">
                        <div class="icon">
                          <i class="material-icons">home</i>
                        </div>
                        <div class="content">
                            <div class="text">TOTAL SCHOOLS</div>
                            <div class="number count-to" data-from="0" data-to="99" data-speed="1000" data-fresh-interval="20"><%=schoolnum %></div>
                        </div>
                    </div>
                </div>
             <div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <div class="info-box bg-light-green hover-expand-effect">
                        <div class="icon">
                            <i class="material-icons">forum</i>
                        </div>
                        <div class="content">
                            <div class="text">TOTAL COLLABORATORS</div>
                            <div class="number count-to" data-from="0" data-to="43" data-speed="1000" data-fresh-interval="20"></div>
                        </div>
                    </div>
                </div>

<div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <div class="info-box bg-pink hover-expand-effect">
                        <div class="icon">
                            <i class="material-icons">help</i>
                        </div>
                        <div class="content">
                            <div class="text">QUESTIONS WITH ANSWERS</div>
                            <div class="number count-to" data-from="0" data-to="125" data-speed="15" data-fresh-interval="20"></div>
                        </div>
                    </div>
                </div>
            </div> 
<%}%>

            <!-- #END# Widgets -->
            <!-- CPU Usage -->

            <div class="row clearfix">
                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                    <div class="card">
                        
                        <div class="body">
<%String[] videoRoom = userP.getParentName().split("-"); if(null != userP.getQrcode()){ %>
    <% if(rolename.equals("Student")  ) {%>   <div class="card clearfix"><p><b>Instruction</b><br/>Welcome to Online Education System, a place where education is being redefined! <br/><br/>
For you to pick up lectures, please make sure you click on <font color="blue"><b>My Classroom</b> button.</font></div></p>
<div id="printableArea3"  class="card clearfix">Please, print out. <br/> QR code for user tracking (ID Card). <% if(null != userP.getSchoolClass()) { if (userP.getSchoolClass().equals("Module")) { %><br/><a href="<%= request.getContextPath() %>/download/jdk-8u261-windows-x64.exe">Download JDK 8.2</a> <%}}%><br/>
<input type="button" onclick="printPageArea('printableArea3')" value="Print Doc" /><img src="<%= request.getContextPath() %>/images/code/<%=userP.getQrcode()%>" width="200"/></div>
<% }} %> 
<% if(rolename.equals("Student")  ) {%>

                        <div class="body">
 <div class="row">
        <div class="col-md-6 col-lg-4 col-xl-3">
</div>
</div>
</div>
<%}%>
            <div class="row clearfix">
                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                  <!-- <div class="card"> -->  
                        
                        <div class="body">
<% if(rolename.equals("Student")  || rolename.equals("University-Student") ) {%>
<div class="header">
    <% if (rolename.equals("University-Student")){ %><img src="<%= request.getContextPath() %>/images/dboardbanner.png" style="word-wrap:break-word;width:100%;z-index: 99999;"/> <% } %>
    <% if (rolename.equals("Student")){ %>  <img src="<%= request.getContextPath() %>/images/schoolbanner.png" style="word-wrap:break-word;width:100%;z-index: 99999;"/>  <% } %>
                            <div class="row clearfix">
                                <div class="col-xs-12 col-sm-6">
                                    <h2>Modules For Students...</h2>
                                </div>
                                <div class="col-xs-12 col-sm-6 align-right">
                                    <div class="switch panel-switch-btn">
                                    </div>
                                </div>
                                  <!--div class="col-xs-12 col-sm-12 align-center">
                                    <ul id="progressbar">
                        <li  class="active" id="account"><strong>Dashboard</strong></li>
                        <li id="personal"><strong>Classroom / Assignment</strong></li>
                        <li id="payment"><strong>Test/Exams/Entrance</strong></li>
                        <li id="confirm"><strong>Library / Forum / Blog (Announcements)</strong></li>
                    </ul>

                                </div-->

                            </div>
                          <a href="https://applications.oes.com.ng/OESWebApp/out.do" target="_blank" class="btn btn-success">Log Out &raquo;</a>

                        </div>
                        <div class="body">
 <div class="row">
 <div class="row">
  <!-- div class="col-md-6 col-lg-3 col-xl-3" align="center">
           <a href="https://classroom.oes.com.ng/<%=videoRoom[0] %>"> <h6>Video Conferencing, Live Classes</h6></a>
            <div class="tooltip" align="center"><img src="https://applications.oes.com.ng/OESWebApp/images/school/video.jpg" width="50"/><span class="tooltiptext"> As a student, you will be able to check your school calendar, curriculum and lecture notes</span></div>
             
        </div -->
      
        <!-- div class="col-md-6 col-lg-3 col-xl-3" align="center">
           <a href="https://applications.oes.com.ng/OESWebApp/schemeview.do"> <h6>Scheme of Work, Curriculum With Lecture Notes</h6></a>
            <div class="tooltip"><img src="/OESWebApp/download/scheme-of-work.jpg" width="50"/><span class="tooltiptext">As a student, you will be able to check your school calendar, curriculum and lecture notes.</span></div>
            
        </div>
       
       
 <div class="col-md-6 col-lg-3 col-xl-3" align="center">
           <a href="https://applications.oes.com.ng/OESWebApp/booklist.do"> <h6>E- Library Management.</h6></a>
            <div class="tooltip" align="center"><img src="/OESWebApp/download/e-liabrary1.jpg-3.jpg" width="50"/><span class="tooltiptext">As a school, you can check upload books for your self study experience. Click <a href="https://library.oes.com.ng">here to search online oes library. Lots of books!</a></span></div>
     
     </div  -->
 <br/>
   
</div>
        <div class="row">
        <!-- div class="col-md-6 col-lg-3 col-xl-3" align="center"> 
            <a href="https://applications.oes.com.ng/OESWebApp/augment13.do" <h6>Augmented Reality Apps</h6></a>
            <div class="tooltip"><img src="/OESWebApp/download/augmented1-1.jpg" width="50"/><span class="tooltiptext">As a student, you can experience new concept in teaching with Augmented Reality - improving teaching pegagody.</span></div>
        </div --> 
         <div class="col-md-6 col-lg-3 col-xl-3" align="center"> 
            <h6>Timed School Tutorial Questions</h6>
            <div class="tooltip" align="center"><img src="/OESWebApp/download/e-learing.jpg3_.jpg" width="50"/><span class="tooltiptext">As a student, you will be able to simulate external timed exams and also school assignment and test.</span></div>
 <% if (rolename.equals("Student")) {%>
  <table align="center">
<tr><td align="right">
              <!-- p><font color="red"><i class="material-icons">swap_calls</i></font><a href="https://applications.oes.com.ng/OESWebApp/pry13.do"><font size="-2">Primary 1-3</font></a></p -->
              <p><font color="red"><i class="material-icons">edit</i></font><a href="https://applications.oes.com.ng/OESWebApp/mentalwork.do"><font size="-2">Mental Work</font></a></p>
              <p><font color="red"><i class="material-icons">edit</i></font><a href="https://applications.oes.com.ng/OESWebApp/entrance46.do"><font size="-2">Primary 4-6</font></a></p></td>
<td  width="70">&nbsp;&nbsp;</td><td> <p><font color="red"><i class="material-icons">edit</i></font><a href="https://applications.oes.com.ng/OESWebApp/jss13.do"><font size="-2">JSS 1-3</font></a></p>
              <p><font color="red"><i class="material-icons">edit</i></font><a href="https://applications.oes.com.ng/OESWebApp/sss13.do"><font size="-2">SSS 1-3</font></a></p>
              <!-- p><font color="red"><i class="material-icons">edit</i></font><a href="https://applications.oes.com.ng/OESWebApp/babcock.do"><font size="-2">University Post Exams</font></a></p -->
              <!-- p><font color="red"><i class="material-icons">edit</i></font><a href="https://applications.oes.com.ng/OESWebApp/utme13.do"><font size="-2">University SSS 3 Exams</font></a></p--></td></tr>
</table> 

 <%}%> 
        </div>         
       
             <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <a href="https://vscode.dev/"><h6>OES Development IDE (VSCode)<font color="red"><sup>***new</sup></font></h6></a>
            <div class="tooltip"><img src="/OESWebApp/download/images.png" width="50"/><span class="tooltiptext">As a University student, you have the opportunity to be able to programme software using this online tool</span></div>
            </div>
          
            <div class="col-md-6 col-lg-3 col-xl-3" align="center">
                <a href="https://applications.oes.com.ng/OESWebApp/collaborate.do"><h6>Discussion With Teachers</h6></a>
                <div class="tooltip"><img src="<%= request.getContextPath() %>/images/usermgmt.jpg" width="50"/><span class="tooltiptext">As a student, you will be able to discuss with your school teachers.</span></div>
                
            </div>
</div>
</div>
</div>  
<%}%>


<% if(rolename.equals("Parent")  ) {%>
<div class="header">
                            <div class="row clearfix">

                               
                                <%-- div class="col-xs-12 col-sm-12 align-left">
                                    <div class="switch panel-switch-btn"><h2 align="left"> Total School Fees Owing: <font color="red"><strong><%=balanceleft%><br></strong></font></h2><h4 align="left"><font color="blue"><a href="">Pay School Fees Here</a></font></h4>
                                    </div>
                                </div --%>

                      

                                <div class="col-xs-12 col-sm-6">
                                    <h2>Modules For Parents...</h2>
                                </div>
                                <div class="col-xs-12 col-sm-6 align-right">
                                    <div class="switch panel-switch-btn">
                                    </div>
                                </div>
                            </div>
                          <a href="https://applications.oes.com.ng/OESWebApp/out.do" class="btn btn-success">Log Out &raquo;</a>
                        </div>
                        <div class="body">
<div class="row">
<div class="col-md-6 col-lg-3 col-xl-3">
           <a href="https://classroom.oes.com.ng/<%=videoRoom[0]%>/config.disableAP=true&config.disableAEC=true&config.disableNS=true&config.disableAGC=true&config.disableHPF=true&config.stereo=true&config.enableLipSync=false&config.p2p.enabled=false&config.prejoinPageEnabled=false" > <h6>Video Conferencing with Teachers or Admin</h6></a>
            <div class="tooltip"><img src="https://applications.oes.com.ng/OESWebApp/images/school/video.jpg" width="50"/><span class="tooltiptext">As a student, you will be able to check on your teachers or Administrator of the school.</span></div>
            
        </div>

        <div class="col-md-6 col-lg-3 col-xl-3">
            <a href="https://applications.oes.com.ng/OESWebApp/leave.do"><h6>Request Management</h6></a>
            <div class="tooltip"><img src="https://oes.com.ng/wp-content/uploads/2021/09/referal-e1638036055424.jpeg" width="50"/><span class="tooltiptext">As parents, you will be able to request for absence on behalf of your child from schools.</span></div>


        </div>
        <div class="col-md-6 col-lg-3 col-xl-3">
            <a href="https://applications.oes.com.ng/OESWebApp/communicationlist.do"><h6>Communication Book Management</h6></a>
            <div class="tooltip"><img src="/OESWebApp/download/API-icon.png" width="50"/><span class="tooltiptext">As parents, communication with the school teachers on assignment and activities is key, with this interface, you can easily relate with the school.</span></div>
        </div>
   
</div> 


                       </div> 
                   
<%}%>

<% if(rolename.equals("Administrator") || rolename.equals("Developer") || rolename.equals("Proprietor")) {%>
<div class="header"><img src="<%= request.getContextPath() %>/images/schoolbanner.png" style="word-wrap:break-word;width:100%;z-index: 99999;"/>
                            <div class="row clearfix">
                                <div class="col-xs-12 col-sm-6">
                                    <h2>Modules For School / Tertiary Institution Admin...</h2><br/>

                                </div>
                                <div class="col-xs-12 col-sm-6 align-right">
                                    <div class="switch panel-switch-btn">
<% if (rolename.equals("Developer") || rolename.equals("Administrator") || rolename.equals("Teacher") || rolename.equals("Prioprietor")  || rolename.equals("University-Administrator") || !rolename.equals("University-Student") || !rolename.equals("Student") ){ %>

                    <div class="pull-right"><div   class="tooltip"><a href="javascript:void(0);" class="js-right-sidebar" data-close="true"  target="_blank" ><a href="https://applications.oes.com.ng/OESWebApp/html/OES%20Operating%20Manual%20for%20schools.pdf"><i class="material-icons">book</i></a></a><span class="tooltiptext">Click this button to open manual document for the administrators.</span></div> </div> 
                   &nbsp;&nbsp;	&nbsp;	 <div class="pull-right"><div   class="tooltip"><a href="javascript:void(0);" class="js-right-sidebar" data-close="true"><i class="material-icons">more_vert</i></a><span class="tooltiptext">Click this button to open Stakeholder's Relationship Management Slider.</span></div> </div> 
                           <%}%>

 &nbsp;	<div class="tooltip"><a href="out.do"><i class="material-icons">logout</i></a><span class="tooltiptext">Click this button to logout.</span></div>           
 
                                    </div>
                                </div> 
<div class="col-xs-12 align-center">
 </div>
                            </div>
<% if (rolename.equals("Developer") || rolename.equals("Administrator")  || rolename.equals("Prioprietor")  || rolename.equals("University-Administrator") || !rolename.equals("University-Student") || !rolename.equals("Student") ){ %>

                           <hr/>
 <% if(null != userP.getState()){ %>      
    <div class="row">
<div class="tooltip  col-md-4 zbuttontext"><a href="https://applications.oes.com.ng/OESWebApp/createstudent.do" class="btn btn-danger">CREATE BULK USERS </a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your users.</span></div> 
<div class="tooltip col-md-4 zbuttontext"><a href="https://applications.oes.com.ng/OESWebApp/scheme.do" class="btn btn-secondary">CREATE CURRICULUM &raquo;</a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your quality assurance details digitally with this menu.</span></div>
<div class="tooltip col-md-4 zbuttontext"><a href="https://applications.oes.com.ng/OESWebApp/lecture.do" class="btn btn-primary">CREATE NOTES &raquo;</a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your quality assurance details digitally with this menu.</span></div>
</div>
<div class="row">
<div class="tooltip col-md-4"><a href="https://applications.oes.com.ng/OESWebApp/createtest.do" class="btn btn-warning">CREATE  TEST &raquo;</a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your TEST FOR STUDENTS digitally with this menu.</span></div>
 <div class="tooltip col-md-4"><a href="https://applications.oes.com.ng/OESWebApp/createexamination.do" class="btn btn-success">CREATE EXAMINATION &raquo;</a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your EXAMS FOR STUDENTS digitally with this menu.</span></div>
    <div class="tooltip col-md-4"><a href="https://applications.oes.com.ng/OESWebApp/manageviewer.do" class="btn btn-primary mb1 bg-red">MANAGE VIEWERS &raquo;</a><span class="tooltiptext">As a school lecturer or Teacher, you will be able to manage your lecture content viewers with this menu.</span></div>
</div> <%}else{%>
<%-- div class="tooltip"><a href="https://applications.oes.com.ng/OESWebApp/showschoolaction.do?codeschool=<%=userP.getParentName()%>" class="btn btn-danger">SAFETY CHECKLIST: COVID-19 &raquo;&nbsp;</a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your quality assurance details with this menu.</span></div>
&nbsp;&nbsp;&nbsp;&nbsp;  --%>  <div class="row">
<div  class="tooltip col-md-3 zbuttontext"><a href="https://applications.oes.com.ng/OESWebApp/createstudent.do" class="btn btn-danger">CREATE BULK USERS</a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your Students, teacher, administrators with this menu.</span></div>
  
<div class="tooltip col-md-3 zbuttontext"><a href="https://applications.oes.com.ng/OESWebApp/scheme.do" class="btn btn-secondary">CREATE CURRICULUM &raquo;</a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your quality assurance details digitally with this menu.</span></div>
<div class="tooltip col-md-3 zbuttontext"><a href="https://applications.oes.com.ng/OESWebApp/lecture.do" class="btn btn-primary">CREATE NOTES &raquo;</a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your quality assurance details digitally with this menu.</span></div>
</div> 
<div class="row">
<div class="tooltip col-md-3"><a href="https://applications.oes.com.ng/OESWebApp/createtest.do" class="btn btn-warning">CREATE TEST &raquo;</a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your TEST FOR STUDENTS digitally with this menu.</span></div>
 <div  class="tooltip col-md-3"><a href="https://applications.oes.com.ng/OESWebApp/createexamination.do" class="btn btn-success">CREATE EXAMINATION &raquo;</a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your EXAMS FOR STUDENTS digitally with this menu.</span></div>                              <%}}%>
</div><% if (rolename.equals("Developer") || rolename.equals("State Admin")){ %>
<div class="tooltip col-md-3"><a href="https://applications.oes.com.ng/OESWebApp/manageschoolaction.do?state=<%=userP.getState()%>" class="btn btn-outline-success">MANAGE SAFETY CHECKLIST: COVID-19 &raquo;</a><span class="tooltiptext">As a Ministry of Education Admin, you will be able to manage schools quality assurance details with this menu.</span></div>
<div class="col-md-3"><a href="https://applications.oes.com.ng/OESWebApp/createqr.do" class="btn btn-outline-success">GENERATE QRCODE &raquo;</a></div>
<div class="col-md-3"><a href="https://applications.oes.com.ng/OESWebApp/selectmodule.do" class="btn btn-outline-success">SELECT MODULE &raquo;</a></div>
<div class="col-md-3"><a href="https://applications.oes.com.ng/OESWebApp/manageevent.do" class="btn btn-outline-success">CHECK INVITEES &raquo;</a></div></div>

                               <%}%>

                               <br/>
                               <br/>
                       
                        </div>
                        <div class="body">  
<div class="row">
<div class="row"><br/><br/>
<!-- div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://classroom.oes.com.ng/<%=videoRoom[0]%>">Video Conferencing, Live Meetings with Teachers or Parents or Students</a></h6>
            <div class="tooltip"><img src="https://applications.oes.com.ng/OESWebApp/images/school/video.jpg" width="50"/><span class="tooltiptext">As an Admin or Teacher, you will be able to have meetings with PTA members or Events.</span></div>
 
        </div -->
<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://classroom.oes.com.ng/<%=userP.getUsername()%>" >Video Conferencing, Live Classes</a><br/></h6>
            <div class="tooltip"><img src="https://applications.oes.com.ng/OESWebApp/images/school/video.jpg" width="50"/><span class="tooltiptext">As an Admin or Teacher, you will be able to use this to teach curriculum and lecture notes.</span></div>
    
        </div>
           <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/scheme.do" >Calendar, Curriculum With Lecture Notes</a></h6>
            <div class="tooltip"><img src="https://applications.oes.com.ng/OESWebApp/images/sound/education-1200x900.jpeg" width="50"/><span class="tooltiptext">As an Admin, you will be able to create your school scheme of work, and lecture notes.</span></div>
        </div>

      <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/lecture.do" >Teaching Management</a></h6>
           <div class="tooltip"><img src="https://applications.oes.com.ng/OESWebApp/images/collaborate/createlecture.jpg" width="50"/><span class="tooltiptext">As an Admin, you will be able to create your school lecture notes.</span></div>
        </div>
</div>
<%-- div class="row">

        <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/collaboratetopic.do" >Discussion With Teachers</a></h6>
            <div class="tooltip"><img src="/OESWebApp/download/school-callaboration.jpg" width="40"/><span class="tooltiptext">As an Admin, you will be able to create topics and discuss with your school students.</span></div>
        </div>
        <div class="col-md-6 col-lg-3 col-xl-3"  align="center">
            <h6>Timed Practice Questions</h6>
           <div class="tooltip"> <img src="/OESWebApp/download/e-learing.jpg3_.jpg" width="50"/><br/><br/><span class="tooltiptext">As an Admin, you will be able to create and add new external timed exams and also school assignment and test.</span></div>
 <% if (!rolename.equals("University-Administrator")) {%>
<table>
<tr><td>
              <p><font color="red"><i class="material-icons">swap_calls</i></font><a href="https://applications.oes.com.ng/OESWebApp/pry13.do"><font size="-2">Primary 1-3</font></a></p>
              <p><font color="red"><i class="material-icons">swap_calls</i></font><a href="https://applications.oes.com.ng/OESWebApp/entrance46.do"><font size="-2">Primary 4-6</font></a></p></td>
<td>&nbsp;&nbsp;</td><td> <p><font color="red"><i class="material-icons">swap_calls</i></font><a href="https://applications.oes.com.ng/OESWebApp/jss13.do"><font size="-2">JSS 1-3</font></a></p>
              <p><font color="red"><i class="material-icons">swap_calls</i></font><a href="https://applications.oes.com.ng/OESWebApp/sss13.do"><font size="-2">SSS 1-3</font></a></p></td></tr>
</table> 
    
        <%}%>    
        </div>

 <div class="col-md-6 col-lg-3 col-xl-3"  align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/bookupload.do" >E-Library Management.</a></h6>
           <div class="tooltip"> <img src="/OESWebApp/download/e-liabrary1.jpg-3.jpg" width="50"/><br/><br/><span class="tooltiptext">As a school admin, you can upload books for your students to read. For more book for class preparation, check <a href="https://library.oes.com.ng/"> <font color="white"><u>here</u></font></a></span></div>
        </div>
       
       

        <div class="col-md-6 col-lg-3 col-xl-3"  align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/calender.do" >Calendar Management</a></h6>
           <div class="tooltip"> <img src="/OESWebApp/download/calendar.jpg" width="50"/><br/><span class="tooltiptext">As an admin personnel of a school, you will be able to upload the calendar of your school. This will be shown to your student parents too.</span></div>
        </div>
</div>
<div class="row">

        <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/leave.do" >Request Management</a></h6>
            <div class="tooltip"><img src="<%= request.getContextPath() %>/images/work-order-clipart-14.png" width="50"/><br/><span class="tooltiptext">As an admin, you will be able to see list of request for absence from school, posted by parents.</span></div>
        </div>


        <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/communication.do" >Communication Book Management</a></h6>
            <div class="tooltip"><img src="/OESWebApp/download/API-icon.png" width="50"/><br/><br/><span class="tooltiptext">The school admin teacher will be able to initiate a communication with the school parents on assignment and activities of the student.</span></div>
        </div>

<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/createstudent.do" >School User Management</a></h6>
            <div class="tooltip"><img src="<%= request.getContextPath() %>/images/usermgmt.jpg" width="50"/><br/><span class="tooltiptext">As an admin, after the school has been profiled, you will be able to create students that will be able to use the portal from your school.</span></div>
        </div>

      <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/createlpo.do" >Financial Management</a></h6>
            <div class="tooltip"><img src="<%= request.getContextPath() %>/images/naira__Nigeria.png" width="35"/><br/><br/><span class="tooltiptext">As a school owner, cashflow is an important part of any organisation, the organisation has the power to create and store every transaction that 
takes place in the school. This can also be view remotely by the school owners and admin for adequate monitoring.</span></div>
        </div>
</div>
<div class="row">

    <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/createstock.do" >e-Inventory Management</a></h6>
           <div class="tooltip"><img src="/OESWebApp/download/inventory-managementsystem.jpg" width="50"/><br/><span class="tooltiptext">As a school admin or teachers, the stock of the schools can be captured anytime and the system triggers email to the admin whenever the 
the stock goes down below the prioritized level.</span></div>
        </div>

    <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/createinvoice.do" >e-Invoicing Management</a></h6>
           <div class="tooltip"> <img src="/OESWebApp/download/e-invoicing.jpg" width="50"/><br/><br/><span class="tooltiptext">With this solution, invoice document can be generated for parents remotely or via the system.</span></div>
        </div>
<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/health.do" >Health Management</a></h6>
           <div class="tooltip"><img src="/OESWebApp/download/health2-1.jpg" width="50"/><br/></a><span class="tooltiptext">As a school teacher or admin, this module will enable you to capture major particulars of your students as regards to health related areas.</span></div>
        </div>


<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/excursion.do" >Excursion Management</a></h6>
           <div class="tooltip"><img src="/OESWebApp/download/excursion.jpg" width="50"/><br/><br/><span class="tooltiptext">As a school teacher or admin, this module will enable you to capture all major outings you have with your students.</span></div>
        </div>
</div>
<div class="row">
<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/transportation.do" >Transportation Management</a></h6>
             <div class="tooltip"><img src="/OESWebApp/download/transportation.jpg2_.jpg" width="50"/><br/><br/><span class="tooltiptext">As a school teacher or admin, this module will enable you to capture all major school-bus activities your students will enjoy.</span></div>
         </div> 
<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/referral.do" >Referral Management</a></h6>
            <div class="tooltip"><img src="/OESWebApp/download/referal.jpg" width="50"/><br/><span class="tooltiptext">As a school, this module will enable you to capture all major referrals and you can also enjoy benefits from OES application.</span></div>
        </div>


<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/uploadreport.do" >Report Sheet Management</a></h6>
           <div class="tooltip"> <img src="<%= request.getContextPath() %>/images/reportsheet.png" width="50"/><br/><br/><span class="tooltiptext">As a school teacher or admin, this module will enable you to manage student report sheet.</span></div>
       </div>
<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/createtraits.do" >Affective Traits Management</a></h6>
           <div class="tooltip"> <img src="<%= request.getContextPath() %>/images/trait.png" width="50"/><br/><br/><span class="tooltiptext">As a school teacher or admin, this module will enable you to report the affective traits of each student, grade it for parents needs at the end of the term. </span></div>
        </div>
</div>
<div class="row">
<div class="col-md-6 col-lg-3 col-xl-3" align="center"> 
            <h6><a href="https://applications.oes.com.ng/OESWebApp/createblog.do" > Create School Blog</a></h6>
           <div class="tooltip"> <img src="<%= request.getContextPath() %>/images/schoolblog.jpg" width="50"/><br/><span class="tooltiptext">As a school, this module will enable you to capture all major blogs applicable for parents support and guidiance on students for your school. This is termly based.</span></div>
        </div>
   </div>
</div>


                       </div --%>
                   
<%}%>



<% if(rolename.equals("Developer") || rolename.equals("University-Administrator")   ) {%>
<div class="header"><div class="row">    <img src="<%= request.getContextPath() %>/images/dboardbanner.png" style="word-wrap:break-word;width:100%;z-index: 99999;"/>
</div>
                            <div class="row clearfix">
                                <div class="col-xs-12 col-sm-6">
                                    <h2>Modules For School/University Admin...</h2><br/>

                                </div>
                                <div class="col-xs-12 col-sm-6 align-right">
                                    <div class="switch panel-switch-btn">
<% if (rolename.equals("Developer") || !rolename.equals("Administrator") || !rolename.equals("Teacher") || rolename.equals("Prioprietor")  || rolename.equals("University-Administrator") || !rolename.equals("University-Student") || !rolename.equals("Student") ){ %>

                    <div class="pull-right"><div   class="tooltip"><a href="javascript:void(0);" class="js-right-sidebar" data-close="true"><i class="material-icons">more_vert</i></a><span class="tooltiptext">Click this button to open Stakeholder's Relationship Management Slider.</span></div> </div> 
                           <%}%>

                           <a href="https://applications.oes.com.ng/OESWebApp/html/OES%20Operating%20Manual%20for%20schools.pdf"><i class="material-icons">book</i> <div class="tooltip"><a href="out.do"><i class="material-icons">logout</i></a><span class="tooltiptext">Click this button to logout.</span></div>           
 
                                    </div>
                                </div> 
<!-- div class="col-xs-12 align-center">
 <ul id="progressbar">
                        <li class="active" id="account"><strong><font size="-2">Application Dashboard (Update COVID-19 Checklist: Important)</font></strong></li>
                        <li id="personal"><strong><font size="-2">Performance Management (Setup Subjects & Scheme)</font></strong></li>
                        <li id="payment"><strong><font size="-2">Prepare Lecture (Teaching Management)</font></strong></li>
                        <li id="confirm"><strong><font size="-2">Review Lecture / Others</font></strong></li>
                    </ul> </div -->
                            </div>

                           <hr style="width:70%;text-align:left;margin-left:0" />



                               <div class="col-md-3"><a href="https://applications.oes.com.ng/OESWebApp/manageevent.do" class="btn btn-outline-success">CHECK INVITEES &raquo;</a></div>
                            <br/>
                               <hr style="width:70%;text-align:left;margin-left:0" />

                        </div>
                        <div class="body">  
<div class="row">
<div class="row">
<div class="col-md-6 col-lg-3 col-xl-3" align="center">
               <h6><a href="https://applications.oes.com.ng/OESWebApp/lecture.do" >Teaching Management</a></h6>
           <div class="tooltip"><img src="https://applications.oes.com.ng/OESWebApp/images/collaborate/createlecture.jpg" width="50"/><span class="tooltiptext">As an University Admin, you will be able to create your school lecture notes.</span></div>
              </div>
<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://classroom.oes.com.ng/<%=userP.getUsername()%>" >Video Conferencing, Live Classes</a><br/></h6>
            <div class="tooltip"><img src="https://applications.oes.com.ng/OESWebApp/images/school/video.jpg" width="50"/><span class="tooltiptext">As an University Admin, you will be able to use this to teach curriculum and lecture notes.</span></div>
    
        </div>
           <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/scheme.do" >Calendar, Curriculum With Lecture Notes</a></h6>
            <div class="tooltip"><img src="https://applications.oes.com.ng/OESWebApp/images/sound/education-1200x900.jpeg" width="50"/><span class="tooltiptext">As an University Admin, you will be able to create your school scheme of work, and lecture notes.</span></div>
        </div>
  
      <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/createassignment.do" >Assignment Preparation</a></h6>
           <div class="tooltip"><img src="https://applications.oes.com.ng/OESWebApp/images/collaborate/createlecture.jpg" width="50"/><span class="tooltiptext">As an university Admin, you will be able to create your school lecture notes assignment.</span></div>
        </div>
</div>
<div class="row">

        <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/collaboratetopic.do" >Discussion With Teachers</a></h6>
            <div class="tooltip"><img src="<%= request.getContextPath() %>/images/usermgmt.jpg" width="40"/><span class="tooltiptext">As a university Admin, you will be able to create topics and discuss with your school students.</span></div>
        </div>
          <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/attendance.do" >Attendance Management</a></h6>
            <div class="tooltip"><img src="<%= request.getContextPath() %>/images/work-order-clipart-14.png" width="50"/><br/><span class="tooltiptext">As a university Admin, you will be able to see list of attendance for the school and on all activities on the system.</span></div>
        </div>

 <div class="col-md-6 col-lg-3 col-xl-3"  align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/bookupload.do" >E-Library Management.</a></h6>
           <div class="tooltip"> <img src="/OESWebApp/download/e-liabrary1.jpg-3.jpg" width="50"/><br/><br/><span class="tooltiptext">As a university Admin, you can upload books for your students to read. For more book for class preparation, check <a href="https://library.oes.com.ng/"> <font color="white"><u>here</u></font></a></span></div>
        </div>
       
       

        <div class="col-md-6 col-lg-3 col-xl-3"  align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/calender.do" >Calendar Management</a></h6>
           <div class="tooltip"> <img src="<%= request.getContextPath() %>/images/trait.png" width="50"/><br/><span class="tooltiptext">As a university Admin, you will be able to upload the calendar of your school. This will be shown to your student parents too.</span></div>
        </div>
</div>
<%-- div class="row">

        <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/leave.do" >Request Management</a></h6>
            <div class="tooltip"><img src="<%= request.getContextPath() %>/images/work-order-clipart-14.png" width="50"/><br/><span class="tooltiptext">As a university Admin, you will be able to see list of request for absence from school, posted by student.</span></div>
        </div>


       <div class="col-md-6 col-lg-3 col-xl-3" align="center"> 
            <h6><a href="https://applications.oes.com.ng/OESWebApp/createblog.do" > Create School Blog</a></h6>
           <div class="tooltip"> <img src="<%= request.getContextPath() %>/images/schoolblog.jpg" width="50"/><br/><span class="tooltiptext">As a university Admin, this module will enable you to capture all major blogs applicable for student support and guidiance on students for your school. This is termly based.</span></div>
        </div>

<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/createstudent.do" >School User Management</a></h6>
            <div class="tooltip"><img src="<%= request.getContextPath() %>/images/usermgmt.jpg" width="50"/><br/><span class="tooltiptext">As a university Admin, after the school has been profiled, you will be able to create students to use the portal from your school.</span></div>
        </div>

      <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/createlpo.do" >Financial Management</a></h6>
            <div class="tooltip"><img src="<%= request.getContextPath() %>/images/naira__Nigeria.png" width="35"/><br/><br/><span class="tooltiptext">As a university Admin, cashflow is an important part of any organisation, the organisation has the power to create and store every transaction that 
takes place in the school. This can also be view remotely by the school owners and admin for adequate monitoring.</span></div>
        </div>
</div --%>
<%--  div class="row">

    <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/createstock.do" >e-Inventory Management</a></h6>
           <div class="tooltip"><img src="/OESWebApp/download/inventory-managementsystem.jpg" width="50"/><br/><span class="tooltiptext">As a university Admin, the stock of the schools can be captured anytime and the system triggers email to the admin whenever the 
the stock goes down below the prioritized level.</span></div>
        </div>

    <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/createinvoice.do" >e-Invoicing Management</a></h6>
           <div class="tooltip"> <img src="/OESWebApp/download/e-invoicing.jpg" width="50"/><br/><br/><span class="tooltiptext">As a university Admin, with this solution, invoice document can be generated for parents remotely or via the system.</span></div>
        </div>
<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/health.do" >Health Management</a></h6>
           <div class="tooltip"><img src="/OESWebApp/download/health2-1.jpg" width="50"/><br/></a><span class="tooltiptext">As a university Admin, this module will enable you to capture major particulars of your students as regards to health related areas.</span></div>
        </div>


<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/excursion.do" >Excursion Management</a></h6>
           <div class="tooltip"><img src="/OESWebApp/download/excursion.jpg" width="50"/><br/><br/><span class="tooltiptext">As a university Admin, this module will enable you to capture all major outings you have with your students.</span></div>
        </div>
</div>
<div class="row">
<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/transportation.do" >Transportation Management</a></h6>
             <div class="tooltip"><img src="/OESWebApp/download/transportation.jpg2_.jpg" width="50"/><br/><br/><span class="tooltiptext">As a university Admin, this module will enable you to capture all major school-bus activities your students will enjoy.</span></div>
         </div> 
<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/referral.do" >Referral Management</a></h6>
            <div class="tooltip"><img src="/OESWebApp/download/referal.jpg" width="50"/><br/><span class="tooltiptext">As a university Admin,, this module will enable you to capture all major referrals and you can also enjoy benefits from OES application.</span></div>
        </div>


<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/uploadreport.do" >Result Sheet Management</a></h6>
           <div class="tooltip"> <img src="<%= request.getContextPath() %>/images/reportsheet.png" width="50"/><br/><br/><span class="tooltiptext">As a school teacher or admin, this module will enable you to manage student report sheet.</span></div>
       </div>

</div --%>
<div class="row">

   </div>
</div>


                       </div>
                   
<%}%>







<% if(rolename.equals("Teacher") ) {%>
<div class="header"><img src="<%= request.getContextPath() %>/images/teacherbanner.png" style="word-wrap:break-word;width:100%;z-index: 99999;"/>
                            <div class="row clearfix">
                                <div class="col-xs-12 col-sm-6">
                                    <h2>Modules For School Teacher...</h2>
                                </div>
                                <div class="col-xs-12 col-sm-6 align-right">
                                    <div class="switch panel-switch-btn">


<% if (rolename.equals("Developer") || rolename.equals("Administrator") || rolename.equals("Teacher") || rolename.equals("Prioprietor")  || rolename.equals("University-Administrator") || !rolename.equals("University-Student") || !rolename.equals("Student") ){ %>

                    <div class="pull-right"> </div> 
                           <%}%>

 <div class="tooltip"><a href="out.do"><i class="material-icons">logout</i></a><span class="tooltiptext">Click this button to logout.</span></div>           
 
                                    </div>
                                </div>
  
                            </div>
                        <div class="body"><br/><br/><br/><br/>
                            <div class="row">
                                <div class="tooltip col-md-4 zbuttontext"><a href="https://applications.oes.com.ng/OESWebApp/lecture.do" class="btn btn-primary">CREATE NOTES &raquo;</a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your quality assurance details digitally with this menu.</span></div>
                                <div class="tooltip col-md-4"><a href="https://applications.oes.com.ng/OESWebApp/createtest.do" class="btn btn-warning">CREATE  TEST &raquo;</a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your TEST FOR STUDENTS digitally with this menu.</span></div>
                                 <div class="tooltip col-md-4"><a href="https://applications.oes.com.ng/OESWebApp/createexamination.do" class="btn btn-success">CREATE EXAMINATION &raquo;</a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your EXAMS FOR STUDENTS digitally with this menu.</span></div>
                                </div>  <div class="row">
                                    <div class="tooltip col-md-4"><a href="https://applications.oes.com.ng/OESWebApp/manageviewer.do" class="btn btn-primary mb1 bg-red">MANAGE VIEWERS &raquo;</a><span class="tooltiptext">As a school lecturer or Teacher, you will be able to manage your lecture content viewers with this menu.</span></div>
                                    </div><br/><br/><br/><br/>
<div class="row">
<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://classroom.oes.com.ng/<%=userP.getUsername()%>" >Video Conferencing, Live Classes</a><br/></h6>
            <div class="tooltip"><img src="https://applications.oes.com.ng/OESWebApp/images/school/video.jpg" width="50"/><span class="tooltiptext">As an Admin or Teacher, you will be able to use this to teach curriculum and lecture notes.</span></div>
    
        </div>
      <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/collaboratetopic.do" >Discussion With Teachers</a></h6>
            <div class="tooltip"><img src="https://applications.oes.com.ng/OESWebApp/images/sound/education-1200x900.jpeg" width="40"/><span class="tooltiptext">As an Admin, you will be able to create topics and discuss with your school students.</span></div>
        </div>
    <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/lecture.do" >Teaching Management</a></h6>
           <div class="tooltip"><img src="https://applications.oes.com.ng/OESWebApp/images/collaborate/createlecture.jpg" width="50"/><span class="tooltiptext">As an Admin, you will be able to create your school lecture notes.</span></div>
        </div>
        <div class="col-md-6 col-lg-3 col-xl-3"  align="center">
            <h6>Timed Practice Questions</h6>
           <div class="tooltip"> <img src="/OESWebApp/download/e-learing.jpg3_.jpg" width="50"/><br/><br/><span class="tooltiptext">As an Admin, you will be able to create and add new external timed exams and also school assignment and test.</span></div>
 <% if (!rolename.equals("University-Administrator")) {%>
<table>
<tr><td>
              <p><font color="red"><i class="material-icons">swap_calls</i></font><a href="https://applications.oes.com.ng/OESWebApp/pry13.do"><font size="-2">Primary 1-3</font></a></p>
              <p><font color="red"><i class="material-icons">swap_calls</i></font><a href="https://applications.oes.com.ng/OESWebApp/entrance46.do"><font size="-2">Primary 4-6</font></a></p></td>
<td>&nbsp;&nbsp;</td><td> <p><font color="red"><i class="material-icons">swap_calls</i></font><a href="https://applications.oes.com.ng/OESWebApp/jss13.do"><font size="-2">JSS 1-3</font></a></p>
              <p><font color="red"><i class="material-icons">swap_calls</i></font><a href="https://applications.oes.com.ng/OESWebApp/sss13.do"><font size="-2">SSS 1-3</font></a></p></td></tr>
</table> 
    
        <%}%>    
        </div>

</div>
<!-- div class="row">
 <div class="col-md-6 col-lg-3 col-xl-3"  align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/bookupload.do" >E-Library Management.</a></h6>
           <div class="tooltip"> <img src="/OESWebApp/download/e-liabrary1.jpg-3.jpg" width="50"/><br/><br/><span class="tooltiptext">As a school admin, you can upload books for your students to read. For more book for class preparation, check <a href="https://library.oes.com.ng/"> <font color="white"><u>here</u></font></a></span></div>
        </div>
       
       

        <div class="col-md-6 col-lg-3 col-xl-3"  align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/calender.do" >Calendar Management</a></h6>
           <div class="tooltip"> <img src="/OESWebApp/download/calendar.jpg" width="50"/><br/><span class="tooltiptext">As an admin personnel of a school, you will be able to upload the calendar of your school. This will be shown to your student parents too.</span></div>
        </div>
        <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/leavelist.do" >Request Management</a></h6>
            <div class="tooltip"><img src="<%= request.getContextPath() %>/images/work-order-clipart-14.png" width="50"/><br/><span class="tooltiptext">As an admin, you will be able to see list of request for absence from school, posted by parents.</span></div>
        </div>


        <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/communication.do" >Communication Book Management</a></h6>
            <div class="tooltip"><img src="/OESWebApp/download/API-icon.png" width="50"/><br/><br/><span class="tooltiptext">The school admin teacher will be able to initiate a communication with the school parents on assignment and activities of the student.</span></div>
        </div>
       
</div>
<div class="row">
 <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/transportation.do" >Transportation Management</a></h6>
             <div class="tooltip"><img src="/OESWebApp/download/transportation.jpg2_.jpg" width="50"/><br/><br/><span class="tooltiptext">As a school teacher or admin, this module will enable you to capture all major school-bus activities your students will enjoy.</span></div>
         </div> 
<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/referral.do" >Referral Management</a></h6>
            <div class="tooltip"><img src="/OESWebApp/download/referal.jpg" width="50"/><br/><span class="tooltiptext">As a school, this module will enable you to capture all major referrals and you can also enjoy benefits from OES application.</span></div>
        </div>


<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/uploadreport.do" >Report Sheet Management</a></h6>
           <div class="tooltip"> <img src="<%= request.getContextPath() %>/images/reportsheet.png" width="50"/><br/><br/><span class="tooltiptext">As a school teacher or admin, this module will enable you to manage student report sheet.</span></div>
       </div>
<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/createtraits.do" >Affective Traits Management</a></h6>
           <div class="tooltip"> <img src="<%= request.getContextPath() %>/images/trait.png" width="50"/><br/><br/><span class="tooltiptext">As a school teacher or admin, this module will enable you to report the affective traits of each student, grade it for parents needs at the end of the term. </span></div>
        </div>

</div -->

</div>


                       </div>
                   
<%}%>




<% if( rolename.equals("Lecturer") ) {%>
<div class="header"><img src="<%= request.getContextPath() %>/images/dboardbanner.png" style="word-wrap:break-word;width:100%;z-index: 99999;"/>
                            <div class="row clearfix">
                                <div class="col-xs-12 col-sm-6">
                                    <h2>Modules For University Lecturer...</h2>
                                </div>
                                <div class="col-xs-12 col-sm-6 align-right">
                                    <div class="switch panel-switch-btn">
                                     
                                      
<% if (rolename.equals("Developer") || rolename.equals("Administrator") || rolename.equals("Teacher") || rolename.equals("Prioprietor")  || rolename.equals("University-Administrator") || !rolename.equals("University-Student") || !rolename.equals("Student") ){ %>

                    <div class="pull-right"><div   class="tooltip"><span class="tooltiptext">Click this button to open Stakeholder's Relationship Management Slider.</span></div> </div> 
                           <%}%>
                        
 <div class="tooltip"><a href="out.do"><i class="material-icons">logout</i></a><span class="tooltiptext">Click this button to logout.</span></div>           
 
                                    </div>
                                </div>

                            </div>
                        <div class="body"><br/><br/><br/><br/>
                            
                                <div class="row">
                                <div class="tooltip col-md-4 zbuttontext"><a href="https://applications.oes.com.ng/OESWebApp/lecture.do" class="btn btn-primary">CREATE NOTES &raquo;</a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your quality assurance details digitally with this menu.</span></div>
                                <div class="tooltip col-md-4"><a href="https://applications.oes.com.ng/OESWebApp/createtest.do" class="btn btn-warning">CREATE  TEST &raquo;</a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your TEST FOR STUDENTS digitally with this menu.</span></div>
                                 <div class="tooltip col-md-4"><a href="https://applications.oes.com.ng/OESWebApp/createexamination.do" class="btn btn-success">CREATE EXAMINATION &raquo;</a><span class="tooltiptext">As a school Admin or Teacher, you will be able to profile your EXAMS FOR STUDENTS digitally with this menu.</span></div>
                                </div> <div class="row">
                                    <div class="tooltip col-md-4"><a href="https://applications.oes.com.ng/OESWebApp/manageviewer.do" class="btn btn-primary mb1 bg-red">MANAGE VIEWERS &raquo;</a><span class="tooltiptext">As a school lecturer or Teacher, you will be able to manage your lecture content viewers with this menu.</span></div>
                                    </div> <br/><br/>
<div class="row">
<div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://classroom.oes.com.ng/<%=userP.getUsername()%>#config.disableAP=true&config.disableAEC=true&config.disableNS=true&config.disableAGC=true&config.disableHPF=true&config.stereo=true&config.enableLipSync=false&config.p2p.enabled=false&config.prejoinPageEnabled=false

                " >Video Conferencing, Live Classes</a><br/></h6>
            <div class="tooltip"><img src="https://applications.oes.com.ng/OESWebApp/images/school/video.jpg" width="50"/><span class="tooltiptext">As an Admin or lecturer, you will be able to use this to teach curriculum and lecture notes.</span></div>
    
        </div>
        <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/collaboratetopic.do" >Discussion With Teachers</a></h6>
            <div class="tooltip"><img src="https://oes.com.ng/wp-content/uploads/2021/09/school-callaboration-e1638035726525.jpeg" width="40"/><span class="tooltiptext">As an Admin, you will be able to create topics and discuss with your school students.</span></div>
        </div>
    <div class="col-md-6 col-lg-3 col-xl-3" align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/lecture.do" >Teaching Management</a></h6>
           <div class="tooltip"><img src="https://applications.oes.com.ng/OESWebApp/images/collaborate/createlecture.jpg" width="50"/><span class="tooltiptext">As an lecturer, you will be able to create your school lecture notes.</span></div>
        </div>
 <div class="col-md-6 col-lg-3 col-xl-3"  align="center">
            <h6><a href="https://applications.oes.com.ng/OESWebApp/bookupload.do" >E-Library Management.</a></h6>
           <div class="tooltip"> <img src="/OESWebApp/download/e-liabrary1.jpg-3.jpg" width="50"/><br/><br/><span class="tooltiptext">As a school lecturer, you can upload books for your students to read. For more book for class preparation, check <a href="https://library.oes.com.ng/"> <font color="white"><u>here</u></font></a></span></div>
        </div>
</div>

       
</div>       
<div class="row">


</div>


</div>


                       </div>
                   
<%}%>



<% if(rolename.equals("State Admin")) {%>
<div class="header">
                            <div class="row clearfix">
                                <div class="col-xs-12 col-sm-6">
                                    <h2>Modules For MoE State Administrator...</h2>
                                </div>
                                <div class="col-xs-12 col-sm-6 align-right">
                                    <div class="switch panel-switch-btn">
<% if (rolename.equals("Developer") || rolename.equals("Administrator") || rolename.equals("Teacher") || rolename.equals("Prioprietor")  || rolename.equals("State Admin")  || rolename.equals("University-Administrator") || !rolename.equals("University-Student") || !rolename.equals("Student") ){ %>

                    <div class="pull-right"><a href="javascript:void(0);" class="js-right-sidebar" data-close="true"><i class="material-icons">more_vert</i></a></div>  
                            <%}%> 
                                    </div>
                                </div>
                            </div>
                                   <a href="https://applications.oes.com.ng/OESWebApp/out.do" target="_blank" class="btn btn-success">Log Out &raquo;</a>
                 
                        </div>
                        <div class="body">
<div class="row">

           <div class="col-md-6 col-lg-4 col-xl-3">
            <h4>School Reports</h4>
            <a href="#" title="As an Admin, you will be able find the number of student population using the application."><img src="/OESWebApp/download/scheme-of-work.jpg" width="180"/><br/><br/></a>
            <p><a href="https://applications.oes.com.ng/OESWebApp/stpopulation.do" target="_blank" class="btn btn-success">Connect to Module &raquo;</a></p>
        </div>
        
 <div class="col-md-6 col-lg-4 col-xl-3">
            <h4>Assessment Report on Engagement and Improvement Exams.</h4>
            <a href="#" title="As an Admin, this interface will help in showcasing the student performance on the portal entrance."><img src="/OESWebApp/download/e-liabrary1.jpg-3.jpg" width="200"/><br/><br/></a>
            <p><a href="https://applications.oes.com.ng/OESWebApp/bookupload.do" target="_blank" class="btn btn-success">Connect to Module &raquo;</a></p>
        </div>
       
<div class="col-md-6 col-lg-4 col-xl-3">
            <h4>Best Student Management</h4>
            <a href="#" title="As a school, this module will enable you to capture all major referrals and you can also enjoy benefits from OES application."><img src="/OESWebApp/download/referal.jpg" width="180"/><br/><br/></a>
            <p><a href="https://applications.oes.com.ng/OESWebApp/referral.do" target="_blank" class="btn btn-success">Connect to Module &raquo;</a></p>
        </div>
</div>

<div class="row">

            <div class="col-md-6 col-lg-4 col-xl-3">
            <h4>School Attendance Management</h4>
            <a href="#" title="As a school teacher or admin, this module will enable you to manage student report sheet. "><img src="<%= request.getContextPath() %>/images/reportsheet.png" width="180"/><br/><br/></a>
            <p><a href="https://applications.oes.com.ng/OESWebApp/uploadreport.do" target="_blank" class="btn btn-success">Connect to Module &raquo;</a></p>
       </div>

   
</div>
</div>

                       </div>
                   
<%}%>


<% if(rolename.equals("Federal Admin")) {%>
<div class="header">
                            <div class="row clearfix">
                                <div class="col-xs-12 col-sm-6">
                                    <h2>Modules For MoE Federal Administrator...</h2>
                                </div>
                                <div class="col-xs-12 col-sm-6 align-right">
                                    <div class="switch panel-switch-btn">
<% if (rolename.equals("Developer") || rolename.equals("Administrator") || rolename.equals("Teacher") || rolename.equals("Prioprietor")  || rolename.equals("State Admin")  || rolename.equals("University-Administrator") || !rolename.equals("University-Student") || !rolename.equals("Student") ){ %>

                    <div class="pull-right"><a href="javascript:void(0);" class="js-right-sidebar" data-close="true"><i class="material-icons">more_vert</i></a></div>  
                            <%}%> 
                                    </div>
                                </div>
                            </div>
                                   <a href="https://applications.oes.com.ng/OESWebApp/out.do" target="_blank" class="btn btn-success">Log Out &raquo;</a>
                 
                        </div>
                        <div class="body">
<div class="row">

           <div class="col-md-6 col-lg-4 col-xl-3">
            <h4>School Reports</h4>
            <a href="#" title="As an Admin, you will be able find the number of student population using the application."><img src="/OESWebApp/download/scheme-of-work.jpg" width="180"/><br/><br/></a>
            <p><a href="https://applications.oes.com.ng/OESWebApp/stpopulation.do" target="_blank" class="btn btn-success">Connect to Module &raquo;</a></p>
        </div>
      
            <div class="col-md-6 col-lg-4 col-xl-3">
            <h4>Assessment Report on Engagement and Improvement Exams.</h4>
            <a href="#" title="As an Admin, this interface will help in showcasing the student performance on the portal entrance."><img src="/OESWebApp/download/e-liabrary1.jpg-3.jpg" width="200"/><br/><br/></a>
            <p><a href="https://applications.oes.com.ng/OESWebApp/bookupload.do" target="_blank" class="btn btn-success">Connect to Module &raquo;</a></p>
        </div>
       
<div class="col-md-6 col-lg-4 col-xl-3">
            <h4>Best Student Management</h4>
            <a href="#" title="As a school, this module will enable you to capture all major referrals and you can also enjoy benefits from OES application."><img src="/OESWebApp/download/referal.jpg" width="180"/><br/><br/></a>
            <p><a href="https://applications.oes.com.ng/OESWebApp/referral.do" target="_blank" class="btn btn-success">Connect to Module &raquo;</a></p>
        </div>
</div>

<div class="row">

            <div class="col-md-6 col-lg-4 col-xl-3">
            <h4>School Attendance Management</h4>
            <a href="#" title="As a school teacher or admin, this module will enable you to manage student report sheet. "><img src="<%= request.getContextPath() %>/images/reportsheet.png" width="180"/><br/><br/></a>
            <p><a href="https://applications.oes.com.ng/OESWebApp/uploadreport.do" target="_blank" class="btn btn-success">Connect to Module &raquo;</a></p>
       </div>

   
</div>
</div>

                       </div>
                   
<%}%>

 </div>
                </div>
            </div>

<% if(rolename.equals("Parent") || rolename.equals("Student")  ) {%>
            <div class="row clearfix" >
                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                    <div class="card">
                        <div class="header">
                            <div class="row clearfix">
                                <div class="col-xs-12 col-sm-6">
                                    <h2>Performance History...</h2>
                                </div>
                                <div class="col-xs-12 col-sm-6 align-right">
                                    <div class="switch panel-switch-btn">
                                    </div>
                                </div>
                            </div>
                          
                        </div>
                        <div class="body">


        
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
            title: 'UTME Practice: Score History Performance',
            subtitle: 'Total Score, Total Obtained : 2018',
          },
          bars: 'horizontal' // Required for Material Bar Charts.
        };

        var chart = new google.charts.Bar(document.getElementById('barchart_material'));

        chart.draw(data, google.charts.Bar.convertOptions(options));
      }
    </script> 



  <script type="text/javascript">
      google.charts.load('current', {'packages':['bar']});
      google.charts.setOnLoadCallback(drawChart1);

      function drawChart1() {
        var data1 = google.visualization.arrayToDataTable([
          ['Subject', 'Total Score', 'Obtained Score'],
          ['<%=subjects1[0]%>', <%=tScore1[0]%>, <%=lscore1[0]%>],
          ['<%=subjects1[1]%>', <%=tScore1[1]%>, <%=lscore1[1]%>],
          ['<%=subjects1[2]%>', <%=tScore1[2]%>, <%=lscore1[2]%>],
          ['<%=subjects1[3]%>', <%=tScore1[3]%>, <%=lscore1[3]%>],
          ['<%=subjects1[4]%>', <%=tScore1[4]%>, <%=lscore1[4]%>],
          ['<%=subjects1[5]%>', <%=tScore1[5]%>, <%=lscore1[5]%>],
          ['<%=subjects1[6]%>', <%=tScore1[6]%>, <%=lscore1[6]%>],
          ['<%=subjects1[7]%>', <%=tScore1[7]%>, <%=lscore1[7]%>],
          ['<%=subjects1[8]%>', <%=tScore1[8]%>, <%=lscore1[8]%>],
          ['<%=subjects1[9]%>', <%=tScore1[9]%>, <%=lscore1[9]%>],
          ['<%=subjects1[10]%>', <%=tScore1[10]%>, <%=lscore1[10]%>],
         
        ]);

        var options1 = {
          chart: {
            title: 'OLevel Practice: Score History Performance',
            subtitle: 'Total Score, Total Obtained : 2018',
          },
          bars: 'horizontal' // Required for Material Bar Charts.
        };

        var chart1 = new google.charts.Bar(document.getElementById('barchart_material1'));

        chart1.draw(data1, google.charts.Bar.convertOptions(options1));
      }
    </script>  

<!--div id="barchart_material" style="width: 400px; height: 300px;"  ><br/><br/></div>

<div id="barchart_material1" style="width: 400px; height: 300px;" ></div -->
                         
                  
                        </div>
                    </div>
                </div>
            </div>
            <!-- #END# CPU Usage --><%}%>
            <div class="row clearfix">
                <!-- Visitors -->
           
                <!-- #END# Visitors --> 
                          </div>
        </div>
    </section>

 
<!-- div class="chat_box">
<div class="chat_head">Chat on <%=userP.getParentName() %> Class <%=(null != userP.getSchoolClass())?""+userP.getSchoolClass():"" %></div>
<div class="chat_body">
                               <%      int num = 0;
Iterator it26 = userfriend.iterator();     
 for (; it26.hasNext(); ){ 
    num = num + 1;   
   Users userfd = (Users)it26.next();
  if (num < 200 && !userP.getUsername().equals(userfd.getUsername())){
%> 
 
 <div class="user"> 
 <img src="<%=(null !=  userfd.getPassportName()) ? "/OESWebApp/images/collaborate/imm.jpg" : "/OESWebApp/images/collaborate/imm.jpg" %>" width="25"/>  <span class="uchname" value="<%=userfd.getLastName()%> <%=userfd.getFirstName()%>_<%=userfd.getUsername()%>" > <%=userfd.getLastName()%> <%=userfd.getFirstName()%>   </span>  
                            </div>  <% }}%>

</div>
</div --> 


<!-- div class="msg_box">
<div class="msg_head"> <div id="putin"></div> - OES Chat
<div class="close">x</div>
</div>

<div class="msg_wrap">
<div class="msg_body">

<div class="msg_push"></div>
</div>
<div class="msg_footer"><textarea class="msg_input" row="4" placeholder="Type Your Message" id="msg_v"> </textarea><button id="send-b">send</button></div>
</div></div --> 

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

$(document).ready(function () {
var chat_channel = 'oeschat-'+'<%=userP.getParentName()%>'; 

var channelch23 = document.getElementById("channel1"); 
var channelch24 = document.getElementById("channel2"); 
           
if (channelch24.value != "" && channelch23.value != ""){
chat_channel = channelch23.value;
alert(chat_channel);
}else if(channelch23 == ""){
chat_channel = channelch24.value;
alert(chat_channel +"second");

}

var subkey ='sub-c-ce334504-8510-11e6-a68c-0619f8945a4f';
var pubkey ='pub-c-9d37fa93-b89f-4e3f-a06e-a4267493950d';
var username ='<%=userP.getUsername()%>';
var country ='Nigeria';
var avatarClassName ='face-' + ((Math.random()* 13 + 1) >>> 0) + 'color-' + ((Math.random()* 10 + 1) >>> 0); 
var myState ={'username': username, 'avatar': avatarClassName, 'location': country};


var myUUID = localStorage.getItem(subkey + "uuid");
var lastTimeToken = localStorage.getItem(subkey);

console.log('local storage had: '+ myUUID + 'for uuid and ' + ' ' + lastTimeToken);

if (lastTimeToken === null){

console.log('not using last token');
lastTimeToken = 0;
}



function generateUUID() {
    var d = new Date().getTime();
    var uuid = 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
        var r = (d + Math.random()*16)%16 | 0;
        d = Math.floor(d/16);
        return (c=='x' ? r : (r&0x3|0x8)).toString(16);
    });
    return uuid;
};
 
var newUUID = myUUID;

var pubnub = new PubNub ({ 
subscribeKey: subkey,
publishKey: pubkey,
uuid: myUUID

});

 

pubnub.subscribe({
	                            
          channel: chat_channel,
	  restore: true,
	  timetoken: lastTimeToken,
	  connect: function(res){
	 $('#connection_state').text('connected');
	},    //end of connect function... start here
	
	disconnect: function(res){
	
	   console.log('disconnect called');
	},
	
	reconnect: function(res){
	
	   console.log('disconnect called');
	},
	
	callback: function(message){

	  var timeToken = envelope[1];
	  var formattedTime = UI.formatTimeToken(timeToken);
	  var messageText = message.text;
	  var fromUser = message.from;
	  var avatar = message.avatar;
          alert(messageText);
	          console.log(JSON.stringify(message));
            console.log("New Message!!", message);

	   $('<div class="msg_a"><font size="-2">'+msg.message.from +':<br/>'+ msg.message.text+'</font></div>').insertBefore('.msg_push');
        $('.msg_body').scrollTop($('.msg_body')[0].scrollHeight);

	},   ///end of callback
       
      state: myState, //will be sent when you subscibe. This is a good place to map user account etc.
      
      presence: function(m){

             if(m.action === "state-change"){
               console.log('state-change event: ')
                  } else if (m.action === "join"){
                     console.log('join event');
                 
             pubnub.state({
                        channel: chat_channel,
                        uuid: m.uuid,
                        callback: function (s){
                            
                        }});

             }else if ((m.action === "timeout") || (m.action ==="leave") ){
                    console.log ('timeout or leave event');

                    }}});


         function sendStateUpdate() {
        myState.username = "<%=userP.getUsername()%>";
        myState.location = "Nigeria";
          myState.avatar = "<%=userP.getPassportName()%>";

       localStorage.setItem('profileUserName', myState.username);
       localStorage.setItem('profileLocation', myState.location);
       localStorage.setItem('profileAvatarClassName', myState.avatar);
       localStorage.setItem('profileExists', true);

         pubnub.state({
                channel: chat_channel,
                uuid: myUUID,
                state: myState   });


     }




         pubnub.history({
	            channel: chat_channel,
				start: lastTimeToken,
				count: 50,
				include_token: true,
				callback: function(m){ 
				    
					console.log('got history:');
					m[0].forEach(function(e){ //first element is the history, last 2 are time stamps
					if(typeof e === 'object'){
					
					var msg = e.message;
					var tt = e.timetoken;
					
					UI.addChatMessage(msg.text, UI.formatTimeToken(tt), msg.from, msg.avatar);
				    }
			   })
					
			}
			
		})	   ///end of history


pubnub.addListener({
    status: function(statusEvent) {
        console.log(statusEvent);
    },
    message: function(msg) {
      if(username !== msg.message.from){
	   
                              var channelch = document.getElementById("channel1").value; 
                              var chatpartner = document.getElementById("chatpartner").value; 
                              if(chatpartner != ""){
                               channelch = "oeschat-"+"<%=userP.getUsername()%>"+"-"+chatpartner;
                               }else{
                              channelch = "oeschat-"+"<%=userP.getUsername()%>"+"-"+msg.message.from;
                              }
                               document.getElementById("channel1").value = channelch; 
                              $('#putin').empty();

                              $('.msg_head').show();
                              
				$('.msg_wrap').show();
				$('.msg_box').show();
				$('.msg_body').show();
                              $('#putin').append(msg.message.from);
  
      $('<div class="msg_a"><font size="-2">'+msg.message.from +':<br/>'+ msg.message.text+'</font></div>').insertBefore('.msg_push');
        $('.msg_body').scrollTop($('.msg_body')[0].scrollHeight);

       }
    }
});
      

        
    console.log("Subscribing..");
    pubnub.subscribe({
        channels: [chat_channel],
         callback: function(m){console.log(m.text);} 
    });

   


    function publish(){
	                                var foo = new Audio("<%= request.getContextPath() %>/images/sound/sound.wav");
                                        foo.play();
	      var channelch = document.getElementById("channel1").value; 
                              var chatpartner = document.getElementById("chatpartner").value; 

                          if(chatpartner != ""){
                               channelch = "oeschat-"+"<%=userP.getUsername()%>"+"-"+chatpartner;
                               }
             document.getElementById("channel1").value = channelch; 
          var msg1 = document.getElementById("msg_v").value;
       

                    

          var message = {from:myState.username, avatar:myState.avatar, text: msg1};
	  
	 pubnub.publish({
	            channel :   chat_channel,
				message : message,
	         },  function (status, response) {
                 // handle status, response
                     });
				
    if(msg1!='') {
			$('<div class="msg_b" align="right"><font size="-2">'+username +':<br/>'+ msg1+'</font></div>').insertBefore('.msg_push');
			$('.msg_body').scrollTop($('.msg_body')[0].scrollHeight);
                         owner = $('#user').val();
                         var foo = new Audio("<%= request.getContextPath() %>/images/sound/sound.wav");
                                        foo.play();

       };

	msg1.value = '';
document.getElementById('msg_v').value = "";
 }


var sendmessage = document.getElementById("send-b");
  sendmessage.onclick = publish;


$('textarea').keyClick(
    function(e){

             if (e.keyCode == 13) {
            e.preventDefault();
             var msg = $(this).val();
             //alert(msg);
                       owner = $('#user').val();

                        if(msg!='' && owner !='' ) {
			$('<div class="msg_b" align="right"><font size="-2">'+username +':<br/>'+ msg+'</font></div>').insertBefore('.msg_push');
			$('.msg_body').scrollTop($('.msg_body')[0].scrollHeight);

                     }   

                   var message = {from:myState.username, avatar:myState.avatar, text: msg};
	  
	 pubnub.publish({
	            channel :   chat_channel,
				message : message,
	         },  function (status, response) {
                 // handle status, response
                     });

			$(this).val('');



   
        }
    });




var existingListener = { 
    message: function() {
    } 
}
pubnub.removeListener(existingListener)


});


</script>




<!-- Include the PubNub Library


<script language="javascript">
$(document).ready(function(){
     
  var arr = []; // List of users 
 
 $(document).on('click', '.msg_head', function() { 
  var chatbox = $(this).parents().attr("rel") ;
  $('[rel="'+chatbox+'"] .msg_wrap').slideToggle('slow'); 
  return false;
 });
 
 
 $(document).on('click', '.close', function() { 
  var chatbox = $(this).parents().parents().attr("rel") ;
  $('[rel="'+chatbox+'"]').hide();
  arr.splice($.inArray(chatbox, arr), 1);
  displayChatBox();
  return false;
 });
 
 $(document).on('click', '#sidebar-user-box', function() {

  var userID = $(this).attr("class");
  var username = $(this).children().text() ;
  
  if ($.inArray(userID, arr) != -1) 
  {
      arr.splice($.inArray(userID, arr), 1);
     }  
  
  arr.shift(userID); 
  chatPopup =  '<div class="msg_box" style="right:270px" rel="'+ userID+'">'+
     '<div class="msg_head">'+username + 
     '<div class="close">x</div> </div>'+
     '<div class="msg_wrap"> <div class="msg_body"> <div class="msg_push"></div> </div>'+
     '<div class="msg_footer"><textarea class="msg_input" rows="4"></textarea></div>  </div>  </div>' ;     
    
     $("body").append(  chatPopup  );
  displayChatBox();
 }); 
 
 
 $(document).on('keyClick', 'textarea' , function(e) {       
        if (e.keyCode == 13 ) {   
            var msg = $(this).val();  
   $(this).val('');
   if(msg.trim().length != 0){    
   var chatbox = $(this).parents().parents().parents().attr("rel") ;
   $('<div class="msg-right">'+msg+'</div>').insertBefore('[rel="'+chatbox+'"] .msg_push');
   $('.msg_body').scrollTop($('.msg_body')[0].scrollHeight);
   }
        }
    });
 
  
    
 function displayChatBox(){ 
     i = 270 ; // start position
  j = 260;  //next position
  
  $.each( arr, function( index, value ) {  
     if(index < 4){
          $('[rel="'+value+'"]').css("right",i);
    $('[rel="'+value+'"]').show();
       i = i+j;    
     }
     else{
    $('[rel="'+value+'"]').hide();
     }
        });  
 }  
 
});

</script>
 -->
<script>
$(document).ready(function(){
                                 var channeltochat ="";
                                 var channelpat = "";
                                 var value11 = "";
                                 var val12 = "";
                                 var owner = "";
                                 var socketId = null;
                                 var eventData = {};
               $('.msg_head').hide();
	       $('.msg_box').hide();

	$('.chat_head').click(function(){
		$('.chat_body').slideToggle('slow');
	});
	$('.msg_head').click(function(){
		$('.msg_wrap').slideToggle('slow');
	});
	
	$('.close').click(function(){
		$('.msg_box').hide(); 
	});
	
	$('.user').click(function(){ 
                                //   $('#putin').empty();
                        
                                $(".uchname").click(function() {
                                value11 = $(this).attr('value'); // $(this) refers to button that was clicked
                                var newVal = value11.split("_")
                              $('#putin').append(newVal[0]);
                                val12 = newVal[1];
                                owner = $('#user').val();
                                channeltochat = "oeschat-"+owner+"-"+val12;
                                channelpat = "oeschat-"+val12;
                                 document.getElementById("channel2").value = channelpat; 
                                 document.getElementById("channel3").value = val12; 


                               });
                                   $('.msg_head').show();

				$('.msg_wrap').show();
				$('.msg_box').show();
				$('.msg_body').show();  
var x = $(".msg_head").position();
  alert("Top: " + x.top + " Left: " + x.left);
 
  


				 });


  
	

	

 

	
});


	  
  
</script>
 <script>
function mapping() {

$(location).attr('href', 'https://mapping.hremsoft.com/SchoolMapping/')


} 
 function census() {
$(location).attr('href', 'https://asc.hremsoft.com/SchoolCensus/')

} 

$(function(){
$('[data-toggle="tooltip"]').tooltip();
});


function printPageArea(areaID){
    var printContent = document.getElementById(areaID);
    var WinPrint = window.open('', '', 'width=900,height=650');
    WinPrint.document.write(printContent.innerHTML);
    WinPrint.document.close();
    WinPrint.focus();
    WinPrint.print();
    WinPrint.close();
}

 </script>


  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>

</html>

</c:if>