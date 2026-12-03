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
<%@ page  import="org.jfree.data.general.*, java.util.List" %>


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

int timealloted = 0;
 Collection question1= new ArrayList();
 Collection question21= new ArrayList();
int colc=0;
Iterator itques = null;
question1 = (Collection)request.getSession().getAttribute("myquestion");
if(null != question1){
colc = question1.size();
 question21 = question1;
 itques = question21.iterator();
}

System.out.println("The total question in collection is" +colc );


Iterator it = null;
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

  
  <script type="text/javascript" src="<%= request.getContextPath() %>/tinymce_equation_editor/mathquill.min.js"></script>
  <script type="text/javascript" src="<%= request.getContextPath() %>/tinymce_equation_editor/mathquill.css"></script>
 


<script type="text/javascript" src="<%= request.getContextPath() %>/common/tinymce/plugins/tiny_mce_wiris/plugin.min.js"></script>
<script type="text/javascript" src="<%= request.getContextPath() %>/common/tinymce/plugins/tiny_mce_wiris/wirisplugin-generic.js"></script>

<script type="text/javascript" src="<%= request.getContextPath() %>/common/tinymce/plugins/tiny_mce_wiris/editor_plugin.js"></script>
<script type="text/javascript" src="<%= request.getContextPath() %>/common/tinymce/plugins/tiny_mce_wiris/core/core.js"></script>
<script type="text/javascript" src="<%= request.getContextPath() %>/common/tinymce/plugins/tiny_mce_wiris/wirisplugin-generic.js"></script>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/1.11.0/jquery.min.js"></script>
<script src="/path/to/mathquill.js"></script>
<script>
var MQ = MathQuill.getInterface(2);


</script>

<script>
window.location.hash="no-back-button";
window.location.hash="Again-No-back-button";//again because google chrome don't insert first hash into history
window.onhashchange=function(){window.location.hash="no-back-button";}
</script> 

<script type="text/javascript" src="//code.jquery.com/jquery-2.1.1.js"></script>

<script src="<%= request.getContextPath() %>/common/tinymce/tinymce.min.js"></script>
  <script>
tinymce.PluginManager.load("equationeditor", "<%= request.getContextPath() %>/tinymce_equation_editor/plugin.min.js");


tinymce.init({ selector:'', setup: function (editor) {
        editor.on('change', function () {
            tinymce.triggerSave();
        });
    }, 
     plugins: [
        "advlist autolink lists link image charmap print preview anchor",
        "searchreplace visualblocks code fullscreen",
        "insertdatetime media table contextmenu paste",
        "image",  
        "eqneditor",
        "equationeditor",
        "image imagetools tiny_mce_wiris"
    ],
  content_css: "<%= request.getContextPath() %>/tinymce_equation_editor/mathquill.css",
   wirisimagebgcolor: '#FFFFFF',
    wirisimagesymbolcolor: '#000000',
    wiristransparency: 'true',
    wirisimagefontsize: '16', 
    wirisimagenumbercolor: '#000000',
    wirisimageidentcolor: '#000000',
    wirisformulaeditorlang: 'es',
   filemanager_crossdomain: true,
   external_filemanager_path:"<%= request.getContextPath() %>/images/collaborate/",
   external_plugins: { 
    'filemanager' : '<%= request.getContextPath() %>/tinymce_equation_editor/plugin.min.js'
  },
    toolbar: "tiny_mce_wiris_formulaEditor | eqneditor link image |  tiny_mce_wiris_formulaEditorChemistry |tiny_mce_wiris_CAS | bold italic underline | bullist numlist | subscript superscript | insertfile undo redo | styleselect | alignleft aligncenter alignright alignjustify | bullist numlist outdent indent | link image  | equationeditor" });
</script>




<link rel="stylesheet" href="http://code.jquery.com/ui/1.10.3/themes/smoothness/jquery-ui.css" />





<script>
function validateFormOnSubmit(theForm) {

document.forms[0].action = "checkassignmentkindofquestion.do?method=execute";  
document.forms[0].submit();

  return true;
} 
 
 </script>

<script type="text/javascript" src="<%= request.getContextPath() %>/common/jquery-2.0.3.js"></script>

    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/common/jquery.countdownTimer.css" />
<script type="text/javascript" src="<%= request.getContextPath() %>/common/jquery.countdownTimer.js"></script>
<style type="text/css" media="print">body { visibility: hidden; display: none }</style>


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

