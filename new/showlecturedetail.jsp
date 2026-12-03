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
ClassroomLecture coll= (ClassroomLecture)session1.getAttribute("lecture2"); 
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
            //report22.sendEmail(username, password, to1, subject, msgText1);
 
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
    .youtube-player {
        position: relative;
        padding-bottom: 56.23%;
        /* Use 75% for 4:3 videos */
        height: 0;
        overflow: hidden;
        max-width: 100%;
        background: #000;
        margin: 0 5px;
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
        background: url("https://application.oes.com.ng/OESWebApp/assets/youtubeimage.png") no-repeat;
        cursor: pointer;
    }



    .ai-chat {
    background-color: #f7f7f7;
    padding: 40px;
    border-radius: 10px;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
     }
 
    .chatContainer {
    height: 300px;
    overflow-y: scroll;
    }
 
.chatContainer p {
    margin-bottom: 10px;
}
 
    .chatForm {
    display: flex;
 }
 
.userInput {
    flex-grow: 1;
    margin-right: 10px;
}




.container{max-width:1170px; margin:auto;}
img{ max-width:100%;}
.inbox_people {
  background: #f8f8f8 none repeat scroll 0 0;
  float: left;
  overflow: hidden;
  width: 50%; border-right:1px solid #c4c4c4;
}
.inbox_msg {
  border: 1px solid #c4c4c4;
  clear: both;
  overflow: hidden;
}
.top_spac{ margin: 20px 0 0;}


