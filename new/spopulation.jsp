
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

  String msgText = "<i>Dear Instructor!</i><br><br>";
        msgText += "<b>We hope you are having a wonderful day and thanks for permitting your student to use OES Module for learning!</b><br>";
        msgText += "<font color=red>Your candidate " +userP.getFirstName() + " " +userP.getLastName()+ " with email address "+ userP.getEmail() + "  has clock in into the OES application system.</font>";
         msgText += "<br><br>Regards, <br>Online Exams Moderator,<br><b>Hremsoft OES Limited.</b>";
try{ 
                 rolename = userP.getRoleUserFk().getName(); 
    }catch(Exception e){
             e.printStackTrace();
          
           }  

try{ 
                 String email= emailusernow;
                 to = email;
                       
           
                 String subject = "Successful Attendance Report on OES ..!";
            report22.sendEmail(username, password, emailusernow, subject, msgText);
              
             }catch(Exception e){
             e.printStackTrace();
          
           }  
 String msgText1 = "<i>Dear Parent!</i><br><br>";
        msgText1 += "<b>We hope you are having a wonderful day and thanks for permitting your Child to use OES Module for learning!</b><br>";
        msgText1 += "<font color=red>Your candidate " +userP.getFirstName() + " " +userP.getLastName()+ " with email address "+ userP.getEmail() + "  has clock in into the OES application system.</font>";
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

<%

int tTotalValue = 0;
int tTotalScore = 0;
int ptotalscore = 0;

String[] states  = {"ABIA", "ADAMAWA", "AKWA IBOM", "ANAMBRA", "BAUCHI", "BAYELSA", "BENUE", "BORNO", "CROSS RIVER", "DELTA", "EBONYI"
, "ENUGU", "EDO", "EKITI", "GOMBE", "IMO", "JIGAWA", "KADUNA", "KANO", "KATSINA", "KEBBI", "KOGI", "KWARA", "LAGOS", "NASARAWA", "NIGER", "OGUN"
, "ONDO", "OSUN", "OYO", "PLATEAU", "RIVERS", "SOKOTO", "TARABA", "YOBE", "ZAMFARA","FEDERAL CAPITAL TERRITORY (FCT)"
};
int[] lmale = new int[37];
int[] tStudent = new int[37];
int[] aFemale = new int[37];
int tstudent1 =0, lmalecount1 =0, afemalecount1 = 0;
int tstudent2 =0, lmalecount2 =0, afemalecount2 = 0;
int tstudent3 =0, lmalecount3 =0, afemalecount3 = 0;
int tstudent4 =0, lmalecount4 =0, afemalecount4 = 0;
int tstudent5 =0, lmalecount5 =0, afemalecount5 = 0;
int tstudent6 =0, lmalecount6 =0, afemalecount6 = 0;
int tstudent7 =0, lmalecount7 =0, afemalecount7 = 0;
int tstudent8 =0, lmalecount8 =0, afemalecount8 = 0;
int tstudent9 =0, lmalecount9 =0, afemalecount9 = 0;
int tstudent10 =0, lmalecount10 =0, afemalecount10 = 0;
int tstudent11 =0, lmalecount11 =0, afemalecount11 = 0;
int tstudent12 =0, lmalecount12 =0, afemalecount12 = 0;
int tstudent13 =0, lmalecount13 =0, afemalecount13 = 0;
int tstudent14 =0, lmalecount14 =0, afemalecount14 = 0;
int tstudent15 =0, lmalecount15 =0, afemalecount15 = 0;
int tstudent16 =0, lmalecount16 =0, afemalecount16 = 0;
int tstudent17 =0, lmalecount17 =0, afemalecount17 = 0;
int tstudent18 =0, lmalecount18 =0, afemalecount18 = 0;
int tstudent19 =0, lmalecount19 =0, afemalecount19 = 0;
int tstudent20 =0, lmalecount20 =0, afemalecount20 = 0;
int tstudent21 =0, lmalecount21 =0, afemalecount21 = 0;
int tstudent22 =0, lmalecount22 =0, afemalecount22 = 0;
int tstudent23 =0, lmalecount23 =0, afemalecount23 = 0;
int tstudent24 =0, lmalecount24 =0, afemalecount24 = 0;
int tstudent25 =0, lmalecount25 =0, afemalecount25 = 0;
int tstudent26 =0, lmalecount26 =0, afemalecount26 = 0;
int tstudent27 =0, lmalecount27 =0, afemalecount27 = 0;
int tstudent28 =0, lmalecount28 =0, afemalecount28 = 0;
int tstudent29 =0, lmalecount29 =0, afemalecount29 = 0;
int tstudent30 =0, lmalecount30 =0, afemalecount30 = 0;
int tstudent31 =0, lmalecount31 =0, afemalecount31 = 0;
int tstudent32 =0, lmalecount32 =0, afemalecount32 = 0;
int tstudent33 =0, lmalecount33 =0, afemalecount33 = 0;
int tstudent34 =0, lmalecount34 =0, afemalecount34 = 0;
int tstudent35 =0, lmalecount35 =0, afemalecount35 = 0;
int tstudent36 =0, lmalecount36 =0, afemalecount36 = 0;
int tstudent37 =0, lmalecount37 =0, afemalecount37 = 0;
int totalstudent=0;
%><%
Collection quest1 ;

