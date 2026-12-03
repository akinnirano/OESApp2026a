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
<%@ page import="java.util.*, java.util.Collections, java.util.Date, javax.mail.*, javax.mail.internet.*" %>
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


 <%@ page  import="java.util.HashMap" %>
 <%@ page  import="java.util.List" %>
 <%@ page  import="java.util.Arrays" %>
 <%@ page  import="java.util.Map" %>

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
 Map<String, List<String>> hashMap = new HashMap<String, List<String>>();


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
           Collection coursegrouplist = report22.allCourseGroup(userP.getParentName() );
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
    <title>Welcome To | School Assignment - Application Dashboard</title>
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
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/selectize.js/0.12.6/js/standalone/selectize.min.js" integrity="sha256-+C0A5Ilqmu4QcSPxrlGpaZxJ04VjsRjKu+G82kl5UJk=" crossorigin="anonymous"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/selectize.js/0.12.6/css/selectize.bootstrap3.min.css" integrity="sha256-ze/OEYGcFbPRmvCnrSeKbRTtjG4vGLHXgOqsyLFTRjg=" crossorigin="anonymous" />
<script type="text/javascript" src="https://www.gstatic.com/charts/loader.js"></script>

<script>
function validateFormOnSubmit(theForm) {

document.forms[0].action = "addlectureaction.do?method=execute";  
document.forms[0].submit();

  return true;
} 
 
 </script>
 <script>
 
 $(document).ready(function () {
      $('select').selectize({
          sortField: 'text'
      });
  });
 </script>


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
String sessionyear = "", term="";
Iterator it61=null;
Collection allLessou1 = new ArrayList();
int year2 =0;
if(monthno < 7){
year2 = year1-1;
System.out.println("in the test"+year1+","+year2);
try {
   allLessou1  = report22.getAllHealth(userP.getParentName(), ""+year2/year1);
     sessionyear = ""+year2+"/"+year1;

}catch(Exception e){
e.printStackTrace();
}

}else{

year2 = year1+1;
System.out.println("in the test"+year1+","+year2);
try {
   allLessou1  = report22.getAllHealth(userP.getParentName(), ""+year1/year2);
     sessionyear = ""+year1+"/"+year2;

}catch(Exception e){
e.printStackTrace();
}
}





if(monthno >= 7 && monthno <= 12){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teacher")){
term = "term 1";
} else {
term = "Semester 1";
}
}
if(monthno >= 0 && monthno <= 3){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teacher")){
term = "term 2";
}  else {
term = "Semester 2";
}
}

if(monthno >= 4 && monthno <= 6){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teacher")){
term = "term 3";
} else {
term = "Holiday Lecture";
}
}
String term6 = term;
 Subject role4 = new Subject();

Iterator it34 = null;
Iterator it341 = null;

Collection<Subject> allLesson47 = new ArrayList();

try {
allLesson47 = report22.getAllQuestionsForSchoolSubject(userP.getParentName());
}catch(Exception e){
e.printStackTrace();
}


ArrayList<Subject> allLesson4 = new ArrayList<>(allLesson47);
try{
Comparator<Subject> compareById = (Subject o1, Subject o2) -> o1.getArmClass().compareTo( o2.getArmClass() );

Collections.sort(allLesson4, compareById);
}catch(Exception e){
e.printStackTrace();
}


   if (null != allLesson4 ){
             it34 = allLesson4.iterator();
            it341  = allLesson4.iterator();
       }

Collection allLesson45 = new ArrayList();
Iterator it45 = null;
Iterator it459 = null;
try {
allLesson45 = report22.getAllSchoolLectureNoteDetails(userP.getParentName(), term);
}catch(Exception e){
e.printStackTrace();
}


   if (null != allLesson45 ){
             it45 = allLesson45.iterator();
       }

       if (null != allLesson45 ){
        it459 = allLesson45.iterator();
    }

  //String[] subject = ["Mathematics", "English", "Basic Science"] ;  
  String[] teachers = null;  
  String[] teachersN = null;  
  String[] teachersNC = null;  
  int[] lectureNo = null;

  Collection<Users> allStudentQ = report22.getAllOESSchoolStudents("General", userP.getParentName());
    Iterator it300= null;
    Iterator it301= null;
    if (null != allStudentQ ){
                 it300 = allStudentQ.iterator();
           }
    if (null != allStudentQ ){
            it301 = allStudentQ.iterator();
      }  
    int countU=0;

    try {
    for (int i=0; it300.hasNext(); i++ ){   
        Users usersQ1 = (Users)it300.next();
        if(usersQ1.getRoleUserFk().getName().equals("University-Administrator") || usersQ1.getRoleUserFk().getName().equals("Lecturer") || usersQ1.getRoleUserFk().getName().equals("Teacher") || usersQ1.getRoleUserFk().getName().equals("Administrator")){
        countU +=1;
        System.out.println(usersQ1.getSchoolClass());
        }
    }


    System.out.println(countU);

    teachersN = new String[countU];
    teachersNC = new String[countU];
    teachers = new String[countU];
    lectureNo = new int[countU];
    int counti = 0;
    for (int i=0; it301.hasNext(); i++ ){   
        Users usersQ = (Users)it301.next();
        if(usersQ.getRoleUserFk().getName().equals("University-Administrator") || usersQ.getRoleUserFk().getName().equals("Lecturer") ||usersQ.getRoleUserFk().getName().equals("Teacher") || usersQ.getRoleUserFk().getName().equals("Administrator")){
             try {
            if(null != usersQ.getEmail() && null != usersQ.getSchoolClass() && null != usersQ.getFirstName()  && null != usersQ.getLastName()){
   
                    System.out.println("vale: "+ usersQ.getEmail() );
                System.out.println("vale: "+ usersQ.getSchoolClass() );
                System.out.println("vale: "+ usersQ.getFirstName() );
                System.out.println("vale: "+ i );
    
            teachers[counti] = usersQ.getEmail();
            teachersNC[counti] = usersQ.getSchoolClass();
            teachersN[counti] = usersQ.getFirstName()+" "+usersQ.getLastName();
            ++counti;

            }   
        }catch(Exception e){e.printStackTrace();
        }
    }
    
    }
    int countz = 0;

    String[] lect = new String[allStudentQ.size()];
    try {

    for (int p=0; it459.hasNext(); p++){
        ClassroomLecture cl = (ClassroomLecture)it459.next();
        if(null != cl.getTeacher()){
         lect[countz] = cl.getTeacher();                
         System.out.println(" lecturer value: "+ lect[countz] );
         ++countz;

      }
    }
}catch(Exception e){e.printStackTrace();}

    for(int z=0; z < teachers.length; z++){
        int lec =0;
        try {
        for(int zp=0; zp < lect.length; zp++){
                 int clec=0; 
                 if(null != lect[zp] && null != teachers[z]){
                   if(lect[zp].trim().contains(teachers[z].trim())){
                      clec  += 1; 
                    }    
                } 
                lec +=clec;
              }
            }catch(Exception e){e.printStackTrace();}

        lectureNo[z] = lec;
        System.out.println("value of count is "+lectureNo[z]);
    }

}catch(Exception e){e.printStackTrace();}

