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
 
  //   String host = "65.99.217.242";
    String host = "smtp.gmail.com";

%>
                                                                                            <%
 String user = (String)session1.getAttribute("USER"); 
String module = "";
  module = (String)session1.getAttribute("bundle");
 int userid = userP.getId().intValue();
final String username = "moderator@hremsoft.com";//change accordingly
      final String password = "cielawid";//change accordingly

Integer daysleft= (Integer)session1.getAttribute("daysleft");
DBFrameworkGeneralLogin  report22 = new DBFrameworkGeneralLogin();
//Collection userfriend = report22.getAllSuggestedUsersDAlumn(userP.getSchoolClass(), "General");
 Date clockinDate = new Date();
 String  emailusernow = (String)request.getSession().getAttribute("instructoremail"); 
 String  emailusernow1 = (String)request.getSession().getAttribute("instructoremail1"); 
if (null == userP.getDescriptionOfOrganisation()){
userP.setDescriptionOfOrganisation("Student"); 
}
 String rolename = "";

try{ 
        rolename = userP.getRoleUserFk().getName(); 
    }catch(Exception e){
             e.printStackTrace();
          
           }  
if(null == rolename) {
        rolename = userP.getStateOfOrigin(); 
} 
 String msgText1 = "<i>Dear Parent!</i><br><br>";
        msgText1 += "<b>We hope you are having a wonderful day and thanks for permitting your Child to use OES Module for learning!</b><br>";
        msgText1 += "<font color=red>Your candidate " +userP.getFirstName() + " " +userP.getLastName()+ " with email address "+ userP.getEmail() + "  has a new calendar for his school on OES application system.</font>";
         msgText1 += "<br><br>Regards, <br>Online Exams Moderator,<br><b>Hremsoft OES Limited.</b>";


            try{ 
                 String email1= emailusernow1;
                 to1 = email1;

            String subject = "Successful Attendance Report on OES..!";
            report22.sendEmail(username, password, to1, subject, msgText1);
 
               System.out.println("Message Send.....");
             }catch(Exception e){
             e.printStackTrace();
          
           }
Collection userfriend = report22.getAllOESSchoolStudents("General", userP.getParentName() );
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
                                                                                                    <script src="http://code.jquery.com/jquery-1.10.1.min.js"></script>
                                                                                                    <script src="https://cdn.zingchart.com/zingchart.min.js"></script>
                                                                                                    <script type="text/javascript" src="https://www.gstatic.com/charts/loader.js"></script>
                                                                                                    <style>
                                                                                                        .responsive {
                                                                                                            width: 100%;
                                                                                                            height: auto;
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

%>
                                                                                                        <%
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

%>
                                                                                                                <%
Collection quest11 ;
Users user21 = (Users)request.getSession().getAttribute("users");
int totalScoreExpected113 =0, realscore113= 0;
int totalScoreExpected21 =0, realscore21= 0;
int totalScoreExpected31 =0, realscore31= 0;
int totalScoreExpected41 =0, realscore41= 0;
int totalScoreExpected51 =0, realscore51= 0;
int totalScoreExpected61 =0, realscore61= 0;
int totalScoreExpected71 =0, realscore71= 0;
int totalScoreExpected81 =0, realscore81= 0;
int totalScoreExpected91 =0, realscore91= 0;
int totalScoreExpected101 =0, realscore101= 0;
int totalScoreExpected111 =0, realscore111= 0;


try{  
if (null != user21){
quest11  = report22.getMyPerformanceReport(user21.getId());
Iterator it10011 = quest11.iterator();
for (int i=0; it10011.hasNext(); i++ ){   
UseranswerHistory userAnswerHistoryTO = (UseranswerHistory)it10011.next();
//history[i] = userAnswerHistoryTO ;
 if (null != userAnswerHistoryTO.getAnswer13()){
if (userAnswerHistoryTO.getAnswer13().equals("OLevel") || userAnswerHistoryTO.getAnswer13().equals("Olevel")){
if (userAnswerHistoryTO.getAnswer5().equals("Mathematics") || userAnswerHistoryTO.getAnswer5().equals("mathematics") ){

totalScoreExpected113 = totalScoreExpected113 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore113 = realscore113 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore1[0]=totalScoreExpected113;
lscore1[0]= realscore113;

}

if (userAnswerHistoryTO.getAnswer5().equals("English") || userAnswerHistoryTO.getAnswer5().equals("english")){

totalScoreExpected21 = totalScoreExpected21 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore21 = realscore21 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore1[1]=totalScoreExpected21;
lscore1[1]= realscore21;

}

if (userAnswerHistoryTO.getAnswer5().equals("chemistry") || userAnswerHistoryTO.getAnswer5().equals("Chemistry")){

totalScoreExpected31 = totalScoreExpected31 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore31 = realscore31 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore1[2]=totalScoreExpected31;
lscore1[2]= realscore31;

}

if (userAnswerHistoryTO.getAnswer5().equals("Physics")|| userAnswerHistoryTO.getAnswer5().equals("physics")){

totalScoreExpected41 = totalScoreExpected41 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore41 = realscore41 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore1[3]=totalScoreExpected41;
lscore1[3]= realscore41;

}

if (userAnswerHistoryTO.getAnswer5().equals("Biology") || userAnswerHistoryTO.getAnswer5().equals("biology") ){

totalScoreExpected51 = totalScoreExpected51 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore51 = realscore51 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore1[4]=totalScoreExpected51;
lscore1[4]= realscore51;

}


if (userAnswerHistoryTO.getAnswer5().equals("Economics") || userAnswerHistoryTO.getAnswer5().equals("economics")){

totalScoreExpected61 = totalScoreExpected61 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore61 = realscore61 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore1[5]=totalScoreExpected61;
lscore1[5]= realscore61;

}

if (userAnswerHistoryTO.getAnswer5().equals("Geography") || userAnswerHistoryTO.getAnswer5().equals("geography") ){

totalScoreExpected7 = totalScoreExpected7 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore71 = realscore71 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore1[6]=totalScoreExpected71;
lscore1[6]= realscore71;

}

if (userAnswerHistoryTO.getAnswer5().equals("Commerce") || userAnswerHistoryTO.getAnswer5().equals("commerce") ){

totalScoreExpected8 = totalScoreExpected8 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore81 = realscore81 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore1[7]=totalScoreExpected81;
lscore1[7]= realscore81;

}

if (userAnswerHistoryTO.getAnswer5().equals("Government") || userAnswerHistoryTO.getAnswer5().equals("government")){

totalScoreExpected91 = totalScoreExpected91 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore91 = realscore91 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore1[8]=totalScoreExpected91;
lscore1[8]= realscore91;

}

if (userAnswerHistoryTO.getAnswer5().equals("Account") || userAnswerHistoryTO.getAnswer5().equals("account") ){

totalScoreExpected101 = totalScoreExpected101 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore101 = realscore101 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore1[9]=totalScoreExpected101;
lscore1[9]= realscore101;

}

if (userAnswerHistoryTO.getAnswer5().equals("agric") || userAnswerHistoryTO.getAnswer5().equals("Agric") ){

totalScoreExpected111 = totalScoreExpected111 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore111 = realscore111 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore1[10]=totalScoreExpected111;
lscore1[10]= realscore111;

}
}

}

}

}
 } catch (Exception e) {
                out.println(e);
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



if(monthno >= 7 && monthno <= 12){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teacher") || rolename.equals("Lecturer")){
term = "term 1";
} else {
term = "Semester 1";
}
}
if(monthno >= 1 && monthno <= 3){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teacher") || rolename.equals("Lecturer")){
term = "term 2";
}  else {
term = "Semester 2";
}
}

if(monthno >= 4 && monthno <= 6){
if(rolename.equals("Developer") || rolename.equals("Proprietor") || rolename.equals("")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teacher") || rolename.equals("Lecturer")){
term = "term 3";
} else {
//term = "Holiday Lecture";
term = "Semester 2";

}
}

if(monthno <= 6){
year2 = year1-1;
System.out.println("in the test"+year1+","+year2);
try {
sessionyear = ""+year2+"/"+year1;
   allLessou1  = report22.getAllAssignment(userP.getParentName(), term );
   
}catch(Exception e){
e.printStackTrace();
}

}else{ 

year2 = year1+1;
System.out.println("in the test"+year1+","+year2);
try {
   sessionyear = ""+year1+"/"+year2;
   allLessou1  = report22.getAllAssignment(userP.getParentName(), term );

}catch(Exception e){
e.printStackTrace();
}
}


 Subject role4 = new Subject();