String multiAnswer, answerReal, answerRealValue="", answerRealType="", answerRealMark="", answer = "", answerType="", answerMark="", question="";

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





if(monthno >= 8 && monthno <= 12){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teacher")){
term = "term 1";
} else {
term = "Semester 1";
}
}
if(monthno >= 1 && monthno <= 3){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teacher")){
term = "term 2";
}  else {
term = "Semester 2";
}
}

if(monthno >= 4 && monthno <= 7){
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

Collection totalQno = new ArrayList();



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
try {
allLesson45 = report22.getAllSchoolLectureNoteDetails(userP.getParentName(), term);
}catch(Exception e){
e.printStackTrace();
}


   if (null != allLesson45 ){
             it45 = allLesson45.iterator();
       }



%>
<script type="text/javascript">
        history.pushState(null, null, location.href);
        history.back();
        history.forward();
        window.onpopstate = function () { history.go(1); };
    </script>


<script type="text/javascript">
    // Callback
    window.onbeforeunload = function(e) {
        // Turning off the event
        e.preventDefault();
    }
</script>
     <script type="text/javascript">
        window.history.forward();
        function noBack() {
            window.history.forward();
        }
    </script>

<script type="text/javascript">

// It works without the History API, but will clutter up the history
var history_api = typeof history.pushState !== 'undefined'

// The previous page asks that it not be returned to
if ( location.hash == '#no-back' ) {
  // Push "#no-back" onto the history, making it the most recent "page"
  if ( history_api ) history.pushState(null, '', '#stay')
  else location.hash = '#stay'

  // When the back button is pressed, it will harmlessly change the url
  // hash from "#stay" to "#no-back", which triggers this function
  window.onhashchange = function() {
    // User tried to go back; warn user, rinse and repeat
    if ( location.hash == '#no-back' ) {
      alert("You shall not pass!")
      if ( history_api ) history.pushState(null, '', '#stay')
      else location.hash = '#stay'
    }
  }
}
    </script>

<script language="javascript" type="text/javascript">
    //this code handles the F5/Ctrl+F5/Ctrl+R
    document.onkeydown = checkKeycode
    function checkKeycode(e) {
        var keycode;
        if (window.event)
            keycode = window.event.keyCode;
        else if (e)
            keycode = e.which;

        // Mozilla firefox
        if ($.browser.mozilla) {
            if (keycode == 116 ||(e.ctrlKey && keycode == 82)) {
                if (e.preventDefault)
                {
                    e.preventDefault();
                    e.stopPropagation();
                }
            }
        } 
        // IE
        else if ($.browser.msie) {
            if (keycode == 116 || (window.event.ctrlKey && keycode == 82)) {
                window.event.returnValue = false;
                window.event.keyCode = 0;
                window.status = "Refresh is disabled";
            }
        }
    }

 $(document).on("keydown", function (e) {
        if (e.key == "F5" || e.key == "F11" || 
            (e.ctrlKey == true && (e.key == 'r' || e.key == 'R')) || 
            e.keyCode == 116 || e.keyCode == 82) {

                   e.preventDefault();
        }
    });


</script><script type="text/javascript">
    window.onbeforeunload = function() {
        return "Friend, are you sure you want to leave? Think of the losing your submission!";
    }


function goodbye(e) {
    if(!e) e = window.event;
    //e.cancelBubble is supported by IE - this will kill the bubbling process.
    e.cancelBubble = true;
    e.returnValue = 'You sure you want to leave/refresh this page?';

    //e.stopPropagation works in Firefox.
    if (e.stopPropagation) {
        e.stopPropagation();
        e.preventDefault();
    }
}
window.onbeforeunload=goodbye;
</script>
<SCRIPT LANGUAGE="JavaScript">

function goNewWin() {

//***Get what is below onto one line***

window.open("https://applications.oes.com.ng/OESWebApp/reviewquestion.do",'OES Questions','toolbar=1,location=1,directories=1,status=1,scrollbars=1,resizable=1'); 
self.close()

//***Get what is above onto one line*** 
 

}

function goNewWinVideo() {

//***Get what is below onto one line***


window.open("https://international.oes.com.ng/<%=userP.getUsername()%>",'OES Examination Survellance Video','toolbar=1,location=1,directories=1,status=1,scrollbars=1,resizable=1'); 
self.close()

//***Get what is above onto one line*** 
 

}

</SCRIPT> 
 

</head>
<body onload="goNewWin();">

<A HREF="javascript:goNewWin();">Start Assignment/Test/Examination Question</A>


 
  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>

</html>
</c:if>
