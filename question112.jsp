<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="http://portals.apache.org/bridges/struts/tags-portlet-html" prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib uri="http://java.sun.com/jstl/functions" prefix="fn" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core"%> 
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>
<%@ page import="java.util.*, javax.servlet.http.HttpSession, java.util.Iterator, 
com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.FrameworkLoginLogic12, 
com.hremsoft.cgfns.ejb.entity.hosipital.nurse.question.*" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, java.util.ArrayList,
com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.FrameworkLoginLogic12, 
com.hremsoft.cgfns.ejb.entity.framework.users.*, java.util.StringTokenizer, java.lang.Object" %>



  <% 
  HttpSession session1 = request.getSession();
 QuestionTO questionTO = new QuestionTO();
   FrameworkLoginLogic12 report = new FrameworkLoginLogic12();
  // Collection allQuestion = report.getAllQuestion();
   // System.out.println("the value of collection is "+ allQuestion);
      //  Iterator it = allQuestion.iterator();
        
String multiAnswer, answerReal, answerRealValue, answer = "";

      //  QuestionSubmit answerquestion1= (QuestionSubmit)session1.getAttribute("answerquestion");
    //    QuestionSubmit1 answerquestion2= (QuestionSubmit1)session1.getAttribute("answerquestion3");


%>   
<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" errorPage="" 
%>
<%
Collection question= new ArrayList();
int colc=0;
question = (Collection)request.getSession().getAttribute("question");

if(null != question){
colc = question.size();

}

//String time = (String)request.getSession().getAttribute("time");
//String d = (String)request.getSession().getAttribute("d");
//LessonTO lesson = (LessonTO )request.getSession().getAttribute("lesson");
//String id = (LessonTO )request.getSession().getAttribute("idd");


String hometype = (String)request.getSession().getAttribute("hometype");

 QuestionTO questionTO90 = new QuestionTO();
if (null != question){
        Iterator it90 = question.iterator();
          for (; it90.hasNext(); ){  
          questionTO90 = (QuestionTO)it90.next();
}
}


%>


<head>
<meta http-equiv="content-type" content="text/html; charset=utf-8">

<title>Simulated Exams </title>

<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />
<script src="<%= request.getContextPath() %>/html/common/countdown.js" language="javascript" 
type="text/javascript"></script>

<script type="text/javascript" src="<%= request.getContextPath() %>/html/common/jquery-2.0.3.js"></script>
<script type="text/javascript" src="<%= request.getContextPath() %>/html/common/jquery.countdownTimer.js"></script>
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/html/common/jquery.countdownTimer.css" />


<link href="../../common/default.css" rel="stylesheet" type="text/css">
<style type="text/css" media="print">
body { visibility: hidden; display: none }
</style>

<script>

function validateFormOnSubmit(theForm) {

document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/checkkindofquestion?method=execute"
document.forms[0].submit();

  return true;
} 

function validateFormOnSubmit1(theForm) {

document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/checkkindofquestion11?method=execute"
document.forms[0].submit();

  return true;
}
</script>

<script type="text/javascript" language="javascript">
    
setTimeout("document.forms[0].submit();",3600*1000);
</script>

<script language="javascript">
 
		var hr = <%=request.getAttribute("time") %>
		var sec = 59;   // set the seconds
		var min =44;   // set the minutes	
  		
  		
		function countDown() {
		   sec--;
 
		   if (sec == -01)
		   {
			   sec = 59;
			   min = min - 1; 
		   }
		   else { min = min; }
 
		   if (sec<=9) 
		   { sec = "0" + sec; 
		   }
		   
		   if(min==-01)
		   {
		   		min=59;
		   		hr= hr-1;
		   }
 
		   time = (hr<=9 ? "0" + hr : hr)+" : " + (min<=9 ? "0" + min : min)+ " : " + sec ;
		   document.forms[0].timeLeft.value = time;
 
		   if (document.getElementById)
		   { 
		   		theTime.innerHTML = time; 
		   }
 
		   SD=window.setTimeout("countDown();", 1000);
 
   		   // To check time is over or not		   
		   if (hr=='00' && min == '00' && sec == '00') 
		   { sec = "00"; window.clearTimeout(SD); 
		   		alert("stop");
		   }
 
		 		   
	   
		}
		window.onload = countDown;
 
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
<script src="Scripts/AC_RunActiveContent.js" type="text/javascript"></script>
<link href="../../common/style.css" rel="stylesheet" type="text/css">
</head>

<body  onload="clock()" >



<c:if test="${empty pk.lastName}">
    <c:redirect url="/newcgfnspostutme/portlet_action/newcgfnspostutme/register" />
  </c:if>

