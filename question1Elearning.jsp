<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="http://portals.apache.org/bridges/struts/tags-portlet-html" prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib uri="http://java.sun.com/jstl/functions" prefix="fn" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core"%> 
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, 
com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.FrameworkLoginLogic12, 
com.hremsoft.cgfns.ejb.entity.hosipital.nurse.question.*" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, java.util.ArrayList,
com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.FrameworkLoginLogic12, 
com.hremsoft.cgfns.ejb.entity.framework.users.*, java.util.StringTokenizer, java.lang.Object, java.util.*" %>

 <!DOCTYPE html>
  <html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
 <!--Import Google Icon Font-->
 <link href="http://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
 <!--Import materialize.css-->

 <!--Let browser know website is optimized for mobile-->
 <meta name="viewport" content="width=device-width, initial-scale=1.0"/>


<% 
  HttpSession session1 = request.getSession();
   FrameworkLoginLogic12 report = new FrameworkLoginLogic12();   
String multiAnswer, answerReal, answerRealValue, answer = "";

  Collection question= new ArrayList();
int colc=0;
question = (Collection)request.getSession().getAttribute("question");

if(null != question){
colc = question.size();

}

String hometype = (String)request.getSession().getAttribute("hometype");

 QuestionTO questionTO90 = new QuestionTO();
if (null != question){
        Iterator it90 = question.iterator();
          for (; it90.hasNext(); ){  
          questionTO90 = (QuestionTO)it90.next();
}
}
%> 

<title>Simulated Exams </title>

<!-- link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" / -->
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/html/common/jquery.countdownTimer.css" />
<script type="text/javascript" src="<%= request.getContextPath() %>/html/common/jquery-2.0.3.js"></script>
<script src="<%= request.getContextPath() %>/html/common/countdown.js" language="javascript" type="text/javascript"></script>
<script type="text/javascript" src="<%= request.getContextPath() %>/html/common/jquery.countdownTimer.js"></script>
<style type="text/css" media="print">body { visibility: hidden; display: none }</style>
<script>
function validateFormOnSubmit(theForm) {
document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/checkkindofquestion?method=execute"
document.forms[0].submit();
  return true;
} 
</script>




<script type="text/javascript" language="javascript">
    
setTimeout("document.forms[0].submit();",3600*1000);
</script>
<script src="<%= request.getContextPath() %>/html/portlet/hremsoftcgfns/Scripts/AC_RunActiveContent.js" type="text/javascript"></script>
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


	<link href="http://applications.oes.com.ng/flash/jquery-ui-1.11.4.custom/jquery-ui.css" rel="stylesheet">

  <!--  script src="http://applications.oes.com.ng/flash/jquery-ui-1.11.4.custom/external/jquery/jquery.js"></script -->
<script src="http://applications.oes.com.ng/flash/jquery-ui-1.11.4.custom/jquery-ui.js"></script>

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

<link href="http://applications.oes.com.ng/flash/jquery-ui.css" rel="stylesheet">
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

                                     document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/checkkindofquestion?method=execute"
                                     document.forms[0].submit();

                                     return true;                             
                                   }
                                alert("Don't Click Back or Close window before completion. You also have a schoolarship/award awaiting you provided you can get 20000pts this term. 1 mark gives 5pts.");
                        

                                });
           
                              

                            </script>


</head>
<body>
 <c:if test="${empty pk.lastName}">
    <c:redirect url="/newcgfnspostutme/portlet_action/newcgfnspostutme/register" />
  </c:if>

<c:if test="${!empty pk.lastName}">
<div style="position:absolute; z-index:-1;">
<object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=8,0,0,0" width="1350" height="700">
<param name="movie" value="http://applications.oes.com.ng/flash/backfinal4.swf" />
<param name="quality" value="high" />
<param name="wmode" value="transparent">
<embed src="http://applications.oes.com.ng/flash/backfinal4.swf" quality="high" type="application/x-shockwave-flash" width="1350" height="700" wmode="transparent" pluginspage="http://www.macromedia.com/go/getflashplayer" />
</object>
</div>
<table width="100%" border="0">
  
  <tr>
    <td colspan="3" align="right"><div align="right"><img src="http://applications.oes.com.ng/flash/gtlogo.png" /></div></td>
  </tr>
