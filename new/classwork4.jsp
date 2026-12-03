<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%> 
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean" %>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<%@ taglib uri="http://struts.apache.org/tags-logic" prefix="logic" %>

<%@ page language="java" %>
<%@ page contentType="text" %>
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

 

  

String rolename = "";
try{ 
   if (null != userP.getRoleUserFk()){
        rolename = userP.getRoleUserFk().getName(); 
}
 
 }catch(Exception e){
     e.printStackTrace();
 }

 %>
 <%
   
    Iterator it = null;
    Iterator it1 = null;
    Iterator it2 = null;
    Iterator it3 = null;
    Iterator it4 = null;
    Iterator it5 = null;
    Iterator it6 = null;
    Iterator it7 = null;
    Iterator it8 = null;
    Iterator it9 = null;
    Iterator it10 = null;

    Iterator it11 = null;
    Iterator it12 = null;
    Iterator it13 = null;
    Iterator it14 = null;
    Iterator it15 = null;
    Iterator it16 = null;
    Iterator it17 = null;
    Iterator it18 = null;

    Iterator it19 = null;
    Iterator it20 = null;
    Iterator it21 = null;
    Iterator it22 = null; 
Iterator it23 = null;
    Iterator it24 = null;
    Iterator it25 = null;
    Iterator it26 = null;
Iterator it27 = null;
    Iterator it28 = null;
Iterator it29 = null;
    Iterator it30 = null;
    Iterator it31 = null;
    Iterator it32 = null;
    Iterator it33 = null;
    Iterator it34 = null;
    Iterator it35 = null;
    Iterator it36 = null;
Iterator it37 = null;
    Iterator it38 = null;
Iterator it39 = null;
    Iterator it40 = null;
    Iterator it41 = null;
    Iterator it42 = null;
    Iterator it43 = null;
    Iterator it44 = null;
    Iterator it45 = null;


 Collection allSecEn1= report22.getAllWaecEnglishLessons();
Collection allSecEn2 = report22.getAllWaecEnglish2Lessons();
Collection allSecEn3 = report22.getAllWaecEnglish3Lessons();

Collection allSecC1 = report22.getAllWaecChemistryLessons();
Collection allSecC2 = report22.getAllWaecChemistry2Lessons();
Collection allSecC3 = report22.getAllWaecChemistry3Lessons();

Collection allSecM1= report22.getAllWaecMathematicsLessons();
Collection allSecM2= report22.getAllWaecMathematics2Lessons();
Collection allSecM3= report22.getAllWaecMathematics3Lessons();
%><%
Collection allSecCo1 = report22.getAllWaecCommerceLessons();
Collection allSecCo2 = report22.getAllWaecCommerce2Lessons();
Collection allSecCo3 = report22.getAllWaecCommerce3Lessons();


Collection allSecBo1 = report22.getAllWaecBiologyLessons();
Collection allSecBo2 = report22.getAllWaecBiology2Lessons();
Collection allSecBo3 = report22.getAllWaecBiology3Lessons();


Collection allSecP1 = report22.getAllWaecPhysicsLessons();
Collection allSecP2 = report22.getAllWaecPhysics2Lessons();
Collection allSecP3 = report22.getAllWaecPhysics3Lessons();

Collection allSecEc1 = report22.getAllWaecEconomicsLessons();
Collection allSecEc2 = report22.getAllWaecEconomics2Lessons();
Collection allSecEc3 = report22.getAllWaecEconomics3Lessons();

Collection allSecGo1 = report22.getAllWaecGovernmentLessons();
Collection allSecGo2 = report22.getAllWaecGovernment2Lessons();
Collection allSecGo3 = report22.getAllWaecGovernment3Lessons();

Collection allSecAg1 = report22.getAllWaecAgricultureLessons();
Collection allSecAg2 = report22.getAllWaecAgriculture2Lessons();
Collection allSecAg3 = report22.getAllWaecAgriculture3Lessons();

Collection allSecGe1 = report22.getAllWaecGeographyLessons();
Collection allSecGe2 = report22.getAllWaecGeography2Lessons();
Collection allSecGe3 = report22.getAllWaecGeography3Lessons();


Collection allSecAcc1 = report22.getAllWaecAccountLessons();
Collection allSecAcc2 = report22.getAllWaecAccount2Lessons();
Collection allSecAcc3 = report22.getAllWaecAccount3Lessons();


Collection allSecLit1 = report22.getAllWaecLiteratureLessons();
Collection allSecLit2 = report22.getAllWaecLiterature2Lessons();
Collection allSecLit3 = report22.getAllWaecLiterature3Lessons();

 
Collection allSecComput1 = report22.getAllWComputerExams();  
Collection allSecComput2 = report22.getAllWComputer2Exams(); 
Collection allSecComput3 = report22.getAllWComputer3Exams(); 

Collection allSecHis1 = report22.getAllWaecHistoryLessons();
Collection allSecHis2 = report22.getAllWaecHistory2Lessons();
Collection allSecHis3 = report22.getAllWaecHistory3Lessons();


Collection allSecCivil1 = report22.getAllWaecCivilExams();
Collection allSecCivil2 = report22.getAllWaecCivil2Exams();
//Collection allSecCivil3 = report22.getAllWaecCivil3Exams();


    
if (null != allSecM1){
             it1 = allSecM1.iterator();
       }
     if (null != allSecM2){
             it2 = allSecM2.iterator();
       }
      if (null != allSecM3){
             it3 = allSecM3.iterator();
       } 
 

if (null != allSecEn1){
             it4 = allSecEn1.iterator();
       }
     if (null != allSecEn2){
             it5 = allSecEn2.iterator();
       }
      if (null != allSecEn3){
             it6 = allSecEn3.iterator();
       } 


    if (null != allSecC1){
             it7 = allSecC1.iterator();
       }
     if (null != allSecC2){
             it8 = allSecC2.iterator();
       }
      if (null != allSecC3){
             it9 = allSecC3.iterator();
       }

 if (null != allSecP1){
             it10 = allSecP1.iterator();
       }
     if (null != allSecP1){
             it11 = allSecP2.iterator();
       }
      if (null != allSecP3){
             it12 = allSecP3.iterator();
       }


 if (null != allSecBo1){
             it13 = allSecBo1.iterator();
       }
     if (null != allSecBo2){
             it14 = allSecBo2.iterator();
       }
      if (null != allSecBo3){
             it15 = allSecBo3.iterator();
       }

if (null != allSecGe1){
             it16 = allSecGe1.iterator();
       }
     if (null != allSecGe2){
             it17 = allSecGe2.iterator();
       }
      if (null != allSecGe3){
             it18 = allSecGe3.iterator();
       }


 if (null != allSecHis1){
             it19 = allSecHis1.iterator();
       }
     if (null != allSecHis2){
             it20 = allSecHis2.iterator();
       }
      if (null != allSecHis3){
             it21 = allSecHis3.iterator();
       }

   if (null != allSecEc1){
             it22 = allSecEc1.iterator();
       }
     if (null != allSecEc2){
             it23 = allSecEc2.iterator();
       }
      if (null != allSecEc3){
             it24 = allSecEc3.iterator();
       } 

 if (null != allSecCo1){
             it25 = allSecCo1.iterator();
       }
     if (null != allSecCo2){
             it26 = allSecCo2.iterator();
       }
      if (null != allSecCo3){
             it27 = allSecCo3.iterator();
       } 

 if (null != allSecGo1){
             it28 = allSecGo1.iterator();
       }
     if (null != allSecGo2){
             it29 = allSecGo2.iterator();
       }
      if (null != allSecGo3){
             it30 = allSecGo3.iterator();
       } 