<c:if test="${!empty pk.lastName}">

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


    <div class="header"><div class="title">
		      <div class="slogan">
			    <div align="center">
			      <h3></h3>
			    </div>
        </div>

	  </div>
		
	</div>

	<div>
			
			
	 
			<div align="right">
 
<table width="100%"><tr width="100%"><td align="left"><table style="border:0px;">
                               
                                <tr>
                                    <td colspan="4"><span id="hms_timer"></span></td>
                                </tr>
                            </table>

                            <script>

                                $(function(){
                                      var total = document.getElementById('totaltime').value;
                                     var hour = 0, remainder="0";
                                       if (total >= 60){
                                           hour = total/60;
                                           remainder = (total % 60);
                                             if (remainder > 7){
                                               remainder = remainder -30
                                          
                                            }
                                           }
                                             if (total < 60){
                                                remainder = total;
                                               if (remainder > 7){
                                               remainder = remainder -30
                                          
                                                }
                                              }
                                    $('#hms_timer').countdowntimer({
                                        hours : Math.floor(hour),
                                        minutes :remainder,
                                        seconds : 0,
                                        size : "lg"
                                    });
                               // alert("Don't Click Back or Close window before completion.");
                         //   if (remainder == 0 && hour == 0){
//document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/checkkindofquestion?method=execute"

//setTimeout("document.forms[0].submit().click()",1000);                                 }

                                });
//setTimeout(
    //    function(){
    //        alert("You reached the time limit.");
     //       document.getElementById("appear_exam").submit();///form id
   //     },1000);
                            </script></td></tr><tr><td align="left"></td></tr><tr><td align="right"> <div id="countdowntimer"><span id="future_date"><span></div></td></tr>		
	 </table> 
      </div>
	</div><div align="right"><a href="/newcgfnspostutme/portlet_action/newcgfnspostutme/out"> Logout</a><% 
						UsersTO userDetail = (UsersTO)session1.getAttribute("pk");
                        if (userDetail.getPassportName() != null){
%>

              <img src='<%= request.getContextPath() %>/html/images/<c:out 
value="${users.passportName}" />' height="100" width="100" />  
<%}else {%>

                             <img src="<%= request.getContextPath() %>/html/images/defaultpic.jpg"  height="100" width="100"/>
<%}%>

</div>

	<div class="main">		
		
	  <div class="content">

			<h4 align="left"><span>Exams Simulation has started.</span>
			</h4>
			<div class="descr"></div>

	    
			</p>
	    
          <div>
        <table width="543">
		          <tr align="right"><td ><div align="left"><strong>Questions</strong></div>		            <div align="left"></div>		            <div align="left"></div></td>
			      </tr>
		          <tr align="right">
		            <td height="71" valign="top" ><div align="left"><html:form action="newcgfnspostutme/checkkindofquestion11" 
method ="post"><table width="527" height="100%" border="0" align="center" cellpadding="0" 
cellspacing="0" 
style="background-color:#FFFFFF">
      
      <tr>
        <td height="17">
<!-- form name="cd">
<input id="txt" readonly="true" type="text" value="60:00" border="0" name="disp">
</form --></td>
      </tr>
      <tr>
        <td height="4"><hr></td>
        </tr>
      <tr>
        <td height="4"><table width="535" height="100%" border="0" align="center" cellpadding="0" 
cellspacing="0" 
style="background-color:#FFFFFF">
            <tr>
			<td height ="20" colspan="5"><h3> Lesson Questions For <c:out value="${lesson.lessonTitle}" /></h3></td>
			</tr>
          
          <tr class="descr">
            <td  height="40" colspan="5" class="monthCalBodyDayItem">Thank you for logging into 
this Interface. This section will help you to test your performance.<br/><br/> You need to answer the questions 
below. Ensure that after solving the questions, click the submit button for reveiw. </td>
            </tr>
			<tr><td height ="20" colspan="5">&nbsp;</td></tr>

<%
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

<%}%>    </tr>
			<tr><td height ="20" colspan="5">&nbsp;</td></tr>
</tr>
			
      <% 

       // Collection col = (Collection)session1.getAttribute("question");
List list = new ArrayList(question);
           Integer i3 = (Integer)session1.getAttribute("counterval");
           int i = i3.intValue();
String cont ="";
       int i2=i+1;
      int siQ =  list.size();