Iterator it34 = null;
Iterator it341 = null;
Iterator it5 = null;
Assignment rolel = new Assignment();
Collection allLesson4 = new ArrayList();

try {
allLesson4 = report22.getAllQuestionsForSchoolSubject(userP.getParentName());
}catch(Exception e){
e.printStackTrace();
}


   if (null != allLesson4 ){
             it34 = allLesson4.iterator();
it341  = allLesson4.iterator();
       }

if (null != allLessou1 ){
             it5 = allLessou1.iterator();
       }

%>

                                                                                                                    <script>
                                                                                                                        function validateFormOnSubmit(theForm) {
                                                                                                                            var reason = "";
                                                                                                                            var classlevel = document.getElementById("classlevel");
                                                                                                                            if (classlevel.value == "") {
                                                                                                                                alert('Please enter the class Arm');
                                                                                                                                return false;
                                                                                                                            }
                                                                                                                            var roled = document.getElementById("roled");
                                                                                                                            if (roled.value == "") {
                                                                                                                                alert('Please enter your Content note for the Assignment');
                                                                                                                                return false;
                                                                                                                            }
                                                                                                                            var email = document.getElementById("email");
                                                                                                                            if (email.value == "") {
                                                                                                                                alert('Please enter the teacher name or email.');
                                                                                                                                return false;
                                                                                                                            }


                                                                                                                            document.forms[0].action = "addquestionindividually.do?method=execute";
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
                                                                                                    <nav class="navbar navbar-light bg-green bg-lighten-5 navbar-default">
                                                                                                        <div class="container-fluid">

                                                                                                            <div class="navbar-header">

                                                                                                                <a href="dashboard.do"><img src="<%= request.getContextPath() %>/images/logo.png" width="70"  alt="User" /><font color="white">OES - Online Education System</font></a>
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

                                                                                                                    <li>
                                                                                                                        <div class="image" align="center"><br/><a href="#"><img src="<%= request.getContextPath() %>/images/ar/<%=schDetailPart.getTitle()%>" width="36"  alt="User" /><br/><font color="#fff" align="center"><b><%=schDetailPart.getSchoolName()%></b></font></a></div>
                                                                                                                    </li>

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
                                                                                                                    <div class="email" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">Name:
                                                                                                                        <%=userP.getFirstName()%>
                                                                                                                            <%=userP.getLastName()%>
                                                                                                                    </div>
                                                                                                                    <div class="email">Email:
                                                                                                                        <%=userP.getEmail()%>
                                                                                                                    </div>
                                                                                                                    <div class="email">Role:
                                                                                                                        <%=rolename%>, Class:
                                                                                                                            <%=userP.getSchoolClass()%>
                                                                                                                    </div>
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
                                                                                                            <div class="menu">
                                                                                                                <ul class="list">
                                                                                                                    <li class="header">MAIN NAVIGATION
                                                                                                                        <a title="Clicking on this button will help the user in storing his or her attendance." href="https://applications.oes.com.ng/OESWebApp/addattendanceaction.do?attendance=present&userid=<%=userP.getId()%>&schoolid=<%=userP.getSchoolName()%>&school=<%=userP.getParentName()%>&term=<%=term%>&session=<%=sessionyear%>">
                                                                                                                            <button>Attendance</button></a>OES-No:
                                                                                                                        <%=userP.getIdentificationNumber()%>
                                                                                                                    </li>
                                                                                                                    <% if (rolename.equals("Developer") ){ %>

                                                                                                                        <li class="active">
                                                                                                                            <a href="dashboard.do" title="This interface is the dashboard interface.">
                                                                                                                                <i class="material-icons">home</i>
                                                                                                                                <span>Home</span>
                                                                                                                            </a>
                                                                                                                        </li>
                                                                                                                        <% } %>

                                                                                                                            <% if (rolename.equals("Developer") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teachers") ){ %>

                                                                                                                                <li class="active">
                                                                                                                                    <a href="bestbrains.do" title="This is designed for competition. This is scheduled to begin later this year.">
                                                                                                                                        <i class="material-icons">layers</i>
                                                                                                                                        <span>About OES Best Brains</span>
                                                                                                                                    </a>
                                                                                                                                </li>




                                                                                                                                <% } %>

                                                                                                                                    <% if (rolename.equals("Student") ){ %>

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
                                                                                                                                            <a href="javascript:void(0);" class="menu-toggle">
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



                                                                                                                                            <% if (rolename.equals("Developer") || rolename.equals("Proprietor") || rolename.equals("Administrator")  || rolename.equals("Teachers") || rolename.equals("University-Administrator")  || !rolename.equals("University-Staff")  ){ %>

                                                                                                                                                <li class="active">
                                                                                                                                                    <% if  (!rolename.equals("Student") && !rolename.equals("University-Student")){ %>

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
                                                                                                                                                                                        </li>
                                                                                                                                                                                        <li>
                                                                                                                                                                                            <a href="createschool.do">--Create School</a>
                                                                                                                                                                                        </li>
                                                                                                                                                                                        <%}%>

                                                                                                                                                                                            <% if( rolename.equals("University-Administrator")) { %>
                                                                                                                                                                                                <li>
                                                                                                                                                                                                    <a href="createschool.do">--Create Faculty</a>
                                                                                                                                                                                                </li>
                                                                                                                                                                                                <%}%>
                                                                                                                                                                                                    <li>
                                                                                                                                                                                                        <a href="createsubjecth.do">--Create Subject</a>
                                                                                                                                                                                                    </li>
                                                                                                                                                                                                    <li>
                                                                                                                                                                                                        <a href="scheme.do">--Create Scheme/Subject</a>
                                                                                                                                                                                                    </li>


                                                                                                                                                                                                    <li>
                                                                                                                                                                                                        <a href="createstudent.do">--Create User</a>
                                                                                                                                                                                                    </li>
                                                                                                                                                                                                    <li>
                                                                                                                                                                                                        <a href="createsubject.do">--Create Topic</a>
                                                                                                                                                                                                    </li>
                                                                                                                                                                                                    <!-- li>
                                <a href="createteacher.do">--Create Teachers</a>
                            </li -->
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


                                                                                                                                                                            <li>
                                                                                                                                                                                <a href="javascript:void(0);" class="menu-toggle" title="This interface helps in the addition of school e-books.">
                                                                                                                                                                                    <span>E-Library management</span>
                                                                                                                                                                                </a>
                                                                                                                                                                                <ul class="ml-menu">
                                                                                                                                                                                    <li>
                                                                                                                                                                                        <a href="bookupload.do">-- Upload Books</a>
                                                                                                                                                                                    </li>


                                                                                                                                                                                </ul>
                                                                                                                                                                            </li>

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

                                                                                                                                                                            <li>
                                                                                                                                                                                <a href="javascript:void(0);" class="menu-toggle" title="This interface is where all academic performance is being uploaded. An automated report sheet is generated.">
                                                                                                                                                                                    <span>Upload Academics Details</span>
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
                                                                                                                                                                            <%}%>
                                                                                                                                                            </ul>
                                                                                                                                                </li>
                                                                                                                                                <%}%>


                                                                                                                                                    <% if (rolename.equals("Developer") || rolename.equals("Teachers") || rolename.equals("Parent") || rolename.equals("University-Administrator") || rolename.equals("University-Student") ){ %>
                                                                                                                                                        <% if (!rolename.equals("University-Administrator") && !rolename.equals("University-Student")) { %>
                                                                                                                                                            <li class="">
                                                                                                                                                                <a href="referral.do" title="This interface helps talking record of OES Marketing to the users. Anyone who markets OES can earn here whenever a new buyer make use of the OES-No">
                                                                                                                                                                    <i class="material-icons">how_to_reg</i>
                                                                                                                                                                    <span>Referral Management</span>
                                                                                                                                                                </a>
                                                                                                                                                            </li>

                                                                                                                                                            <li class="">
                                                                                                                                                                <a href="leave.do" title="This interface helps the parent to create a leave of absent for the student. ">
                                                                                                                                                                    <i class="material-icons">beach_access</i>
                                                                                                                                                                    <span><%=userP.getParentName()%> Student Absent Request</span>
                                                                                                                                                                </a>
                                                                                                                                                            </li>

                                                                                                                                                            <li class="">
                                                                                                                                                                <a href="communicationlist.do">
                                                                                                                                                                    <i class="material-icons">card_membership</i>
                                                                                                                                                                    <span><%=userP.getParentName()%> Communication Book Update </span>
                                                                                                                                                                </a>
                                                                                                                                                            </li>
                                                                                                                                                            <%}%>


                                                                                                                                                                <% if (!rolename.equals("University-Administrator") && !rolename.equals("University-Student") ) { %>

                                                                                                                                                                    <li class="">
                                                                                                                                                                        <a href="viewreport.do">
                                                                                                                                                                            <i class="material-icons">card_membership</i>
                                                                                                                                                                            <span><%=userP.getFullName()%> Report Sheet </span>

                                                                                                                                                                        </a>
                                                                                                                                                                    </li>
                                                                                                                                                                    <%}%>

                                                                                                                                                                        <%}%>
                                                                                                                                                                            <% if (rolename.equals("Developer")   ||  rolename.equals("") || rolename.equals("Proprietor")  || rolename.equals("Teachers")  || rolename.equals("University-Administrator")  || rolename.equals("University-Student") ){ %>
                                                                                                                                                                                <% if(schDetailPart.getSchooltype().equals("Regular")){%>
                                                                                                                                                                                    <% if (!rolename.equals("University-Administrator") && !rolename.equals("University-Student") ) { %>

                                                                                                                                                                                        <li class="">
                                                                                                                                                                                            <a href="referral.do">
                                                                                                                                                                                                <i class="material-icons">how_to_reg</i>
                                                                                                                                                                                                <span>Referral Management</span>
                                                                                                                                                                                            </a>
                                                                                                                                                                                        </li>
                                                                                                                                                                                        <%}%>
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
                                                                                                                                                                                                <%}}%>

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
                                                                                                                                                                                                        <a href="javascript:void(0);" class="menu-toggle">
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
                                                                                                                                                                                                                    <%}%>
                                                                                                                                                                                                            </ul>

                                                                                                                                                                                                        </li>
                                                                                                                                                                                                        <%}%>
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
                                                                                                                                                                                                                <li>
                                                                                                                                                                                                                    <a href="javascript:void(0);" class="menu-toggle">
                                                                                                                                                                                                                        <i class="material-icons">swap_calls</i>
                                                                                                                                                                                                                        <span>Online Examination Simulation Module</span>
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
                                                                                                                                                                                                                            <a href="schoolwork.do">-- School Work</a>
                                                                                                                                                                                                                        </li>
                                                                                                                                                                                                                        <li>
                                                                                                                                                                                                                            <a href="mentalwork.do">-- Mental Work</a>
                                                                                                                                                                                                                        </li>
                                                                                                                                                                                                                        <li>
                                                                                                                                                                                                                            <a href="sat.do">-- Scholastic Attitude Test</a>
                                                                                                                                                                                                                        </li>

                                                                                                                                                                                                                        <li>
                                                                                                                                                                                                                            <a href="babcock.do">-- Babcock University Entrance</a>
                                                                                                                                                                                                                        </li>


                                                                                                                                                                                                                    </ul>
                                                                                                                                                                                                                    <%}%>
                                                                                                                                                                                                                        <%}%>

                                                                                                                                                                                                                </li>






                                                                                                                                                                                                                <% if (rolename.equals("Developer") || rolename.equals("Administrator")  || rolename.equals("Proprietor") || rolename.equals("University-Logistics")  ){ %>

                                                                                                                                                                                                                    <li>
                                                                                                                                                                                                                        <a href="javascript:void(0);" class="menu-toggle">
                                                                                                                                                                                                                            <i class="material-icons">description</i>
                                                                                                                                                                                                                            <span>Inventory Management System</span>
                                                                                                                                                                                                                        </a>
                                                                                                                                                                                                                        <ul class="ml-menu">
                                                                                                                                                                                                                            <li>
                                                                                                                                                                                                                                <a href="createcategory.do">--Create Category Management</a>                                                                                                                                                                                                                                </li>
                                                                                                                                                                                                                            <li>
                                                                                                                                                                                                                                <a href="createstock.do">--Create Stock Management</a>                                                                                                                                                                                                                                </li>

                                                                                                                                                                                                                            <li>
                                                                                                                                                                                                                                <a href="createrequisition.do">--Stock Requisition Management</a>                                                                                                                                                                                                                                </li>

                                                                                                                                                                                                                        </ul>
                                                                                                                                                                                                                    </li>

                                                                                                                                                                                                                    <%}%>


                                                                                                                                                                                                                        <% if (rolename.equals("Developer") || rolename.equals("Administrator")  || rolename.equals("Proprietor") || rolename.equals("University-Finance")  ){ %>

                                                                                                                                                                                                                            <li class="">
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
                                                                                                                                                                                                                                                <a href="createlpo.do">--LPO System Expenditure</a>                                                                                                                                                                                                                                                </li>

                                                                                                                                                                                                                                            <li>
                                                                                                                                                                                                                                                <a href="createexpenditure.do">--Expenditure System</a>                                                                                                                                                                                                                                                </li>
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
                                                                                                                                                                                                                                                <a href="createsales.do">--Sales Management</a>                                                                                                                                                                                                                                                </li>

                                                                                                                                                                                                                                        </ul>
                                                                                                                                                                                                                                    </li>


                                                                                                                                                                                                                                    <li>

                                                                                                                                                                                                                                        <a href="javascript:void(0);" class="menu-toggle">
                                                                                                                                                                                                                                            <span>--School Fees Management</span>
                                                                                                                                                                                                                                        </a>
                                                                                                                                                                                                                                        <ul class="ml-menu">
                                                                                                                                                                                                                                            <li>
                                                                                                                                                                                                                                                <a href="outstanding.do">--Outstanding School Fees</a>                                                                                                                                                                                                                                                </li>

                                                                                                                                                                                                                                            <li>
                                                                                                                                                                                                                                                <a href="bulkoutstanding.do">--Bulk Outstanding School Fees</a>                                                                                                                                                                                                                                                </li>


                                                                                                                                                                                                                                        </ul>
                                                                                                                                                                                                                                    </li>

                                                                                                                                                                                                                                </ul>
                                                                                                                                                                                                                            </li>

                                                                                                                                                                                                                            <%}%>
                                                                                                                                                                                                                                <% if (rolename.equals("Developer") || rolename.equals("Administrator")  || rolename.equals("Proprietor") || rolename.equals("University-Finance")  ){ %>

                                                                                                                                                                                                                                    <li class="">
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

                                                                                                                                                                                                                                        <%}%>

                                                                                                                </ul>
                                                                                                            </div>


                                                                                                            <!-- #Menu -->

                                                                                                            <!-- Footer -->
                                                                                                            <div class="legal">
                                                                                                                <div class="copyright">
                                                                                                                    &copy; 2017 - 2020 <a href="javascript:void(0);">OES Suit - Hremsoft OES</a>.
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
                                                                                                                        <% if (rolename.equals("Developer") || rolename.equals("Federal Admin")){%>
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
                                                                                                                            <%}%>
                                                                                                                                <% if (rolename.equals("Developer") || rolename.equals("Federal Admin")){%>
                                                                                                                                    <li data-theme="blue">
                                                                                                                                        <div class="blue"></div>
                                                                                                                                        <span><a href="stpopulation.do">No of Students in State Schools</a></span>
                                                                                                                                    </li>
                                                                                                                                    <%}%>

                                                                                                                                        <% if (!( rolename.equals("University-Administrator") || rolename.equals("Adiministrator")) ){%>

                                                                                                                                            <!-- li data-theme="red">
                            <div class="red"></div>
                            <span><a href="sca.do">Student Career Advice (SCA)</a></span>
                        </li -->
                                                                                                                                            <li data-theme="pink">
                                                                                                                                                <div class="pink"></div>
                                                                                                                                                <span><a href="health.do">Health Management</a></span>
                                                                                                                                            </li>
                                                                                                                                            <%}%>
                                                                                                                                                <% if (!( rolename.equals("University-Administrator") || rolename.equals("University-Student")) ){%>
                                                                                                                                                    <li data-theme="pink">
                                                                                                                                                        <div class="pink"></div>
                                                                                                                                                        <span>Communication Book Management</span>
                                                                                                                                                        <ul>
                                                                                                                                                            <li>
                                                                                                                                                                <a href="communication1.do"> - Nursery Schools</a>
                                                                                                                                                            </li>
                                                                                                                                                            <li><a href="communication.do"> - Pry/Others Schools</a></li>
                                                                                                                                                        </ul>
                                                                                                                                                    </li>
                                                                                                                                                    <li data-theme="pink">
                                                                                                                                                        <div class="pink"></div>
                                                                                                                                                        <span><a href="transportation.do">School Bus Management</a></span>
                                                                                                                                                    </li>
                                                                                                                                                    <%}%>
                                                                                                                                                        <% if (!( rolename.equals("University-Administrator") || rolename.equals("University-Student")) ){%>

                                                                                                                                                            <li data-theme="pink">
                                                                                                                                                                <div class="pink"></div>
                                                                                                                                                                <span><a href="mm.do">Motivation Management</a></span>
                                                                                                                                                            </li>
                                                                                                                                                            <%}%>

                                                                                                                                                                <% if (!( rolename.equals("University-Administrator") || rolename.equals("University-Student")) ){%>

                                                                                                                                                                    <li data-theme="purple">
                                                                                                                                                                        <div class="purple"></div>
                                                                                                                                                                        <span><a href="lecture.do">Teachers Teaching Management </a></span>
                                                                                                                                                                    </li>
                                                                                                                                                                    <%}else{%>

                                                                                                                                                                        <li data-theme="purple">
                                                                                                                                                                            <div class="purple"></div>
                                                                                                                                                                            <span><a href="lecture1.do">Lecturer Teaching Management </a></span>
                                                                                                                                                                        </li>
                                                                                                                                                                        <%}%>
                                                                                                                                                                            <li data-theme="deep-purple">
                                                                                                                                                                                <div class="deep-purple"></div>
                                                                                                                                                                                <span><a href="im.do">Issue Management</a> </span>
                                                                                                                                                                            </li>
                                                                                                                                                                            <li data-theme="amber">
                                                                                                                                                                                <div class="amber"></div>
                                                                                                                                                                                <span><a href="scheme.do">Curriculum Management</a></span>
                                                                                                                                                                            </li>
                                                                                                                                                                            <li data-theme="orange">
                                                                                                                                                                                <div class="orange"></div>
                                                                                                                                                                                <span><a href="excursion.do">Excursion Management</a></span>
                                                                                                                                                                            </li>
                                                                                                                                                                            <li data-theme="deep-orange">
                                                                                                                                                                                <div class="deep-orange"></div>
                                                                                                                                                                                <span><a href="accommodation.do">Accommodation Management</a></span>
                                                                                                                                                                            </li>
                                                                                                                                                                            <li data-theme="brown">
                                                                                                                                                                                <div class="brown"></div>
                                                                                                                                                                                <span><a href="helpdesk.do">Reception Desk Management</a></span>
                                                                                                                                                                            </li>
                                                                                                                                                                            <li data-theme="brown">
                                                                                                                                                                                <div class="brown"></div>
                                                                                                                                                                                <span><a href="security.do">Gate Pass Security Management</a></span>
                                                                                                                                                                            </li>
                                                                                                                                                                            <% if (!( rolename.equals("University-Administrator") || rolename.equals("University-Student")) ){%>

                                                                                                                                                                                <li data-theme="black">
                                                                                                                                                                                    <div class="black"></div>
                                                                                                                                                                                    <span><a href="pickup.do">Pickup Management</a></span>
                                                                                                                                                                                </li>
                                                                                                                                                                                <li data-theme="grey">
                                                                                                                                                                                    <div class="grey"></div>
                                                                                                                                                                                    <span><a href="payroll.do">Payroll Management</a></span>
                                                                                                                                                                                </li>
                                                                                                                                                                                <li data-theme="purple">
                                                                                                                                                                                    <div class="purple"></div>
                                                                                                                                                                                    <span><a href="classarm.do">Level Arm Management</a></span>
                                                                                                                                                                                </li>

                                                                                                                                                                                <li data-theme="cyan">
                                                                                                                                                                                    <div class="cyan"></div>
                                                                                                                                                                                    <span><a href="classarm.do" >Class Arm Management</a></span>
                                                                                                                                                                                </li>
                                                                                                                                                                                <%}else{%>
                                                                                                                                                                                    <li data-theme="blue">
                                                                                                                                                                                        <div class="blue"></div>
                                                                                                                                                                                        <span><a href="account.do" >Account Management</a></span>
                                                                                                                                                                                    </li>

                                                                                                                                                                                    <%}%>
                                                                                                                                                                                        <li data-theme="blue">
                                                                                                                                                                                            <div class="blue"></div>
                                                                                                                                                                                            <span><a href="account.do" >Account Management</a></span>
                                                                                                                                                                                        </li>
                                                                                                                                                                                        <li data-theme="light-green">
                                                                                                                                                                                            <div class="light-green"></div>
                                                                                                                                                                                            <span><a href="calender.do">Academic Calender Management</a></span>
                                                                                                                                                                                        </li>
                                                                                                                                                                                        <li data-theme="teal">
                                                                                                                                                                                            <div class="teal"></div>
                                                                                                                                                                                            <span><a href="attendance.do" >Attendance Management</a></span>
                                                                                                                                                                                        </li>
                                                                                                                                                                                        <li data-theme="green">
                                                                                                                                                                                            <div class="green"></div>
                                                                                                                                                                                            <span><a href="report.do" >Report Management</a></span>
                                                                                                                                                                                        </li>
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

                                                                                                                                                                                        <li data-theme="blue-grey">
                                                                                                                                                                                            <div class="blue-grey"></div>
                                                                                                                                                                                            <span><a href="leave.do">Leave Management</a></span>
                                                                                                                                                                                        </li>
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
                                                                                                                <h4>SCHOOL CALENDAR</h4>
                                                                                                                <h2>TERM:
                                                                                                                    <%=term %>
                                                                                                                </h2>
                                                                                                                <h2>SESSION:
                                                                                                                    <%=sessionyear %>
                                                                                                                </h2>

                                                                                                            </div>
                                                                                                            <div>
                                                                                                                <input type="hidden" name="channel" value="ch_<%=userP.getParentName()%>" id="channel1" /> <input type="hidden" name="channel2" value="" id="channel2"
                                                                                                                /> <input type="hidden" name="username" value="<%=userP.getUsername()%>" id="user" /><input type="hidden" name="username1" value="" id="chatpartner"
                                                                                                                /> </strong>
                                                                                                            </div>
                                                                                                        </div>

                                                                                                        <!-- CPU Usage --><input type="button" onclick="printPageArea('printableArea')" value="Print Doc" />
                                                                                                        <div class="row clearfix">
                                                                                                            <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                                                                                <div class="card" id="printableArea">
                                                                                                                    <div class="header">
                                                                                                                        <div class="row clearfix">
                                                                                                                            <div class="col-xs-12 col-sm-12">
                                                                                                                                <h2 align="center"><img src="<%= request.getContextPath() %>/images/ar/<%=schDetailPart.getTitle()%>" width="90" %> <br/>Academic Calendar<br/>
                                                                                                                                    <font size="2">
                                                                                                                                        <%=schDetailPart.getSchoolName()%><br/>
                                                                                                                                            <%=schDetailPart.getSchoolAddress()%><br/></font>
                                                                                                                                </h2>
                                                                                                                            </div>
                                                                                                                            <div class="col-xs-12 col-sm-6 align-right">
                                                                                                                                <div class="switch panel-switch-btn">
                                                                                                                                </div>
                                                                                                                            </div>
                                                                                                                        </div>

                                                                                                                    </div>
                                                                                                                    <div class="body" style="overflow-x:auto;">

                                                                                                                        

 <% String mterm=""; 