Iterator it202 = null;

if (null != coursegrouplist ){
    it202 = coursegrouplist.iterator();
}


%>


<script type=text/javascript> 
    google.charts.load('current', {'packages':['corechart']});

    google.charts.setOnLoadCallback(drawChart1);

    function drawChart1() {

    var data2 = google.visualization.arrayToDataTable([
    [' Academic Teacher', 'Total No of lessons Prepared by teachers/lecturer'],
    //length = len(list) 
    <% for(int zi=0; zi < teachers.length; zi++){ %>
    [ "<%=teachersN[zi]%>", <%=lectureNo[zi]%> ],
    <% } %>
    ],false);
    

    var options2 = {
    title: 'School Teachers/Lectures prepared',
     fontSize: 11

    };

    var chart2 = new google.visualization.BarChart(document.getElementById('bar1'));

    chart2.draw(data2, options2);
    }
</script>


<style>
.bootstrap-select .btn {
    display: none;
  }  

.custom-select {
  position: relative;
  font-family: Arial;
}

.tooltip {
  position: relative;
  display: inline-block;
  border-bottom: 1px dotted black;
}

.tooltip .tooltiptext {
  visibility: hidden;
  width: 200px;
  background-color: #4169E1;
  color: #fff;
  text-align: center;
  border-radius: 6px;
  padding: 5px 0;


  /* Position the tooltip */
  position: absolute;
  z-index: 9999;
  top: 100%;
  left: 50%;
  margin-left: -100px;
}

.tooltip.tooltiptext::after1 {
  content: " ";
  position: absolute;
  top: 100%; /* At the bottom of the tooltip */
  left: 50%;
  margin-left: -5px;
  border-width: 5px;
  border-style: solid;
  border-color: blue transparent transparent transparent;
}

.tooltip.tooltiptext::after {
  content: " ";
  position: absolute;
  bottom: 100%;  /* At the top of the tooltip */
  left: 50%;
  margin-left: -5px;
  border-width: 5px;
  border-style: solid;
  border-color: transparent transparent blue transparent;
}

.tooltip{
opacity: 1 !important;
} 

.tooltip:hover .tooltiptext {
  visibility: visible;
}


/* form styles */
.basictxt {
  display: block;
  padding: 7px 8px;
  width: 550px;
  color: #555;
  font-size: 1.5em;
  border: 1px solid #ccc;
  font-family: Helvetica, Arial, sans-serif;
}

.basictxtarea {
  display: block;
  padding: 8px 10px;
  width: 600px;
  height: 115px;
  color: #555;
  font-size: 1.6em;
  border: 1px solid #ccc;
  margin-bottom: 14px;
  font-family: Helvetica, Arial, sans-serif;
}

.selectize-control { width: 100%; }


.button::-moz-focus-inner {
  border: 0;
  padding: 0;
}

.button {
  display: inline-block;
  *display: inline;
  zoom: 1;
  padding: 6px 20px;
  margin: 0;
  cursor: pointer;
  border: 1px solid #bbb;
  overflow: visible;
  font: bold 13px arial, helvetica, sans-serif;
  text-decoration: none;
  white-space: nowrap;
  color: #555;
  background-color: #ddd;
  background-image: -webkit-gradient(linear, left top, left bottom, from(rgba(255,255,255,1)), to(rgba(255,255,255,0)));
  background-image: -webkit-linear-gradient(top, rgba(255,255,255,1), rgba(255,255,255,0));
  background-image: -moz-linear-gradient(top, rgba(255,255,255,1), rgba(255,255,255,0));
  background-image: -ms-linear-gradient(top, rgba(255,255,255,1), rgba(255,255,255,0));
  background-image: -o-linear-gradient(top, rgba(255,255,255,1), rgba(255,255,255,0));
  background-image: linear-gradient(top, rgba(255,255,255,1), rgba(255,255,255,0));
  -webkit-transition: background-color .2s ease-out;
  -moz-transition: background-color .2s ease-out;
  -ms-transition: background-color .2s ease-out;
  -o-transition: background-color .2s ease-out;
  transition: background-color .2s ease-out;
  background-clip: padding-box; /* Fix bleeding */
  -moz-border-radius: 3px;
  -webkit-border-radius: 3px;
  border-radius: 3px;
  -moz-box-shadow: 0 1px 0 rgba(0, 0, 0, .3), 0 2px 2px -1px rgba(0, 0, 0, .5), 0 1px 0 rgba(255, 255, 255, .3) inset;
  -webkit-box-shadow: 0 1px 0 rgba(0, 0, 0, .3), 0 2px 2px -1px rgba(0, 0, 0, .5), 0 1px 0 rgba(255, 255, 255, .3) inset;
  box-shadow: 0 1px 0 rgba(0, 0, 0, .3), 0 2px 2px -1px rgba(0, 0, 0, .5), 0 1px 0 rgba(255, 255, 255, .3) inset;
  text-shadow: 0 1px 0 rgba(255,255,255, .9);
  -webkit-touch-callout: none;
  -webkit-user-select: none;
  -khtml-user-select: none;
  -moz-user-select: none;
  -ms-user-select: none;
  user-select: none;
}

.button:hover {
  background-color: #eee;
  color: #555;
}

.button:active {
  background: #e9e9e9;
  position: relative;
  top: 1px;
  text-shadow: none;
  -moz-box-shadow: 0 1px 1px rgba(0, 0, 0, .3) inset;
  -webkit-box-shadow: 0 1px 1px rgba(0, 0, 0, .3) inset;
  box-shadow: 0 1px 1px rgba(0, 0, 0, .3) inset;
}

.button[disabled], .button[disabled]:hover, .button[disabled]:active {
  border-color: #eaeaea;
  background: #fafafa;
  cursor: default;
  position: static;
  color: #999;
  /* Usually, !important should be avoided but here it's really needed :) */
  -moz-box-shadow: none !important;
  -webkit-box-shadow: none !important;
  box-shadow: none !important;
  text-shadow: none !important;
}

.button.large {
  padding: 12px 30px;
  text-transform: uppercase;
}

.button.large:active {
  top: 2px;
}

