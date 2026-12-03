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

<!doctype html>
<html lang="en">
<% 
   String multiAnswer, answerReal, answerRealValue, answer = "";
 QuestionTO questionTO90 = new QuestionTO();
String hometype  = "";
UsersTO userDetail = new UsersTO();
  HttpSession session1 = request.getSession(false);
if(session1 != null && !session1.isNew()) {
userDetail = (UsersTO)session1.getAttribute("pk");
} else{
response.sendRedirect("/html/portlet/hremsoftcgfns/login.jsp");

}
%> 

<head>
<meta http-equiv="content-type" content="text/html; charset=utf-8">

<title>Simulated Exams </title>

<!-- link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" / -->
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/html/common/jquery.countdownTimer.css" />
<script type="text/javascript" src="<%= request.getContextPath() %>/html/common/jquery-2.0.3.js"></script>
<script src="<%= request.getContextPath() %>/html/common/countdown.js" language="javascript" type="text/javascript"></script>
<script type="text/javascript" src="<%= request.getContextPath() %>/html/common/jquery.countdownTimer.js"></script>
<style type="text/css" media="print">body { visibility: hidden; display: none }</style>

<script type = "text/javascript" >
   function preventBack(){window.history.forward();}
    setTimeout("preventBack()", 0);
    window.onunload=function(){null};
</script>


<script language="JavaScript1.2">

if (document.all){ 
document.onkeydown = function (){
var key_f5 = 116; // 116 = F5

if (key_f5==event.keyCode){
event.keyCode = 27;

return false;
}
}
}

</script>



<Script language="javascript">
function checkKeyCode(evt)
{

var evt = (evt) ? evt : ((event) ? event : null);
var node = (evt.target) ? evt.target : ((evt.srcElement) ? evt.srcElement : null);
if(event.keyCode==116)
{
evt.keyCode=0;
return false
}
}
document.onkeydown=checkKeyCode;
</script>

<script type="text/javascript" language="javascript">
    
setTimeout("document.forms[0].submit();",3600*1000);
</script>

<script type = "text/javascript" >
function showUserQ(){

  openwind = window.open("http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/realonequest", "CIBN Questions", toolbar=1,location=1,directories=1,status=1,menubar=1,scrollbars=1,resizable=1');
self.close();

 
}

</script>

<SCRIPT LANGUAGE="JavaScript">

function goNewWin() {

//***Get what is below onto one line***

window.open("http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/realonequest",'CIBN Questions','toolbar=1,location=1,directories=1,status=1,scrollbars=1,resizable=1'); 

//***Get what is above onto one line*** 

self.close()

}

</SCRIPT> 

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
<script type="text/javascript">

// this will colse the parent window.

window.opener.close();

</script>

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
                                     alert("Your time is up! The questions you have ticked will be marked and submitted. Practise more to increase your scores in all the modules you are taking. Thank you.");

                                     document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/checkkindofquestion?method=execute"
                                     document.forms[0].submit();

                                     return true;                             
                                   }
                                alert("Don't Click Back or Close window before completion. ");
                        

                                });
           
                              

                            </script>


 

</head>
<body onload="goNewWin();">
 <c:if test="${empty users.lastName}">
    <c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/gview" />
  </c:if>
<A HREF="javascript:goNewWin();">Start Simulation By Clicking Here</A>
<c:if test="${!empty users.lastName}"> 

<c:if test="${empty question}">

 </c:if>
</c:if>
<script>

 
  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</html>