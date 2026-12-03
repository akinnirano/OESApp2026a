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
<%@ page  import="org.jfree.data.general.*, java.util.List" %>


<c:if test="${empty pk.lastName}">
    <c:redirect url="gview.do" />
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

 Iterator it = null;
 Iterator it2 = null;

  Collection areaall = report22.getAllCommentOnLessons("OES-");
  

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
%>
 
<% 
String multiAnswer, answerReal, answerRealValue, answer = "";

  Collection question= new ArrayList();
int colc=0;
question = (Collection)request.getSession().getAttribute("question");

if(null != question){
colc = question.size();

}

String hometype = (String)request.getSession().getAttribute("hometype");

 Question questionTO90 = new Question();
if (null != question){
        Iterator it90 = question.iterator();
          for (; it90.hasNext(); ){  
          questionTO90 = (Question)it90.next();
}
}
%> 
<head>
<meta http-equiv="content-type" content="text/html; charset=utf-8">

<title>Simulated Exams </title>

<link href="<%= request.getContextPath() %>/common/default.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/common/jquery.countdownTimer.css" />
<script type="text/javascript" src="<%= request.getContextPath() %>/common/jquery-2.0.3.js"></script>
<script src="<%= request.getContextPath() %>/common/countdown.js" language="javascript" type="text/javascript"></script>
<script type="text/javascript" src="<%= request.getContextPath() %>/common/jquery.countdownTimer.js"></script>
<style type="text/css" media="print">body { visibility: hidden; display: none }</style>
<script>
function validateFormOnSubmit(theForm) {
document.forms[0].action = "checkkindofquestion.do?method=execute"
document.forms[0].submit();
  return true;
} 
</script>




<script type="text/javascript" language="javascript">
    
setTimeout("document.forms[0].submit();",3600*1000);
</script>
<script type="text/javascript">
var dExamBegan=new Date();
function clock()
{
dNow=new Date();
c=document.getElementById("timecount");
iDuration=Math.floor((dNow-dExamBegan));
dDisplay = new Date(iDuration);
szMM=String(dDisplay.getMinutes());if(szMM.length<2)szMM="0"+szMM;
szSS=String(dDisplay.getSeconds());if(szSS.length<2)szSS="0"+szSS;
c.innerHTML=szMM+":"+szSS;
setTimeout("clock()",1000);
}
</script>
<script language="javascript" type="text/javascript">

today  = new Date();
todayEpoch  = today.getTime();

target = new Date("28 February, 2005"); 
targetEpoch = target.getTime();

daysLeft = Math.floor(((todayEpoch) / (60*60*24)) / 1000);
</script>

<style type="text/css">
<!--
.style1 {
	color: #FF0000;
	font-family: "Comic Sans MS";
}
.style5 {	font-family: "Comic Sans MS";
	color: #009933;
}
.style6 {
	font-family: "Comic Sans MS";
	font-weight: bold;
}
.style7 {font-family: "Comic Sans MS"}
.style12 {
	color: #003300
}
-->
</style>
<style type="text/css">
<!--
 .timeClass {
  font-family:arial,verdana,helvetica,sans-serif;
  font-weight:normal;
  font-size:10pt;
  }
-->
</style>


	<link href="/common/jquery-ui-1.11.4.custom/jquery-ui.css" rel="stylesheet">

<script src="/common/jquery-ui-1.11.4.custom/jquery-ui.js"></script>

  <script>
  $(function() {
    $( "#accordion" ).accordion();
  });

$( "#dialog-link, #icons li" ).hover(
	function() {
		$( this ).addClass( "ui-state-hover" );
	},
	function() {
		$( this ).removeClass( "ui-state-hover" );
	}
);
  </script>

<link href="/common/jquery-ui-1.11.4.custom/jquery-ui.css" rel="stylesheet">
	<style>
	.demoHeaders {
		margin-top: 2em;
	}
	#dialog-link {
		padding: .4em 1em .4em 20px;
		text-decoration: none;
		position: relative;
	}
	#dialog-link span.ui-icon {
		margin: 0 5px 0 0;
		position: absolute;
		left: .2em;
		top: 50%;
		margin-top: -8px;
	}
	#icons {
		margin: 0;
		padding: 0;
	}
	#icons li {
		margin: 2px;
		position: relative;
		padding: 4px 0;
		cursor: pointer;
		float: left;
		list-style: none;
	}
	#icons span.ui-icon {
		float: left;
		margin: 0 4px;
	}
	.fakewindowcontain .ui-widget-overlay {
		position: absolute;
	}
	select {
		width: 200px;
	}
	</style>