try{  
quest1  = report22.getAllUsersInNigeriaApplication("Nigeria");
Iterator it1001 = quest1.iterator();
for (int i=0; it1001.hasNext(); i++ ){   
Users userAnswerHistoryTO = (Users)it1001.next();

if (userAnswerHistoryTO.getStateOfOrigin().equals("ABIA")){
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount1 = lmalecount1 +1;
}else{
afemalecount1= afemalecount1 +1;
}
lmale[0]= lmalecount1 ;
aFemale[0] = afemalecount1;
tStudent[0]=tstudent1+1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("ADAMAWA")){

tStudent[1]=tstudent2+1;
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount2= lmalecount2 +1;
}else{
afemalecount2= afemalecount2 +1;
}
lmale[1]=lmalecount2;
aFemale[1]=afemalecount2;
}



if (userAnswerHistoryTO.getStateOfOrigin().equals("AKWA IBOM")){

tStudent[2]=tstudent3+1;
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount3= lmalecount3 +1;
}else{afemalecount3 = afemalecount3 +1;
}
lmale[2]=lmalecount3;
aFemale[2]=afemalecount3;
}

if (userAnswerHistoryTO.getStateOfOrigin().equals("ANAMBRA")){

tStudent[3]=tstudent4+1;
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount4= lmalecount4 +1; }else{
afemalecount4= afemalecount4+1;
}
lmale[3]=lmalecount4;
aFemale[3]=afemalecount4;
}

if (userAnswerHistoryTO.getStateOfOrigin().equals("BAUCHI")){

tStudent[4]=tstudent5+1;
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount5= lmalecount5 +1;
}else{
afemalecount5= afemalecount5+1;
}
lmale[4]= lmalecount5;
aFemale[4]=afemalecount5;

}


if (userAnswerHistoryTO.getStateOfOrigin().equals("BAYELSA")){

tStudent[5]=tstudent6+1;
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount6= lmalecount6 +1;
}else{
afemalecount6= afemalecount6+1;
}
lmale[5]=lmalecount6;
aFemale[5]=afemalecount6;

}




if (userAnswerHistoryTO.getStateOfOrigin().equals("BENUE")){

tStudent[6]=tstudent7+1;
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount7= lmalecount7 +1;

}if (userAnswerHistoryTO.getSex().equals("Female")){
aFemale[6]= afemalecount7+1;
}
lmale[6]=lmalecount7;
aFemale[6]=afemalecount7;

}

if (userAnswerHistoryTO.getStateOfOrigin().equals("BORNO")){
if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount8= afemalecount8+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount8= lmalecount8 +1;
}
lmale[7]=lmalecount8;
aFemale[7]=afemalecount8;
tStudent[7]=tstudent8+1;

}

if (userAnswerHistoryTO.getStateOfOrigin().equals("CROSS RIVER")){

if (userAnswerHistoryTO.getSex().equals("Female")){
aFemale[8]= afemalecount9+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmale[8]= lmalecount9 +1;
}
tStudent[8]=tstudent9+1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("DELTA")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount10= afemalecount10+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount10= lmalecount10 +1;
}
lmale[9]=lmalecount10;
aFemale[9]=afemalecount10;
tStudent[9]=tstudent10+1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("EBONYI")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount11= afemalecount11+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount11= lmalecount11 +1;
}
lmale[10]=lmalecount11;
aFemale[10]=afemalecount11;
tStudent[10]=tstudent11+1;


}