if (null != allSecAcc1){
             it31 = allSecAcc1.iterator();
       }
     if (null != allSecAcc2){
             it32 = allSecAcc2.iterator();
       }
      if (null != allSecAcc3){
             it33 = allSecAcc3.iterator();
       }

   if (null != allSecAg1){
             it34 = allSecAg1.iterator();
       }
     if (null != allSecAg2){
             it35 = allSecAg2.iterator();
       }
      if (null != allSecAg3){
             it36 = allSecAg3.iterator();
       } 

 if (null != allSecLit1){
             it37 = allSecLit1.iterator();
       }
     if (null != allSecLit2){
             it38 = allSecLit2.iterator();
       }
      if (null != allSecLit3){
             it39 = allSecLit3.iterator();
       } 

 if (null != allSecCivil1){
             it40 = allSecCivil1.iterator();
       }
     if (null != allSecCivil2){
             it41 = allSecCivil2.iterator();
       }
     // if (null != allSecCivil3){
    //         it42 = allSecCivil3.iterator();
     //  } 

 if (null != allSecComput1){
             it43 = allSecComput1.iterator();
       }
     if (null != allSecComput2){
             it44 = allSecComput2.iterator();
       }
      if (null != allSecComput3){
             it45 = allSecComput3.iterator();
       } 


           session1.setAttribute("hometype", "olevel");
  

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
   allLessou1  = report22.getAllHealth(userP.getParentName(), ""+year2+"/"+year1);
   sessionyear = ""+year2+"/"+year1;
}catch(Exception e){
e.printStackTrace();
}

}else{

year2 = year1+1;
System.out.println("in the test"+year1+","+year2);
try {
   allLessou1  = report22.getAllHealth(userP.getParentName(), ""+year1+"/"+year2);
     sessionyear = ""+year1+"/"+year2;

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
if(monthno >= 1 && monthno <= 4){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teachers")){
term = "term 2";
}  else {
term = "Semester 2";
}
}

if(monthno >= 5 && monthno <= 7){
if(rolename.equals("Developer") || rolename.equals("Proprietor")  || rolename.equals("Student") || rolename.equals("Administrator")  || rolename.equals("Parent") || rolename.equals("Teachers")){
term = "term 3";
} else {
term = "Holiday Lecture";
}
}

 Subject role4 = new Subject();

Iterator it341 = null;
Iterator it321 = null;
Iterator it322 = null;
Iterator it323 = null;

Iterator it331 = null;
Iterator it351 = null;
Iterator it352 = null;
Iterator it353 = null;
Iterator it354 = null;
Iterator it355 = null;
Iterator it356 = null;
Iterator it357 = null;
Iterator it358 = null;
Iterator it359 = null;
Iterator it361 = null;
Iterator it362 = null;
Iterator it363 = null;
Iterator it364 = null;
Iterator it365 = null;
Iterator it366 = null;
Iterator it367 = null;
Iterator it368 = null;
Iterator it369 = null;
Iterator it371 = null;
Iterator it372 = null;
Iterator it373 = null;
Iterator it374 = null;
Iterator it375 = null;
Iterator it376 = null;
Iterator it377 = null;
Iterator it378 = null;
Iterator it379 = null;
Iterator it381 = null;
Iterator it382 = null;
Iterator it383 = null;
Iterator it384 = null;
Iterator it385 = null;
Iterator it386 = null;
Iterator it387 = null;
Iterator it388 = null;
Iterator it389 = null;
Iterator it391 = null;
Iterator it392 = null;
Iterator it393 = null;
Iterator it394 = null;
Iterator it395 = null;

Collection allLesson4 = new ArrayList();

try {
allLesson4 = report22.getAllQuestionsForSchoolSubject(userP.getParentName());
}catch(Exception e){
e.printStackTrace();
}


   if (null != allLesson4 ){
             it341 = allLesson4.iterator();
             it321 = allLesson4.iterator();
             it322 = allLesson4.iterator();
             it323 = allLesson4.iterator();
             it331 = allLesson4.iterator();
             it351 = allLesson4.iterator();
             it352 = allLesson4.iterator();
             it353 = allLesson4.iterator();
             it354 = allLesson4.iterator();
             it355 = allLesson4.iterator();
             it356 = allLesson4.iterator();
             it357 = allLesson4.iterator();
             it358 = allLesson4.iterator();
             it359 = allLesson4.iterator();
             it361 = allLesson4.iterator();
             it362 = allLesson4.iterator();
             it363 = allLesson4.iterator();
             it364 = allLesson4.iterator();             
it365 = allLesson4.iterator();
             it366 = allLesson4.iterator();             
it367 = allLesson4.iterator();
             it368 = allLesson4.iterator();
             it369 = allLesson4.iterator();
             it371 = allLesson4.iterator();
             it372 = allLesson4.iterator();
             it373 = allLesson4.iterator();
             it374 = allLesson4.iterator();             
it375 = allLesson4.iterator();
             it376 = allLesson4.iterator();             
it377 = allLesson4.iterator();
             it378 = allLesson4.iterator();
             it379 = allLesson4.iterator();
             it381 = allLesson4.iterator();
             it382 = allLesson4.iterator();
             it383 = allLesson4.iterator();
             it384 = allLesson4.iterator();             
it385 = allLesson4.iterator();
             it386 = allLesson4.iterator();             
it387 = allLesson4.iterator();
             it388 = allLesson4.iterator();             
it389 = allLesson4.iterator();
             it391 = allLesson4.iterator();             
it392 = allLesson4.iterator();
             it393 = allLesson4.iterator();
it394 = allLesson4.iterator();
             it395 = allLesson4.iterator();
       }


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
    <title>SSS Module | OES - Application Elearning</title>
    <!-- Favicon-->
    <link rel="icon" href="favicon.ico" type="image/x-icon">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css?family=Roboto:400,700&subset=latin,cyrillic-ext" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" type="text/css">
    <script type="text/javascript" src="https://code.jquery.com/jquery-2.1.1.min.js"></script>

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
    

    

    
 <!-- link type="text/css" rel="stylesheet" href="<%= request.getContextPath() %>/common/materialize.min.css"  media="screen,projection"/ -->

<script>
function validateFormOnSubmit(theForm) {
var reason = "";
	
var comment= document.getElementById ("comment");if(comment.value  == "" )  { alert('Please enter your  comment');  return false;    }   

document.forms[0].action = "addcommentaction.do?method=execute";  
document.forms[0].submit();

  return true;
} 
 
 </script>
 
 <script>  
function validateFormOnSubmit(theForm) {

document.forms[0].action = "specifyquestions.do?method=execute"
document.forms[0].submit();

  return true;
} 


function copySub1() {


                    if (document.getElementById ("umesubject").value  == ""){
                         alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[1].action = "specifyquestions1.do?method=execute"
document.forms[1].submit(); 
}
return true;
}

function copySub2() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[2].action = "specifyquestions2.do.do?method=execute"
document.forms[2].submit(); 
}
return true;
}function copySub3() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[3].action = "specifyquestions3.do.do?method=execute"
document.forms[3].submit(); 
}
return true;
}function copySub4() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[4].action = "specifyquestions4.do.do?method=execute"
document.forms[4].submit(); 
}
return true;
}function copySub5() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[5].action = "specifyquestions5.do.do?method=execute"
document.forms[5].submit(); 
}
return true;
}function copySub6() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[6].action = "specifyquestions6.do.do?method=execute"
document.forms[6].submit(); 
}
return true;
}function copySub7() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[7].action = "specifyquestions7.do?method=execute"
document.forms[7].submit(); 
}
return true;
}function copySub8() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[8].action = "specifyquestions8.do?method=execute"
document.forms[8].submit(); 
}
return true;
}function copySub9() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[9].action = "specifyquestions9.do?method=execute"
document.forms[9].submit(); 
}
return true;
}function copySub10() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[10].action = "specifyquestions10.do?method=execute"
document.forms[10].submit(); 
}
return true;
}function copySub11() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[11].action = "specifyquestions11.do?method=execute"
document.forms[11].submit(); 
}
return true;
}function copySub12() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[12].action = "specifyquestions12.do?method=execute"
document.forms[12].submit(); 
}
return true;
}
function copySub13() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {

			  document.getElementById ("umesubject2").value= document.getElementById ("umesubject").value;
                    
document.forms[13].action = "specifyquestions13.do?method=execute"
document.forms[13].submit(); 
}return true;
}