<script>

                                $(function(){
                                      var total = document.getElementById('totaltime').value;
                                     var hour = 0, remainder="0";
                                       if (total >= 60){
                                           hour = total/60;
                                           remainder = (total % 60);
                                             if (remainder > 10){
                                               remainder = remainder -4
                                          
                                            }
                                           }
                                             if (total < 60){
                                                remainder = total;
                                               if (remainder > 10){
                                               remainder = remainder -4
                                          
                                                }
                                              }
                                    $('#hms_timer').countdowntimer({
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
                                     alert("Your time is up! The questions you have ticked will be marked and submitted. You also have a schoolarship/award awaiting you provided you can get 20000pts this term. 1 mark gives 5pts. Practise more to increase your scores in all the subjects in any module you are taking to grow your points. Thank you.");

                                     document.forms[0].action = "checkkindofquestion.do?method=execute"
                                     document.forms[0].submit();

                                     return true;                             
                                   }
                                alert("Don't Click Back or Close window before completion. You also have a schoolarship/award awaiting you provided you can get 20000pts this term. 1 mark gives 5pts.");
                        

                                });
           
                              

                            </script>


</head>
<body>
 <c:if test="${empty pk.lastName}">
    <c:redirect url="register" />
  </c:if>

<c:if test="${!empty pk.lastName}">

<c:if test="${empty question}">
<% 
    if (hometype.equals("uee")){  %>
    <c:redirect url="rhome.do" />

<% } %>
<% 
    if (hometype.equals("utme")){  %>
    <c:redirect url="rutmehome.do" />

<% } %>
<% 
    if (hometype.equals("jss")){  %>
    <c:redirect url="rjsshome.do" />

<% } %>
<% 
    if (hometype.equals("ube")){  %>
    <c:redirect url="rubehome.do" />

<% } %>
<% 
    if (hometype.equals("olevel")){  %>
    <c:redirect url="rolevelhome.do" />

<% } %>
<% 
    if (hometype.equals("msc")){  %>
    <c:redirect url="rmhome" />

<% } %>
  </c:if>
<c:if test="${not empty question}">
 <div class="outer-container" align="center">

<div class="inner-container">


    <!-- div class="header"><div class="title">
		      <div class="slogan">
			    <div align="center">
			      <h3></h3>
			    </div>
        </div -->

	  </div>
		
	</div>
	<div align="left"><H2>Time Left:</H2> <span id="hms_timer"></span></div>
	<div align="right"><a href="out.do"> Logout</a>
<% UsersTO userDetail = (UsersTO)session1.getAttribute("pk"); if (userDetail.getPassportName() != null){%>
 <img src='<%= request.getContextPath() %>/images/<c:out value="${users.passportName}" />' height="100" width="100" />  
<%}else {%>
    <img src="<%= request.getContextPath() %>/images/defaultpic.jpg"  height="100" width="100"/>
<%}%>
</div>
<div class="main">		
 <div class="content">

			<div><h4 align="left"><span>Exams Simulation has started.</span></h4> <div>
			<div align="left"><html:form action="checkkindofquestion.do" method ="post">
          <div align="left"> <h3> Lesson Questions For <c:out value="${lesson.lessonTitle}" /></h3> </div>
		  
		  <div>Thank you for logging into this Interface. This section will help you to test your performance.<br/><br/> You need to answer the questions below. Ensure that after answering the questions, click the submit button for reveiw. </div>
<div><%               if (null != questionTO90.getUmeYear()){
    if (hometype.equals("olevel") && questionTO90.getUmeYear().equals("2012"))  {  %>
                    <%  if(questionTO90.getUmeSubject().equals("Mathematics")) {%> 
			<tr><td height ="20" colspan="5"><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/books/wascmaths2012-3.pdf">Theory Section For Mathematics 2012</a></td></tr>
			<%}%>

 <%  if(questionTO90.getUmeSubject().equals("English")) {%> 
			<tr><td height ="20" colspan="5"><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/books/englishtheory2012.pdf">Theory Section For English 2012</a></td></tr>
			<%}%>

 <%  if(questionTO90.getUmeSubject().equals("Government")) {%> 
			<tr><td height ="20" colspan="5"><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/books/GOVERNMENT2012.pdf">Theory Section For Government 2012</a></td></tr>
			<%}%>

 <%  if(questionTO90.getUmeSubject().equals("Physics")) {%> 
			<tr><td height ="20" colspan="5"><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/books/sscephysics2012-1.pdf">Theory Section For Physics 2012</a></td></tr>
			<%}%>

<%}}%> </div>

<div id="accordion">
 <% int i = 1 ;
   
         Random random = new Random();
        List results2 = new ArrayList();
        Iterator iRand = null;
        Collection col = (Collection)session1.getAttribute("question");
     // Collection col = question;

    iRand = col.iterator();
          if (col.size() > 70){
    for (int ip = 0; ip < 71; ip++)
     {
       QuestionTO questTO = (QuestionTO)iRand.next();
       results2.add(questTO);
     }

}else{
                  for (int ip = 0; ip < col.size(); ip++)
     {
      QuestionTO questTO = (QuestionTO)iRand.next();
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
    }

      int siQ =  col.size(); 

      


            if (null != col){
        Iterator it = col.iterator();%>
         <% for (; it.hasNext(); ){  
            QuestionTO questionTO = (QuestionTO)it.next();
            session1.setAttribute("question10", questionTO);
            %>
        
          
   <c:choose>
          <c:when test = "${question10.style == 'Radio'}" >
          <% answer ="answer" +i; %>
          <% answerReal ="answerReal" +i; 
          
            answerRealValue =(questionTO.getTheAnswerTO().getAnswer()).toString();
           %>

              <h3>Question <%=i%></h3>
 
   <div>
    <div><c:out value="${question10.instruction}" /><br/></div>
	<div><c:set var="testContent" value="${question10.pictureName}" /> <c:set var="teststring" value=".jpg" />
       <%
       
       String type = "";
       String tryThis = questionTO.getTheOptionAnswerFk().getOptionA();
       if (tryThis.endsWith(".jpg") || tryThis.endsWith(".gif")){
             type = "Graphic";
         session1.setAttribute("resultvalue", type);

        }
      if (!(tryThis.endsWith(".jpg") || tryThis.endsWith(".gif"))){
             type = "Ordinary";
         session1.setAttribute("resultvalue", type);

        }

       
      
      String type1 = "";
       String tryThis1 = questionTO.getTheOptionAnswerFk().getOptionB();
       if (tryThis1.endsWith(".jpg") || tryThis1.endsWith(".gif")){
             type1 = "Graphic";
      session1.setAttribute("resultvalue1", type1);
     }
     if (!(tryThis1.endsWith(".jpg") || tryThis1.endsWith(".gif"))){
             type1 = "Ordinary";
         session1.setAttribute("resultvalue1", type1);

        }


           String type2 = "";

       String tryThis2 = questionTO.getTheOptionAnswerFk().getOptionC();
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

 if ("" == questionTO.getTheOptionAnswerFk().getOptionD()){
       tryThis3 = questionTO.getTheOptionAnswerFk().getOptionD();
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
       if ("" == questionTO.getTheOptionAnswerFk().getOptionE()){
       tryThis4 = questionTO.getTheOptionAnswerFk().getOptionE();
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
  
  <c:if test="${!empty question10.pictureName}">
              <div><img src="<%= request.getContextPath() %>/images/<c:out value='${testContent}'/>" /></div>      
   </c:if>
<div><c:out value="${question10.question}" /></div>
&nbsp;&nbsp; 
   <c:if test="${!empty question10.questionPic}">
             <div><img src="<%= request.getContextPath() %>/images/<%=questionTO.getQuestionPic()%>" /></div>
  </c:if>
     <!-- div> <c:out value="${question10.question3}" /></div -->
	 <div><html:hidden property = "<%=answerReal%>" value="<%=answerRealValue %>"/></div>
 <div align="left"><input type="hidden" name="totaltime" id="totaltime" value="<%=siQ%>"/>
 <html:radio property="<%=answer%>"  value = "<%=questionTO.getTheOptionAnswerFk().getOptionA()%>" /><span>
<c:choose>
  <c:when test="${resultvalue == 'Graphic'}">
                <img src="<%= request.getContextPath() %>/images/<%=questionTO.getTheOptionAnswerFk().getOptionA()%>" />          

  </c:when>
  <c:when test="${resultvalue == 'Ordinary'}">


           <font color="blue"> <c:out value="${question10.theOptionAnswerFk.optionA}" /></font>
  </c:when>
   <c:otherwise></c:otherwise>
</c:choose></span></div>

<div align="left">
   <html:radio property="<%=answer%>" value = "<%=questionTO.getTheOptionAnswerFk().getOptionB()%>" />
         <span>	  
		  <c:choose>
  <c:when test="${resultvalue1  == 'Graphic'}">
                <img src="<%= request.getContextPath() %>/images/<%=questionTO.getTheOptionAnswerFk().getOptionB()%>" />          

  </c:when>
  <c:when test="${resultvalue1 == 'Ordinary'}">

           <font color="blue"> <c:out value="${question10.theOptionAnswerFk.optionB}" /></font>

  </c:when>
<c:otherwise></c:otherwise>
</c:choose></span> </div>
	
<div align="left">
     <html:radio property="<%=answer%>" value = "<%=questionTO.getTheOptionAnswerFk().getOptionC()%>" />
         <span>	  <c:choose>
  <c:when test="${resultvalue2 == 'Graphic'}">

                <img src="<%= request.getContextPath() %>/images/<%=questionTO.getTheOptionAnswerFk().getOptionC()%>" />          


  </c:when>
  <c:when test="${resultvalue2 == 'Ordinary'}">

           <font color="blue"> <c:out value="${question10.theOptionAnswerFk.optionC}" /></font>

  </c:when>
<c:otherwise></c:otherwise>

</c:choose>
</span> </div>
	
<div align="left">
     <html:radio property="<%=answer%>" value = "<%=questionTO.getTheOptionAnswerFk().getOptionD()%>" />
        <span>	  <c:choose>
  <c:when test="${resultvalue3 == 'Graphic'}">

                <img src="<%= request.getContextPath() %>/images/<%=questionTO.getTheOptionAnswerFk().getOptionD()%>" />          


  </c:when>
  <c:when test="${resultvalue3 == 'Ordinary'}">

           <font color="blue"> <c:out value="${question10.theOptionAnswerFk.optionD}" /></font>
              

  </c:when>
<c:otherwise></c:otherwise>

</c:choose></span>  </div>
	

  <div align="left">
     <html:radio property="<%=answer%>" value = "<%=questionTO.getTheOptionAnswerFk().getOptionE()%>"/>
          <span><c:choose>
  <c:when test="${resultvalue4 == 'Graphic'}">
                <img src="<%= request.getContextPath() %>/images/<%=questionTO.getTheOptionAnswerFk().getOptionE()%>" />          
       </c:when>
  <c:when test="${resultvalue4 == 'Ordinary'}"> 
           <font color="blue"> <c:out value="${question10.theOptionAnswerFk.optionE}" /></font>
               

  </c:when>
<c:otherwise></c:otherwise>
</c:choose></span>
</div>
		  
	   <%i =++i; %>

   </c:when>


 <c:when test = "${question10.style == 'fillinanswer'}" >
          <% answer ="answer" +i; %>
          <% answerReal ="answerReal" +i; 
          
            answerRealValue =(questionTO.getTheAnswerTO().getAnswer()).toString();
           %>

              <h3>Question <%=i%></h3>
 
   <div>
    <div><c:out value="${question10.instruction}" /><br/></div>
	<div><c:set var="testContent" value="${question10.pictureName}" /> <c:set var="teststring" value=".jpg" />
       <%
       
       String type = "";
       String tryThis = questionTO.getTheOptionAnswerFk().getOptionA();
       if (tryThis.endsWith(".jpg") || tryThis.endsWith(".gif")){
             type = "Graphic";
         session1.setAttribute("resultvalue", type);

        }
      if (!(tryThis.endsWith(".jpg") || tryThis.endsWith(".gif"))){
             type = "Ordinary";
         session1.setAttribute("resultvalue", type);

        }

       
      
      String type1 = "";
       String tryThis1 = questionTO.getTheOptionAnswerFk().getOptionB();
       if (tryThis1.endsWith(".jpg") || tryThis1.endsWith(".gif")){
             type1 = "Graphic";
      session1.setAttribute("resultvalue1", type1);
     }
     if (!(tryThis1.endsWith(".jpg") || tryThis1.endsWith(".gif"))){
             type1 = "Ordinary";
         session1.setAttribute("resultvalue1", type1);

        }


           String type2 = "";

       String tryThis2 = questionTO.getTheOptionAnswerFk().getOptionC();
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

 if ("" == questionTO.getTheOptionAnswerFk().getOptionD()){
       tryThis3 = questionTO.getTheOptionAnswerFk().getOptionD();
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
       if ("" == questionTO.getTheOptionAnswerFk().getOptionE()){
       tryThis4 = questionTO.getTheOptionAnswerFk().getOptionE();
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
  
  <c:if test="${!empty question10.pictureName}">
              <div><img src="<%= request.getContextPath() %>/images/<c:out value='${testContent}'/>" /></div>      
   </c:if>
<div><c:out value="${question10.question}" /></div>
&nbsp;&nbsp; 
   <c:if test="${!empty question10.questionPic}">
             <div><img src="<%= request.getContextPath() %>/images/<%=questionTO.getQuestionPic()%>" /></div>
  </c:if>
	 <div><html:hidden property = "<%=answerReal%>" value="<%=answerRealValue %>"/></div>
 <div align="left"><input type="hidden" name="totaltime" id="totaltime" value="<%=siQ%>"/>
 <html:textarea property="<%=answer%>"  /></div>
		  
	   <%i =++i; %>

   </c:when>

   
     <c:otherwise>  
	  <h3>Section <%= i%></h3>
      <%  multiAnswer ="multiAnswer" +i;  answerReal ="answerReal" +i; answerRealValue =(questionTO.getTheAnswerTO().getId()).toString();
	%>
        <div><c:out value="${question10.instruction}" /></div>
          <div><sup> <font color="blue"><%= i%></font></sup> <c:out value="${question10.question}" /></div>
    <div><c:out value="${question10.questionPic}" /></div>


     

    <div> <c:out value="${question10.question3}" /></div>

     <div><html:hidden property = "<%=answerReal%>" value="<%=answerRealValue %>"/></div>
    <div align="right"><html:multibox property="<%=multiAnswer%>" value = "<%=questionTO.getTheOptionAnswerFk().getOptionA()%>" /></div>     
	     <div><font color="blue"><c:out value="${question10.theOptionAnswerFk.optionA}" 
/></font></div>
    <div align="right">
                  <html:multibox property="<%=multiAnswer%>" value = "<%=questionTO.getTheOptionAnswerFk().getOptionB()%>" />
          </div>
		  <div><font color="blue"><c:out value="${question10.theOptionAnswerFk.optionB}" 
/></font></div>
      <div align="right">
                  <html:multibox property="<%=multiAnswer%>" value = "<%=questionTO.getTheOptionAnswerFk().getOptionC()%>" />
          </div><div><font color="blue"><c:out value="${question10.theOptionAnswerFk.optionC}" 
/></font></div>
      <div align="right">
                  <html:multibox property="<%=multiAnswer%>" value = "<%=questionTO.getTheOptionAnswerFk().getOptionD()%>" />
          </div>
		  <div><font color="blue"><c:out value="${question10.theOptionAnswerFk.optionD}" /> 
          </font> 
		  </div>
           <div align="right">
                  <html:multibox property="<%=multiAnswer%>" value = "<%=questionTO.getTheOptionAnswerFk().getOptionE()%>"/>
          </div>
		  </div>
          <div><font color="blue"><c:out value="${question10.theOptionAnswerFk.optionE}" /></font>
		  </div>
     
      
     <div><br/></div>
	
      <%i =++i;%>
       </c:otherwise> 
      </c:choose>
      
      <%}}%> 
 
   <H2>Time Left:</H2> <span id="hms_timer1"></span>
          <div align="center"><a href="javascript:validateFormOnSubmit(this);" >
					        <img src="<%= request.getContextPath() %>/images/endq.png"  width="150"/></a></div>
          
     
  </div>
  
 
 
</div>
</html:form>
</div>
</div>
 </div>
 </div>
 </div></div>
 </c:if>
</c:if>

  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</c:if>