.zbuttontext1 {
    position: relative;
    z-index: 9999;
}
.zbuttontext2 {
    position: relative;
    z-index: 99999;
}
</style>



    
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
               
                <a href="dashboard.do"><img src="<%= request.getContextPath() %>/images/logo.png" width="60"  alt="User" /><font color="white"> Online Education System</font></a>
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
<% if (rolename.equals("Developer") || rolename.equals("Administrator")  || rolename.equals("Prioprietor")  || rolename.equals("University-Administrator") ){ %>

                    <li class="pull-right"><a href="javascript:void(0);" class="js-right-sidebar" data-close="true"><i class="material-icons">more_vert</i ></a></li>  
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
                    <li class="header">MAIN NAVIGATION <a  title="Clicking on this button will help the user in storing his or her attendance."  href="https://applications.oes.com.ng/OESWebApp/addattendanceaction.do?attendance=present&type=CourseworkIn&role=<%=rolename%>&userid=<%=userP.getId()%>&schoolid=<%=userP.getSchoolName()%>&school=<%=userP.getParentName()%>&term=<%=term%>&session=<%=sessionyear%>"><button>Attendance</button></a>OES-No: <%=userP.getIdentificationNumber()%></li>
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
                <h4>SCHOOL LECTURE/CLASSROOM MANAGEMENT</h4>
                <h2>PERIOD: <%=term%></h2>
                <h2>SESSION: <%=sessionyear %></h2>

            </div>
         <div>
<input type="hidden" name="channel" value="ch_<%=userP.getParentName()%>" id="channel1" /> <input type="hidden" name="channel2" value="" id="channel2" /> <input type="hidden" name="username" value="<%=userP.getUsername()%>" id="user" /><input type="hidden" name="username1" value="" id="chatpartner" /> </strong></div>
     
            <!-- CPU Usage --><input type="button" onclick="printPageArea('printableArea')" value="Print Doc" />
            <div class="row clearfix">
                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                    <div class="card" id="printableArea">
                  
                          <div class="header">
                            <div class="row clearfix">
                                <div class="col-xs-12 col-sm-12">
                                   <h2 align="center" ><img src="<%= request.getContextPath() %>/images/ar/<%=schDetailPart.getTitle()%>" width="90" %> <br/>ACADEMIC LECTURE CREATION<br/><font size="2"><%=schDetailPart.getSchoolName()%><br/><%=schDetailPart.getSchoolAddress()%><br/></font></h2>
                                </div>
                                <div class="col-xs-12 col-sm-6 align-right">
                                    <div class="switch panel-switch-btn">
                                    </div>
                                </div>
                            </div>
                          
                        </div>

                        <div class="body"  style="overflow-x:auto;">
   

                      <div class="row clearfix">
                <!-- Task Info -->
            
                        <div class="header">
                            <h2>Create Lecture or Lesson Session </h2>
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
                                                 
                         <div class="body">
Teachers can create assignment for the class students here.<br/>
 <div class="tooltip"><a href="createassignment.do" > <button type="button" class="btn btn-primary m-t-15 waves-effect">Class Student Assignment <i class="material-icons">send</i></button> </a><span class="tooltiptext">With this button, you will be able to upload Assignment for the particular lecture created. Ensure your lecture is created first.</span></div>
 <div class="tooltip"><a href="createtest.do" > <button type="button" class="btn btn-primary m-t-15 waves-effect">Class Student Test <i class="material-icons">send</i></button> </a><span class="tooltiptext">With this button, you will be able to upload Test label for a particular subject/course. This is very important and its the first stsge of creating test for subject.</span></div>
 <div class="tooltip"><a href="createexamination.do" > <button type="button" class="btn btn-primary m-t-15 waves-effect">Class Student Examination <i class="material-icons">send</i></button> </a><span class="tooltiptext">With this button, you can create and upload Exam for a particular subject/course.</span></div>
 <div class="tooltip"><a href="schemeviewl.do" > <button type="button" class="btn btn-primary m-t-15 waves-effect">View Scheme For Lectures <i class="material-icons">send</i></button> </a><span class="tooltiptext">With this button, you will be able to the view scheme for lessons.</span></div>

<br/>
<br/>            In this interface, you will be able to create <em>Lecture Notes</em> for all subjects. Please note that your Topic is link to a subject.

<br/>
<br/>

<% if (rolename.equals("Developer") || rolename.equals("University-Administrator")){ %> <br/><div class="tooltip"><a href="createlectureai.do" > <button type="button" class="btn btn-danger m-t-15 waves-effect">Create Lectures AI<sup><Font size="-3"> Work In progress</font></sup> <i class="material-icons">send</i></button> </a><span class="tooltiptext">With this button, you will be able to analyse the reports on lectures offered by teachers.</span></div><%}%>
<% if (rolename.equals("Developer") || rolename.equals("University-Administrator")  || rolename.equals("Administrator") ){ %> <br/><div class="tooltip"><a href="createreportlecture.do" > <button type="button" class="btn btn-secondary m-t-15 waves-effect">Reports on Lectures Created<sup><Font size="-3"> Work In progress</font></sup> <i class="material-icons">send</i></button> </a><span class="tooltiptext">With this button, you will be able to analyse the reports on lectures offered by teachers.</span></div><%}%>

                            




                        </div>
                    </div>
                  


                                   <h3 align="center" style="text-transform: uppercase;" ><u> 
 <% String mterm=""; 
if(term6.equals("term 2")) {mterm="Second Term";}  
if(term6.equals("term 1")) {mterm="First Term";} 
if(term6.equals("term 3")) {mterm="Third Term";}
if(term6.equals("Semester 1")) {mterm="First Semester";}  
if(term6.equals("Semester 2")) {mterm="Second Semester";} 
 
%> 
              <%=mterm%>, <%=sessionyear %> ACADEMIC LECTURE<br/></u></h3>
                
             <%

                                                List mylisto = new ArrayList();
                                                List mylist = new ArrayList();
                                                List mylist1 = new ArrayList();
                                                List mylist0 = new ArrayList();
                                                List mylist00 = new ArrayList();
                                                List mylist2 = new ArrayList();
                                                List mylist3 = new ArrayList();
                                                List mylist4 = new ArrayList();
                                                List mylist5 = new ArrayList();
                                                List mylist6 = new ArrayList();
                                                List mylist7 = new ArrayList();
                                                List mylist8 = new ArrayList();
                                                List mylist9 = new ArrayList();
                                                List mylist10 = new ArrayList();
                                                List mylist11 = new ArrayList();
                                                List mylist12 = new ArrayList();
                                                List mylist13 = new ArrayList();
                                                List mylist14 = new ArrayList();
                                                List mylist15 = new ArrayList();
                                                List mylist16 = new ArrayList();
                                                List mylist17 = new ArrayList();
                                                List mylist18 = new ArrayList();
                                                List mylist19 = new ArrayList();
                                                List mylist20 = new ArrayList();
                                                List mylist21 = new ArrayList();
                                                List mylist22 = new ArrayList();
                                                List mylist23 = new ArrayList();
                                                List mylist24 = new ArrayList();
                                                List mylist25 = new ArrayList();
                                                List mylist26 = new ArrayList();


              %>             
                         <html:form  action="addlectureaction.do"  enctype="multipart/form-data">
                                <div class="row clearfix">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="email_address_2">Subject Topic</label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line">
                                                <input type="hidden" name="project" value="OES" class="form-control" >
                                                <select  name="subject" id="subject" class="form-control zbuttontext2" style="word-wrap:break-word;width:100%;z-index: 99999;" required placeholder="Type a Subject...">
                                                     <option value="">Select a Topic...</option>
                                      

                                      <% for (; it34.hasNext(); ){    
                                      //  term = "term 1";
                                        Subject lessonsEquationTO11 = (Subject)it34.next();
                                                String st = lessonsEquationTO11.getTopic();
                                                String code = lessonsEquationTO11.getSubjectCode();
                                                String ter = lessonsEquationTO11.getTerm();
                                                String arm = lessonsEquationTO11.getArmClass();
                                                String acro = lessonsEquationTO11.getSchool();

                                                if(acro.equals(userP.getParentName()) && st != null){
                                               if(ter.equals(term)){
                                                if (userP.getSchoolClass().toUpperCase().equals("PREKG") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {
                                                    if(arm.trim().toUpperCase().equals("PREKG")){
                                                     mylist00.add(st+" with subject code "+ code);
                                                     hashMap.putIfAbsent("PREKG", mylist00);
                                                    }
                                                 }
                                               if (userP.getSchoolClass().toUpperCase().equals("KG") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {
                                                System.out.println("I am with user class "+userP.getSchoolClass());
                                                if (arm.trim().toUpperCase().equals("KG")){
                                                mylist1.add(st+" with subject code "+ code);
                                                hashMap.put("KG", mylist1);
                                               } 
                                               }
                                               if (userP.getSchoolClass().toUpperCase().equals("PRESCHOOL1") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                               if(arm.toUpperCase().equals("PRESCHOOL1")){
                                                mylist2.add(st+" with subject code "+ code);
                                                hashMap.put("PRESCHOOL1", mylist2);
                                               }
                                            }
                                            if (userP.getSchoolClass().toUpperCase().equals("PRESCHOOL2") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                               if(arm.toUpperCase().equals("PRESCHOOL2")){
                                                mylist3.add(st+" with subject code "+ code);
                                                hashMap.put("PRESCHOOL2", mylist3);
                                               }
                                            }
                                            if (userP.getSchoolClass().toUpperCase().equals("GRADE 1") || userP.getSchoolClass().toUpperCase().equals("PRIMARY1") || userP.getSchoolClass().toUpperCase().equals("PRIMARY 1") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                               if(arm.toUpperCase().equals("GRADE 1")  || arm.toUpperCase().equals("PRIMARY1")){
                                                mylist4.add(st+" with subject code "+ code);
                                                hashMap.put("Grade 1", mylist4);
                                               }
                                            }
                                            if (userP.getSchoolClass().toUpperCase().equals("GRADE 2") || userP.getSchoolClass().toUpperCase().equals("PRIMARY2") || userP.getSchoolClass().toUpperCase().equals("PRIMARY 2") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                               if(arm.toUpperCase().equals("GRADE 2")  || arm.toUpperCase().equals("PRIMARY2")){
                                                mylist5.add(st+" with subject code "+ code);
                                                hashMap.put("Grade 2", mylist5);
                                               }
                                            }
                                            if (userP.getSchoolClass().toUpperCase().equals("GRADE 3") || userP.getSchoolClass().toUpperCase().equals("PRIMARY3") || userP.getSchoolClass().toUpperCase().equals("PRIMARY 3") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                               if(arm.toUpperCase().equals("GRADE 3")  || arm.toUpperCase().equals("PRIMARY3")){
                                                mylist6.add(st+" with subject code "+ code);
                                                hashMap.put("Grade 3", mylist6);
                                               }
                                            }
                                            if (userP.getSchoolClass().toUpperCase().equals("GRADE 4") || userP.getSchoolClass().toUpperCase().equals("PRIMARY4") || userP.getSchoolClass().toUpperCase().equals("PRIMARY4") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                               if(arm.toUpperCase().equals("GRADE 4")  || arm.toUpperCase().equals("PRIMARY4")){
                                                mylist7.add(st+" with subject code "+ code);
                                                hashMap.put("Grade 4", mylist7);
                                               }
                                            }
                                            if (userP.getSchoolClass().toUpperCase().equals("GRADE 5") || userP.getSchoolClass().toUpperCase().equals("PRIMARY5") || userP.getSchoolClass().toUpperCase().equals("PRIMARY 5") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                               if(arm.toUpperCase().equals("GRADE 5")  || arm.toUpperCase().equals("PRIMARY5")){
                                                mylist8.add(st+" with subject code "+ code);
                                                hashMap.put("Grade 5", mylist8);
                                               }
                                            }

                                               if (userP.getSchoolClass().toUpperCase().equals("GRADE 6") || userP.getSchoolClass().toUpperCase().equals("PRIMARY6") || userP.getSchoolClass().toUpperCase().equals("PRIMARY 6") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                               if(arm.toUpperCase().equals("GRADE 6")  || arm.toUpperCase().equals("PRIMARY6")){
                                                mylist9.add(st+" with subject code "+ code);
                                                hashMap.put("Grade 6", mylist9);
                                               }
                                            }
                                            if (userP.getSchoolClass().toUpperCase().equals("JSS1") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                               if(arm.toUpperCase().equals("JSS1")){
                                                mylist10.add(st+" with subject code "+ code);
                                                hashMap.put("JSS1", mylist10);
                                               }
                                            }
                                            if (userP.getSchoolClass().toUpperCase().equals("JSS2") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                               if(arm.toUpperCase().equals("JSS2")){
                                                mylist11.add(st+" with subject code "+ code);
                                                hashMap.put("JSS2", mylist11);
                                               }
                                            }
                                            if (userP.getSchoolClass().toUpperCase().equals("JSS3") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                               if(arm.toUpperCase().equals("JSS3")){
                                                mylist12.add(st+" with subject code "+ code); 
                                                hashMap.put("JSS3", mylist12);
                                               }
                                            }
                                            if (userP.getSchoolClass().toUpperCase().equals("SSS1") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                               if(arm.toUpperCase().equals("SSS1")){
                                                mylist13.add(st+" with subject code "+ code);
                                                hashMap.put("SSS1", mylist13);
                                               }
                                            }
                                            if (userP.getSchoolClass().toUpperCase().equals("SSS2") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                               if(arm.toUpperCase().equals("SSS2")){
                                                mylist14.add(st+" with subject code "+ code);
                                                hashMap.put("SSS2", mylist14);
                                               }
                                            }
                                            if (userP.getSchoolClass().toUpperCase().equals("SSS3") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                               if(arm.toUpperCase().equals("SSS3")){
                                                mylist15.add(st+" with subject code "+ code);
                                                hashMap.put("SSS3", mylist15);
                                               }
                                            }
                                            if (userP.getSchoolClass().toUpperCase().equals("LEVEL 1") || userP.getSchoolClass().toUpperCase().equals("LEVEL1") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                                if(arm.toUpperCase().equals("LEVEL 1") || arm.toUpperCase().equals("LEVEL1") ){
                                                 mylist16.add(st+" with subject code "+ code);
                                                 hashMap.put("LEVEL 1", mylist16);
                                                }
                                             }
                                         
                                             if (userP.getSchoolClass().toUpperCase().equals("LEVEL 2") || userP.getSchoolClass().toUpperCase().equals("LEVEL2") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                                if(arm.toUpperCase().equals("LEVEL 2") || arm.toUpperCase().equals("LEVEL2")){
                                                 mylist17.add(st+" with subject code "+ code);
                                                 hashMap.put("LEVEL 2", mylist17);
                                                }
                                             }
                                             if (userP.getSchoolClass().toUpperCase().equals("LEVEL 3") || userP.getSchoolClass().toUpperCase().equals("LEVEL3") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                                if(arm.toUpperCase().equals("LEVEL 3") || arm.toUpperCase().equals("LEVEL3")){
                                                 mylist17.add(st+" with subject code "+ code);
                                                 hashMap.put("LEVEL 3", mylist17);
                                                }
                                             }
                                         
                                             if (userP.getSchoolClass().toUpperCase().equals("LEVEL 4") || userP.getSchoolClass().toUpperCase().equals("LEVEL4") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                                if(arm.toUpperCase().equals("LEVEL 4") || arm.toUpperCase().equals("LEVEL4")){
                                                 mylist18.add(st+" with subject code "+ code);
                                                 hashMap.put("LEVEL 4", mylist18);
                                                }
                                             }
                                             if (userP.getSchoolClass().toUpperCase().equals("LEVEL 5") || userP.getSchoolClass().toUpperCase().equals("LEVEL5") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                                if(arm.toUpperCase().equals("LEVEL 5") || arm.toUpperCase().equals("LEVEL5")){
                                                 mylist19.add(st+" with subject code "+ code);
                                                 hashMap.put("LEVEL 5", mylist19);
                                                }
                                             }
                                         
                                             if (userP.getSchoolClass().toUpperCase().equals("MSC") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                                if(arm.toUpperCase().equals("MSC")){
                                                 mylist20.add(st+" with subject code "+ code);
                                                 hashMap.put("MSC", mylist20);
                                                }
                                             }
                                             if (userP.getSchoolClass().toUpperCase().equals("PHD") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                                if(arm.toUpperCase().equals("PHD")){
                                                 mylist21.add(st+" with subject code "+ code);
                                                 hashMap.put("PHD", mylist21);
                                                }
                                             }
                                             if (userP.getSchoolClass().toUpperCase().equals("BUSINESS") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                                if(arm.toUpperCase().equals("BUSINESS")){
                                                 mylist22.add(st+" with subject code "+ code);
                                                 hashMap.put("BUSINESS", mylist22);
                                                }
                                             }

                                             if (userP.getSchoolClass().toUpperCase().equals("MODULE 1") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                                if(arm.toUpperCase().equals("MODULE 1")){
                                                 mylist23.add(st+" with subject code "+ code);
                                                 hashMap.put("MODULE 1", mylist23);
                                                }
                                             }
                                         
                                             if (userP.getSchoolClass().toUpperCase().equals("MODULE 2") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                                if(arm.toUpperCase().equals("MODULE 2")){
                                                 mylist24.add(st+" with subject code "+ code);
                                                 hashMap.put("MODULE 2", mylist24);
                                                }
                                             }
                                             if (userP.getSchoolClass().toUpperCase().equals("MODULE 3") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                                if(arm.toUpperCase().equals("MODULE 3")){
                                                 mylist25.add(st+" with subject code "+ code);
                                                 hashMap.put("MODULE 3", mylist25);
                                                }
                                             }
                                             if (userP.getSchoolClass().toUpperCase().equals("MODULE 4") || userP.getSchoolClass().toUpperCase().equals("MULTIPLE")) {

                                                if(arm.toUpperCase().equals("MODULE 4")){
                                                 mylist26.add(st+" with subject code "+ code);
                                                 hashMap.put("MODULE 4", mylist26);
                                                }
                                             }
                                            }
                                        } 
                                    }         
                                    %> 

                             

                                                        <% for (String i : hashMap.keySet()) { 
                                                            System.out.println(i);  %>

                                                    <optgroup label="<%=i%>">
                                                       <% for (String iv : hashMap.get(i)) { %>
                                                       <%
                                                         String[] ivT = iv.split(" with subject code ");
                                                       %>
                                                    <option value="<%=ivT[0].trim() %>"><%= iv %>  </option>
                                                     <%}%>  
                                                    </optgroup>
                                          
                                        <%}%>  

                                                 </select>
                                            </div>
                                        </div>
                                    </div>
                                </div>

<div class="row clearfix">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">Topic Code</label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line  custom-select">
 <select  name="subjectcode" id="subjectcode" style="word-wrap:break-word;width:100%;z-index: 99999;" required class="zbuttontext1">
                                  <% for (; it341.hasNext(); ){    
                                    
                                    Subject lessonsEquationTO11 = (Subject)it341.next();
                                    String st = lessonsEquationTO11.getTopic();
                                    String ter = lessonsEquationTO11.getTerm();
                                    String code = lessonsEquationTO11.getSubjectCode();
                                    String[] cla = code.split("/");
                                            String acro = lessonsEquationTO11.getSchool();
                                            if((acro.equals(userP.getParentName()) && st != null && ter.equals(term)  || (acro.equals(userP.getParentName())) && st != null && ter.equals(term) && userP.getSchoolClass().equals("MULTIPLE"))  ){
 
                                    %> 
                                               
                                                   <option value="<%=code%>"> <%=code%></option>
                                              <%}}%>                                                         
                                             </select>                                            </div>
                                        </div>
                                    </div>
                                </div> 
                       
<div class="row clearfix"> 
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">Focus Class:</label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line  custom-select">
 <select  name="classlevel" id="classlevel" required style="word-wrap:break-word;width:100%;z-index: 9999;">
    <%  if(userP.getSchoolClass().equals("")){ %>
                                                    <option value="None"> Upload School</option>
                                               <%}%>
                                                    <%  if(userP.getSchoolClass().equals("Pre-Cradle")){ %>
                                                    <option value="Pre-Cradle"> Pre-Cradle</option>
                                               <%}%>
                                                  <%  if(userP.getSchoolClass().equals("Cradle")){ %>
                                                    <option value="Cradle"> Cradle</option>
                                               <%}%>
                                                     <%  if(userP.getSchoolClass().equals("MULTIPLE")){ %>
                                                    <option value="PREKG"> PREKG</option>
                                                    <option value="KG"> KG</option>
                                                    <option value="PRESCHOOL1"> PRESCHOOL 1</option>
                                                    <option value="PRESCHOOL2"> PRESCHOOL 2</option>
                                                    <option value="Nursery 2"> Nursery 2</option>
                                                    <option value="Grade 1"> Grade 1</option>
                                                    <option value="Grade 2"> Grade 2</option>
                                                    <option value="Grade 3"> Grade 3</option>
                                                    <option value="Grade 4"> Grade 4</option>
                                                    <option value="Grade 5"> Grade 5</option>
                                                    <option value="Grade 6"> Grade 6</option>
                                                    <option value="JSS1"> JSS 1</option>
                                                    <option value="JSS2"> JSS 2</option>
                                                    <option value="JSS3"> JSS 3</option>
                                                    <option value="SSS1"> SSS 1</option>
                                                    <option value="SSS2"> SSS 2</option>
                                                    <option value="SSS3"> SSS 3</option>
                                                    <option value="Level 1"> Level 1</option>
                                                   <option value="Level 2"> Level 2</option>
                                                   <option value="Level 3"> Level 3</option>  
                                                   <option value="Level 4"> Level 4</option>
                                                   <option value="Level 5"> Level 5</option>
                                                   <option value="Module 1"> Module 1</option>
                                                   <option value="Module 2"> Module 2</option>
                                                   <option value="Module 3"> Module 3</option>
                                                   <option value="Module 4"> Module 4</option> 
                                        
                                                   <option value="Business"> Business</option>
                                                   <option value="Others"> Others</option>
                                                     <%}%>

                                                 <%  if(userP.getSchoolClass().equals("PREKG")){ %>
                                                    <option value="PREKG"> PREKG</option>
                                                     <%}%>
                                                 <% if(userP.getSchoolClass().equals("PREKG")){ %>
                                                    <option value="KG"> KG</option>
                                                     <%}%>
                                                     <% if(userP.getSchoolClass().equals("KG")){ %>
                                                    <option value="KG"> KG</option>
                                                     <%}%>
                                                 <% if(userP.getSchoolClass().equals("PRESCHOOL1")){
                                                   %>
                                                    <option value="PRESCHOOL1"> PRESCHOOL 1</option>
                                                     <%}%>
                                                  <% if(userP.getSchoolClass().equals("PRESCHOOL2")){   %>
                                                    <option value="PRESCHOOL2"> PRESCHOOL 2</option>
                                                     <%}%>
                                                  <% if(userP.getSchoolClass().equals("Nursery 2")){   %>
                                                    <option value="Nursery 2"> Nursery 2</option>
                                                     <%}%>
                                                  <% if(userP.getSchoolClass().equals("Grade 1")){   %>
                                                    <option value="Grade 1"> Grade 1</option>
                                                     <%}%>
                                                  <% if(userP.getSchoolClass().equals("Grade 2")){   %>
                                                    <option value="Grade 2"> Grade 2</option>
                                                     <%}%>
                                                  <% if(userP.getSchoolClass().equals("Grade 3")){   %>
                                                    <option value="Grade 3"> Grade 3</option>
                                                     <%}%>
                                                  <% if(userP.getSchoolClass().equals("Grade 4")){   %>
                                                    <option value="Grade 4"> Grade 4</option>
                                                     <%}%>
                                                  <% if(userP.getSchoolClass().equals("Grade 5")){   %>
                                                    <option value="Grade 5"> Grade 5</option>
                                                     <%}%>
                                                  <% if(userP.getSchoolClass().equals("Grade 6")){   %>
                                                    <option value="Grade 6"> Grade 6</option>
                                                     <%}%>
                                                  <% if(userP.getSchoolClass().equals("JSS1")){   %>
                                                    <option value="JSS1"> JSS 1</option>
                                                     <%}%>
                                                  <% if(userP.getSchoolClass().equals("JSS2")){   %>
                                                    <option value="JSS2"> JSS 2</option>
                                                     <%}%>
                                                  <% if(userP.getSchoolClass().equals("JSS3")){   %>
                                                    <option value="JSS3"> JSS 3</option>
                                                     <%}%>
                                                  <% if(userP.getSchoolClass().equals("SSS1")){   %>
                                                    <option value="SSS1"> SSS 1</option>
                                                     <%}%>
                                                  <% if(userP.getSchoolClass().equals("SSS2")){   %>
                                                    <option value="SSS2"> SSS 2</option>
                                                     <%}%>
                                                  <% if(userP.getSchoolClass().equals("SSS3")){   %>
                                                    <option value="SSS3"> SSS 3</option>
                                                     <%}%>
                                                  <% if(userP.getSchoolClass().startsWith("Level 1") || userP.getSchoolClass().startsWith("Level 2") || userP.getSchoolClass().startsWith("Level 3") || userP.getSchoolClass().startsWith("Level 4") || userP.getSchoolClass().startsWith("Level 5") || userP.getSchoolClass().startsWith("MSc") ||  userP.getSchoolClass().startsWith("PhD")){   %>
                                                   <option value="Level 1"> Level 1</option>
                                                   <option value="Level 2"> Level 2</option>
                                                   <option value="Level 3"> Level 3</option>  
                                                   <option value="Level 4"> Level 4</option>
                                                   <option value="Level 5"> Level 5</option>

                                                   <option value="MSc"> MSc</option>
                                                   <option value="PhD"> PhD</option> 
                                                     <%}%>
                                                  <% if(userP.getSchoolClass().startsWith("Module") || userP.getSchoolClass().startsWith("Business") ||  userP.getSchoolClass().startsWith("Others") ){   %>

                                                   <option value="Module 1"> Module 1</option>
                                                   <option value="Module 2"> Module 2</option>
                                                   <option value="Module 3"> Module 3</option>
                                                   <option value="Module 4"> Module 4</option> 
                                        
                                                   <option value="Business"> Business</option>
                                                   <option value="Others"> Others</option>
                                                     <%}%>
         
                                                                                                  
                                             </select>                                            </div>
                                        </div>
                                    </div>
                                </div>

<div class="row clearfix">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">Video URL Link From Youtube</label>
                                        
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line tooltip">
                                                <input type="text" id="video" name="video"  class="form-control" placeholder="Enter video link ID only.">
                                          <span class="tooltiptext">With this Input, Ensure you use the link from youtube.com, copy the last value of the id of the video into the input field.</span>  </div>
                                        </div>
                                    </div>
                                </div>
       <input  name="school" type="hidden" id="school" value="<%=userP.getParentName()%>">
<input  id="email" type="hidden" name="teacher" value="<%=userP.getEmail()%>" class="form-control" placeholder="Enter Teacher Name">
                                <div class="row clearfix">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">Introduction Note</label>
                                     </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line">
                                                <input type="textarea" id="roled" name="groupName" class="form-control" placeholder="Enter Introduction Note">
                                            </div>
                                        </div>
                                    </div>
                                </div>
 <input  id="score"  type="hidden" name="score" value="<%=userP.getUsername()%>" class="form-control" placeholder="Type in your room name here.">
<div class="row clearfix">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">Subject Lecture Note 1: </label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line">
                                                <html:file property="optionPic" />
                                            </div>
                                        </div>
                                    </div>
                                </div>

<div class="row clearfix">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">Subject Lecture Note 2: </label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line">
                                                <html:file property="optionPic2" />
                                            </div>
                                        </div>
                                    </div>
                                </div>

 <input  type="hidden" id="yearsession" name="yearsession" value=<%=sessionyear%> class="form-control" placeholder="Enter School Session">

<div class="row clearfix">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">Lecture Type:</label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line  custom-select">
<select  name="tscore" id="tscore" style="word-wrap:break-word;width:100%;z-index: 99999;">
                             
                                               
                                                   <option value="lecture">Normal Classroom / Lecture</option>
                                                   <option value="laboratory">Laboratory Session</option>
                                                
                                                                                                  
                                             </select>                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="row clearfix">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">Lecture Group:</label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line  custom-select">
<select  name="description" id="description" style="word-wrap:break-word;width:100%;z-index: 99999;">
                             
                                               
    <option value="None">Select If This Is Starting Series</option>
    <option value="Lead">ER Group Lead Lecture</option>
    <option value="Slave">ER Normal Lecture</option>
                                                
                                                                                                  
                                             </select>        
                                             </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="row clearfix" id="group">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">Group Name:</label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line  custom-select">
<select  name="coursegroup" id="coursegroup" style="word-wrap:break-word;width:100%;z-index: 99999;">
                             
                                    <% for (; it202.hasNext(); ){    
                                    
                                    CourseGroup cg = (CourseGroup)it202.next();
                                    String topic = cg.getSubject();
                                    String title = cg.getSubjectTitle();
                                    String acronym = cg.getAcromyn();    
                            
                                    %>  
                                               
                                                   <option value="<%=acronym%>"> <%=topic%> - <%=title%>  - <%=acronym%> </option>
                                    <%}%>  
                                                
                                                                                                  
                                             </select>         
                                             </div>
                                        </div>
                                    </div>
                                </div>
                                <div  id="cost">
                                <div class="row clearfix">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">Lecture Group Fee:</label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line  custom-select">
                                                <input type="number" placeholder="N0.00" value="2000"  name="cost" min="0" step="0.01" title="Currency" pattern="^\d+(?:\.\d{1,2})?$" onblur="
this.parentNode.parentNode.style.backgroundColor=/^\d+(?:\.\d{1,2})?$/.test(this.value)?'inherit':'red'
" style="word-wrap: normal;width:300;z-index: 0;">
           
                                             </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="row clearfix">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">Course Picture: </label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line">
                                                <html:file property="optionPic3" />
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="row clearfix">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">School / Author Picture: </label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line">
                                                <html:file property="optionPic4" />
                                            </div>
                                        </div>
                                    </div> 
                                </div>
                            </div>
                                <div class="row clearfix">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">Lecture Type (Public /Private):</label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line custom-select">
                                                <select  name="type" id="type" style="word-wrap:break-word;width:100%;z-index: 99999;">
                             
                                               
                             <option value="private">Private</option>
                             <option value="public">Public</option>
                          
                                                                            
                       </select> 
                                                                                          </div>
                                        </div>
                                    </div>
                                </div>

<div class="row clearfix">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">Present Term:</label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                            <div class="form-line custom-select">
                                                    <input  name="term" id="term" value="<%=term%>"  style="word-wrap: normal;width:300;z-index: 0;">
                             
                                               
                                                                                          </div>
                                        </div>
                                    </div>
                                </div>


                                <div class="row clearfix">
                                    <div class="col-lg-2 col-md-2 col-sm-4 col-xs-5 form-control-label">
                                        <label for="password_2">H5P Embedded Editor:</label>
                                    </div>
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7"> 
                                        <div class="form-group">
                                            <div class="form-line custom-select">
                                                    <textarea  name="otherh5p" id="otherh5p" role="50"   cols="50"  style="word-wrap: normal;width:300;z-index: 0;" placeholder="Please, place your H5P codes here."></textarea> 
                             
                                               
                                                                                          </div>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="row clearfix">
                                    <div class="col-lg-offset-2 col-md-offset-2 col-sm-offset-4 col-xs-offset-5">
                                      <a href="javascript:validateFormOnSubmit(this);" >  <button type="button" class="btn btn-primary m-t-15 waves-effect">SUBMIT <i class="material-icons">send</i></button> </a>
                                    </div>
                                </div>
                            </html:form>

                  
                        </div>
                    </div>
                </div>
            </div>
<div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                    <div class="card">
                        <div class="header">
                            <div id="bar1" style="width:100%; height:700px" ></div>

                            <h2>School Classroom Lectures</h2><br/>

  <table  style="overflow-x:auto;">
 <tr><tbody  style="overflow-x:auto;"><div align="left"  style="overflow-x:auto;">Filter By Subject: &nbsp;  </div><div  style="overflow-x:auto;"><input type="text" id="myInput" onkeyup="myFunction()" placeholder="Search.."></div>
</tbody></table><br/>
                      <% if (rolename.equals("Developer") || rolename.equals("Administrator") ) {%>   <button type="button" class="btn delete-scheme btn-danger m-t-15 waves-effect">Delete All Selected<i class="material-icons">delete</i></button> <%}%>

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
                                            <th><input type="checkbox" id="checkBoxAll" style="opacity: 1 !important; position: unset; left: 10 !important"/></th>

                                            <th>#</th>
                                            <th>Subject</th>
                                            <th>ClassLevel</th>

                                            <th>Teacher</th>
                                            <th>Date Published</th>

                                          
                                        </tr>
 
                                        </thead>
                                    <tbody id="myTable">
                              <%  int i=0; for (; it45.hasNext(); ){    
                                    i++;
                                     ClassroomLecture rolel = (ClassroomLecture)it45.next();
                                    if (null != rolel ){
                                           
                                    %>
                                        <tr>
                                           <td> <input type="checkbox" class="chkCheckBoxId" value="<%=rolel.getId()%>" name="id" style="opacity: 1 !important; position: unset; left: 10 !important" /></td>

                                            <td class=" "><%=i %></td>
 
                                            <td class=" "><strong><%=rolel.getSubjectTitle() %> </strong></td>
                                           <td class=" "><%=rolel.getClassLevel() %></td>
                                             <td class=" "><%=rolel.getTeacher() %></td>
                                             <td class=" "><%=rolel.getDateRegistered() %></td>
                                             <% if (rolename.equals("Teacher") ) {%> 

                                                <td class=" last"><a href="editlecture.do?id=<%=rolel.getId()%>">Edit</a>  
                                                </td>  </tr> <%}%>
<% if (rolename.equals("Developer") || rolename.equals("Administrator") ) {%> 

                                      <td class=" last"><a onclick="return confirmation()" href="deletelecture.do?id=<%=rolel.getId()%>"><font color="red">Delete</font></a> | <a href="editlecture.do?id=<%=rolel.getId()%>">Edit</a>  
                                      </td>  </tr> <%}}}%>
                                        </tbody>
                                </table>
                             </div>
                        </div>
                </div>
                <!-- #END# Task Info -->
                           </div>

           
    </section>
   
    <!--script>
        var xhr;
        var select_topic, $subject;
        $(function() {
        $('#subject').selectize();
    });
     </script -->


   <!-- Jquery Core Js -->



    <script src="<%= request.getContextPath() %>/new/plugins/jquery/jquery.min.js"></script>
    <script type="text/javascript" src="<%= request.getContextPath() %>/new/js/selectize.js"></script>
    <script type="text/javascript" src="<%= request.getContextPath() %>/new/js/selectize.min.js"></script>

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



$(document).ready(function(){
    $('#checkBoxAll').click(function(){
        if ($(this).is(":checked"))
           $('.chkCheckBoxId').prop('checked', true);
        else
          $('.chkCheckBoxId').prop('checked', false);
    });

    $('.delete-scheme').on('click', function(e){
        var schemes = []
        var delteButton = $(this)
        delteButton.attr('disabled', true)

        $.each($('.chkCheckBoxId'), function(index, value) {
            if($(this).is(":checked")){
                schemes.push($(this).val())
            }
            
        })
        confirmation();
        
        var formData = new FormData()
        formData.append('id', schemes)
        $.ajax({

            url: "deletebulklecture.do",
            type: "post",
            data: formData,
            contentType: false,
            processData: false,
            dataType: "json",

            success: function(data){
                delteButton.attr('disabled', false)
                window.location.reload(true);
            },
            error: function(error){
                delteButton.attr('disabled', false);

            }
        })
    })
}

);




</script>











<script>
function myFunction() {
  var input, filter, table, tr, td, i, txtValue;
  input = document.getElementById("myInput");
  filter = input.value.toUpperCase();
  table = document.getElementById("myTable");
  tr = table.getElementsByTagName("tr");
  for (i = 0; i < tr.length; i++) {
    td = tr[i].getElementsByTagName("td")[2];
    if (td) {
      txtValue = td.textContent || td.innerText;
      if (txtValue.toUpperCase().indexOf(filter) > -1) {
        tr[i].style.display = "";
      } else {
        tr[i].style.display = "none";
      }
    }       
  }
}


function myFunction1() {
  var input, filter, table, tr, td, i, txtValue;
  input = document.getElementById("myInput1");
  filter = input.value.toUpperCase();
  table = document.getElementById("myTable");
  tr = table.getElementsByTagName("tr");
  for (i = 0; i < tr.length; i++) {
    td = tr[i].getElementsByTagName("td")[3];
    if (td) {
      txtValue = td.textContent || td.innerText;
      if (txtValue.toUpperCase().indexOf(filter) > -1) {
        tr[i].style.display = "";
      } else {
        tr[i].style.display = "none";
      }
    }       
  }
}
</script>



<!-- script>
$(document).ready(function(){
  $("#subject").on("keyup", function() {
  // Declare variables
  var input, filter, table, tr, td, i, txtValue;
  input = document.getElementById("myInput");
  filter = input.value.toUpperCase();
  table = document.getElementById("myTable");
  tr = table.getElementsByTagName("tr");

  // Loop through all table rows, and hide those who don't match the search query
  for (i = 0; i < tr.length; i++) {
    td = tr[i].getElementsByTagName("td")[0];
    if (td) {
      txtValue = td.textContent || td.innerText;
      if (txtValue.toUpperCase().indexOf(filter) > -1) {
        tr[i].style.display = "";
      } else {
        tr[i].style.display = "none";
      }
    }
  }
}
}
</script> 


<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script 
<script>
$(document).ready(function(){
  $("#subject").on("keyup", function() {
    var value = $(this).val().toLowerCase();
    $("#myTable tr").filter(function() {
      $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1)
    });
  });
});
</script> -->
 
<script>

function myFunction3() {
  var input, filter, table, tr, td, i, txtValue;
  input = document.getElementById("myInput1");
  filter = input.value.toUpperCase();
  table = document.getElementById("myTable");
  tr = table.getElementsByTagName("tr");
  for (i = 0; i < tr.length; i++) {
    td = tr[i].getElementsByTagName("td")[7];
    if (td) {
      txtValue = td.textContent || td.innerText;
      if (txtValue.toUpperCase().indexOf(filter) > -1) {
        tr[i].style.display = "";
      } else {
        tr[i].style.display = "none";
      }
    }       
  }
}

function printDiv(divName) {
     var printContents = document.getElementById(divName).innerHTML;
     var originalContents = document.body.innerHTML;

     document.body.innerHTML = printContents;

     window.print();

     document.body.innerHTML = originalContents;
}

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
<script>


    $(document).ready(function() {
        $('#group').hide(); 
        $('#cost').hide(); 
    $('#description').change(function(){
        $(this).find("option:selected").each(function(){
            var optionValue = $(this).attr("value");
        if(optionValue == 'Slave') {
            $('#group').show(); 
            $('#cost').hide(); 
        } 
        if(optionValue == 'Lead') {
            $('#cost').show(); 
            $('#group').hide(); 

        } 
        if(optionValue == 'None') {
            $('#cost').hide(); 
            $('#group').hide(); 

        }  
    });
});
});
</script> 

  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>

</html>

</c:if>