.recent_heading {float: left; width:40%;}
.srch_bar {
  display: inline-block;
  text-align: right;
  width: 60%; padding:
}
.headind_srch{ padding:5px 25px 5px 15px; overflow:hidden; border-bottom:1px solid #c4c4c4;}

.recent_heading h4 {
  color: #205607;
  font-size: 21px;
  margin: auto;
}
.srch_bar input{ border:1px solid #cdcdcd; border-width:0 0 1px 0; width:80%; padding:2px 0 4px 6px; background:none;}
.srch_bar .input-group-addon button {
  background: rgba(0, 0, 0, 0) none repeat scroll 0 0;
  border: medium none;
  padding: 0;
  color: #707070;
  font-size: 18px;
}
.srch_bar .input-group-addon { margin: 0 0 0 -27px;}

.chat_ib h5{ font-size:15px; color:#464646; margin:0 0 8px 0;}
.chat_ib h5 span{ font-size:13px; float:right;}
.chat_ib p{ font-size:14px; color:#989898; margin:auto}
.chat_img {
  float: left;
  width: 11%;
}
.chat_ib {
  float: left;
  padding: 0 0 0 15px;
  width: 88%;
}

.chat_people{ overflow:hidden; clear:both;}
.chat_list {
  border-bottom: 1px solid #c4c4c4;
  margin: 0;
  padding: 18px 16px 10px;
}
.inbox_chat { height: 550px; overflow-y: scroll;}

.active_chat{ background:#ebebeb;}

.incoming_msg_img {
  display: inline-block;
  width: 6%;
}
.received_msg {
  display: inline-block;
  padding: 0 0 0 7px;
  vertical-align: top;
  width: 92%;
 }
 .received_withd_msg p {
  background: #ebebeb none repeat scroll 0 0;
  border-radius: 3px;
  color: #646464;
  font-size: 14px;
  margin: 0;
  padding: 5px 10px 5px 12px;
  width: 100%;
}
.time_date {
  color: #747474;
  display: block;
  font-size: 12px;
  margin: 8px 0 0;
}
.received_withd_msg { width: 57%;}
.mesgs {
  float: left;
  padding: 20px 7px 0 15px;
  width: 60%;
}

 .sent_msg p {
  background: #05728f none repeat scroll 0 0;
  border-radius: 3px;
  font-size: 14px;
  margin: 0; color:#fff;
  padding: 5px 10px 5px 12px;
  width:100%;
}
.outgoing_msg{ overflow:hidden; margin:26px 0 26px;}
.sent_msg {
  float: right;
  width: 46%;
}
.input_msg_write input {
  background: rgba(0, 0, 0, 0) none repeat scroll 0 0;
  border: medium none;
  color: #4c4c4c;
  font-size: 15px;
  min-height: 48px;
  width: 100%;
}

.type_msg {border-top: 1px solid #c4c4c4;position: relative;}
.msg_send_btn {
  background: #05728f none repeat scroll 0 0;
  border: medium none;
  border-radius: 50%;
  color: #fff;
  cursor: pointer;
  font-size: 17px;
  height: 33px;
  position: absolute;
  right: 0;
  top: 11px;
  width: 33px;
}
.messaging { padding: 0 0 50px 0;}
.msg_history {
  height: 516px;
  overflow-y: auto;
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
if(monthno < 8){
year2 = year1-1;
System.out.println("in the test1.. "+monthno );

System.out.println("in the test1"+year1+","+year2);
try {
   allLessou1  = report22.getAllHealth(userP.getParentName(), ""+year2+"/"+year1);
   sessionyear = ""+year2+"/"+year1;
}catch(Exception e){
e.printStackTrace();
}

}else{

year2 = year1+1;

System.out.println("in the test2"+year1+","+year2);
try {
   allLessou1  = report22.getAllHealth(userP.getParentName(), ""+year1+"/"+year2);
   sessionyear = ""+year1+"/"+year2;

}catch(Exception e){
e.printStackTrace();
}
}

if(null == rolename) {
        rolename = userP.getStateOfOrigin(); 
}

if(monthno >= 8 && monthno <= 12){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teacher")  || rolename.equals("Lecturer")  || rolename.equals("University-Administrator")){
term = "term 1";
} else {
term = "Semester 1";
}
}

if(monthno >= 1 && monthno <= 3){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teacher") || rolename.equals("Lecturer")  || rolename.equals("University-Administrator")){
term = "term 2";
}  else {
term = "Semester 2"; 
}

}

if(monthno >= 4 && monthno <= 7){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teacher") || rolename.equals("Lecturer")  || rolename.equals("University-Administrator")){
term = "term 3";
} else {
term = "Semester 2";
}

}




 ClassroomLecture role4 = new ClassroomLecture();

Iterator it34 = null;
Iterator it341 = null;



  


%>

  <script>
function validateFormOnSubmit(theForm) {
var reason = "";
var classlevel= document.getElementById ("classlevel"); if(classlevel.value  == "" )  { alert('Please enter the class Arm');  return false;    }   
var roled= document.getElementById ("roled"); if(roled.value  == "" )  { alert('Please enter your introduction note for the lecture');  return false;    }   
var email= document.getElementById ("email"); if(email.value  == "" )  { alert('Please enter the teacher name or email.');  return false;    }   
   	

document.forms[0].action = "addlectureaction.do?method=execute";  
document.forms[0].submit();

  return true;
} 

function validateFormOnChat(theForm) {
alert("I am here");
document.forms[0].action = "addlecturechataction.do?method=execute";  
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
<% if (rolename.equals("Administrator") || rolename.equals("Proprietor")  || rolename.equals("Teacher") || rolename.equals("Lecturer")   || rolename.equals("University-Administrator") ){ %>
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
<%
Collection assign = new ArrayList();
Iterator role26= null;
try {
   assign  = report22.getAllAssignmentSchool(userP.getParentName(), coll.getSubjectTitle(), term);
role26= assign.iterator();

}catch(Exception e){
e.printStackTrace();
}

Collection colChat =  new ArrayList<>();
           try{
            colChat  = report22.getAllLectureChat(""+coll.getId());
             }catch(Exception e){
                         e.printStackTrace();
                      
            }
%>

    <section class="content">
        <div class="container-fluid">
            <div class="block-header">
                <h4>SCHOOL ONLINE LECTURE</h4>
                <h2>TERM: <%=term %></h2>
                <h2>SESSION: <%=sessionyear %></h2>

            </div>
<div>
<input type="hidden" name="channel" value="ch_<%=userP.getParentName()%>" id="channel1" /> <input type="hidden" name="channel2" value="" id="channel2" /> <input type="hidden" name="username" value="<%=userP.getUsername()%>" id="user" /><input type="hidden" name="username1" value="" id="chatpartner" /> </strong></div>
            </div>
     
            <!-- CPU Usage --><input type="button" onclick="printPageArea('printableArea')" value="Print Doc" />
            <div class="row clearfix">
                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                    <div class="card" id="printableArea">
                        <div class="header">
                            <div class="row clearfix">
                                <div class="col-xs-12 col-sm-12">
                                   <h2 align="center" ><img src="<%= request.getContextPath() %>/images/ar/<%=schDetailPart.getTitle()%>" width="90" %> <br/>Academic Calendar<br/><font size="2"><%=schDetailPart.getSchoolName()%><br/><%=schDetailPart.getSchoolAddress()%><br/></font></h2>
                                </div>
                                <div class="col-xs-12 col-sm-6 align-right">
                                    <div class="switch panel-switch-btn">
                                    </div>
                                </div>
                            </div>
                          
                        </div>
                        <div class="body">
<% String mterm=""; 
if(term.equals("term 2")) {mterm="Second Term";}  
if(term.equals("term 1")) {mterm="First Term";} 
if(term.equals("term 3")) {mterm="Third Term";}
if(term.equals("Semester 1")) {mterm="First Semester";}  
if(term.equals("Semester 2")) {mterm="Second Semester";} 
 
%> 
              
                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=mterm%>, 
                <%=sessionyear %> LECTURE NOTE<br/></u></h3>
                
                                       <div class="row clearfix">
                <!-- Task Info -->
                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                    <div class="">
                     <div>                                    <a href="javascript:void(0);" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true" aria-expanded="false">
<a href="submitassignment.do" > <button type="button" class="btn btn-primary m-t-15 waves-effect">Submit Your Assignment Answers<i class="material-icons">send</i></button> </a>
<a href="collaborate.do" > <button type="button" class="btn btn-primary m-t-15 waves-effect">Relate With Your Friends<i class="material-icons">send</i></button> </a>
<a href="blogreport.do" > <button type="button" class="btn btn-primary m-t-15 waves-effect">Check Out Announcement<i class="material-icons">send</i></button> </a>
         </div>                                  
<div class="header">
                            <h2>LECTURE SCREEN </h2><br/><%-- if (null != assign.getAssignmentContent()) { %><a href="<%=request.getContextPath()%>/images/collaborate/<%=assign.getAssignmentContent()%>" > <button type="button" class="btn btn-primary m-t-15 waves-effect danger">Download Assignment <i class="material-icons">send</i></button> </a><%} --%>
                              
                            <ul class="header-dropdown m-r--5">  <li class="dropdown">
<i class="material-icons">more_vert</i>
                                    </a>
                                    <ul class="dropdown-menu pull-right">
                                        <li><a href="createterm.do">Add Term</a></li>
                                        <li><a href="createsessionyear.do">Add Session</a></li>

                                    </ul>
                                </li>
                            </ul>
                        </div>
                                                 
                         <div class="body"   style="overflow-x:auto;">
                        <table class="table table-hover dashboard-task-infos"   style="overflow-x:auto;">
                                 
                                    <tbody>
                                        
                                        

                                        <!-- <tr>
                                           <td class=" " style="text-transform: uppercase;" ><div align="right"><font size="3" COLOR="GREEN"><B>Class Level:</B></font></div></td>
                                           <td  class=" " style="text-transform: uppercase;" ><span class=" " style="text-transform: uppercase;"><span class=" " style="text-transform: uppercase;"><font size="3" color="GREEN"><span class=" " style="text-transform: uppercase;"><font size="3" color="GREEN"><%=coll.getClassLevel() %></font></span></font></span></span></td>
                                      </tr> -->

                                        <tr>
                                       
                                    <td class=" " >
                                           
                                        <div>
                                            <div class="youtube-player" data-id="<%=coll.getSubjectvideo()%>" >

                                            </div>
                                        </div> 
                                    </td>

                                    </tr>
                                </tbody>
                                   
                        </table>


                            <div class="row">
                                <div class="col-sm-6">
                                    <div class="card" >
                                        <h3><font color="red">Live Classroom   <i class="material-icons">how_to_reg</i></font> </h3>
                                        <iframe allow="camera; microphone; fullscreen; display-capture; autoplay"  src='https://classroom.oes.com.ng/<%=coll.getScore().replaceAll("[^a-zA-Z0-9]", "")%>' style="height: 500px; width: 100%; border: 0px;" ></iframe>
                                    </div>
                                    <div class="card">
                                        <div class="card-body">
                                            <ul class="list-group list-group-flush ms-1 "> 
                                                <h3><font color="blue">Classroom Details  <i class="material-icons">bookmarks</i></font> </h3>
                                                <li class="list-group-item"><b >LECTURER VIDEO-CONFERENCING:</b> <a href='http://classroom.oes.com.ng/<%=coll.getScore().replaceAll("[^a-zA-Z0-9]", "")%>''><img src="http://applications.oes.com.ng/OESWebApp/images/school/video.jpg" width="50"/> Click here to connect.</a> </li>
                                                <li class="list-group-item"><b>SUBJECT TITLE/TOPIC:</b>   <%=coll.getSubjectTitle() %></li>
                                                <li class="list-group-item"><b>SUBJECT CODE:</b>   <%=coll.getSubjectcode() %></li>
                                                <li class="list-group-item"><b>SUBJECT/COURSE:</b>   <%=coll.getSubject() %></li>
                                                <li class="list-group-item"><b>TUTOR / FACILITATOR:</b>   <%=coll.getTeacher() %></li>
                                                <li class="list-group-item"><b>OBJECTIVES OF THE LECTURE:</b>   <%=coll.getGroupName() %></li>
                                                <li class="list-group-item"><b>TERM/SESSION:</b>    <%=coll.getTerm() %></li>
                                                <li class="list-group-item"><b>Session Lecture Prepared:</b>    <%=coll.getSessionyear() %></li>    
                                                <li class="list-group-item"><b>DOWNLOADABLE PDF/WORD PREPARED:<i class="material-icons">file_copy</i><a href="<%= request.getContextPath() %>/images/lecture/<%=coll.getSubjectNoteppt() %>">    <%=coll.getSubjectNoteppt() %></a></li>    
                                                    <li class="list-group-item"><b>DOWNLOADABLE PDF/WORD PREPARED::</b><i class="material-icons">file_copy</i><a href="<%= request.getContextPath() %>/images/lecture/<%=coll.getSubjectNoteword() %>">     <%=coll.getSubjectNoteword() %></a></li>

                                            </ul>

                                        </div>

                                    </div>
                                </div> 

                                <div class="col-sm-6">
                                    <div class="card">
                                        <h3><font color="Brown">Classroom Integrated  <i class="material-icons">notes</i></font> </h3>

                                        <div class="card-body">
                                            <Script>
                                            window.H5PIntegration = {
                                                "baseUrl": "https://hremsoftonlineexamssimulation.h5p.com", // No trailing slash
                                                "url": "/path/to/h5p-dir",          // Relative to web root
                                                "postUserStatistics": true,         // Only if user is logged in 
                                                "ajaxPath": "/path/to/h5p-ajax"     // Only used by older Content Types
                                                "ajax": {
                                                  // Where to post user results
                                                  "setFinished": "/interactive-contents/123/results/new", 
                                                  // Words beginning with : are placeholders
                                                  "contentUserData": "/interactive-contents/:contentId/user-data?data_type=:dataType&subContentId=:subContentId"
                                                },
                                                "saveFreq": 30, // How often current content state should be saved. false to disable.
                                                "user": { // Only if logged in !
                                                  "name": "oakinniran",
                                                  "mail": "info@hremsoft.com"
                                                },
                                                "siteUrl": "https://hremsoftonlineexamssimulation.h5p.com", // Only if NOT logged in!
                                                "l10n": { // Text string translations
                                                  "H5P": { 
                                                    "fullscreen": "Fullscreen",
                                                    "disableFullscreen": "Disable fullscreen",
                                                    "download": "Download",
                                                    "copyrights": "Rights of use",
                                                    "embed": "Embed",
                                                    "size": "Size",
                                                    "showAdvanced": "Show advanced",
                                                    "hideAdvanced": "Hide advanced",
                                                    "advancedHelp": "Include this script on your website if you want dynamic sizing of the embedded content:",
                                                    "copyrightInformation": "Rights of use",
                                                    "close": "Close",
                                                    "title": "Title",
                                                    "author": "Author",
                                                    "year": "Year",
                                                    "source": "Source",
                                                    "license": "License",
                                                    "thumbnail": "Thumbnail",
                                                    "noCopyrights": "No copyright information available for this content.",
                                                    "downloadDescription": "Download this content as a H5P file.",
                                                    "copyrightsDescription": "View copyright information for this content.",
                                                    "embedDescription": "View the embed code for this content.",
                                                    "h5pDescription": "Visit H5P.org to check out more cool content.",
                                                    "contentChanged": "This content has changed since you last used it.",
                                                    "startingOver": "You'll be starting over.",
                                                    "by": "by",
                                                    "showMore": "Show more",
                                                    "showLess": "Show less",
                                                    "subLevel": "Sublevel"
                                                  } 
                                                },
                                                "loadedJs": ['multichoice.js'], // Only required when Embed Type = div
                                                "loadedCss": [],
                                                "core": { // Only required when Embed Type = iframe
                                                  "scripts": ['jquery.js', 'h5p.js', ...], 
                                                  "styles": ['h5p.css']
                                                }
                                              };
                                            </Script>
                                          <% String valStr = (null != coll.getLectureH5p()  ? coll.getLectureH5p() : "No Integrated Content" ); %>
                                          <%=valStr %>

                                        </div>
                                    </div>
                                    <div>
                                        <!-- AI Chat Section -->
                                        <div class="card"><br/>

    <section id="ai-chat" class="container mt-5">
        <div class="row justify-content-center ">
            <div class="col-md-6">
                <h3><font color="green">Life Chat Forum   <i class="material-icons primary">comment</i></font> </h3><span><font size="-1">Encourage Every Participant to always add their comments here (In their own words).</font> </span>
                <div id="chatContainer1" class="chatContainer">
                    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.css" type="text/css" rel="stylesheet"

<div class="container">
<div class="messaging"><br/>
    <!-- div class="headind_srch">
        <div class="recent_heading">
          <h4>Recent</h4>
        </div>
        <div class="srch_bar">
          <div class="stylish-input-group">
            <input type="text" class="search-bar"  placeholder="Search" >
            <span class="input-group-addon">
            <button type="button"> <i class="fa fa-search" aria-hidden="true"></i> </button>
            </span> </div>
        </div>
      </div --> 
      <div class="inbox_msg">
        <div class="inbox_people">
     
          <!-- div class="inbox_chat">
            <div class="chat_list active_chat">
              <div class="chat_people">
                <div class="chat_img"> <img src="https://ptetutorials.com/images/user-profile.png" alt="sunil"> </div>
                <div class="chat_ib">
                  <h5>Sunil Rajput <span class="chat_date">Dec 25</span></h5>
                  <p>Test, which is a new approach to have all solutions 
                    astrology under one roof.</p>
                </div>
              </div>
          11:01 AM    |    Today  </div -->
          </div>
        </div>

        <div class="messaging">
          <div class="msg_history"><br/> 
            <% 
            Iterator ite = null;
            Chat cl = new Chat();

            if (null != colChat ){
            ite = colChat.iterator();
            }
            %>
            <%  
                for (; ite.hasNext(); ){    
                cl = (Chat)ite.next();
                String name1 = "" +userP.getFirstName()+" "+userP.getLastName();
                if (!cl.getSentby().equals(name1) ){
                    String myclasstype = "received_msg";
                    String myclasstypeIn = "received_withd_msg";
                    %>
            <div class="incoming_msg">
              <div class="incoming_msg_img"><img src="https://ptetutorials.com/images/user-profile.png" alt="sunil"><%=cl.getSentby()%>  </div>
              <div class="<%=myclasstype %>">
                <div class="<%=myclasstypeIn %>">
                  <p><%=cl.getComment()%></p>
                  <span class="time_date"> <%=cl.getDateRegistered()%></span>
                </div>
              </div>
            </div><br/> 
            <%}else {%>
            <div class="outgoing_msg">
              <div class="sent_msg"><%=cl.getSentby()%> 
                <p><%=cl.getComment()%></p>
                <span class="time_date"> <%=cl.getDateRegistered()%> </span> </div>
            </div>
            <%}}%>
      
          </div>
      
        </div>
      </div>


    </div>
    <div><br/></div> 
                <form id="chatForm" >
                    <div class="form-group">
                        <textarea  name="comment" id="comment" role="10"   cols="50"  style="word-wrap: normal;width:300;z-index: 0;" placeholder="Please, place your message here."></textarea> 
                        <input hidden name="subject" value="<%=coll.getId() %>" />
                        <input hidden name="from" value="<%=userid %>" />
                        <input hidden name="school" value="<%=userP.getParentName() %>" />
                        <input hidden name="term" value="<%=term%>" />
                    </div>
                    <a href="javascript:validateFormOnChat(this);" ><button type="button" class="btn btn-primary m-t-15 waves-effect">Send Comment <i class="material-icons">comment</i></button></a>
                </form>
            </div>
        </div>
    </section>
    </div>
                                    </div>

                                </div>

                            </div>          

                      </div>
                    </div>
                  
                        </div>
                    </div>
                </div>
            </div>
            <!-- #END# CPU Usage -->

<div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                    <div class="card">
                        <div class="header">
                            <h2><b>School Classroom <font color="blue">Lecture Assignment</font></b></h2>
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
                                            <th>Subject</th>
                                            <th>Content</th>

                                            <th>Teacher</th>
                                            <th>Start Date </th>
                                            <th>On Screen Question Assignment </th>
                                            <th>End Date </th>
                                            <th>Status </th>

                                          
                                        </tr>
 
                                        </thead>
                                    <tbody>
                              <%  int i=0; for (; role26.hasNext(); ){    
                                    i++;
                                     Assignment rolel = (Assignment)role26.next();
                                    if (null != rolel ){
                                           
                                    %>
                                        <tr>
                                            <td class=" "><%=i %></td>

                                            <td class=" "><strong><%=rolel.getSubject() %> </strong></td>

                                           <td class=" "><%=rolel.getAssignmentDescription() %> <% if (null != rolel.getAssignmentContent()) { %><a href="<%=request.getContextPath()%>/images/collaborate/<%=rolel.getAssignmentContent()%>" ><button type="button" class="btn btn-primary m-t-15 waves-effect danger">Download Assignment <i class="material-icons">send</i></button> </a> <%}%></td>
                                             <td class=" "><%=rolel.getInstructorEmail() %></td>
                                             <td class=" "><%=rolel.getAssignmentStartDate() %></td>                                      
       <td class=" "><a href="seequestion.do?school=<%=rolel.getSchool()%>&questiontitle=<%=rolel.getAssignmentTitle()%>&term=<%=rolel.getTerm()%>"><button type="button" class="btn btn-primary m-t-15 waves-effect red"> On Screen Assignment - for <%=rolel.getStudentclass()%> on <%=rolel.getAssignmentTitle() %>  <i class="material-icons">send</i></button></a></td>

                                             <td class=" "><%=rolel.getAssignmentExpiryDate() %></td>
                                             <td class=" "><%=rolel.getStatus() %></td>
 
<% if (rolename.equals("Developer") || rolename.equals("Administrator") ) {%>

                                      <td class=" last"><a onclick="return confirmation()" href="deleteAssignment.do?id=<%=rolel.getId()%>"><font color="red">Delete</font></a> | <a href="editlecture.do?id=<%=rolel.getId()%>">Edit</a>  
                                        </tr> <%}}}%>
                                        </tbody>
                                </table>
                                                            </div>
                        </div>
                    </div>
                </div>
                <!-- #END# Task Info -->
                           </div>
        </div>


            <div class="row clearfix">
                <!-- Visitors -->
                <div class="col-xs-12 col-sm-12 col-md-4 col-lg-4">
                    <div class="card">
                        <div class="body bg-pink">
                            <div class="sparkline" data-type="line" data-spot-Radius="4" data-highlight-Spot-Color="rgb(233, 30, 99)" data-highlight-Line-Color="#fff"
                                 data-min-Spot-Color="rgb(255,255,255)" data-max-Spot-Color="rgb(255,255,255)" data-spot-Color="rgb(255,255,255)"
                                 data-offset="90" data-width="100%" data-height="92px" data-line-Width="2" data-line-Color="rgba(255,255,255,0.7)"
                                 data-fill-Color="rgba(0, 188, 212, 0)">
                                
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
<div class="chat_head">Chat on <%=userP.getParentName() %> Class <%=userP.getSchoolClass() %></div>
<div class="chat_body">
                               <%      int num = 0;
Iterator it26 = userfriend.iterator();     
 for (; it26.hasNext(); ){ 
    num = num + 1;   
   Users userfd = (Users)it26.next();
  if (num < 200 && !userP.getUsername().equals(userfd.getUsername())){
%> 
 
 <div class="user"> 
 <img src="<%=(null !=  userfd.getPassportName()) ? "/OESWebApp/images/"+userfd.getPassportName() : "/OESWebApp/images/collaborate/imm.jpg" %>" width="25"/>  <span class="uchname" value="<%=userfd.getFullName()%>_<%=userfd.getUsername()%>" > <%=userfd.getFullName()%>   </span>  
                            </div>  <% }}%>

</div>
</div> 


<div class="msg_box" style="right:290px">
<div class="msg_head"> <div id="putin"></div> - OES Chat
<div class="close">x</div>
</div>

<div class="msg_wrap">
<div class="msg_body">

<div class="msg_push"></div>
</div>
<div class="msg_footer"><textarea class="msg_input" row="4" placeholder="Type Your Message" id="msg_v"> </textarea><button id="send-b">send</button></div>
</div></div --%> 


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
var chat_channel = 'oeschat-'+'<%=userP.getUsername()%>'; 

var channelch23 = document.getElementById("channel1"); 
var channelch24 = document.getElementById("channel2"); 
           
if (channelch24.value != "" && channelch23.value != ""){
chat_channel = channelch23.value;
//alert(chat_channel);
}else if(channelch23 == ""){
chat_channel = channelch24.value;
//alert(chat_channel +"second");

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


$('textarea').keypress(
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




<script>


$(document).ready(function() {
    $('#chatForm').submit(function(e) {
        e.preventDefault();
        var userInput = $('#userInput').val();
        $('#userInput').val('');
 
        // Display user message
        $('#chatContainer').append('<p><strong>You:</strong> ' + userInput + '</p>');
 
        // Simulate AI response
        setTimeout(function() {
            var aiResponse = 'AI response to "' + userInput + '"';
            $('#chatContainer').append('<p><strong>AI:</strong> ' + aiResponse + '</p>');
            $('#chatContainer').scrollTop($('#chatContainer')[0].scrollHeight);
        }, 1000);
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


  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>

</html>

</c:if>