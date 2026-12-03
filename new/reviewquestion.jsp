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
String questitle ="";
question1 = (Collection)request.getSession().getAttribute("myquestion");
if(null != question1){
colc = question1.size();
 question21 = question1;
 itques = question21.iterator();
}

System.out.println("The total question in collection is" +colc );

for (; itques.hasNext();){
   RefinedQuestion refq = (RefinedQuestion)itques.next();
    if (null != refq.getTimealloted()){
        timealloted = new Integer(refq.getTimealloted()).intValue();
        questitle = refq.getQuestiontitle();
    } else {
    timealloted = 20;
}
}

  questitle = (String)request.getSession().getAttribute("questiontitle"); 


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

function checkForm(form) // Submit button clicked
{
    form.myButton.disabled = true;
    form.myButton.value = "Please wait...";
    return true;
}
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
        window.history.forward();
        function noBack() {
            window.history.forward();
        }

     //var formData = {attendance:"present/<%=questitle%>",userid:"<%=userP.getId()%>", schoolid:"<%=userP.getSchoolName()%>",school:"<%=userP.getParentName()%>", term:"<%=term%>&session=<%=sessionyear%>}; //Array 


//$.ajax({
//    url : "http://applications.oes.com.ng/OESWebApp/addattendanceaction.do",
 //   type: "POST",
 //   data : formData,
//    success: function(data, textStatus, jqXHR)
//    {
//        //data - response from server
 //   },
 //   error: function (jqXHR, textStatus, errorThrown)
//    {
 
 //   }
   // });
   
      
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

// $(document).on("keydown", function (e) {
 //       if (e.key == "F5" || e.key == "F11" || 
  //          (e.ctrlKey == true && (e.key == 'r' || e.key == 'R')) || 
   //         e.keyCode == 116 || e.keyCode == 82) {

  //                 e.preventDefault();
 //       }
 //   });


</script><script type="text/javascript">
 //   window.onbeforeunload = function() {
 //       return "Friend, are you sure you want to leave? Think of the losing your submission!";
 //   }


//function goodbye(e) {
  //  if(!e) e = window.event;
    //e.cancelBubble is supported by IE - this will kill the bubbling process.
 //   e.cancelBubble = true;
//    e.returnValue = 'You sure you want to leave/refresh this page?';

    //e.stopPropagation works in Firefox.
 //   if (e.stopPropagation) {
 //       e.stopPropagation();
 //       e.preventDefault();
 //   }
//}
//window.onbeforeunload=goodbye;
</script>
</head>