if (userAnswerHistoryTO.getStateOfOrigin().equals("ENUGU")){

if (userAnswerHistoryTO.getSex().equals("Female")){
aFemale[11]= afemalecount12+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmale[11]= lmalecount12 +1;
}
lmale[11]=lmalecount12;
aFemale[11]=afemalecount12;
tStudent[11]=tstudent12 +1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("EDO")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount13= afemalecount13+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount13= lmalecount13 +1;
}
lmale[12]=lmalecount13;
aFemale[12]=afemalecount13;
tStudent[12]=tstudent13+1;


}



if (userAnswerHistoryTO.getStateOfOrigin().equals("EKITI")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount14= afemalecount14+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount14= lmalecount14 +1;
}
lmale[13]=lmalecount14;
aFemale[13]=afemalecount14;
tStudent[13]=tstudent14+1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("GOMBE")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount15= afemalecount15+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount15= lmalecount15 +1;
}
lmale[14]=lmalecount15;
aFemale[14]=afemalecount15;
tStudent[14]=tstudent15 +1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("IMO")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount16= afemalecount16+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount16= lmalecount16 +1;
}
lmale[15]=lmalecount16;
aFemale[15]=afemalecount16;
tStudent[15]=tstudent16+1;


}


if (userAnswerHistoryTO.getStateOfOrigin().equals("JIGAWA")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount17= afemalecount17+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount17= lmalecount17 +1;
}
lmale[16]=lmalecount17;
aFemale[16]=afemalecount17;
tStudent[16]=tstudent17+1;


}




if (userAnswerHistoryTO.getStateOfOrigin().equals("KADUNA")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount18= afemalecount18+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount18= lmalecount18 +1;
}
lmale[17]=lmalecount18;
aFemale[17]=afemalecount18;
tStudent[17]=tstudent18+1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("KANO")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount19= afemalecount19+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
 lmalecount19= lmalecount19 +1;
}
lmale[18]=lmalecount19;
aFemale[18]=afemalecount19;
tStudent[18]=tstudent19+1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("KATSINA")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount20= afemalecount20+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount20= lmalecount20 +1;
}
lmale[19]=lmalecount20;
aFemale[19]=afemalecount20;
tStudent[19]=tstudent20+1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("KEBBI")){

if (userAnswerHistoryTO.getSex().equals("Female")){
 afemalecount21= afemalecount21 + 1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount21= lmalecount21 +1;
}
lmale[20]=lmalecount21;
aFemale[20]= afemalecount21;
tStudent[20]=tstudent21 +1;


}



if (userAnswerHistoryTO.getStateOfOrigin().equals("KOGI")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount22= afemalecount22+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount22 = lmalecount22 + 1;
}
lmale[21]= lmalecount22;
aFemale[21]=afemalecount22;
tStudent[21]=tstudent22 + 1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("KWARA")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount23= afemalecount23+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
afemalecount23= lmalecount23 +1;
}
lmale[22]=afemalecount23;
aFemale[22]=afemalecount23;
tStudent[22]=tstudent23+1;


}


if (userAnswerHistoryTO.getStateOfOrigin().equals("LAGOS")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount24= afemalecount24+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount24= lmalecount24 +1;
}
lmale[23]=lmalecount24;
aFemale[23]=afemalecount24;
tStudent[23]=tstudent24+1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("NASARAWA")){
if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount25= afemalecount25+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount25= lmalecount25 +1;
}
lmale[24]=lmalecount25;
aFemale[24]=afemalecount25;
tStudent[24]=tstudent25+1;
}

if (userAnswerHistoryTO.getStateOfOrigin().equals("NIGER")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount26= afemalecount26+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount26= lmalecount26 +1;
}
lmale[25]=lmalecount26;
aFemale[25]=afemalecount26;
tStudent[25]=tstudent26+1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("OGUN")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount27= afemalecount27+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount27= lmalecount27 +1;
}
lmale[26]=lmalecount27;
aFemale[26]=afemalecount27;
tStudent[26]=tstudent27+1;


}