if(term.equals("term 2")) {mterm="Second Term";}  
if(term.equals("term 1")) {mterm="First Term";} 
if(term.equals("term 3")) {mterm="Third Term";}
if(term.equals("Semester 1")) {mterm="First Semester";}  
if(term.equals("Semester 2")) {mterm="Second Semester";} 
 
%> 
<h4 align="center" class="responsive"> <u/><%=sessionyear %> ON ASSIGNMENT/TEST/EXAMINATION<br/></u></h4>

                                                                                                                        <div class="row clearfix" style="overflow-x:auto;">
                                                                                                                            <!-- Task Info -->
                                                                                                                            <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                                                                                                <div class="card">
                                                                                                                                    <div class="header">
                                                                                                                                        <h2>Create Question </h2>
                                                                                                                                        <ul class="header-dropdown m-r--5">
                                                                                                                                            <li class="dropdown">
                                                                                                                                                <a href="javascript:void(0);" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">
                                                                                                                                                    <i class="material-icons">more_vert</i>
                                                                                                                                                </a>
                                                                                                                                                <ul class="dropdown-menu pull-right">
                                                                                                                                                    <li><a href="createterm.do">Add Term</a></li>
                                                                                                                                                    <li><a href="createsessionyear.do">Add Session</a></li>

                                                                                                                                                </ul>
                                                                                                                                            </li>
                                                                                                                                        </ul>
                                                                                                                                    </div>

                                                                                                                                    <div class="body" style="overflow-x:auto;">
                                                                                                                                        Teachers can create questions for the class students here.<br/>
                                                                                                                                        <a href="createassignment.do"> <button type="button" class="btn btn-primary m-t-15 waves-effect">Class Student Assignment List<i class="material-icons">send</i></button>                                                                                                                                            </a>
                                                                                                                                        <a href="createtest.do"> <button type="button" class="btn btn-primary m-t-15 waves-effect">Class Student Test List<i class="material-icons">send</i></button>                                                                                                                                            </a>
                                                                                                                                        <a href="createexamination.do"> <button type="button" class="btn btn-primary m-t-15 waves-effect">Class Student Examination List<i class="material-icons">send</i></button>                                                                                                                                            </a>
                                                                                                                                        <br/>
                                                                                                                                        <a href="lecture.do"> <button type="button" class="btn btn-primary m-t-15 waves-effect">Back To Create Lecture<i class="material-icons">send</i></button>                                                                                                                                            </a>

                                                                                                                                        <br/> In this interface, you will be able to create <em>Questions for both Assignment and Test here</em> for all subjects.
                                                                                                                                        Please note that your Topic is link to a subject.
                                                                                                                                        <html:form action="addquestionindividually.do" enctype="multipart/form-data">
                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Assignment Question Title</label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <select name="title" id="title" style="word-wrap:break-word;width:100%;"  class="responsive">
                 
                                                <%  int i=0; for (; it5.hasNext(); ){    
                                            rolel = (Assignment)it5.next();
                                            String st = rolel.getAssignmentTitle();
                                            String ter = rolel.getTerm();
                                            String subj = rolel.getSubject();
                                            String arm = rolel.getStudentclass();
                                    if (null != rolel ){
                                    %>
                                <option value="<%=st%>"> <%=st%> with code <%=subj %> in <%=ter%> for <%=arm%>  </option>
                                              <%}}%>                                                         
                                             </select>
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>
                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="email_address_2">Subject Topic</label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <select name="subject" id="subject" style="word-wrap:break-word;width:100%;"  class="responsive">
                            <option value="NA"> Not Applicable  </option>

                                  <% for (; it34.hasNext(); ){    
                                    
                                    Subject lessonsEquationTO11 = (Subject)it34.next();
                                            String st = lessonsEquationTO11.getTopic();
                                            String code = lessonsEquationTO11.getSubjectCode();
                                            String ter = lessonsEquationTO11.getTerm();
                                            String arm = lessonsEquationTO11.getArmClass();

                                            String acro = lessonsEquationTO11.getSchool();
                                            if(acro.equals(userP.getParentName()) && st != null){

                                    %>
                                               
                                                   <option value="<%=st%>"> <%=st%> with code <%=code%> in <%=ter%> for <%=arm%>  </option>
                                              <%}}%>                                                         
                                             </select>
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>


                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Focus Class (e.g Primary1, Jss1, SS3, or University)</label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <select name="studentclass" id="classlevel"  class="responsive">
                                   <option value="Cradle">Cradle</option>
                                   <option value="Nursery 1">Nursery 1</option>
                                   <option value="Nursery 2">Nursery 2</option>
                                   <option value="Primary1">Pry 1 / Basic 1</option>
                                <option value="Primary2">Pry 2 / Basic 2</option>
                                <option value="Primary3">Pry 3 / Basic 3</option>
                             <option value="Primary4">Pry 4 / Basic 4</option>
                                <option value="Primary5">Pry 5 / Basic 5</option>
                                <option value="Primary6">Pry 6 / Basic 6</option>
                                <option value="JSS1">JSS 1 / Basic 7</option>
                                <option value="JSS2">JSS 2 / Basic 8</option>
                                <option value="JSS3">JSS 3 / Basic 9</option>
                                <option value="SSS1">SSS 1 </option>
                                <option value="SSS2">SSS 2 </option>
                                 <option value="SSS3">SSS 3 </option> 
                                <option value="UTME">UTME Prep. Class</option>
                                <option value="Post-UTME">Post-UTME Prep. Class</option>
                                <option value="Coaching">Out of School Prep Coaching Class</option>
                                                   <option value="JSS1ENTRANCEEXAMS"> JSS 1  ENTRANCE EXAMS</option>
                                                   <option value="JSS2ENTRANCEEXAMS"> JSS 2  ENTRANCE EXAMS</option>
                                                   <option value="JSS3ENTRANCEEXAMS"> JSS 3  ENTRANCE EXAMS</option>
                                                   <option value="SSS1ENTRANCEEXAMS"> SSS 1 ENTRANCE EXAMS</option>
                                                   <option value="SSS2ENTRANCEEXAMS"> SSS 2 ENTRANCE EXAMS</option>
                                                   <option value="SSS3ENTRANCEEXAMS"> SSS 3 ENTRANCE EXAMS</option>
                                <option value="Module 1">Training School Module 1</option>
                                <option value="Module 2">Training School Module 2</option>
                                <option value="Module 3">Training School Module 3</option>
                                <option value="Module 4">Training School Module 4</option>
                                <option value="Teacher">School Teacher</option>
                                <option value="School Owner">School Owner</option> 
                                <option value="Undergraduate">University Undergraduate</option>
                                <option value="PG-MSc">University MSc. Post-Graduate </option>
                                <option value="PG-PhD">University PhD. Post-Graduate </option> 
                                <option value="PG-MPhi">University MPh. Post-Graduate </option>
                                <option value="Diploma">Diploma</option>
                                <option value="Lecturers">Lecturers</option> 
                                <option value="Level 1">Level 1</option> 
                                <option value="Level 2">Level 2</option> 
                                <option value="Non-Teaching Staff">Non-Teaching Staff</option> 
                                </select> </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>



                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Teacher's Name or Email</label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <input type="text" id="email" name="teacher" class="form-control" placeholder="Enter Teacher Name"  class="responsive">
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>
                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Instruction Note</label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <input type="textarea" id="roled" name="instruction" class="form-control" placeholder="Enter Instruction Note for the question">
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>

                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Instruction Picture Form: Upload a Picture (.jpg, .png, .jpeg) </label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <html:file property="instructionpic"  styleClass="responsive"/>
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>

                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Question Text</label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <input type="text" id="question" name="question" class="form-control" placeholder="e.g Type in your question">
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>
                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Question Picture: Part of Question in Picture. Upload Format (.jpeg, .png, .jpg) </label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <html:file property="questionpic"  styleClass="responsive"/>
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>



                                                                                                                                            <input hidden name="school" id="school" value="<%=userP.getParentName()%>">
                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Expected Mark: </label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <input name="expectedmark" id="expectedmark" onkeypress="if ( isNaN(this.value + String.fromCharCode(event.keyCode) )) return false;" class="form-control" type="text" placeholder="Type Total Question Mark" />
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>

                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Option A: </label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <input name="optionA" id="optiona" class="form-control" type="text" placeholder="Option A Answer or Type None" />
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>
                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Option B: </label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <input name="optionB" id="optionb" class="form-control" type="text" placeholder="Option B Answer or Type None" />
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>

                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Option C: </label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <input name="optionC" id="optionc" class="form-control" type="text" placeholder="Option C Answer or Type None" />
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>

                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Option D: </label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <input name="optionD" id="optiond" class="form-control" type="text" placeholder="Option D Answer or Type None" />
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>
                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Option E: </label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <input name="optionE" id="optione" class="form-control" type="text" placeholder="Option E Answer or Type None" />
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>

                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Correct Answer: </label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <input name="answergiven" id="answergiven" class="form-control" type="text" placeholder="Copy from option above. or Type in the correct answer" />
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>
                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Correct Answer Detail Reason: </label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <input name="answerdescription" id="answerdescription" class="form-control" type="text" placeholder="Copy from option above. or Type in the correct answer" />
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>
                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Question Type: </label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <select name="questiontype" id="questiontype" style="word-wrap:break-word;width:100%;">
                                                                                                                                                            <option value="Option">Objective </option>
                                                                                                                                                            <option value="Essay"> Essay </option>

                                                                                                                                                            </select></div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>

                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Created Session Year: </label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <input name="sessionyear" id="session" value="<%=sessionyear %>" class="form-control" />
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>




                                                                                                                                            <div class="row clearfix">
                                                                                                                                                <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                                    <label for="password_2">Created Term: </label>
                                                                                                                                                </div>
                                                                                                                                                <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                                                                                                                                    <div class="form-group">
                                                                                                                                                        <div class="form-line">
                                                                                                                                                            <input name="term" id="term" value="<%=term%>" class="form-control" />
                                                                                                                                                        </div>
                                                                                                                                                    </div>
                                                                                                                                                </div>
                                                                                                                                            </div>

                                                                                                                                            <div class="row clearfix responsive">
                                                                                                                                                <div class="col-lg-offset-2 col-md-offset-2 col-sm-offset-4 col-xs-offset-5">
                                                                                                                                                    <a href="javascript:validateFormOnSubmit(this);"> <button type="button" class="btn btn-primary m-t-15 waves-effect">CREATE QUESTION<i class="material-icons">send</i></button>                                                                                                                                                        </a>
                                                                                                                                                </div>
                                                                                                                                            </div>
                                                                                                                                        </html:form>
                                                                                                                                    </div>
                                                                                                                                </div>

                                                                                                                            </div>
                                                                                                                        </div>
                                                                                                                    </div>
                                                                                                                </div>
                                                                                                                <!-- #END# CPU Usage -->
                                                                                                                <div class="container-fluid">
                                                                                                                    <div class="block-header">
                                                                                                                        <h2>FOR CREATING BULK TEST/EXAMINATION QUESTIONS</h2>
                                                                                                                    </div>

                                                                                                                    <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                                                                                        <div class="card">

                                                                                                                            <div class="body">
                                                                                                                                <div>
                                                                                                                                    <font color="">For Assignment/Test/Examination. Please, download the question template <a href="http://applications.oes.com.ng/OESWebApp/images/school/Questiontemplate.xlsx">here</a>.
                                                                                                                                        Ensure you have the label key you want to attach the questions to. Check the test management.<img src="<%= request.getContextPath() %>/images/school/qt.png"
                                                                                                                                            class="responsive" /></div>
                                                                                                                                </font><br/>
                                                                                                                                <html:form action="addbulkquestion12.do" enctype="multipart/form-data">
                                                                                                                                    <div class="row clearfix">
                                                                                                                                        <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                                                                                                                            <label for="email_address_2">Upload All Questions </label>
                                                                                                                                        </div>
                                                                                                                                        <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">

                                                                                                                                            <div class="form-group">
                                                                                                                                                <div class="form-line">
                                                                                                                                                    <html:file property="fileName1" styleClass="responsive"  />
                                                                                                                                                </div>
                                                                                                                                            </div>
                                                                                                                                        </div>
                                                                                                                                    </div>

                                                                                                                                    <div class="row clearfix">
                                                                                                                                        <div class="col-lg-offset-2 col-md-offset-2 col-sm-offset-4 col-xs-offset-5">
                                                                                                                                            <html:submit />
                                                                                                                                        </div>
                                                                                                                                    </div>
                                                                                                                                </html:form>
                                                                                                                            </div>
                                                                                                                        </div>
                                                                                                                    </div>

                                                                                                                    <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                                                                                                                        <div class="card">
                                                                                                                            <div class="header">
                                                                                                                                <h2>ClassLevel List Management</h2>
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
                                                                                                                                                <th>Assignment Content File Name</th>
                                                                                                                                                <th>Assignment Description</th>

                                                                                                                                                <th>Date Created</th>
                                                                                                                                                <th>Instructor Email</th>
                                                                                                                                                <th>Subject</th>
                                                                                                                                                <th>Class Applicable Student Class</th>
                                                                                                                                                <th>Session</th>
                                                                                                                                                <th>Status</th>
                                                                                                                                                <th>Assignment Expiry Date</th>


                                                                                                                                            </tr>

                                                                                                                                        </thead>
                                                                                                                                        <tbody>
                                                                                                                                            <%  int i=0; for (; it5.hasNext(); ){    
                                    i++;
                                      rolel = (Assignment)it5.next();
                                    if (null != rolel ){
                                           
                                    %>
                                                                                                                                                <tr>
                                                                                                                                                    <td class=" ">
                                                                                                                                                        <%=i %>
                                                                                                                                                    </td>
                                                                                                                                                    <td class=" "><strong><a href="<%= request.getContextPath() %>/images/collaborate/<%=rolel.getAssignmentContent()%>"><%=rolel.getAssignmentContent() %></a></td>

                                            <td class=" "><strong><a href="seeallsubmission.do?school=<%=rolel.getSchool()%>&subject=<%=rolel.getSubject()%>&term=<%=rolel.getTerm()%>"><%=rolel.getAssignmentDescription() %> <button type="button" class="btn btn-primary m-t-15 waves-effect danger">Download Assignment - for <%=rolel.getStudentclass()%>  <i class="material-icons">send</i></button></strong></td>
                                                                                                                                                    <td class=" ">
                                                                                                                                                        <%=rolel.getAssignmentStartDate() %>
                                                                                                                                                    </td>
                                                                                                                                                    <td class=" ">
                                                                                                                                                        <%=rolel.getInstructorEmail() %>
                                                                                                                                                    </td>
                                                                                                                                                    <td class=" ">
                                                                                                                                                        <%=rolel.getSubject() %>
                                                                                                                                                    </td>
                                                                                                                                                    <td class=" ">
                                                                                                                                                        <%=rolel.getStudentclass() %>
                                                                                                                                                    </td>
                                                                                                                                                    <td class=" ">
                                                                                                                                                        <%=rolel.getSession() %>
                                                                                                                                                    </td>
                                                                                                                                                    <td class=" ">
                                                                                                                                                        <%=rolel.getStatus() %>
                                                                                                                                                    </td>
                                                                                                                                                    <td class=" ">
                                                                                                                                                        <%=rolel.getAssignmentExpiryDate() %>
                                                                                                                                                    </td>

                                                                                                                                                    <% if (rolename.equals("Developer") || rolename.equals("Administrator") || rolename.equals("University-Administrator")) {%>

                                                                                                                                                        <td class=" last">
                                                                                                                                                            <a onclick="return confirmation()" href="deleteassignment.do?id=<%=rolel.getId()%>">
                                                                                                                                                                <font color="red">Delete</font>
                                                                                                                                                            </a> | <a href="#">Edit</a>
                                                                                                                                                </tr>
                                                                                                                                                <%}}}%>
                                                                                                                                        </tbody>
                                                                                                                                    </table>
                                                                                                                                </div>
                                                                                                                            </div>
                                                                                                                        </div>
                                                                                                                    </div>
                                                                                                                    <!-- #END# Task Info -->
                                                                                                                </div>


                                                                                                                <div class="row clearfix">
                                                                                                                    <!-- Visitors -->
                                                                                                                    <div class="col-xs-12 col-sm-12 col-md-4 col-lg-4">
                                                                                                                        <div class="card">
                                                                                                                            <div class="body bg-pink">
                                                                                                                                <div class="sparkline" data-type="line" data-spot-Radius="4" data-highlight-Spot-Color="rgb(233, 30, 99)" data-highlight-Line-Color="#fff" data-min-Spot-Color="rgb(255,255,255)" data-max-Spot-Color="rgb(255,255,255)" data-spot-Color="rgb(255,255,255)"
                                                                                                                                    data-offset="90" data-width="100%" data-height="92px" data-line-Width="2" data-line-Color="rgba(255,255,255,0.7)" data-fill-Color="rgba(0, 188, 212, 0)">

                                                                                                                                </div>
                                                                                                                            </div>
                                                                                                                        </div>
                                                                                                                    </div>
                                                                                                                    <!-- #END# Visitors -->
                                                                                                                    <!-- Latest Social Trends -->
                                                                                                                    <div class="col-xs-12 col-sm-12 col-md-4 col-lg-4">
                                                                                                                        <div class="card">
                                                                                                                            <div class="body bg-cyan">
                                                                                                                                <div class="m-b--35 font-bold">LATEST SOCIAL TRENDS</div>
                                                                                                                                <!-- ul class="dashboard-stat-list">
                                <li>
                                    #socialtrends
                                    <span class="pull-right">
                                        <i class="material-icons">trending_up</i>
                                    </span>
                                </li>
                                <li>
                                    #materialdesign
                                    <span class="pull-right">
                                        <i class="material-icons">trending_up</i>
                                    </span>
                                </li>
                                <li>#adminbsb</li>
                                <li>#freeadmintemplate</li>
                                <li>#bootstraptemplate</li>
                                <li>
                                    #freehtmltemplate
                                    <span class="pull-right">
                                        <i class="material-icons">trending_up</i>
                                    </span>
                                </li>
                            </ul -->
                                                                                                                            </div>
                                                                                                                        </div>
                                                                                                                    </div>
                                                                                                                    <!-- #END# Latest Social Trends -->
                                                                                                                    <!-- Answered Tickets -->
                                                                                                                    <div class="col-xs-12 col-sm-12 col-md-4 col-lg-4">
                                                                                                                        <div class="card">
                                                                                                                            <div class="body bg-teal">
                                                                                                                                <div class="font-bold m-b--35">ANSWERED TICKETS</div>
                                                                                                                                <!-- ul class="dashboard-stat-list">
                                <li>
                                    TODAY
                                    <span class="pull-right"><b>12</b> <small>TICKETS</small></span>
                                </li>
                                <li>
                                    YESTERDAY
                                    <span class="pull-right"><b>15</b> <small>TICKETS</small></span>
                                </li>
                                                          </ul -->
                                                                                                                            </div>
                                                                                                                        </div>
                                                                                                                    </div>
                                                                                                                    <!-- #END# Answered Tickets -->
                                                                                                                </div>

                                                                                                                <div class="row clearfix">
                                                                                                                    <!-- Task Info
                <div class="col-xs-12 col-sm-12 col-md-8 col-lg-8">
                    <div class="card">
                        <div class="header">
                            <h2>LEADING BEST BRAINS...</h2>
                            <ul class="header-dropdown m-r--5">
                                <li class="dropdown">
                                    <a href="javascript:void(0);" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">
                                        <i class="material-icons">more_vert</i>
                                    </a>
                                    <ul class="dropdown-menu pull-right">
                                        <li><a href="javascript:void(0);">Action</a></li>
                                        <li><a href="javascript:void(0);">Another action</a></li>
                                        <li><a href="javascript:void(0);">Something else here</a></li>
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
                                            <th>No of Practice</th>
                                            <th>Scores</th>
                                            <th>Total Questions</th>
                                            <th>Progress</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>1</td>
                                            <td>Task A</td>
                                            <td><span class="label bg-green">Doing</span></td>
                                            <td>John Doe</td>
                                            <td>
                                                <div class="progress">
                                                    <div class="progress-bar bg-green" role="progressbar" aria-valuenow="62" aria-valuemin="0" aria-valuemax="100" style="width: 62%"></div>
                                                </div>
                                            </td>
                                        </tr>
                                                     </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                #END# Task Info -->
                                                                                                                    <!-- #END# Browser Usage -->
                                                                                                                </div>
                                                                                                            </div>
                                                                                                    </section>


                                                                                                    <%-- div class="chat_box">