<!-- body class="theme-red" onload="noBack();markAttendance();" onpageshow="if (event.persisted) noBack();" onunload="" -->
<body class="theme-red" onload="noBack();markAttendance();" >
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
                <h2>QUESTION MANAGEMENT INTERFACE</h2>
                <h2>TERM: <%=term%></h2>
                <h2>SESSION: <%=sessionyear %></h2>

            </div>
            </div>

               
               
            <div class="row clearfix">

                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                <!-- Task Info -->            <!-- CPU Usage --><input type="button" onclick="printPageArea('printableArea')" value="Print Doc" />

                    <div class="card">
                        <div class="header">
                            <h2>Assignment/Test/Examination Question Interface</h2>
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
                                                 
                         <div class="body">
                            <H2>Time Left:</H2> <div id="countdowntimer"><span id="future_date"><span></div>

                            <div><h4 align="left"><span>Your Assignment/Test/Exams has started.</span></h4> <div>
			<div align="left"><html:form action="checkassignmentkindofquestion.do" method ="post" onsubmit="return checkForm(this);">
          <div align="left"> <h3> Assignment/Test/Exams Questions For <c:out value="${questiontitle}" /></h3> </div>
		  
		  <div>Thank you for logging into this Interface. This section will help you to test your performance.<br/><br/> You need to answer the questions below. Ensure that after answering the questions, click the submit button to see your tentative score. </div>

                  
                  <div>
 <% int i = 1 ; String questV="";
   
         Random random = new Random();
        List results2 = new ArrayList();
        Iterator iRand = null;
        Collection col = (Collection)session1.getAttribute("myquestion");
          
        session1.setAttribute("colquestsize", ""+col.size());
    String qtitle= "";
    iRand = col.iterator();
 for (int ip = 0; ip < col.size(); ip++)
     {
       RefinedQuestion questTO = (RefinedQuestion)iRand.next();
       try{
       qtitle = questTO.getQuestiontitle();
     }catch(Exception e){
             e.printStackTrace();
          
           }  
       
     }

  /*       if (col.size() > 3){
    

}else{
                  for (int ip = 0; ip < col.size(); ip++)
     {
      RefinedQuestion questTO = (RefinedQuestion)iRand.next();
       results2.add(questTO);
     }
}
    int valueR = random.nextInt(results2.size());
                   col.clear();
     for (int nbr = 1; nbr < results2.size(); nbr++)
    {
       valueR = random.nextInt(results2.size());
       col.add(results2.get(valueR));
        
       results2.remove(valueR);
    }    */

      int siQ =  col.size(); 

   try{
 totalQno = report22.getAllAssignmentTitleQuestionUser(userP.getParentName(), term, qtitle, userP.getSchoolClass(), userP.getId().toString());
}catch(Exception e){
             e.printStackTrace();
          
           }   


       int ttotalsize = totalQno.size();

            if (null != col){
        it = col.iterator();

%>
         <% for (; it.hasNext(); ){  
            RefinedQuestion questionTO = (RefinedQuestion)it.next();
            session1.setAttribute("question10", questionTO);
            session1.setAttribute("Testtype", questionTO.getTypeofquestion());
            %>
        
           
   <c:choose>
          <c:when test = "${question10.questiontype == 'Option'}" >
          <% answer ="answer" +i; %>
          <% answerReal ="answerReal" +i; 
             question = "question" + i;
              answerMark = "answerMark" +i;
            answerType = "answerType" + i;
         try{
            questV =(questionTO.getQuestion()).toString();
            answerRealValue =(questionTO.getAnswergiven()).toString();
            answerRealMark =(questionTO.getExpectedmark()).toString();
            answerRealType =(questionTO.getQuestiontype()).toString();
           }catch(Exception e){}%>                    


              <h3>Question <%=i%></h3>
 
   <div>
    <div><c:out value="${question10.instruction}" /><br/></div>
	<div><c:set var="testContent" value="${question10.instructionpic}" /> <c:set var="teststring" value=".jpg" />
       <%
       
       String type = "";
       String tryThis = questionTO.getOptionA();
       if (tryThis.endsWith(".jpg") || tryThis.endsWith(".gif")){
             type = "Graphic";
         session1.setAttribute("resultvalue", type);

        }
      if (!(tryThis.endsWith(".jpg") || tryThis.endsWith(".gif"))){
             type = "Ordinary";
         session1.setAttribute("resultvalue", type);

        }

       
      
      String type1 = "";
       String tryThis1 = questionTO.getOptionB();
       if (tryThis1.endsWith(".jpg") || tryThis1.endsWith(".gif")){
             type1 = "Graphic";
      session1.setAttribute("resultvalue1", type1);
     }
     if (!(tryThis1.endsWith(".jpg") || tryThis1.endsWith(".gif"))){
             type1 = "Ordinary";
         session1.setAttribute("resultvalue1", type1);

        }


           String type2 = "";

       String tryThis2 = questionTO.getOptionC();
       if (tryThis2.endsWith(".jpg") || tryThis2.endsWith(".gif")){
             type2 = "Graphic";
         session1.setAttribute("resultvalue2", type2);
     }
    if (!(tryThis2.endsWith(".jpg") || tryThis2.endsWith(".gif"))){
             type2 = "Ordinary";
         session1.setAttribute("resultvalue2", type2);

        }

    



          String type3 = "";
     String tryThis3="";

 if ("" == questionTO.getOptionD()){
       tryThis3 = questionTO.getOptionD();
       }
       if (tryThis3.endsWith(".jpg") || tryThis3.endsWith(".gif")){
             type3 = "Graphic";
         session1.setAttribute("resultvalue3", type3);
     }
    if (!(tryThis3.endsWith(".jpg") || tryThis3.endsWith(".gif"))){
             type3 = "Ordinary";
         session1.setAttribute("resultvalue3", type3);

        }

       String tryThis4="";

           String type4 = "";
       if ("" == questionTO.getOptionE()){
       tryThis4 = questionTO.getOptionE();
       }
       if (tryThis4.endsWith(".jpg") || tryThis4.endsWith(".gif")){
             type4 = "Graphic";
         session1.setAttribute("resultvalue4", type4);
     }
       if (!(tryThis4.endsWith(".jpg") || tryThis4.endsWith(".gif"))){
             type4 = "Ordinary";
         session1.setAttribute("resultvalue4", type4);

        }


       %>
  
  <c:if test="${!empty question10.instructionpic}">
              <div><img src="<%= request.getContextPath() %>/images/question/<c:out value='${testContent}'/>" /></div>      
   </c:if>
<div><c:out value="${question10.question}" /></div>
&nbsp;&nbsp; 
   <c:if test="${!empty question10.questionpic}">
             <div><img src="<%= request.getContextPath() %>/images/question/<%=questionTO.getQuestionpic()%>" /></div>
  </c:if>
     <!-- div> <c:out value="${question10.question3}" /></div -->
	 <div><html:hidden property = "<%=question%>" value="<%=questV %>"/></div>
	 <div><html:hidden property = "<%=answerReal%>" value="<%=answerRealValue %>"/></div>
	 <div><html:hidden property = "<%=answerMark%>" value="<%=answerRealMark %>"/></div>
	 <div><html:hidden property = "<%=answerType%>" value="<%=answerRealType %>"/></div>
 <div class="demo-radio-button"><div align="left"><input type="hidden" name="totaltime" id="totaltime" value="<%=colc%>"/>
                                 
                                <input name="<%=answer%>" type="radio" id="radio1_<%=answer%>" value = "<%=questionTO.getOptionA()%>" class="with-gap" />
                                 <label for="radio1_<%=answer%>"><font color="blue"> <c:out value="${question10.optionA}"  /></font></label>
 </div>

<div align="left">
   <input name="<%=answer%>" type="radio" id="radio2_<%=answer%>"  value = "<%=questionTO.getOptionB()%>"  class="with-gap" />
  <label for="radio2_<%=answer%>"><font color="blue"> <c:out value="${question10.optionB}" /></font></label>
 </div>
	
<div align="left">
    <input name="<%=answer%>" type="radio" id="radio3_<%=answer%>" value = "<%=questionTO.getOptionC()%>" class="with-gap" />

  <label for="radio3_<%=answer%>"><font color="blue"> <c:out value="${question10.optionC}" /></font></label> </div>
	
<div align="left">
     <input name="<%=answer%>" type="radio" id="radio4_<%=answer%>"  value = "<%=questionTO.getOptionD()%>" class="with-gap" />
       <label for="radio4_<%=answer%>"><font color="blue"> <c:out value="${question10.optionD}" /></font></label>
 </div>
	

  <div align="left">
     <input name="<%=answer%>" type="radio" id="radio5_<%=answer%>"  value = "<%=questionTO.getOptionE()%>" class="with-gap"/>
          <label for="radio5_<%=answer%>"><font color="blue"> <c:out value="${question10.optionE}" /></font></label>
</div>
	 </div>	  
	   <%i =++i; %>

   </c:when>


   
     <c:otherwise>  
	  <h3>Question <%= i%></h3>
      <% answer ="answer" +i; %>
          <% answerReal ="answerReal" +i; 
             question = "question" + i;
              answerMark = "answerMark" +i;
            answerType = "answerType" + i;
        try{
            questV =(questionTO.getQuestion()).toString();
            answerRealValue =(questionTO.getAnswergiven()).toString();
            answerRealMark =(questionTO.getExpectedmark()).toString();
            answerRealType =(questionTO.getQuestiontype()).toString();
           }catch(Exception e){}
%> 
        <div><c:out value="${question10.instruction}" /></div>
<div><c:if test="${!empty question10.instructionpic}">
              <div><img src="<%= request.getContextPath() %>/images/question/<%=questionTO.getInstructionpic()%>" /></div>      
   </c:if></div>
          <div><sup> <font color="blue"><%= i%></font></sup> <c:out value="${question10.question}" /></div>
    <div>&nbsp;&nbsp; 
   <c:if test="${!empty question10.questionpic}">
             <div><img src="<%= request.getContextPath() %>/images/question/<%=questionTO.getQuestionpic()%>" /></div>
  </c:if></div>

	 <div><html:hidden property = "<%=question%>" value="<%=questV %>"/></div>
	 <div><html:hidden property = "<%=answerReal%>" value="<%=answerRealValue %>"/></div>
	 <div><html:hidden property = "<%=answerMark%>" value="<%=answerRealMark %>"/></div> 
	 <div><html:hidden property = "<%=answerType%>" value="<%=answerRealType %>"/></div>
     

    <div>

<textarea id="idcomment" name="<%=answer%>" rows="4" cols="50"></textarea>
     
      
     <div><br/></div>
	
      <%i =++i;%> 
       </c:otherwise> 
      </c:choose>
      
      <%}}%> 
 
 

   <% if(ttotalsize <= 0){ %> 
 <H2>Time Left:</H2> <span id="hms_timer1"></span>
          <div align="center">
    <input type="submit" name="myButton" value="SUBMIT QUESTION ANSWER">

                                   <!--a href="javascript:validateFormOnSubmit(this);" >     <button type="button" class="btn btn-primary m-t-15 waves-effect">SUBMIT QUESTION ANSWER <i class="material-icons">send</i></button> </a -->
                                
                                </div>          
            <%}%>

 <% if(ttotalsize > 0){ %>
          <div align="center">

                                   <a href="javascript:validateFormOnSubmit(this);" >     <button disabled type="button" class="btn btn-primary m-t-15 waves-effect">SUBMIT QUESTION ANSWER <i class="material-icons">send</i></button> </a>
                                
                                </div>          
            <%}%>
   </div>
          
     
  </div>
  
 
 