if (userAnswerHistoryTO.getStateOfOrigin().equals("ONDO")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount28= afemalecount28+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount28= lmalecount28 +1;
}
lmale[27]=lmalecount28;
aFemale[27]=afemalecount28;
tStudent[27]=tstudent28+1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("OSUN")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount29= afemalecount29+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount29= lmalecount29 +1;
}
lmale[28]=lmalecount29;
aFemale[28]=afemalecount29;
tStudent[28]=tstudent29+1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("OYO")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount30 = afemalecount30 + 1;
System.out.println("No of Female"+aFemale[29]);
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount30 = lmalecount30 + 1;
System.out.println("No of Male"+lmale[29]);

}
aFemale[29] = afemalecount30;
lmale[29]= lmalecount30;
tStudent[29]=tstudent30+1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("PLATEAU")){

if (userAnswerHistoryTO.getSex().equals("Female")){
aFemale[30]= afemalecount31+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmale[30]= lmalecount31 +1;
}
tStudent[30]=tstudent31+1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("RIVERS")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount32= afemalecount32+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount32= lmalecount32 +1;
}
lmale[31]= lmalecount32;
aFemale[31]=afemalecount32;
tStudent[31]=tstudent32+1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("SOKOTO")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount33= afemalecount33+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount33= lmalecount33 +1;
}
lmale[32]=lmalecount33;
aFemale[32]=afemalecount33;
tStudent[32]=tstudent33+1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("TARABA")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount34= afemalecount34+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount34= lmalecount34 +1;
}
lmale[33]=lmalecount34;
aFemale[33]=afemalecount34;
tStudent[33]=tstudent34 +1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("YOBE")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount35= afemalecount35+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount35= lmalecount35 +1;
}
lmale[34]=lmalecount35;
aFemale[34]=afemalecount35;
tStudent[34]=tstudent35 +1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("ZAMFARA")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount36= afemalecount36+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount36 = lmalecount36 +1;
}
lmale[35]=lmalecount36 ;
aFemale[35]=afemalecount36;
tStudent[35]=tstudent36+1;


}

if (userAnswerHistoryTO.getStateOfOrigin().equals("FEDERAL CAPITAL TERRITORY (FCT)")){

if (userAnswerHistoryTO.getSex().equals("Female")){
afemalecount37= afemalecount37+1;
}
if (userAnswerHistoryTO.getSex().equals("Male")){
lmalecount37= lmalecount37 +1;
}
lmale[36]= lmalecount37;
aFemale[36]=afemalecount37;
tStudent[36]=tstudent37+1;


}
totalstudent = lmale[0]+aFemale[0]+lmale[1]+aFemale[1]+lmale[2]+aFemale[2]+lmale[3]+aFemale[3]+lmale[4]+aFemale[4]+lmale[5]+aFemale[5]+lmale[6]+aFemale[6]+lmale[7]+aFemale[7]+lmale[8]+aFemale[8]+lmale[9]+aFemale[9]+lmale[10]+aFemale[10]+lmale[11]+aFemale[11]+lmale[12]+aFemale[12]+lmale[13]+aFemale[13]+lmale[14]+aFemale[14]+
lmale[15]+aFemale[15]+lmale[16]+aFemale[16]+lmale[17]+aFemale[17]+lmale[18]+aFemale[18]+lmale[19]+aFemale[19]+lmale[20]+aFemale[20]+lmale[21]+aFemale[21]+lmale[22]+aFemale[22]+lmale[23]+aFemale[23]+lmale[24]+aFemale[24]+lmale[25]+aFemale[25]+lmale[26]+aFemale[26]+lmale[27]+aFemale[27]+lmale[28]+aFemale[28]+lmale[29]+aFemale[29] 
+lmale[30]+aFemale[30]+lmale[31]+aFemale[31]+lmale[32]+aFemale[32]+lmale[33]+aFemale[33]+lmale[34]+aFemale[34]+lmale[35]+aFemale[35]+lmale[36]+aFemale[36];

}

} catch (Exception e) {
                out.println(e);
            }

%>