<div class="chat_head">Chat on <%=userP.getParentName() %> Class
                                                                                                        <%=userP.getSchoolClass() %>
                                                                                                            </div>
                                                                                                            <div class="chat_body">
                                                                                                                <%      int num = 0;
Iterator it26 = userfriend.iterator();     
 for (; it26.hasNext(); ){ 
    num = num + 1;   
   Users userfd = (Users)it26.next();
  if (num < 200 && !userP.getUsername().equals(userfd.getUsername())){
%>

                                                                                                                    <div class="user">
                                                                                                                        <img src="<%=(null !=  userfd.getPassportName()) ? " /OESWebApp/images/ "+userfd.getPassportName() : "/OESWebApp/images/collaborate/imm.jpg " %>" width="25" />                                                                                                                        <span class="uchname" value="<%=userfd.getFullName()%>_<%=userfd.getUsername()%>"> <%=userfd.getFullName()%>   </span>
                                                                                                                    </div>
                                                                                                                    <% }}%>

                                                                                                            </div>
                                                                                                            </div>


                                                                                                            <div class="msg_box" style="right:290px">
                                                                                                                <div class="msg_head">
                                                                                                                    <div id="putin"></div> - OES Chat
                                                                                                                    <div class="close">x</div>
                                                                                                                </div>

                                                                                                                <div class="msg_wrap">
                                                                                                                    <div class="msg_body">

                                                                                                                        <div class="msg_push"></div>
                                                                                                                    </div>
                                                                                                                    <div class="msg_footer"><textarea class="msg_input" row="4" placeholder="Type Your Message" id="msg_v"> </textarea><button id="send-b">send</button></div>
                                                                                                                </div>
                                                                                                            </div --%>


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





                                                                                                            <!-- Custom Js -->
                                                                                                            <script src="<%= request.getContextPath() %>/new/js/pages/ui/animations.js"></script>


                                                                                                            <!-- Demo Js -->
                                                                                                            <script src="<%= request.getContextPath() %>/new/js/demo.js"></script>


                                                                                                            <script>
                                                                                                                $(document).ready(function() {
                                                                                                                    var chat_channel = 'oeschat-' + '<%=userP.getUsername()%>';

                                                                                                                    var channelch23 = document.getElementById("channel1");
                                                                                                                    var channelch24 = document.getElementById("channel2");

                                                                                                                    if (channelch24.value != "" && channelch23.value != "") {
                                                                                                                        chat_channel = channelch23.value;
                                                                                                                        //alert(chat_channel);
                                                                                                                    } else if (channelch23 == "") {
                                                                                                                        chat_channel = channelch24.value;
                                                                                                                        //alert(chat_channel +"second");

                                                                                                                    }

                                                                                                                    var subkey = 'sub-c-ce334504-8510-11e6-a68c-0619f8945a4f';
                                                                                                                    var pubkey = 'pub-c-9d37fa93-b89f-4e3f-a06e-a4267493950d';
                                                                                                                    var username = '<%=userP.getUsername()%>';
                                                                                                                    var country = 'Nigeria';
                                                                                                                    var avatarClassName = 'face-' + ((Math.random() * 13 + 1) >>> 0) + 'color-' + ((Math.random() * 10 + 1) >>> 0);
                                                                                                                    var myState = {
                                                                                                                        'username': username,
                                                                                                                        'avatar': avatarClassName,
                                                                                                                        'location': country
                                                                                                                    };


                                                                                                                    var myUUID = localStorage.getItem(subkey + "uuid");
                                                                                                                    var lastTimeToken = localStorage.getItem(subkey);

                                                                                                                    console.log('local storage had: ' + myUUID + 'for uuid and ' + ' ' + lastTimeToken);

                                                                                                                    if (lastTimeToken === null) {

                                                                                                                        console.log('not using last token');
                                                                                                                        lastTimeToken = 0;
                                                                                                                    }



                                                                                                                    function generateUUID() {
                                                                                                                        var d = new Date().getTime();
                                                                                                                        var uuid = 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
                                                                                                                            var r = (d + Math.random() * 16) % 16 | 0;
                                                                                                                            d = Math.floor(d / 16);
                                                                                                                            return (c == 'x' ? r : (r & 0x3 | 0x8)).toString(16);
                                                                                                                        });
                                                                                                                        return uuid;
                                                                                                                    };

                                                                                                                    var newUUID = myUUID;

                                                                                                                    var pubnub = new PubNub({
                                                                                                                        subscribeKey: subkey,
                                                                                                                        publishKey: pubkey,
                                                                                                                        uuid: myUUID

                                                                                                                    });



                                                                                                                    pubnub.subscribe({

                                                                                                                        channel: chat_channel,
                                                                                                                        restore: true,
                                                                                                                        timetoken: lastTimeToken,
                                                                                                                        connect: function(res) {
                                                                                                                            $('#connection_state').text('connected');
                                                                                                                        }, //end of connect function... start here

                                                                                                                        disconnect: function(res) {

                                                                                                                            console.log('disconnect called');
                                                                                                                        },

                                                                                                                        reconnect: function(res) {

                                                                                                                            console.log('disconnect called');
                                                                                                                        },

                                                                                                                        callback: function(message) {

                                                                                                                            var timeToken = envelope[1];
                                                                                                                            var formattedTime = UI.formatTimeToken(timeToken);
                                                                                                                            var messageText = message.text;
                                                                                                                            var fromUser = message.from;
                                                                                                                            var avatar = message.avatar;
                                                                                                                            alert(messageText);
                                                                                                                            console.log(JSON.stringify(message));
                                                                                                                            console.log("New Message!!", message);

                                                                                                                            $('<div class="msg_a"><font size="-2">' + msg.message.from + ':<br/>' + msg.message.text + '</font></div>').insertBefore('.msg_push');
                                                                                                                            $('.msg_body').scrollTop($('.msg_body')[0].scrollHeight);

                                                                                                                        }, ///end of callback

                                                                                                                        state: myState, //will be sent when you subscibe. This is a good place to map user account etc.

                                                                                                                        presence: function(m) {

                                                                                                                            if (m.action === "state-change") {
                                                                                                                                console.log('state-change event: ')
                                                                                                                            } else if (m.action === "join") {
                                                                                                                                console.log('join event');

                                                                                                                                pubnub.state({
                                                                                                                                    channel: chat_channel,
                                                                                                                                    uuid: m.uuid,
                                                                                                                                    callback: function(s) {

                                                                                                                                    }
                                                                                                                                });

                                                                                                                            } else if ((m.action === "timeout") || (m.action === "leave")) {
                                                                                                                                console.log('timeout or leave event');

                                                                                                                            }
                                                                                                                        }
                                                                                                                    });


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
                                                                                                                            state: myState
                                                                                                                        });


                                                                                                                    }




                                                                                                                    pubnub.history({
                                                                                                                            channel: chat_channel,
                                                                                                                            start: lastTimeToken,
                                                                                                                            count: 50,
                                                                                                                            include_token: true,
                                                                                                                            callback: function(m) {

                                                                                                                                console.log('got history:');
                                                                                                                                m[0].forEach(function(e) { //first element is the history, last 2 are time stamps
                                                                                                                                    if (typeof e === 'object') {

                                                                                                                                        var msg = e.message;
                                                                                                                                        var tt = e.timetoken;

                                                                                                                                        UI.addChatMessage(msg.text, UI.formatTimeToken(tt), msg.from, msg.avatar);
                                                                                                                                    }
                                                                                                                                })

                                                                                                                            }

                                                                                                                        }) ///end of history


                                                                                                                    pubnub.addListener({
                                                                                                                        status: function(statusEvent) {
                                                                                                                            console.log(statusEvent);
                                                                                                                        },
                                                                                                                        message: function(msg) {
                                                                                                                            if (username !== msg.message.from) {

                                                                                                                                var channelch = document.getElementById("channel1").value;
                                                                                                                                var chatpartner = document.getElementById("chatpartner").value;
                                                                                                                                if (chatpartner != "") {
                                                                                                                                    channelch = "oeschat-" + "<%=userP.getUsername()%>" + "-" + chatpartner;
                                                                                                                                } else {
                                                                                                                                    channelch = "oeschat-" + "<%=userP.getUsername()%>" + "-" + msg.message.from;
                                                                                                                                }
                                                                                                                                document.getElementById("channel1").value = channelch;
                                                                                                                                $('#putin').empty();

                                                                                                                                $('.msg_head').show();

                                                                                                                                $('.msg_wrap').show();
                                                                                                                                $('.msg_box').show();
                                                                                                                                $('.msg_body').show();
                                                                                                                                $('#putin').append(msg.message.from);

                                                                                                                                $('<div class="msg_a"><font size="-2">' + msg.message.from + ':<br/>' + msg.message.text + '</font></div>').insertBefore('.msg_push');
                                                                                                                                $('.msg_body').scrollTop($('.msg_body')[0].scrollHeight);

                                                                                                                            }
                                                                                                                        }
                                                                                                                    });



                                                                                                                    console.log("Subscribing..");
                                                                                                                    pubnub.subscribe({
                                                                                                                        channels: [chat_channel],
                                                                                                                        callback: function(m) {
                                                                                                                            console.log(m.text);
                                                                                                                        }
                                                                                                                    });




                                                                                                                    function publish() {
                                                                                                                        var foo = new Audio("<%= request.getContextPath() %>/images/sound/sound.wav");
                                                                                                                        foo.play();
                                                                                                                        var channelch = document.getElementById("channel1").value;
                                                                                                                        var chatpartner = document.getElementById("chatpartner").value;

                                                                                                                        if (chatpartner != "") {
                                                                                                                            channelch = "oeschat-" + "<%=userP.getUsername()%>" + "-" + chatpartner;
                                                                                                                        }
                                                                                                                        document.getElementById("channel1").value = channelch;
                                                                                                                        var msg1 = document.getElementById("msg_v").value;




                                                                                                                        var message = {
                                                                                                                            from: myState.username,
                                                                                                                            avatar: myState.avatar,
                                                                                                                            text: msg1
                                                                                                                        };

                                                                                                                        pubnub.publish({
                                                                                                                            channel: chat_channel,
                                                                                                                            message: message,
                                                                                                                        }, function(status, response) {
                                                                                                                            // handle status, response
                                                                                                                        });

                                                                                                                        if (msg1 != '') {
                                                                                                                            $('<div class="msg_b" align="right"><font size="-2">' + username + ':<br/>' + msg1 + '</font></div>').insertBefore('.msg_push');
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


                                                                                                                    $('textarea').keypress(
                                                                                                                        function(e) {

                                                                                                                            if (e.keyCode == 13) {
                                                                                                                                e.preventDefault();
                                                                                                                                var msg = $(this).val();
                                                                                                                                //alert(msg);
                                                                                                                                owner = $('#user').val();

                                                                                                                                if (msg != '' && owner != '') {
                                                                                                                                    $('<div class="msg_b" align="right"><font size="-2">' + username + ':<br/>' + msg + '</font></div>').insertBefore('.msg_push');
                                                                                                                                    $('.msg_body').scrollTop($('.msg_body')[0].scrollHeight);

                                                                                                                                }

                                                                                                                                var message = {
                                                                                                                                    from: myState.username,
                                                                                                                                    avatar: myState.avatar,
                                                                                                                                    text: msg
                                                                                                                                };

                                                                                                                                pubnub.publish({
                                                                                                                                    channel: chat_channel,
                                                                                                                                    message: message,
                                                                                                                                }, function(status, response) {
                                                                                                                                    // handle status, response
                                                                                                                                });

                                                                                                                                $(this).val('');




                                                                                                                            }
                                                                                                                        });




                                                                                                                    var existingListener = {
                                                                                                                        message: function() {}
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
 
 
 $(document).on('keypress', 'textarea' , function(e) {       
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
                                                                                                                $(document).ready(function() {
                                                                                                                    var channeltochat = "";
                                                                                                                    var channelpat = "";
                                                                                                                    var value11 = "";
                                                                                                                    var val12 = "";
                                                                                                                    var owner = "";
                                                                                                                    var socketId = null;
                                                                                                                    var eventData = {};
                                                                                                                    $('.msg_head').hide();
                                                                                                                    $('.msg_box').hide();

                                                                                                                    $('.chat_head').click(function() {
                                                                                                                        $('.chat_body').slideToggle('slow');
                                                                                                                    });
                                                                                                                    $('.msg_head').click(function() {
                                                                                                                        $('.msg_wrap').slideToggle('slow');
                                                                                                                    });

                                                                                                                    $('.close').click(function() {
                                                                                                                        $('.msg_box').hide();
                                                                                                                    });

                                                                                                                    $('.user').click(function() {
                                                                                                                        //   $('#putin').empty();

                                                                                                                        $(".uchname").click(function() {
                                                                                                                            value11 = $(this).attr('value'); // $(this) refers to button that was clicked
                                                                                                                            var newVal = value11.split("_")
                                                                                                                            $('#putin').append(newVal[0]);
                                                                                                                            val12 = newVal[1];
                                                                                                                            owner = $('#user').val();
                                                                                                                            channeltochat = "oeschat-" + owner + "-" + val12;
                                                                                                                            channelpat = "oeschat-" + val12;
                                                                                                                            document.getElementById("channel2").value = channelpat;
                                                                                                                            document.getElementById("channel3").value = val12;


                                                                                                                        });
                                                                                                                        $('.msg_head').show();

                                                                                                                        $('.msg_wrap').show();
                                                                                                                        $('.msg_box').show();
                                                                                                                        $('.msg_body').show();




                                                                                                                    });










                                                                                                                });
                                                                                                            </script>
                                                                                                            <script>
                                                                                                                function printDiv(divName) {
                                                                                                                    var printContents = document.getElementById(divName).innerHTML;
                                                                                                                    var originalContents = document.body.innerHTML;

                                                                                                                    document.body.innerHTML = printContents;

                                                                                                                    window.print();

                                                                                                                    document.body.innerHTML = originalContents;
                                                                                                                }

                                                                                                                function printPageArea(areaID) {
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