function copySub14() {


                      if (document.getElementById ("umesubject").value  == ""){
                          alert('Please enter the Subject Name from DropDown Above'); return false; 
                         } else {
                          alert('Please enter the Above'); return false; 


			  document.getElementById ("umesubject3").value= document.getElementById ("umesubject").value;
                    
document.forms[14].action = "sortquestions.do?method=execute"
document.forms[14].submit(); 
}return true;
}

</script>


<style>
    .youtube-player {
        position: relative;
        padding-bottom: 56.23%;
        /* Use 75% for 4:3 videos */
        height: 0;
        overflow: hidden;
        max-width: 100%;
        background: #000;
        margin: 5px;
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
        background: url("//i.imgur.com/TxzC70f.png") no-repeat;
        cursor: pointer;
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
                <h2>BASIC 4-6 CLASS MODULE INTERFACE</h2>
            </div>

               
               
            <div class="row clearfix">
                <!-- Task Info -->
                <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12">
                    <div class="card">
                        <div class="header">
                            <h2>SELECT YOUR SUBJECT</h2>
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
                            <a class="waves-effect waves-light btn modal-trigger white" href="javascript:show('modal3');hide('Pri3');"><font color="orange">Game Room</font></a><br/><br/>
<div id="modal3" class="modal">
    <div class="modal-content">
      <h4>Game Room For Children. </h4>
      <p>Ensure you have studied before playing the games. Each section you spent online is recorded.</p>
<table width="986" border="0" style="border:dashed; border-bottom-color:#000099;" class="responsive-table card transparent lighten-4">
  <tr>
    <td><a href="http://www.primarygames.com/mobile/game/thanksgivingturnpuzzle/tablet.php"><font color="purple">Thanksgiving Turn Puzzle</font></a></td>
    <td><a href="http://www.primarygames.com/mobile/game/carrotquest/tablet.php"><font color="yellow">Carrot Quest</font></a></td>
    <td><a href="http://www.prongo.com/lemon/game.html"><font color="red">Buy Lemonade</font></a></td>
  </tr>
  <tr>
    <td><a href="http://www.primarygames.com/mobile/game/thanksgivingmixpuzzle/tablet.php"><font color="purple">Thanksgiving Mix Puzzle</font></a></td>
    <td><a href="http://www.primarygames.com/mobile/game/snailbob2/tablet.php"><font color="yellow">snail bob</font></a></td>
    <td><a href="http://www.turtlediary.com/bin/connect-the-dots/bin/index.swf?rand=17.61"><font color="red">Connecting The Numbers...</font></a></td>
  </tr>
  <tr>
    <td><a href="http://www.primarygames.com/mobile/game/candygalaxy/tablet.php"><font color="purple">Candy Galaxy</font></a></td>
    <td><a href="http://www.primarygames.com/mobile/game/catchthecheese/tablet.php"><font color="yellow">Catch The Cheese</font></a></td>
    <td><a href="http://www.practicalmoneyskills.com/games/peterpigs/Pig.html"><font color="red">Peter Pig Money</font></a></td>
  </tr>
</table>
    </div>
    
  </div>  
  <html:form action="specifyquestions.do" >
 <table width="100%" border="0" class="responsive-table card orange-grey lighten-4" align="center" >

    <td><a href="javascript:show('ss1');hide('ss2');hide('ss3');"><img id="ssb1" src="<%= request.getContextPath() %>/images/sss1.jpg"  width="150" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:hide('ss1');show('ss2');hide('ss3');"><img  id="ssb2" src="<%= request.getContextPath() %>/images/sss2.jpg" width="150" /></a></td>
<td>&nbsp;</td>
    <td><a href="javascript:hide('ss1');hide('ss2');show('ss3');"><img id="ssb3" src="<%= request.getContextPath() %>/images/sss3.jpg" width="150" /></a></td>
  </tr> 
</table>


		       

    <div id="ss1" style="DISPLAY:none"> 
                <table width="100%"  align="left" > 
                          <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Curriculum Subject </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject1" onclick="showClass1();" >
                                                  <html:option value="">--Choose a Subject For SS1--</html:option>
                                                       <html:option value="Mathematics1">Mathematics</html:option>
                                                  <html:option value="English1">English</html:option>
                                                  <html:option value="Chemistry1">Chemistry</html:option>
                                                  <html:option value="Physics1">Physics</html:option>
                                                  <html:option value="Biology1">Biology</html:option>
                                                  <html:option value="Geography1">Geography</html:option>
                                                  <html:option value="History1">History</html:option>
                                                  <html:option value="Economics1">Economics</html:option>
                                                   <html:option value="Commerce1">Commerce</html:option>
                                                  <html:option value="Government1">Government</html:option>
                                                  <html:option value="Account1">Accounting</html:option>
                                                  <html:option value="Agriculture1">Agriculture Science</html:option>
                                                   <html:option value="Literature1">Literature in English</html:option>
                                                  <html:option value="Civic1">Civic Education</html:option>
                                                  <html:option value="Computer1">Computer Studies</html:option>
                                                 

                                                  
                            </html:select></td>
                        </tr> </table></div>

                          
	  <div id="ss2" style="DISPLAY:none">
                        <table width="100%"  align="left" >    <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Subject </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject4" onclick="showClass2();" >
                                                  <html:option value="">--Choose a Subject for SS2--</html:option>
                                                       <html:option value="Mathematics2">Mathematics</html:option>
                                                  <html:option value="English2">English</html:option>
                                                  <html:option value="Chemistry2">Chemistry</html:option>
                                                  <html:option value="Physics2">Physics</html:option>
                                                  <html:option value="Biology2">Biology</html:option>
                                                  <html:option value="Geography2">Geography</html:option>
                                                  <html:option value="History2">History</html:option>
                                                  <html:option value="Economics2">Economics</html:option>
                                                   <html:option value="Commerce2">Commerce</html:option>
                                                  <html:option value="Government2">Government</html:option>
                                                  <html:option value="Account2">Accounting</html:option>
                                                  <html:option value="Agriculture2">Agriculture Science</html:option>
                                                   <html:option value="Literature2">Literature in English</html:option>
                                                  <html:option value="Civic2">Civic Education</html:option>
                                                  <html:option value="Computer2">Computer Studies</html:option>

                                                 

                                                  
                            </html:select></td>
                        </tr></table> 
                     </div>


	  <div id="ss3" style="DISPLAY:none">
                        <table width="100%"  align="left" >    <tr> 
                            <td width="13" rowspan="1">&nbsp;</td> 
                            <td width="243" align="left"><div align="left"><strong>Please Select Subject </strong></div></td>
                            <td width="501" align="left"><html:select styleClass="teamNoticeBox" property="umesubject" styleId="umesubject3" onclick="showClass3();" >
                                                  <html:option value="">--Choose a Subject for SS3--</html:option>
                                                  <html:option value="Mathematics3">Mathematics</html:option>
                                                  <html:option value="English3">English</html:option>
                                                  <html:option value="Chemistry3">Chemistry</html:option>
                                                  <html:option value="Physics3">Physics</html:option>
                                                  <html:option value="Biology3">Biology</html:option>
                                                  <html:option value="Geography3">Geography</html:option>
                                                  <html:option value="History3">History</html:option>
                                                  <html:option value="Economics3">Economics</html:option>
                                                   <html:option value="Commerce3">Commerce</html:option>
                                                  <html:option value="Government3">Government</html:option>
                                                  <html:option value="Account3">Accounting</html:option>
                                                  <html:option value="Agriculture3">Agriculture Science</html:option>
                                                   <html:option value="Literature3">Literature in English</html:option>
                                                  <html:option value="Civic3">Civic Education</html:option>
                                                  <html:option value="Computer3">Computer Studies</html:option>

                                                 

                                                  
                            </html:select></td>
                        </tr></table> 
                      </div>
                            </html:form>  		
   
                            <div class="row clearfix">
                                   
                                    <div class="col-lg-10 col-md-10 col-sm-8 col-xs-7">
                                        <div class="form-group">
                                                  <div id="optiondrop" style="DISPLAY:">
                           

   
   
  
   <div id="Mathematics1" style="DISPLAY:none"> 
									    
<html:form action ="specifyquestions1.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub1();">
											  <table width="100%" style="border-style:dotted; "> 
                    <tr><td colspan="3"><br/><h2><font color="blue">All Simulated Practice Past </font><font color="red">Questions on Mathematics</font> <font color="blue">in OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>
 
                                    
                   <tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                     <td width="127"><div align="left">Select A Topic </div></td>
                                     <td width="268" align="left"><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it1.hasNext(); ){    
                                    
                                    Lessons lessonsEquationTO11 = (Lessons)it1.next();
                                    if (lessonsEquationTO11.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsEquationTO11);
                                            String st = lessonsEquationTO11.getLessonTitle();
                                            String id = lessonsEquationTO11.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                     </html:select></td>
                                      <td width="391" align="left"><a href="javascript:copySub1();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
  </tr>


               <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> 

<div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it321.hasNext(); ){    
                                     role4 = (Subject)it321.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("MATHEMATICS")  && role4.getArmClass().startsWith("SS1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>


</td>
                       </tr>
                     </table>
  </td>

          </tr>



                </table></html:form></div>

 <div id="English1" style="DISPLAY:none"> 
<html:form action ="specifyquestions2.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub2();">

											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it4.hasNext(); ){    
                                    
                                    Lessons lessons2 = (Lessons)it4.next();
                                    if (lessons2.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons2 );
                                            String st = lessons2.getLessonTitle();
                                            String id = lessons2.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub2();" >
		 			        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  
								  
								    
 <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it322.hasNext(); ){    
                                     role4 = (Subject)it322.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("ENGLISH LANGUAGE")  && role4.getArmClass().startsWith("SS1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div></td>
    </tr>
                     </table>
  </td>

          </tr>
								  
								  
                </table></html:form></div>
<div id="Chemistry1" style="DISPLAY:none"> 
			<html:form action ="specifyquestions3.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub3();">						 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it7.hasNext(); ){    
                                    
                                     Lessons lessonsTO3 = (Lessons)it7.next();
                                    if (lessonsTO3.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO3);
                                            String st = lessonsTO3.getLessonTitle();
                                            String id = lessonsTO3.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub3();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
                          
                          

	<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it323.hasNext(); ){    
                                     role4 = (Subject)it323.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("CHEMISTRY")  && role4.getArmClass().startsWith("SS1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</td>
                       </tr>
                     </table>
  </td>

        </tr>   		  
								  
                </table></html:form></div>

<div id="Physics1" style="DISPLAY:none"> 
			<html:form action ="specifyquestions4.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub4();">						 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />
 

                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it10.hasNext(); ){    
                                    
                                     Lessons lessonsTO4 = (Lessons)it10.next();
                                    if (lessonsTO4.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO4);
                                            String st = lessonsTO4.getLessonTitle();
                                            String id = lessonsTO4.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                      <td align="left"><a href="javascript:copySub4();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

	  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it331.hasNext(); ){    
                                     role4 = (Subject)it331.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("PHYSICS")  && role4.getArmClass().startsWith("SS1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</td>
                       </tr>
                     </table>
  </td>

         </tr>

                </table></html:form></div>

<div id="Biology1" style="DISPLAY:none"> 
			<html:form action ="specifyquestions5.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub5();">						 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />

                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                            <% for (; it13.hasNext(); ){  
                                                                           Lessons lessonsTO5 = (Lessons)it13.next();

						      if (lessonsTO5.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO5);
                                            String st = lessonsTO5.getLessonTitle();
                                            String id = lessonsTO5.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub5();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it351.hasNext(); ){    
                                     role4 = (Subject)it351.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("BIOLOGY")  && role4.getArmClass().startsWith("SS1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</td>
                       </tr>
                     </table>
  </td>

       </tr>
                  </table></html:form></div>

<div id="Geography1" style="DISPLAY:none"> 
			<html:form action ="specifyquestions6.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub6();">						 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it16.hasNext(); ){    
                                    
                                     Lessons lessonsTO6 = (Lessons)it16.next();
                                    if (lessonsTO6.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO6);
                                            String st = lessonsTO6.getLessonTitle();
                                            String id = lessonsTO6.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub6();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
      
	  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>
                                           <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it352.hasNext(); ){    
                                     role4 = (Subject)it352.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("GEOGRAPHY")  && role4.getArmClass().startsWith("SS1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</td>
                       </tr>
                     </table>
  </td>

           </tr>

                </table></html:form></div>
<div id="History1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions7.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub7();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it19.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it19.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub7();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it353.hasNext(); ){    
                                     role4 = (Subject)it353.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("HISTORY")  && role4.getArmClass().startsWith("SS1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</td>
                       </tr>
                     </table>
  </td>

      </tr>

                </table></html:form></div>

<div id="Computer1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions8.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub8();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it43.hasNext(); ){    
                                    
                                     Lessons lessonsTO31 = (Lessons)it43.next();
                                    if (lessonsTO31.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub8();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>


		  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it354.hasNext(); ){    
                                     role4 = (Subject)it354.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("COMPUTER STUDIES")  && role4.getArmClass().startsWith("SS1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>


</td>
                       </tr>
                     </table>
  </td>

       </tr>


                </table></html:form></div>
<div id="Economics1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions9.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub9();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it22.hasNext(); ){    
                                    
                                     Lessons lessonsTO8 = (Lessons)it22.next();
                                    if (lessonsTO8.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO8);
                                            String st = lessonsTO8.getLessonTitle();
                                            String id = lessonsTO8.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub9();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it355.hasNext(); ){    
                                     role4 = (Subject)it355.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("ECONOMICS")  && role4.getArmClass().startsWith("SS1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>


</td>
                       </tr>
                     </table>
  </td>

          </tr>

                </table></html:form></div>
<div id="Commerce1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions10.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub10();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it25.hasNext(); ){    
                                    
                                     Lessons lessonsTO9 = (Lessons)it25.next();
                                    if (lessonsTO9.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO9);
                                            String st = lessonsTO9.getLessonTitle();
                                            String id = lessonsTO9.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub10();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>


  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it356.hasNext(); ){    
                                     role4 = (Subject)it356.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("COMMERCE")  && role4.getArmClass().startsWith("SS1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>


</td>
                       </tr>
                     </table>
  </td>

          </tr>

                </table></html:form></div>
<div id="Government1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions11.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub11();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it28.hasNext(); ){    
                                    
                                     Lessons lessonsTO13 = (Lessons)it28.next();
                                    if (lessonsTO13.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO13);
                                            String st = lessonsTO13.getLessonTitle();
                                            String id = lessonsTO13.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub11();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it357.hasNext(); ){    
                                     role4 = (Subject)it357.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("GOVERNMENT")  && role4.getArmClass().startsWith("SS1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</td>
                       </tr>
                     </table>
  </td>

       </tr>

                </table></html:form></div>

<div id="Account1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions12.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub12();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it31.hasNext(); ){    
                                    
                                     Lessons lessonsTO13 = (Lessons)it31.next();
                                    if (lessonsTO13.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO13);
                                            String st = lessonsTO13.getLessonTitle();
                                            String id = lessonsTO13.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub12();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

 <tr>
                     <td colspan="3"><div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it358.hasNext(); ){    
                                     role4 = (Subject)it358.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("ACCOUNTING")  && role4.getArmClass().startsWith("SS1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</td> 
                   </tr>



                </table></html:form></div>
<div id="Agriculture1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions13.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub13();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it34.hasNext(); ){    
                                    
                                     Lessons lessonsTO31 = (Lessons)it34.next();
                                    if (lessonsTO31.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub13();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

 <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it359.hasNext(); ){    
                                     role4 = (Subject)it359.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("AGRICULTURE")  && role4.getArmClass().startsWith("SS1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</td>
                       </tr>
                     </table>
  </td>

         </tr>

                </table></html:form></div>

<div id="Literature1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions14.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub14();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it37.hasNext(); ){    
                                    
                                     Lessons lessonsTO31 = (Lessons)it37.next();
                                    if (lessonsTO31.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub14();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

 <tr>
                     <td colspan="3"><div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it361.hasNext(); ){    
                                     role4 = (Subject)it361.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("LITERATURE")  && role4.getArmClass().startsWith("SS1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</td> 
                   </tr>

<tr><td colspan="3"> 
</td>
                       </tr>
                     </table>
  </td>

           </tr>

                </table></html:form></div>
<div id="Civic1" style="DISPLAY:none"> 
		<html:form action ="specifyquestions15.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub15();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it40.hasNext(); ){    
                                    
                                     Lessons lessonsTO31 = (Lessons)it40.next();
                                    if (lessonsTO31.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub15();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

 <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it362.hasNext(); ){    
                                     role4 = (Subject)it362.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("CIVIC EDUCATION")  && role4.getArmClass().startsWith("SS1")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</td>
                       </tr>
                     </table>
  </td>

       </tr>

                </table></html:form></div>



<div id="Mathematics2" style="DISPLAY:none"> 
									    
<html:form action ="specifyquestions16.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub16();">
											  <table width="100%" style="border-style:dotted; "> 
                    <tr><td colspan="3"><br/><h2><font color="blue">All Simulated Practice Past </font><font color="red">Questions on Mathematics</font> <font color="blue">in OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>
 
                                    
                   <tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                     <td width="127"><div align="left">Select A Topic </div></td>
                                     <td width="268" align="left"><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it2.hasNext(); ){    
                                    
                                    Lessons lessonsEquationTO11 = (Lessons)it2.next();
                                    if (lessonsEquationTO11.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsEquationTO11);
                                            String st = lessonsEquationTO11.getLessonTitle();
                                            String id = lessonsEquationTO11.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                     </html:select></td>
                                      <td width="391" align="left"><a href="javascript:copySub16();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
  </tr>


                   <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it363.hasNext(); ){    
                                     role4 = (Subject)it363.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("MATHEMATICS")  && role4.getArmClass().startsWith("SS2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</td>
                       </tr>
                     </table>
  </td>

          </tr>


                </table></html:form></div>
<div id="English2" style="DISPLAY:none"> 
<html:form action ="specifyquestions17.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub17();">

											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it5.hasNext(); ){    
                                    
                                    Lessons lessons2 = (Lessons)it5.next();
                                    if (lessons2.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons2 );
                                            String st = lessons2.getLessonTitle();
                                            String id = lessons2.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub17();" >
		 			        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

 <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it364.hasNext(); ){    
                                     role4 = (Subject)it364.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("ENGLISH LANGUAGE")  && role4.getArmClass().startsWith("SS2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</td>
                       </tr>
                     </table>
  </td>

            </tr>


                </table></html:form></div>


<div id="Chemistry2" style="DISPLAY:none"> 
			<html:form action ="specifyquestions18.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub18();">						 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it8.hasNext(); ){    
                                    
                                     Lessons lessonsTO3 = (Lessons)it8.next();
                                    if (lessonsTO3.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO3);
                                            String st = lessonsTO3.getLessonTitle();
                                            String id = lessonsTO3.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub18();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
                          
                             		  
								<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it365.hasNext(); ){    
                                     role4 = (Subject)it365.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("CHEMISTRY")  && role4.getArmClass().startsWith("SS2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</td>
                       </tr>
                     </table>
  </td>

          </tr>
                </table></html:form></div>

<div id="Physics2" style="DISPLAY:none"> 
			<html:form action ="specifyquestions19.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub19();">						 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />
 

                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it11.hasNext(); ){    
                                    
                                     Lessons lessonsTO4 = (Lessons)it11.next();
                                    if (lessonsTO4.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO4);
                                            String st = lessonsTO4.getLessonTitle();
                                            String id = lessonsTO4.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                      <td align="left"><a href="javascript:copySub19();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>


<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it366.hasNext(); ){    
                                     role4 = (Subject)it366.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("PHYSICS")  && role4.getArmClass().startsWith("SS2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>



</td>
                       </tr>
                     </table>
  </td>

    
        </tr>


                </table></html:form></div>
<div id="Biology2" style="DISPLAY:none"> 
			<html:form action ="specifyquestions20.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub20();">						 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it14.hasNext(); ){    
                                    
                                     Lessons lessonsTO5 = (Lessons)it14.next();
                                    if (lessonsTO5.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO5);
                                            String st = lessonsTO5.getLessonTitle();
                                            String id = lessonsTO5.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub20();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
						
<tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it367.hasNext(); ){    
                                     role4 = (Subject)it367.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("BIOLOGY")  && role4.getArmClass().startsWith("SS2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</td>
                       </tr>
                     </table>
  </td>

   </tr>
                  </table></html:form></div>

<div id="Geography2" style="DISPLAY:none"> 
			<html:form action ="specifyquestions21.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub21();">						 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it17.hasNext(); ){    
                                    
                                     Lessons lessonsTO6 = (Lessons)it17.next();
                                    if (lessonsTO6.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO6);
                                            String st = lessonsTO6.getLessonTitle();
                                            String id = lessonsTO6.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub21();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it368.hasNext(); ){    
                                     role4 = (Subject)it368.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("GEOGRAPHY")  && role4.getArmClass().startsWith("SS2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</td>
                       </tr>
                     </table>
  </td>

   
        </tr>



                </table></html:form></div>
<div id="History2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions22.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub22();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it20.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it20.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub22();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it369.hasNext(); ){    
                                     role4 = (Subject)it369.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("HISTORY")  && role4.getArmClass().startsWith("SS2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>


</td>
                       </tr>
                     </table>
  </td>

           </tr>

                </table></html:form></div>


<div id="Computer2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions23.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub23();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it44.hasNext(); ){    
                                    
                                     Lessons lessonsTO31 = (Lessons)it44.next();
                                    if (lessonsTO31.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub23();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it371.hasNext(); ){    
                                     role4 = (Subject)it371.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("COMPUTER STUDIES")  && role4.getArmClass().startsWith("SS2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>


</td>
                       </tr>
                     </table>
  </td>

   </tr>



                </table></html:form></div>


<div id="Economics2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions24.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub24();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it23.hasNext(); ){    
                                    
                                     Lessons lessonsTO8 = (Lessons)it23.next();
                                    if (lessonsTO8.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO8);
                                            String st = lessonsTO8.getLessonTitle();
                                            String id = lessonsTO8.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub24();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it372.hasNext(); ){    
                                     role4 = (Subject)it372.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("ECONOMICS")  && role4.getArmClass().startsWith("SS2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</td>
                       </tr>
                     </table>
  </td>

           </tr>

                </table></html:form></div>

<div id="Commerce2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions25.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub25();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it26.hasNext(); ){    
                                    
                                     Lessons lessonsTO9 = (Lessons)it26.next();
                                    if (lessonsTO9.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO9);
                                            String st = lessonsTO9.getLessonTitle();
                                            String id = lessonsTO9.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub25();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it373.hasNext(); ){    
                                     role4 = (Subject)it373.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("COMMERCE")  && role4.getArmClass().startsWith("SS2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>


</td>
                       </tr>
                     </table>
  </td>

   
        </tr>

                </table></html:form></div>


<div id="Government2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions26.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub26();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it29.hasNext(); ){    
                                    
                                     Lessons lessonsTO13 = (Lessons)it29.next();
                                    if (lessonsTO13.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO13);
                                            String st = lessonsTO13.getLessonTitle();
                                            String id = lessonsTO13.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub221();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it374.hasNext(); ){    
                                     role4 = (Subject)it374.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("GOVERNMENT")  && role4.getArmClass().startsWith("SS2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>
</td>
                       </tr>
                     </table>
  </td>

            </tr>



                </table></html:form></div>
<div id="Account2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions27.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub27();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it32.hasNext(); ){    
                                    
                                     Lessons lessonsTO13 = (Lessons)it32.next();
                                    if (lessonsTO13.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO13);
                                            String st = lessonsTO13.getLessonTitle();
                                            String id = lessonsTO13.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub27();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it375.hasNext(); ){    
                                     role4 = (Subject)it375.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("ACCOUNTING")  && role4.getArmClass().startsWith("SS2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</td>
                       </tr>
                     </table>
  </td>

   
        </tr>
                </table></html:form></div>


  <div id="Agriculture2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions28.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub28();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it35.hasNext(); ){    
                                    
                                     Lessons lessonsTO31 = (Lessons)it35.next();
                                    if (lessonsTO31.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub28();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it376.hasNext(); ){    
                                     role4 = (Subject)it376.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("AGRICULTURE")  && role4.getArmClass().startsWith("SS2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</td>
                       </tr>
                     </table>
  </td>

            </tr>
                </table></html:form></div>

<div id="Literature2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions29.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub29();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it38.hasNext(); ){    
                                    
                                     Lessons lessonsTO31 = (Lessons)it38.next();
                                    if (lessonsTO31.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub29();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it377.hasNext(); ){    
                                     role4 = (Subject)it377.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("LITERATURE")  && role4.getArmClass().startsWith("SS2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</td>
                       </tr>
                     </table>
  </td>

   

        </tr>
                </table></html:form></div>

<div id="Civic2" style="DISPLAY:none"> 
		<html:form action ="specifyquestions30.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub30();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it41.hasNext(); ){    
                                    
                                     Lessons lessonsTO31 = (Lessons)it41.next();
                                    if (lessonsTO31.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub30();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it378.hasNext(); ){    
                                     role4 = (Subject)it378.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("CIVIC EDUCATION")  && role4.getArmClass().startsWith("SS2")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>

</td>
                       </tr>
                     </table>
  </td>

           </tr>


        


                </table></html:form></div>


<div id="Mathematics3" style="DISPLAY:none"> 
									    
<html:form action ="specifyquestions31.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub31();">
											  <table width="100%" style="border-style:dotted; "> 
                    <tr><td colspan="3"><br/><h2><font color="blue">All Simulated Practice Past </font><font color="red">Questions on Mathematics</font> <font color="blue">in OES For O'Level</font>: <font color="red">Check Through</font>
</h2>    <h2><font color="red">  </font></h2>
                    </td></tr>
 
                                    
                   <tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                     <td width="127"><div align="left">Select A Topic </div></td>
                                     <td width="268" align="left"><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it3.hasNext(); ){    
                                    
                                    Lessons lessonsEquationTO11 = (Lessons)it3.next();
                                    if (lessonsEquationTO11.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsEquationTO11);
                                            String st = lessonsEquationTO11.getLessonTitle();
                                            String id = lessonsEquationTO11.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                     </html:select></td>
                                      <td width="391" align="left"><a href="javascript:copySub31();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
  </tr>


                   <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it379.hasNext(); ){    
                                     role4 = (Subject)it379.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("MATHEMATICS")  && role4.getArmClass().startsWith("SS3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                                </table>
                            </div>   </div>


</td>
                       </tr>
                     </table>
  </td>

            </tr>


                </table></html:form></div>

                
  

  <div id="English3" style="DISPLAY:none"> 
<html:form action ="specifyquestions32.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub32();">

											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it6.hasNext(); ){    
                                    
                                    Lessons lessons2 = (Lessons)it6.next();
                                    if (lessons2.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessons2 );
                                            String st = lessons2.getLessonTitle();
                                            String id = lessons2.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub32();" >
		 			        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

<tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it381.hasNext(); ){    
                                     role4 = (Subject)it381.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("ENGLISH LANGUAGE")  && role4.getArmClass().startsWith("SS3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                               </table>
                            </div>   </div>
                   </td>  </tr>
                     </table>
  </td>

           </tr>

                </table></html:form></div>



<div id="Chemistry3" style="DISPLAY:none"> 
			<html:form action ="specifyquestions33.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub33();">						 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it9.hasNext(); ){    
                                    
                                     Lessons lessonsTO3 = (Lessons)it9.next();
                                    if (lessonsTO3.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO3);
                                            String st = lessonsTO3.getLessonTitle();
                                            String id = lessonsTO3.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub33();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
                          
                             		  
								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3">  <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it382.hasNext(); ){    
                                     role4 = (Subject)it382.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("CHEMISTRY")  && role4.getArmClass().startsWith("SS3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                               </table>
                            </div>   </div>
</td>
                       </tr>
                     </table>
  </td>

            </tr>                </table></html:form></div>





<div id="Physics3" style="DISPLAY:none"> 
			<html:form action ="specifyquestions34.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub34();">						 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />
 

                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it12.hasNext(); ){    
                                    
                                     Lessons lessonsTO4 = (Lessons)it12.next();
                                    if (lessonsTO4.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO4);
                                            String st = lessonsTO4.getLessonTitle();
                                            String id = lessonsTO4.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                      <td align="left"><a href="javascript:copySub34();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>


	  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it383.hasNext(); ){    
                                     role4 = (Subject)it383.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("PHYSICS")  && role4.getArmClass().startsWith("SS3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                               </table>
                            </div>   </div>


</td>
                       </tr>
                     </table>
  </td>

          </tr>         



                </table></html:form></div>


<div id="Biology3" style="DISPLAY:none"> 
			<html:form action ="specifyquestions35.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub35();">						 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it15.hasNext(); ){    
                                    
                                     Lessons lessonsTO5 = (Lessons)it15.next();
                                    if (lessonsTO5.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO5);
                                            String st = lessonsTO5.getLessonTitle();
                                            String id = lessonsTO5.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub35();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  
								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>

								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it384.hasNext(); ){    
                                     role4 = (Subject)it384.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("BIOLOGY")  && role4.getArmClass().startsWith("SS3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                               </table>
                            </div>   </div></td>
                       </tr>
                     </table>
  </td>

           </tr>  

	
                  </table></html:form></div>


<div id="Geography3" style="DISPLAY:none"> 
			<html:form action ="specifyquestions36.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub36();">						 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it18.hasNext(); ){    
                                    
                                     Lessons lessonsTO6 = (Lessons)it18.next();
                                    if (lessonsTO6.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO6);
                                            String st = lessonsTO6.getLessonTitle();
                                            String id = lessonsTO6.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub36();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>


								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it385.hasNext(); ){    
                                     role4 = (Subject)it385.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("GEOGRAPHY")  && role4.getArmClass().startsWith("SS3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                               </table>
                            </div>   </div>
</td>
                       </tr>
                     </table>
  </td>

    
        </tr>   

                </table></html:form></div>


<div id="History3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions37.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub37();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it21.hasNext(); ){    
                                    
                                     Lessons lessonsTO7 = (Lessons)it21.next();
                                    if (lessonsTO7.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO7);
                                            String st = lessonsTO7.getLessonTitle();
                                            String id = lessonsTO7.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub37();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

 <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it386.hasNext(); ){    
                                     role4 = (Subject)it386.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("HISTORY")  && role4.getArmClass().startsWith("SS3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                               </table>
                            </div>   </div>
</td>
                       </tr>
                     </table>
  </td>

            </tr>   

                </table></html:form></div>


<div id="Computer3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions38.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub38();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it45.hasNext(); ){    
                                    
                                     Lessons lessonsTO31 = (Lessons)it45.next();
                                    if (lessonsTO31.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub38();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it387.hasNext(); ){    
                                     role4 = (Subject)it387.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("COMPUTER STUDIES")  && role4.getArmClass().startsWith("SS3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                               </table>
                            </div>   </div></td>
                       </tr>
                     </table>
  </td>

   
        </tr>   

                </table></html:form></div>


<div id="Economics3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions39.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub39();">							 
							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it24.hasNext(); ){    
                                    
                                     Lessons lessonsTO8 = (Lessons)it24.next();
                                    if (lessonsTO8.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO8);
                                            String st = lessonsTO8.getLessonTitle();
                                            String id = lessonsTO8.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub39();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it388.hasNext(); ){    
                                     role4 = (Subject)it388.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("ECONOMICS")  && role4.getArmClass().startsWith("SS3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                               </table>
                            </div>   </div></td>
                       </tr>
                     </table>
  </td>

           </tr>   
                </table></html:form></div>

<div id="Commerce3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions40.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub40();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it27.hasNext(); ){    
                                    
                                     Lessons lessonsTO9 = (Lessons)it27.next();
                                    if (lessonsTO9.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO9);
                                            String st = lessonsTO9.getLessonTitle();
                                            String id = lessonsTO9.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub40();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it389.hasNext(); ){    
                                     role4 = (Subject)it389.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("COMMERCE")  && role4.getArmClass().startsWith("SS3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                               </table>
                            </div>   </div></td>
                       </tr>
                     </table>
  </td>

          </tr>   
                </table></html:form></div>

<div id="Government3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions41.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub41();">						 <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
          <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it30.hasNext(); ){    
                                    
                                     Lessons lessonsTO13 = (Lessons)it30.next();
                                    if (lessonsTO13.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO13);
                                            String st = lessonsTO13.getLessonTitle();
                                            String id = lessonsTO13.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub41();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it391.hasNext(); ){    
                                     role4 = (Subject)it391.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("GOVERNMENT")  && role4.getArmClass().startsWith("SS3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                               </table>
                            </div>   </div></td>
                       </tr>
                     </table>
  </td>

           </tr>   


                </table></html:form></div>


<div id="Account3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions42.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub42();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it33.hasNext(); ){    
                                    
                                     Lessons lessonsTO13 = (Lessons)it33.next();
                                    if (lessonsTO13.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO13);
                                            String st = lessonsTO13.getLessonTitle();
                                            String id = lessonsTO13.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub42();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>


								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it392.hasNext(); ){    
                                     role4 = (Subject)it392.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("ACCOUNTING")  && role4.getArmClass().startsWith("SS3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                               </table>
                            </div>   </div></td>
                       </tr>
                     </table>
  </td>
</tr></table></html:form></div>

  
<div id="Agriculture3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions43.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub43();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it36.hasNext(); ){    
                                    
                                     Lessons lessonsTO31 = (Lessons)it36.next();
                                    if (lessonsTO31.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub43();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it393.hasNext(); ){    
                                     role4 = (Subject)it393.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("AGRICULTURE")  && role4.getArmClass().startsWith("SS3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                               </table>
                            </div>   </div></td>
                       </tr>
                     </table>
  </td>

           </tr>   
                </table></html:form></div>                      

<div id="Literature3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions44.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub44();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />

 
                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% for (; it39.hasNext(); ){    
                                    
                                     Lessons lessonsTO31 = (Lessons)it39.next();
                                    if (lessonsTO31.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub44();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>
								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it394.hasNext(); ){    
                                     role4 = (Subject)it394.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("LITERATURE")  && role4.getArmClass().startsWith("SS3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                               </table>
                            </div>   </div></td>
                       </tr>
                     </table>
  </td>

           </tr>   
                </table></html:form></div>


<div id="Civic3" style="DISPLAY:none"> 
		<html:form action ="specifyquestions45.do" method ="Post" enctype="multipart/form-data" onsubmit="return copySub45();">							 
											  <table width="100%" style="border-style:dotted; ">
<tr><html:hidden property="section" value="O'level" styleId="section" />
                   <html:hidden property="umesubject"  styleId="umesubject2" />
                   <html:hidden property="umeyear"  styleId="umeyear" value="" />


                                    <td><div align="right">Select A Topic </div></td>
                                    <td><html:select styleClass="teamNoticeBox" property ="queryType" styleId="queryType" style="word-wrap:break-word;width:100%;">
                                  <% try { for (; it42.hasNext(); ){    
                                    
                                     Lessons lessonsTO31 = (Lessons)it42.next();
                                    if (lessonsTO31.getTheQuestionFk().size() != 0){
                                    session1.setAttribute("equation11", lessonsTO31);
                                            String st = lessonsTO31.getLessonTitle();
                                            String id = lessonsTO31.getId().toString();
 
                                    %>
                                              
                                                  <html:option value="<%=id%>"><%=st%></html:option>
                                              <%}}}catch(Exception e){}%>                                                         
                                             </html:select></td>
                                     <td align="left"><a href="javascript:copySub45();" >
					        <img src="<%= request.getContextPath() %>/images/search.gif"  /></a></td>
                                  </tr>

								  <tr>
                     <td colspan="3">&nbsp;</td> 
                   </tr>
  <tr><td colspan="3"> <div class="body">

                                   <h3 align="center" style="text-transform: uppercase;" ><u>  <%=term %> 
                <%=sessionyear %> ACADEMIC CLASSWORK<br/></u></h3>
                
                           <div class="table-responsive">
                                <table class="table table-hover dashboard-task-infos">
                                    <thead>
                                        <tr>

                                            <th class=" "><strong>WEEK</strong></th>
                                           <th class=" ">TOPIC CODE</th>
 
                                           <th class=" ">TOPIC (CLICK TO VIEW LECTURE)</th>
 </tr>
                                        </thead>
                                    <tbody>
                        
<%                                 for(; it395.hasNext(); ){    
                                     role4 = (Subject)it395.next();

                                    if (null != role4.getTerm() && null != role4.getArmClass()){
                                      if(role4.getTerm().startsWith(term) && role4.getSubjectName().startsWith("CIVIC EDUCATION")  && role4.getArmClass().startsWith("SS3")){
                                    %> 
                                        <tr>

                                            <td class=" "><strong><%=role4.getWeek() %></strong></td>
                                           <td class=" "><%=role4.getSubjectName() %></td>

                                           <td class=" "><%=role4.getSubjectCode() %></td>
 
                                           <td class=" "><a href="addshowlectureaction.do?code=<%=role4.getSubjectCode() %>&topic=<%=role4.getTopic() %>"><%=role4.getTopic() %></td>
                                           </tr>
 <%}}}
%> 

                                        </tbody>
                               </table>
                            </div>   </div></td>
                       </tr>
                     </table>
  </td>

    

        </tr>   
                </table></html:form></div>








 

</div> 

                   
                        </div>
                    </div>    <!-- #END# body div -->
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



  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>
</html>





<script type="text/JavaScript">  
 
  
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

 
  
function hide(id)  
{  
          document.getElementById(id).style.display = 'none';  

  
}  

function showDiv1(){

var subj = document.getElementById('umesubject').value;

if(subj == 'Mathematics'){

show(subj);hide('English');hide('Literature');hide('Chemistry');hide('Physics');hide('Biology');hide('Quantitative Aptitude');



}

if(subj == 'English'){

show(subj);hide('Mathematics');hide('Chemistry');hide('Physics');hide('Biology');hide('Quantitative Aptitude');

}

if(subj == 'Chemistry'){

show(subj);hide('English');hide('Mathematics');hide('Physics');hide('Biology');hide('Quantitative Aptitude');
}

if(subj == 'Physics'){

show(subj);hide('English');hide('Chemistry');hide('Mathematics');hide('Biology');hide('Quantitative Aptitude');

}

if(subj == 'Biology'){

show(subj);hide('English');hide('Chemistry');hide('Physics');hide('Mathematics');hide('Quantitative Aptitude');
}

if(subj == 'Quantitative Aptitude'){

show(subj);hide('English');hide('Chemistry');hide('Physics');hide('Biology');hide('Mathematics');
}



}


function showClass1(){


var subj = document.getElementById('umesubject1').value;

if(subj == 'Mathematics1'){
show(subj);hide('English1');hide('Chemistry1');hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Geography1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Geography2');hide('Literature2');hide('Agriculture2');hide('Mathematics3');hide('Civic2');hide('Computer2');hide('Government2');
hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Geography3');hide('Agriculture3'); hide('Civic3');hide('Computer3');hide('Government3');
}

if(subj == 'English1'){
show(subj);hide('Mathematics1');hide('Chemistry1');hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Geography2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Geography3');hide('Agriculture3'); hide('Civic3');hide('Computer3');hide('Government3');
}

if(subj == 'Chemistry1'){

show(subj);hide('Mathematics1');hide('English1');hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Geography3');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Geography3');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3'); hide('Civic3');hide('Computer3');hide('Government3');
}

if(subj == 'Physics1'){
show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Geography1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Geography2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Geography3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');
}

if(subj == 'Biology1'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Geography1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Geography2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Geography3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');
}

if(subj == 'Economics1'){
show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Geography1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Geography2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Geography3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');
}

if(subj == 'Commerce1'){
show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('History1');hide('Literature1');hide('Geography1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Literature2');hide('Civic2');hide('Geography2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Government2');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Literature3');hide('Civic3');hide('Geography3');hide('Computer3');hide('Government3');
}
if(subj == 'History1'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');hide('Government3');

}
if(subj == 'Geography1'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Literature2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Literature3');hide('Civic3');hide('Computer3');hide('Government3');

}
if(subj == 'Literature1'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Geography1');hide('History1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Geography2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Geography3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');

}

if(subj == 'Agriculture1'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Geography1');hide('Literature1');hide('History1');hide('Civic1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Geography2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Geography3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');

}
if(subj == 'Civic1'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Geography1');hide('Economics1');hide('Commerce1');hide('History1');hide('Agriculture1');hide('Literature1');hide('Computer1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Geography2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Geography3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');

}

if(subj == 'Computer1'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Geography1');hide('Economics1');hide('Commerce1');hide('Literature1');hide('History1');hide('Civic1');hide('Agriculture1');hide('Government1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Geography2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Geography3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');

}

if(subj == 'Government1'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Geography1');hide('Economics1');hide('Commerce1');hide('Literature1');hide('History1');hide('Civic1');hide('Agriculture1');hide('Computer1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Geography2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Geography3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');

}

  }

function showClass2(){


var subj = document.getElementById('umesubject4').value;

if(subj == 'Mathematics2'){

show(subj);hide('English1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics1');hide('English2');hide('Chemistry2');hide('Government1');

hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Government2');

hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');hide('Government3');

}

if(subj == 'English2'){

show(subj);hide('Mathematics1');hide('Chemistry1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English1');hide('Chemistry2');hide('Government1');

hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('Government2');hide('Government3');

hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
}

if(subj == 'Chemistry2'){

show(subj);hide('Mathematics1');hide('English1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Government1');
hide('Government2');
hide('Government3');
hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry1');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
}

if(subj == 'Physics2'){

show(subj);hide('Mathematics1');hide('English1');hide('Government1');
hide('Government2');
hide('Government3');
hide('Chemistry1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics1');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
}

if(subj == 'Biology2'){

show(subj);hide('Mathematics1');hide('English1');hide('Government1');
hide('Government2');
hide('Government3');
hide('Chemistry1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology1');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
}

if(subj == 'Economics2'){

show(subj);hide('Mathematics1');hide('English1');hide('Government1');
hide('Government2');
hide('Government3');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics1');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
}

if(subj == 'Commerce2'){

show(subj);hide('Mathematics1');hide('English1');hide('Government1');
hide('Government2');
hide('Government3');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce1');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
}
if(subj == 'History2'){

show(subj);hide('Mathematics1');hide('English1');hide('Government1');
hide('Government2');
hide('Government3');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Literature1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History1');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');

}
if(subj == 'Geography2'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Geography1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('Literature2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography1');hide('Civic2');hide('Computer2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('Geography3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
hide('Government1');
hide('Government2');
hide('Government3');
}

if(subj == 'Literature2'){

show(subj);hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Agriculture1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature1');hide('Agriculture2');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
hide('Government1');
hide('Government2');
hide('Government3');
}

if(subj == 'Agriculture2'){

show(subj);hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Literature1');hide('History1');hide('Geography1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture1');hide('Geography2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
hide('Government1');
hide('Government2');
hide('Government3');
}

if(subj == 'Civic2'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Geography1');hide('Commerce1');hide('History1');hide('Agriculture1');hide('Literature1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Geography2');hide('Civic1');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Geography3');hide('Civic3');hide('Computer3');
hide('Government1');
hide('Government2');
hide('Government3');
}

if(subj == 'Computer2'){

show(subj);hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Geography1');hide('Literature1');hide('History1');hide('Civic1');hide('Agriculture1');hide('Mathematics2');hide('English2');hide('Chemistry2');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Geography2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer1');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Geography3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');
hide('Government1');
hide('Government2');
hide('Government3');
}

if(subj == 'Government2'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Geography1');hide('Economics1');hide('Commerce1');hide('Literature1');hide('History1');hide('Civic1');hide('Agriculture1');hide('Computer1');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Geography2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Government1');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Geography3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');hide('Government3');

}


  }

function showClass3(){


var subj = document.getElementById('umesubject3').value;


if(subj == 'Mathematics3'){

show(subj);hide('English1');hide('Chemistry1');hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Mathematics1');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');
hide('Mathematics2');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');
}

if(subj == 'English3'){

show(subj);hide('Mathematics1');hide('Chemistry1');hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Mathematics2');hide('English1');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');
hide('Mathematics3');hide('English2');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');
}

if(subj == 'Chemistry3'){

show(subj);hide('Mathematics1');hide('English1');
hide('Physics1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry1');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry2');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');
}

if(subj == 'Physics3'){

show(subj);hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Physics1');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics2');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');
}

if(subj == 'Biology3'){

show(subj);hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Physics2');hide('Biology1');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology2');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');
}

if(subj == 'Economics3'){

show(subj);hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Commerce1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Physics2');hide('Biology2');hide('Economics1');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics2');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');
}

if(subj == 'Commerce3'){

show(subj);hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('History1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce1');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce2');hide('History3');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');
}

if(subj == 'History3'){

show(subj);hide('Mathematics1');hide('English1');
hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('Literature1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History1');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');hide('Mathematics3');hide('English3');hide('Chemistry3');
hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History2');hide('Literature3');hide('Agriculture3');hide('Civic3');hide('Computer3');

}

if(subj == 'Literature3'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature1');hide('Agriculture3');hide('Civic3');hide('Computer3');

}

if(subj == 'Agriculture3'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Civic1');hide('Computer1');hide('Commerce1');hide('Literature1');hide('History1');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture1');hide('Civic3');hide('Computer3');

}

if(subj == 'Civic3'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Commerce1');hide('History1');hide('Agriculture1');hide('Civic1');hide('Computer1');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature1');hide('Agriculture3');hide('Literature3');hide('Computer3');

}
 
if(subj == 'Computer3'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Civic1');hide('Computer1');hide('Commerce1');hide('Literature1');hide('History1');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Government3');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture1');hide('Civic3');hide('Agriculture3');

}
if(subj == 'Government3'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Civic1');hide('Computer1');hide('Commerce1');hide('Literature1');hide('History1');hide('Geography1');hide('Geography2');hide('Geography3');hide('Government1');hide('Government2');hide('Computer3');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture1');hide('Civic3');hide('Agriculture3');

}

if(subj == 'Geography3'){

show(subj);hide('Mathematics1');hide('English1');hide('Chemistry1');hide('Biology1');hide('Physics1');hide('Economics1');hide('Civic1');hide('Computer1');hide('Commerce1');hide('Literature1');hide('History1');hide('Geography1');hide('Geography2');hide('Government3');hide('Government1');hide('Government2');hide('Computer3');
hide('Mathematics2');hide('English2');hide('Chemistry2');hide('Physics2');hide('Biology2');hide('Economics2');hide('Commerce2');hide('History2');hide('Literature2');hide('Agriculture2');hide('Civic2');hide('Computer2');
hide('Mathematics3');hide('English3');hide('Chemistry3');hide('Physics3');hide('Biology3');hide('Economics3');hide('Commerce3');hide('History3');hide('Literature3');hide('Agriculture1');hide('Civic3');hide('Agriculture3');

}

  }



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

</c:if>