<%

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
if(monthno < 8){
year2 = year1-1;
System.out.println("in the test1.. "+monthno );

System.out.println("in the test1"+year1+","+year2);
try {
   sessionyear = ""+year2+"/"+year1;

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

if(monthno >= 8 && monthno <= 12){
term = "term 1";
}

if(monthno >= 1 && monthno <= 4){
term = "term 2";
}

if(monthno >= 5 && monthno <= 7){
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
%> 


%>
    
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
                <h2>DASHBOARD</h2>

            </div>
<div>
<input type="hidden" name="channel" value="ch_<%=userP.getParentName()%>" id="channel1" /> <input type="hidden" name="channel2" value="" id="channel2" /> <input type="hidden" name="username" value="<%=userP.getUsername()%>" id="user" /><input type="hidden" name="username1" value="" id="chatpartner" /> </strong></div>
            </div>
            <!-- Widgets --> 
<% if(rolename.equals("Developer")) {%>
            <div class="row clearfix">
                <div class="col-lg-3 col-md-3 col-sm-6 col-xs-12">
                    <div class="info-box bg-pink hover-expand-effect">
                        <div class="icon">
                            <i class="material-icons">person_add</i>
                        </div>
                        <div class="content">
                            <div class="text">ALL USERS</div>
                            <div class="number count-to" data-from="0" data-to="5255" data-speed="15" data-fresh-interval="20"></div>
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
                            <div class="number count-to" data-from="0" data-to="56" data-speed="1000" data-fresh-interval="20"></div>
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
                            <div class="number count-to" data-from="0" data-to="43" data-speed="1000" data-fresh-interval="20"></div>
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
                            <div class="number count-to" data-from="0" data-to="225" data-speed="1000" data-fresh-interval="20"></div>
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
                            <div class="number count-to" data-from="0" data-to="99" data-speed="1000" data-fresh-interval="20"></div>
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
            </div> <%}%>
            <!-- #END# Widgets -->
            <!-- CPU Usage -->

            <div class="row clearfix">
                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                    <div class="card">
                        
                        <div class="body">
<% if(rolename.equals("Student")  ) {%>
<div class="header">
                            <div class="row clearfix">
                               
                                <div class="col-xs-12 col-sm-12 align-right">
                                    <div class="switch panel-switch-btn"><h2 align="right"> Total School Fees Owning: <font color="red"><strong><%=balanceleft%><br></strong></font></h2><h4 align="right"><font color="blue"><a href="">Pay School Fees Here</a></font></h4>
                                    </div>
                                </div>
                            </div>
                          
                        </div>
                        <div class="body">
 <div class="row">
        <div class="col-md-6 col-lg-4 col-xl-3">
</div>
</div>
</div>
<%}%>
            <div class="row clearfix">
                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                 

<% if(rolename.equals("Developer") || rolename.equals("Federal Admin") || rolename.equals("Administrator")) {%>
            <div class="row clearfix">
                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                    <div class="card">
                        <div class="header">
                            <div class="row clearfix">
                                <div class="col-xs-12 col-sm-6">
                                    <h2>Student Population In Nigeria...(Portal Usage)</h2>
<a href="javascript:mapping();" > <button type="button" class="btn btn-primary m-t-15 waves-effect">Annual School Mapping Engine <i class="material-icons">send</i></button> </a>
 <a href="javascript:census();" > <button type="button" class="btn btn-primary m-t-15 waves-effect">Annual School Census Engine <i class="material-icons">send</i></button> </a>
 <a href="stpopulation.do?state=<%=userP.getState()%>" > <button type="button" class="btn btn-primary m-t-15 waves-effect">For School Statistics In State <i class="material-icons">send</i></button> </a>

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
          ['State', 'Male', 'Female'],
          ['<%=states[0]%>', <%=lmale[0]%>, <%=aFemale[0]%>],
          ['<%=states[1]%>', <%=lmale[1]%>, <%=aFemale[1]%>],
          ['<%=states[2]%>', <%=lmale[2]%>, <%=aFemale[2]%>],
          ['<%=states[3]%>', <%=lmale[3]%>, <%=aFemale[3]%>],
          ['<%=states[4]%>', <%=lmale[4]%>, <%=aFemale[4]%>],
          ['<%=states[5]%>', <%=lmale[5]%>, <%=aFemale[5]%>],
          ['<%=states[6]%>', <%=lmale[6]%>, <%=aFemale[6]%>],
          ['<%=states[7]%>', <%=lmale[7]%>, <%=aFemale[7]%>],
          ['<%=states[8]%>', <%=lmale[8]%>, <%=aFemale[8]%>],
          ['<%=states[9]%>', <%=lmale[9]%>, <%=aFemale[9]%>],
          ['<%=states[10]%>', <%=lmale[10]%>, <%=aFemale[10]%>],
          ['<%=states[11]%>', <%=lmale[11]%>, <%=aFemale[11]%>],
          ['<%=states[12]%>', <%=lmale[12]%>, <%=aFemale[12]%>],
          ['<%=states[13]%>', <%=lmale[13]%>, <%=aFemale[13]%>],
          ['<%=states[14]%>', <%=lmale[14]%>, <%=aFemale[14]%>],
          ['<%=states[15]%>', <%=lmale[15]%>, <%=aFemale[15]%>],
          ['<%=states[16]%>', <%=lmale[16]%>, <%=aFemale[16]%>],
          ['<%=states[17]%>', <%=lmale[17]%>, <%=aFemale[17]%>],
          ['<%=states[18]%>', <%=lmale[18]%>, <%=aFemale[18]%>],
          ['<%=states[19]%>', <%=lmale[19]%>, <%=aFemale[19]%>],
          ['<%=states[20]%>', <%=lmale[20]%>, <%=aFemale[20]%>],
          ['<%=states[21]%>', <%=lmale[21]%>, <%=aFemale[21]%>],
          ['<%=states[22]%>', <%=lmale[22]%>, <%=aFemale[22]%>],
          ['<%=states[23]%>', <%=lmale[23]%>, <%=aFemale[23]%>],
          ['<%=states[24]%>', <%=lmale[24]%>, <%=aFemale[24]%>],
          ['<%=states[25]%>', <%=lmale[25]%>, <%=aFemale[25]%>],
          ['<%=states[26]%>', <%=lmale[26]%>, <%=aFemale[26]%>],
          ['<%=states[27]%>', <%=lmale[27]%>, <%=aFemale[27]%>],
          ['<%=states[28]%>', <%=lmale[28]%>, <%=aFemale[28]%>],
          ['<%=states[29]%>', <%=lmale[29]%>, <%=aFemale[29]%>],
          ['<%=states[30]%>', <%=lmale[30]%>, <%=aFemale[30]%>],
          ['<%=states[31]%>', <%=lmale[31]%>, <%=aFemale[31]%>],
          ['<%=states[32]%>', <%=lmale[32]%>, <%=aFemale[32]%>],
          ['<%=states[33]%>', <%=lmale[33]%>, <%=aFemale[33]%>],
          ['<%=states[34]%>', <%=lmale[34]%>, <%=aFemale[34]%>],
          ['<%=states[35]%>', <%=lmale[35]%>, <%=aFemale[35]%>],
          ['<%=states[36]%>', <%=lmale[36]%>, <%=aFemale[36]%>],
       
        ]);

        var options = {
          chart: {
            title: 'Population of Girls / Boys Pupils',
            subtitle: 'Total Male, Total Female : 2019, Sampled Population Total: <%=totalstudent %>',
          },
          bars: 'horizontal' // Required for Material Bar Charts.
        };

        var chart = new google.charts.Bar(document.getElementById('barchart_material'));

        chart.draw(data, google.charts.Bar.convertOptions(options));
      }
    </script> 


 

<div id="barchart_material" style="width: 900px; height: 800px;"><br/><br/></div>

                         
                  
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


<div class="chat_box">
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
 <img src="<%=(null !=  userfd.getPassportName()) ? "/OESWebApp/images/collaborate/imm.jpg" : "/OESWebApp/images/collaborate/imm.jpg" %>" width="25"/>  <span class="uchname" value="<%=userfd.getLastName()%> <%=userfd.getFirstName()%>_<%=userfd.getUsername()%>" > <%=userfd.getLastName()%> <%=userfd.getFirstName()%>   </span>  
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
</div></div> 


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

  


				 });


  
	

	

 

	
});


	  
  
</script>
 <script>
function mapping() {

$(location).attr('href', 'http://mapping.hremsoft.com/SchoolMapping/')


} 
 function census() {
$(location).attr('href', 'http://asc.hremsoft.com/SchoolCensus/')

} 

 function census() {
$(location).attr('href', 'http://asc.hremsoft.com/SchoolCensus/')

} 
 </script>

  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>

</html>

</c:if>