</table>
<c:if test="${empty question}">
<% 
    if (hometype.equals("uee")){  %>
    <c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/rhome" />

<% } %>
<% 
    if (hometype.equals("utme")){  %>
    <c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/rutmehome" />

<% } %>
<% 
    if (hometype.equals("jss")){  %>
    <c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/rjsshome" />

<% } %>
<% 
    if (hometype.equals("ube")){  %>
    <c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/rubehome" />

<% } %>
<% 
    if (hometype.equals("olevel")){  %>
    <c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/rolevelhome" />

<% } %>
<% 
    if (hometype.equals("msc")){  %>
    <c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/rmhome" />

<% } %>
  </c:if>
<c:if test="${not empty question}">
 <div class="outer-container" align="center">

<div class="inner-container">


    
		
	</div>
	<div align="left"><H2>Time Left:</H2> <span id="hms_timer"></span></div>
	<div align="right"><a href="/newcgfnspostutme/portlet_action/newcgfnspostutme/out"> Logout</a>
<% UsersTO userDetail = (UsersTO)session1.getAttribute("pk"); if (userDetail.getPassportName() != null){%>
 <img src='<%= request.getContextPath() %>/html/images/<c:out value="${users.passportName}" />' height="100" width="100" />  
<%}else {%>
    <img src="<%= request.getContextPath() %>/html/images/defaultpic.jpg"  height="100" width="100"/>
<%}%>
</div>
 <div class="content">

			<div><h4 align="left"><span>Exams Simulation has started.</span></h4> <div>
			<div align="left"><html:form action="newcgfnspostutme/checkkindofquestion" method ="post">
          <div align="left"> <h3> Lesson Questions For <c:out value="${lesson.lessonTitle}" /></h3> </div>
		  
		  <div>Thank you for logging into this Interface. This section will help you to test your performance.<br/><br/> You need to answer the questions below. Ensure that after answering the questions, click the submit button for reveiw. </div>