</div>
</html:form>
                                
                          
                        </div>
                    </div>
</div>
</div>


                <!-- #END# Task Info -->
                           </div>
        </div>
    </section>

    <!-- Jquery Core Js 
 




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

                                $(function(){
                                    //  var total = document.getElementById('totaltime').value;
                                    //  total = <%=colc%>;
                                        total = <%=timealloted%>
                                     var hour = 0, remainder="0";
                                       if (total >= 60){
                                           hour = total/60;
                                           remainder = (total % 60);
                                             if (remainder > 20){
                                               remainder = remainder - 4
                                           
                                            }
                                           }
                                             if (total < 60){
                                                remainder = total;
                                               if (remainder > 20){
                                               remainder = remainder
                                          
                                                }
                                              }
                                    $('#future_date').countdowntimer({
                                        hours : Math.floor(hour),
                                        minutes :remainder,
                                        seconds : 0,
                                        size : "lg",
                                      timeUp : timeisUp
                                    });
                                      $('#hms_timer1').countdowntimer({
                                        hours : Math.floor(hour),
                                        minutes :remainder,
                                        seconds : 0,
                                        size : "lg",
                                      timeUp : timeisUp
                                    });

                                    function timeisUp() {
                                     alert("Your time is up! The questions you have ticked will be marked and submitted. Thank you.");

                                     document.forms[0].action = "checkassignmentkindofquestion.do?method=execute"
                                     document.forms[0].submit();

                                     return true;                             
                                   }
                                alert("Don't Click Back or Close window before completion. 1 question gives 1 pts for Objectives. Essay Question is based on teacher's discretion. Once the exams is done, you can't do it again. If you submit this questions more than once, the average of the mark will be taken. So be warned.");
                        

                                });
            
                              

                            </script>
 <script language="javascript">
    function markAttendance() {
      var xhr = new XMLHttpRequest();
      xhr.open("POST", "https://applications.oes.com.ng/OESWebApp/addattendanceaction.do?attendance=present/<%=userP.getSchoolClass()%>/<%=questitle%>&userid=<%=userP.getId()%>&schoolid=<%=userP.getSchoolName()%>&school=<%=userP.getParentName()%>&term=<%=term%>&session=<%=sessionyear%>", true);
      xhr.send(null);
      /* ignore result */
    }
  </script>


  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>

</html>
</c:if>
