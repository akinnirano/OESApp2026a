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
com.hremsoft.cgfns.ejb.entity.framework.users.*, java.util.StringTokenizer, java.lang.Object, java.util.*, org.json.JSONObject, org.json.JSONArray" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Question Session</title>
<style type="text/css">
<!--
.style13 {color: #006600}
-->
</style>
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

<!-- link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" / -->
<link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/html/common/jquery.countdownTimer.css" />
<script type="text/javascript" src="<%= request.getContextPath() %>/html/common/jquery-2.0.3.js"></script>
<script src="<%= request.getContextPath() %>/html/common/countdown.js" language="javascript" type="text/javascript"></script>
<script type="text/javascript" src="<%= request.getContextPath() %>/html/common/jquery.countdownTimer.js"></script>
<style type="text/css" media="print">body { visibility: hidden; display: none }</style>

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

<%
  HttpSession session1 = request.getSession(false);
 String user = (String)session1.getAttribute("USER"); 
String module = "";
  module = (String)session1.getAttribute("bundle");
 UsersTO userP = (UsersTO)session1.getAttribute("pk");
 int userid = userP.getId().intValue();

Integer daysleft= (Integer)session1.getAttribute("daysleft");

%>
 


<% 
   String multiAnswer, answerReal, answerRealValue, answer = "";
 QuestionTO questionTO90 = new QuestionTO();
Collection col = new ArrayList();
String hometype  = "";
UsersTO userDetail = new UsersTO();
if(session1 != null && !session1.isNew()) {
userDetail = (UsersTO)session1.getAttribute("pk");
request.getSession(false).setAttribute("countQuestion", new Integer(0));

 int i = 1 ;
           Iterator it = null;

         Random random = new Random();
        List results2 = new ArrayList();
        Iterator iRand = null;
       col  = (Collection)session1.getAttribute("question");
     // Collection col = question;
            results2.clear();

    iRand = col.iterator();
          if (col.size() > 60){
    for (int ip = 0; ip < 61; ip++)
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




} else{
response.sendRedirect("/html/portlet/hremsoftcgfns/login.jsp");

}
%> 

<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Registration Accepted</title>

<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />

<link href="../../common/default.css" rel="stylesheet" type="text/css">
<script>

function validateFormOnSubmit(theForm) {

document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/checkkindofquestion?method=execute"
document.forms[0].submit();

  return true;
} 
</script>
<script src="<%= request.getContextPath() %>/html/portlet/hremsoftcgfns/Scripts/AC_RunActiveContent.js" type="text/javascript"></script>
<link href="../../common/style.css" rel="stylesheet" type="text/css">


<script>




                                $(function(){
                                      var total = document.getElementById("totaltime").value;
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



<style>
div#test {border:#FF0000 1px solid;  padding:10px 40px  40px 40px;  }
</style>

<script type="text/javascript">

<%
   Iterator it4 = col.iterator();
   int quesSize = col.size(); 
%>

var questions = new Array();
var str = new Array(); 
<%
   try {
       String str1 = "";
        for(int i3 = 0; it4.hasNext() ; i3++) {
            QuestionTO questionTO23 = (QuestionTO)it4.next();
     str1 =""+ ((null == questionTO23.getInstruction()) ? "No Instruction": questionTO23.getInstruction())+"::,"+ ((null == questionTO23.getPictureName()) ? "clear.gif": questionTO23.getPictureName())+"::,"+questionTO23.getQuestion()+"::,"+((null == questionTO23.getQuestionPic()) ? "clear.gif": questionTO23.getQuestionPic())+"::,"+questionTO23.getTheOptionAnswerTO().getOptionA()+"::,"+questionTO23.getTheOptionAnswerTO().getOptionB()+"::,"+questionTO23.getTheOptionAnswerTO().getOptionC()+"::,"+questionTO23.getTheOptionAnswerTO().getOptionD()+"::,"+questionTO23.getTheOptionAnswerTO().getOptionE()+"::,"+ questionTO23.getTheAnswerTO().getAnswer() ; 
         String[] stA = str1.split("::,");
         for (int ip=0; ip < stA.length; ip++){
         %>

      str[<%= ip %>] = "<%= stA[ip] %>"; 

         <%}%>
        questions[<%= i3 %>] = str;
        str =[];

<%
          }

}catch(Exception e){
e.printStackTrace();
}
%>
 
var pos=0, test, test1, test_status, question, choice, choices, chA, chB, chC, chD, chE, correct=0, score=0, answer, answerReal, scoreobtained;
        var choicevalue = new Array(<%=quesSize%>);

 
//print_r(questions)

 function clearQuestion() {
        document.getElementById("test").innerHTML = "";
    }
function clearQuestion1() {
        document.getElementById("test1").innerHTML = "";
    }
function _(x){
	return document.getElementById(x);
}
function renderQuestion(){
        clearQuestion();
	test = _("test");  

	if(pos >= questions.length){
		test.innerHTML = "<h2>You got "+correct+" of "+questions.length+" questions correct</h2>";
		_("test_status").innerHTML += "Test Completed" + "<a href='javascript:validateFormOnSubmit(this);'> Click here to finish and review questions </a>";
		pos = 0;
		correct = 0;
		return false; 
	}

  //    alert("Quest Position is "+questions[pos][2]);

	_("test_status").innerHTML = "Question "+(pos+1)+" of "+questions.length;
        instruction = ""+questions[pos][0];
        instructionp = ""+questions[pos][1];
	question = ""+questions[pos][2];
	questionp = ""+questions[pos][3];
	chA = ""+questions[pos][4];
	chB = ""+questions[pos][5];
	chC = ""+questions[pos][6];
	chD = ""+questions[pos][7];
	chE = ""+questions[pos][8];  



     

	test.innerHTML += "<h3><font color='blue' size='2'>"+questions[pos][0]+"</font></h3>";
	test.innerHTML += "<h3><img src=<%= request.getContextPath() %>/html/images/"+questions[pos][1]+" /></h3>";
	test.innerHTML += "<h3><font color='red' size='2'>"+questions[pos][2]+"</font></h3>";
	test.innerHTML += "<h3><img src=<%= request.getContextPath() %>/html/images/"+questions[pos][3]+" /></h3>";

	test.innerHTML += "<input type='radio' name='choices' value='"+questions[pos][4]+"'><strong><font color='#000' size='2'> "+questions[pos][4]+"</font></strong><br>";
	test.innerHTML += "<input type='radio' name='choices' value='"+questions[pos][5]+"'><strong><font color='#000' size='2'> "+questions[pos][5]+"</font></strong><br>";
	test.innerHTML += "<input type='radio' name='choices' value='"+questions[pos][6]+"'><strong><font color='#000' size='2'> "+questions[pos][6]+"</font></strong><br>";
	test.innerHTML += "<input type='radio' name='choices' value='"+questions[pos][7]+"'><strong><font color='#000' size='2'> "+questions[pos][7]+"</font></strong><br>";
	test.innerHTML += "<input type='radio' name='choices' value='"+questions[pos][8]+"'><strong><font color='#000' size='2'> "+questions[pos][8]+"</font></strong><br><br><br>";

	test.innerHTML += "<button onclick='checkAnswer()'>Submit Answer</button>";
}


function checkAnswer(){
	choices = document.getElementsByName("choices");

	for(var i=0; i<choices.length; i++){
		if(choices[i].checked){
			choice = choices[i].value;
                     choicevalue[pos] = choice;
                 answer = "answer" + (pos+1); 
                  //  alert("value: "+answer);
                   _(answer).value = choice;


                       answerReal = "answerReal" + (pos+1);
                     _(answerReal).value = questions[pos][9];
 
                 //   alert("value: "+answerReal );

          		}
	}
	if(choice == questions[pos][9]){

		correct++;

	}



	pos++;
	renderQuestion();
}

 

window.addEventListener("load", renderQuestion, false);



</script>

</head>

<body>
<c:if test="${empty pk.lastName}">
    <c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/gview" />
  </c:if>

<c:if test="${!empty pk.lastName}">
<div class="outer-container" align="center">

<div class="inner-container">

	<span class="sitename"><a href="index.html"></a></span>
    <div class="header">

	</div>

	

	<div class="main">
	
		        <table width="100%"><tr align="left"><td width="100%" valign="top"><div align="left" ><table width="100%" border="0"><tr>
		          <td width="1%">&nbsp;</td>
		          <td colspan="3"> <div align="left">Welcome <strong>
		            <c:out value ="${pk.fullName}"/></strong>.</div>    </td>
		          <td> <div align="right"></td>
		          <td>&nbsp;</td>
		          <td colspan="5"><div align="right"><a href="/newcgfnspostutme/portlet_action/newcgfnspostutme/out"> <font color="#0000CC">Logout<img src="<%= request.getContextPath() %>/html/images/logout.jpg"/></font></a> </div></td>
		          </tr>
		                  <tr>
		                    <td rowspan="3">&nbsp;</td>
		                    <td colspan="9" bgcolor="#CCCCCC">&nbsp;</td>
                  </tr>
		                  <tr>
		                    <td width="9%" ><table  border="1" style="border:thick; border-color:#999999">
 <% if (userP.getSex().equals("Female")){%>
  <tr>
    <td><img src="<%= request.getContextPath() %>/html/images/ssceimages.jpg" width="70"/></td>
  </tr>
 <%}%> 
<% if (userP.getSex().equals("Male")){%>
  <tr>
    <td><img src="<%= request.getContextPath() %>/html/images/imagesmale.jpg" width="70"/></td>
  </tr>
 <%}%>
</table></td>
                            <td width="9%" >&nbsp;</td>
                            <td width="16%" align="right">&nbsp;</td>
			<% String daymessage="Your account balance will be calculated when you login again, thank you.";  %>
                            <td width="12%" align="right"><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/userupdate?id=<%=userid%>"><img src="<%= request.getContextPath() %>/html/images/userp.jpg" width="100"/></a></td>
							<% if (null != daysleft){%>
                            <td width="7%" >You have <strong> <%=daysleft%> </strong> days left. </td>
                            <td width="19%" ><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/onlinepurchase"></a></td>
							<td width="5%">&nbsp;</td>
							<%}%>
							<% if (null == daysleft){%>
                            <td width="2%" ><div align="left"><strong> <%=daymessage%> </strong></div></td>
                            <td width="20%" ><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/onlinepurchase"><img src="<%= request.getContextPath() %>/html/images/topup.jpg" width="100"/></a> </td>
							<%}%>  </tr>

		                  <tr>
		                    <td colspan="9" bgcolor="#CCCCCC">&nbsp;</td>
                  </tr>
		                 		         
		      </table>
		                <table width="100%" border="0">
 
<tr>
                            <td colspan="3" align="left"><div>  <input type="hidden" name="totaltime" id="totaltime" value="<%=quesSize%>"/>
	<h3><font color="blue" size="2">Time Left:<span id='hms_timer'></span></font><br/><br/></h3> </div> 
  </td>
                 </tr>                                                   
<tr>
                            <td colspan="3" align="left"><div>  <h2 id="test_status"></h2>
<div id="test"></div>

                    <html:form action="newcgfnspostutme/checkkindofquestion" method ="post">
               <%      for (int ip36=1; ip36 <= quesSize; ip36++)
              {       
                       answer = "answer" + ip36; 
                       answerReal = "answerReal" + ip36; 
                     %>
                    <html:hidden property ="<%=answer%>" styleId="<%=answer%>"/>
                    <html:hidden property = "<%=answerReal%>" styleId="<%=answerReal%>"/>
           <%   } %>

                                  </html:form>


 
</div> 
  </td>
                 </tr>
                          <tr>
                            <td colspan="3"><div class="footer" width="980">

		<span class="left">

		&copy; 2015.</span>

		<span class="right">Powered By: <a href="http://hremsoft.com">Hremsoft OES Limited </a>		</span>

		<div class="clearer"></div>

	</div></td>
                          </tr>
            </table>
		        </div></td>
		            </tr>
                          <tr>
                            <td colspan="3"></td>
                          </tr>
		      </table>
	  <div class="content">
	
		<div class="descr"></div>

	    <div align="right"><tr>
		      <td>
	          </td>
			</tr>
	    </div>
			</p>
	 
<div>  </td></tr>
  
<div>
               <table>
		        
        
                  
</c:if>


  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>

</html>



<script type="text/JavaScript">  
 
<!--  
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

//-->  
  
<!--  
function hide(id)  
{  
          document.getElementById(id).style.display = 'none';  

  
} 

if(subj == 'comment'){

show(subj);

} 

</script>