<div><%
    if (hometype.equals("olevel") && questionTO90.getUmeYear().equals("2012"))  {  %>
                    <%  if(questionTO90.getUmeSubject().equals("Mathematics")) {%> 
			<tr><td height ="20" colspan="5"><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/newcgfnspostutme/html/books/wascmaths2012-3.pdf">Theory Section For Mathematics 2012</a></td></tr>
			<%}%>

 <%  if(questionTO90.getUmeSubject().equals("English")) {%> 
			<tr><td height ="20" colspan="5"><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/newcgfnspostutme/html/books/englishtheory2012.pdf">Theory Section For English 2012</a></td></tr>
			<%}%>

 <%  if(questionTO90.getUmeSubject().equals("Government")) {%> 
			<tr><td height ="20" colspan="5"><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/newcgfnspostutme/html/books/GOVERNMENT2012.pdf">Theory Section For Government 2012</a></td></tr>
			<%}%>

 <%  if(questionTO90.getUmeSubject().equals("Physics")) {%> 
			<tr><td height ="20" colspan="5"><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/newcgfnspostutme/html/books/sscephysics2012-1.pdf">Theory Section For Physics 2012</a></td></tr>
			<%}%>

<%}%> </div>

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
       String tryThis = questionTO.getTheOptionAnswerTO().getOptionA();
       if (tryThis.endsWith(".jpg") || tryThis.endsWith(".gif")){
             type = "Graphic";
         session1.setAttribute("resultvalue", type);

        }
      if (!(tryThis.endsWith(".jpg") || tryThis.endsWith(".gif"))){
             type = "Ordinary";
         session1.setAttribute("resultvalue", type);

        }

       
      
      String type1 = "";
       String tryThis1 = questionTO.getTheOptionAnswerTO().getOptionB();
       if (tryThis1.endsWith(".jpg") || tryThis1.endsWith(".gif")){
             type1 = "Graphic";
      session1.setAttribute("resultvalue1", type1);
     }
     if (!(tryThis1.endsWith(".jpg") || tryThis1.endsWith(".gif"))){
             type1 = "Ordinary";
         session1.setAttribute("resultvalue1", type1);

        }


           String type2 = "";

       String tryThis2 = questionTO.getTheOptionAnswerTO().getOptionC();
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

 if ("" == questionTO.getTheOptionAnswerTO().getOptionD()){
       tryThis3 = questionTO.getTheOptionAnswerTO().getOptionD();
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
       if ("" == questionTO.getTheOptionAnswerTO().getOptionE()){
       tryThis4 = questionTO.getTheOptionAnswerTO().getOptionE();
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
              <div><img src="<%= request.getContextPath() %>/html/images/<c:out value='${testContent}'/>" /></div>      
   </c:if>
<div><c:out value="${question10.question}" /></div>
&nbsp;&nbsp; 
   <c:if test="${!empty question10.questionPic}">
             <div><img src="<%= request.getContextPath() %>/html/images/<%=questionTO.getQuestionPic()%>" /></div>
  </c:if>
     <!-- div> <c:out value="${question10.question3}" /></div -->
	 <div><html:hidden property = "<%=answerReal%>" value="<%=answerRealValue %>"/></div>
 <div align="left"><input type="hidden" name="totaltime" id="totaltime" value="<%=siQ%>"/>
 <html:radio property="<%=answer%>"  value = "<%=questionTO.getTheOptionAnswerTO().getOptionA()%>" /><span>
<c:choose>
  <c:when test="${resultvalue == 'Graphic'}">
                <img src="<%= request.getContextPath() %>/html/images/<%=questionTO.getTheOptionAnswerTO().getOptionA()%>" />          

  </c:when>
  <c:when test="${resultvalue == 'Ordinary'}">


           <font color="blue"> <c:out value="${question10.theOptionAnswerTO.optionA}" /></font>
  </c:when>
   <c:otherwise></c:otherwise>
</c:choose></span></div>

<div align="left">
   <html:radio property="<%=answer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionB()%>" />
         <span>	  
		  <c:choose>
  <c:when test="${resultvalue1  == 'Graphic'}">
                <img src="<%= request.getContextPath() %>/html/images/<%=questionTO.getTheOptionAnswerTO().getOptionB()%>" />          

  </c:when>
  <c:when test="${resultvalue1 == 'Ordinary'}">

           <font color="blue"> <c:out value="${question10.theOptionAnswerTO.optionB}" /></font>

  </c:when>
<c:otherwise></c:otherwise>
</c:choose></span> </div>
	
<div align="left">
     <html:radio property="<%=answer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionC()%>" />
         <span>	  <c:choose>
  <c:when test="${resultvalue2 == 'Graphic'}">

                <img src="<%= request.getContextPath() %>/html/images/<%=questionTO.getTheOptionAnswerTO().getOptionC()%>" />          


  </c:when>
  <c:when test="${resultvalue2 == 'Ordinary'}">

           <font color="blue"> <c:out value="${question10.theOptionAnswerTO.optionC}" /></font>

  </c:when>
<c:otherwise></c:otherwise>

</c:choose>
</span> </div>
	
<div align="left">
     <html:radio property="<%=answer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionD()%>" />
        <span>	  <c:choose>
  <c:when test="${resultvalue3 == 'Graphic'}">

                <img src="<%= request.getContextPath() %>/html/images/<%=questionTO.getTheOptionAnswerTO().getOptionD()%>" />          


  </c:when>
  <c:when test="${resultvalue3 == 'Ordinary'}">

           <font color="blue"> <c:out value="${question10.theOptionAnswerTO.optionD}" /></font>
              

  </c:when>
<c:otherwise></c:otherwise>

</c:choose></span>  </div>
	

  <div align="left">
     <html:radio property="<%=answer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionE()%>"/>
          <span><c:choose>
  <c:when test="${resultvalue4 == 'Graphic'}">
                <img src="<%= request.getContextPath() %>/html/images/<%=questionTO.getTheOptionAnswerTO().getOptionE()%>" />          
       </c:when>
  <c:when test="${resultvalue4 == 'Ordinary'}"> 
           <font color="blue"> <c:out value="${question10.theOptionAnswerTO.optionE}" /></font>
               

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
       String tryThis = questionTO.getTheOptionAnswerTO().getOptionA();
       if (tryThis.endsWith(".jpg") || tryThis.endsWith(".gif")){
             type = "Graphic";
         session1.setAttribute("resultvalue", type);

        }
      if (!(tryThis.endsWith(".jpg") || tryThis.endsWith(".gif"))){
             type = "Ordinary";
         session1.setAttribute("resultvalue", type);

        }

       
      
      String type1 = "";
       String tryThis1 = questionTO.getTheOptionAnswerTO().getOptionB();
       if (tryThis1.endsWith(".jpg") || tryThis1.endsWith(".gif")){
             type1 = "Graphic";
      session1.setAttribute("resultvalue1", type1);
     }
     if (!(tryThis1.endsWith(".jpg") || tryThis1.endsWith(".gif"))){
             type1 = "Ordinary";
         session1.setAttribute("resultvalue1", type1);

        }


           String type2 = "";

       String tryThis2 = questionTO.getTheOptionAnswerTO().getOptionC();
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

 if ("" == questionTO.getTheOptionAnswerTO().getOptionD()){
       tryThis3 = questionTO.getTheOptionAnswerTO().getOptionD();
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
       if ("" == questionTO.getTheOptionAnswerTO().getOptionE()){
       tryThis4 = questionTO.getTheOptionAnswerTO().getOptionE();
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
              <div><img src="<%= request.getContextPath() %>/html/images/<c:out value='${testContent}'/>" /></div>      
   </c:if>
<div><c:out value="${question10.question}" /></div>
&nbsp;&nbsp; 
   <c:if test="${!empty question10.questionPic}">
             <div><img src="<%= request.getContextPath() %>/html/images/<%=questionTO.getQuestionPic()%>" /></div>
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
    <div align="right"><html:multibox property="<%=multiAnswer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionA()%>" /></div>     
	     <div><font color="blue"><c:out value="${question10.theOptionAnswerTO.optionA}" 
/></font></div>
    <div align="right">
                  <html:multibox property="<%=multiAnswer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionB()%>" />
          </div>
		  <div><font color="blue"><c:out value="${question10.theOptionAnswerTO.optionB}" 
/></font></div>
      <div align="right">
                  <html:multibox property="<%=multiAnswer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionC()%>" />
          </div><div><font color="blue"><c:out value="${question10.theOptionAnswerTO.optionC}" 
/></font></div>
      <div align="right">
                  <html:multibox property="<%=multiAnswer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionD()%>" />
          </div>
		  <div><font color="blue"><c:out value="${question10.theOptionAnswerTO.optionD}" /> 
          </font> 
		  </div>
           <div align="right">
                  <html:multibox property="<%=multiAnswer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionE()%>"/>
          </div>
		  </div>
          <div><font color="blue"><c:out value="${question10.theOptionAnswerTO.optionE}" /></font>
		  </div>
     
      
     <div><br/></div>
	
      <%i =++i;%>
       </c:otherwise> 
      </c:choose>
      
      <%}}%> 
 
   <H2>Time Left:</H2> <span id="hms_timer1"></span>
          <div align="center"><a href="javascript:validateFormOnSubmit(this);" >
					        <img src="<%= request.getContextPath() %>/html/images/endq.png"  width="150"/></a></div>
          
     
  </div>
  
 
 
</div>
</html:form>
</div>
 </div>
 </div>
 </div>
 </c:if>
</c:if>

 
  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</html>