if (null != list ){
%><%
            questionTO = (QuestionTO)list.get(i-1);
            session1.setAttribute("question10", questionTO);
            session1.setAttribute("counterval", new Integer(i2));
            cont = (questionTO.getTheAnswerTO().getAnswer()).toString();
            %>

         
              
   <c:choose>
          <c:when test = "${question10.style == 'Radio'}" >
          <% answer ="answer" +i; %>
          <% answerReal ="answerReal" +i; 
          
            answerRealValue =cont;
           %>
           <tr>
               <td colspan="2" class="schedulerAttendeeDeleteCell"><c:out value="${question10.instruction}" /></td>
           </tr>
              <tr>
               <td colspan="2" >&nbsp;</td>
           </tr>
       <c:set var="testContent" value="${question10.pictureName}" />
       <c:set var="teststring" value=".jpg" />
 
 


     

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
              <tr>
               <td colspan="2" ><img src="<%= request.getContextPath() %>/html/images/<c:out value='${testContent}'/>" /></td>
           </tr>
        
</c:if>
           <tr>
               <td colspan="2" class="">&nbsp;</td>
           </tr>
          <tr>
          <td  height ="10" colspan="5" class="monthCalBodyDayItem"><sup> <font color="blue">
<%= i%></font></sup> <c:out value="${question10.question}" />
&nbsp;&nbsp; 
   <c:if test="${!empty question10.questionPic}">
       
        
              <tr>
               <td colspan="2" ><img src="<%= request.getContextPath() %>/html/images/<%=questionTO.getQuestionPic()%>" /></td>
           </tr>
   
</c:if>

&nbsp;<c:out value="${question10.question2}"/>

      </td>
      </tr>

      <tr>
          <td  height ="10" colspan="5" class="monthCalBodyDayItem"> <c:out value="${question10.question3}" /></td>
      </tr>
      
      <tr>
          <td  height ="10" colspan="5"><html:hidden property = "<%=answerReal%>" value="<%=answerRealValue %>"/></td>
      </tr>
      <tr>
 <td width="10" height="4"><div align="right"><input type="hidden" name="totaltime" id="totaltime" value="<%=siQ%>"/><html:radio property="<%=answer%>"  value = 
"<%=questionTO.getTheOptionAnswerTO().getOptionA()%>" /></div>          </td>

     <td>

<c:choose>
  <c:when test="${resultvalue == 'Graphic'}">
                <img src="<%= request.getContextPath() %>/html/images/<%=questionTO.getTheOptionAnswerTO().getOptionA()%>" />          

  </c:when>
  <c:when test="${resultvalue == 'Ordinary'}">


           <font color="blue"> <c:out value="${question10.theOptionAnswerTO.optionA}" /></font>
  </c:when>
   <c:otherwise></c:otherwise>
</c:choose>               </td>



      </tr>
      <tr>
          <td width="10" height="4"><div align="right">
   <html:radio property="<%=answer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionB()%>" />
          </div>     <td>

<c:choose>
  <c:when test="${resultvalue1  == 'Graphic'}">
                <img src="<%= request.getContextPath() %>/html/images/<%=questionTO.getTheOptionAnswerTO().getOptionB()%>" />          

  </c:when>
  <c:when test="${resultvalue1 == 'Ordinary'}">

           <font color="blue"> <c:out value="${question10.theOptionAnswerTO.optionB}" /></font>

  </c:when>
<c:otherwise></c:otherwise>
</c:choose>               </td>




      </tr>
      <tr>
          <td width="10" height="4"><div align="right">
     <html:radio property="<%=answer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionC()%>" />
          </div></td>
<td>
<c:choose>
  <c:when test="${resultvalue2 == 'Graphic'}">

                <img src="<%= request.getContextPath() %>/html/images/<%=questionTO.getTheOptionAnswerTO().getOptionC()%>" />          


  </c:when>
  <c:when test="${resultvalue2 == 'Ordinary'}">

           <font color="blue"> <c:out value="${question10.theOptionAnswerTO.optionC}" /></font>

  </c:when>
<c:otherwise></c:otherwise>

</c:choose>               </td>




      </tr>
      <tr>
          <td width="10" height="4"><div align="right">
 <html:radio property="<%=answer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionD()%>"  />
          </div></td>
<td>
<c:choose>
  <c:when test="${resultvalue3 == 'Graphic'}">

                <img src="<%= request.getContextPath() %>/html/images/<%=questionTO.getTheOptionAnswerTO().getOptionD()%>" />          


  </c:when>
  <c:when test="${resultvalue3 == 'Ordinary'}">

           <font color="blue"> <c:out value="${question10.theOptionAnswerTO.optionD}" /></font>
              

  </c:when>
<c:otherwise></c:otherwise>

</c:choose>
 </td>

      </tr>
      
      <tr>
          <td width="10" height="4"><div align="right">
     <html:radio property="<%=answer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionE()%>"/>
          </div></td>
     <td>
<c:choose>
  <c:when test="${resultvalue4 == 'Graphic'}">
                <img src="<%= request.getContextPath() %>/html/images/<%=questionTO.getTheOptionAnswerTO().getOptionE()%>" />          
       </c:when>
  <c:when test="${resultvalue4 == 'Ordinary'}"> 
           <font color="blue"> <c:out value="${question10.theOptionAnswerTO.optionE}" /></font>
               

  </c:when>
<c:otherwise></c:otherwise>
</c:choose>
</td>

      </tr>
      
      <tr>
          <td height="4">&nbsp;</td>
          <td height="4">&nbsp;</td>
      </tr>

   </c:when>
     
      
      
      
      
      
    
      <c:otherwise>  
      <%  multiAnswer ="multiAnswer" +i; 
	 answerReal ="answerReal" +i; 
             answerRealValue =(questionTO.getTheAnswerTO().getId()).toString();
	%>
        <tr>
               <td><c:out value="${question10.instruction}" /></td>
           </tr>
      <tr>
          <td  height ="10" colspan="5" class="monthCalBodyDayItem"><sup> <font color="blue"><%= i%><%-- c:out 
value="${question10.id}" / --%></font></sup> <c:out value="${question10.question}" /></td>
      <td>&nbsp;&nbsp; <c:out value="${question10.questionPic}" /></td></tr>


      <tr>
          <td  height ="10" colspan="5" class="monthCalBodyDayItem"><c:out value="${question10.question2}" /></td>
      </tr>

      <tr>
          <td  height ="10" colspan="5" class="monthCalBodyDayItem"> <c:out value="${question10.question3}" /></td>
      </tr>

      <tr>
          <td  height ="10" colspan="5"><html:hidden property = "<%=answerReal%>" value="<%=answerRealValue %>"/></td>
      </tr>
      <tr>
          <td width="10" height="4"><div align="right"><html:multibox property="<%=multiAnswer%>"  
value = "<%=questionTO.getTheOptionAnswerTO().getOptionA()%>" /></div>          </td>
          <td><font color="blue"><c:out value="${question10.theOptionAnswerTO.optionA}" 
/></font></td>
      </tr>
      <tr>
          <td width="10" height="4"><div align="right">
                  <html:multibox property="<%=multiAnswer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionB()%>" />
          </div></td>
          <td width="252"><font color="blue"><c:out value="${question10.theOptionAnswerTO.optionB}" 
/></font></td>
      </tr>
      <tr>
          <td width="10" height="4"><div align="right">
                  <html:multibox property="<%=multiAnswer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionC()%>" />
          </div></td>
          <td height="5"><font color="blue"><c:out value="${question10.theOptionAnswerTO.optionC}" 
/></font></td>
      </tr>
      <tr>
          <td width="10" height="4"><div align="right">
                  <html:multibox property="<%=multiAnswer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionD()%>" />
          </div></td>
          <td height="9"><font color="blue"><c:out value="${question10.theOptionAnswerTO.optionD}" /> 
</font> </td>
      </tr> 
      
      <tr>
          <td width="10" height="4"><div align="right">
                  <html:multibox property="<%=multiAnswer%>" value = "<%=questionTO.getTheOptionAnswerTO().getOptionE()%>"/>
          </div></td>
          <td height="9"><font color="blue"><c:out value="${question10.theOptionAnswerTO.optionE}" 
/></font></td>
      </tr>
      
      <tr>
          <td height="4">&nbsp;</td>
          <td height="4">&nbsp;</td>
      </tr>
      <%i =++i;   %>
        </c:otherwise>
      </c:choose>
      
      <%}%> 
 
           <%--/c:forEach--%>
         
          <tr>
            <td height="5">&nbsp;</td>
            <td><div align="left"><a href="/newcgfnspostutme/portlet_action/newcgfnspostutme/question12" >
					        <img src="<%= request.getContextPath() %>/html/images/preq.png"  width="150"/></a></div></td><td><div align="center"><a href="javascript:validateFormOnSubmit(this);" >
					        <img src="<%= request.getContextPath() %>/html/images/endq.png"  width="150"/></a></div></td><td><%if(i >= siQ ){%><div align="right">
					        <img src="<%= request.getContextPath() %>/html/images/nexq.png"  width="150"/></div><%}else{%>
<div align="right"><a href="javascript:validateFormOnSubmit1(this);" >
					        <img src="<%= request.getContextPath() %>/html/images/nexq.png"  width="150"/></a></div><%}%>

</td>
          </tr>
          
        </table></td> 
      </tr>
    </table></html:form></div>
</td>
                  </tr>
			  </table>
        </div>
          <div>
               <table width="543">
		          <tr align="right"><td colspan="3" >&nbsp;</td>
			      </tr>
			  </table>
          </div>
	    <p>&nbsp;</p>
	  </div>


	  

	  <div class="clearer">&nbsp;</div>

	</div>

	<div class="footer">

			<span class="left">

		&copy; 2013 - 2014, Hremsoft Online Exams Simulation.
</span>

		<span class="right">Powered By: All rights reserved.		</span>

		<div class="clearer"></div>

	</div>
	

</div>

</div>

</c:if>
</c:if>



  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>

</html>
