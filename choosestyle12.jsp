<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="http://portals.apache.org/bridges/struts/tags-portlet-html" prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core"%>
<%@ page language="java" %>
<%@ page contentType="text/html; charset=utf-8" language="java" import="java.sql.*" errorPage="" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, com.hremsoft.cgfns.ejb.entity.hosipital.nurse.question.*, com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.*,
 com.hremsoft.cgfns.controller.formbean.*,
com.hremsoft.cgfns.ejb.entity.framework.users.*, com.hremsoft.cgfns.ejb.entity.hr.deductions.*" %>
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

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Successful Registration</title>
<style type="text/css">
<!--
.style13 {color: #006600}
-->
</style>

<c:if test="${empty pk.lastName}">
    <c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/gview" />
  </c:if>

<c:if test="${!empty pk.lastName}">
<%
  HttpSession session1 = request.getSession();
 UsersTO userP = (UsersTO)session1.getAttribute("pk");

 // String host = "smtp.gmail.com"; 
    String from = "moderator@hremsoft.com";
        String to = "";
        String to1 = "";
 
     String host = "72.249.38.112";

%>
<head>

<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />
    
<link type="text/css" rel="stylesheet" media="all" href="<%= request.getContextPath() %>/html/oeschat/oeschat.css" />
<script src="https://cdn.pubnub.com/sdk/javascript/pubnub.4.0.10.js"></script>


<!--Start of Zopim Live Chat Script-->
<script type="text/javascript">
window.$zopim||(function(d,s){var z=$zopim=function(c){z._.push(c)},$=z.s=
d.createElement(s),e=d.getElementsByTagName(s)[0];z.set=function(o){z.set.
_.push(o)};z._=[];z.set._=[];$.async=!0;$.setAttribute("charset","utf-8");
$.src="//v2.zopim.com/?1jDeRCB3D0Z1h0I6MmiPt5vsVFt0gcqM";z.t=+new Date;$.
type="text/javascript";e.parentNode.insertBefore($,e)})(document,"script");
</script>
<!--End of Zopim Live Chat Script-->

<meta http-equiv="Content-Type" content="text/html; charset=utf-8" /> 
<title>Registration Accepted</title>

 



</head>

<body>

<div class="outer-container" align="center">

<div class="inner-container"> 

<%
 String user = (String)session1.getAttribute("USER"); 
String module = "";
  module = (String)session1.getAttribute("bundle");
 int userid = userP.getId().intValue();

Integer daysleft= (Integer)session1.getAttribute("daysleft");
FrameworkAlumnLogic  report22 = new FrameworkAlumnLogic();
Collection userfriend = report22.getAllSuggestedUsersDAlumn(userP.getSchoolClass(), "General");
 Date clockinDate = new Date();
 String  emailusernow = (String)request.getSession().getAttribute("instructoremail"); 
 String  emailusernow1 = (String)request.getSession().getAttribute("instructoremail1"); 

 try{ 
                 String email= emailusernow;
                 to = email;
                 Properties properties = System.getProperties();
                 properties.setProperty("mail.smtp.host", host);
                 Session session3 = Session.getDefaultInstance(properties);
                 MimeMessage message = new MimeMessage(session3);
                 message.setFrom(new InternetAddress(from));
                 message.addRecipient(Message.RecipientType.TO, new InternetAddress(to));
                 message.setSubject("Successful Attendance Report on Online Exams Simulation: applications.oes.com.ng..!");
                 message.setText("Dear Instructor, \n \n Your candidate " +userP.getFirstName() + " " +userP.getLastName()+ " with email address "+ userP.getEmail() + "  has clock in into the OES application system.  \n .\n \nRegards, \nOnline Exams Moderator,\n Hremsoft Nigeria Limited." );

            // Send message
                 Transport.send(message);

               System.out.println("Message Send.....");
             }catch(Exception e){
             e.printStackTrace();
          
           }


            try{ 
                 String email1= emailusernow1;
                 to1 = email1;
                 Properties properties = System.getProperties();
                 properties.setProperty("mail.smtp.host", host);
                 Session session3 = Session.getDefaultInstance(properties);
                 MimeMessage message = new MimeMessage(session3);

                 message.setFrom(new InternetAddress(from));
                 message.addRecipient(Message.RecipientType.TO, new InternetAddress(to1));
                 message.setSubject("Successful Attendance Report on Online Exams Simulation: applications.oes.com.ng..!");
                 message.setText("Dear Instructor, \n \n Your candidate " +userP.getFirstName() + " " +userP.getLastName()+ " with email address "+ userP.getEmail() + "  has clock in into the OES application system on this day.  \n .\n \nRegards, \nOnline Exams Moderator,\n Hremsoft Nigeria Limited." );

            // Send message
                 Transport.send(message);
 
               System.out.println("Message Send.....");
             }catch(Exception e){
             e.printStackTrace();
          
           }

%>



<%
QuestionGeneralSubmitPin answerquestion1= (QuestionGeneralSubmitPin)session1.getAttribute("answerquestion1");

if (null == answerquestion1){
  module = (String)session1.getAttribute("bundle");  %>
    <!-- c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/gview" / -->
<%
}else{
  module = answerquestion1.getBundle();
}

if (userP.getDescriptionOfOrganisation().equals("UBE Bundle")){
  module = "UBE Bundle";
}

if (userP.getDescriptionOfOrganisation().equals("UPE Bundle")){
  module = "UPE Bundle";
}

FrameworkReportsLogic123 report211 = new FrameworkReportsLogic123();
Collection colUsers = report211.getAll10BestCheck("General/OLevel");


%>

<%

int[] lscore = new int[11];
int[] tScore = new int[11];
int[] aScore = new int[11]; 
   FrameworkLoginLogicUTME123 report2 = new FrameworkLoginLogicUTME123();

int tTotalValue = 0;
int tTotalScore = 0;
int ptotalscore = 0;
String[] state = { "Abia" , "Abuja Federal Capital Territory" , "Adamawa" , "Akwa Ibom" , "Anambra" , "Bauchi" , "Bayelsa" , "Benue" , "Borno" , "Cross River" , "Delta" , "Ebonyi" , "Edo" , "Ekiti" , "Enugu" , "Gombe" , "Imo" , "Jigawa" , "Kaduna" , "Kano" , "Katsina" , "Kebbi" , "Kogi" , "Kwara" , "Lagos" , "Nassarawa" , "Niger" , "Ogun" , "Ondo" , "Osun" , "Oyo" , "Plateau" , "Rivers" , "Sokoto" , "Taraba" , "Yobe" , "Zamfara" };
String[] subjects  = {"Mathematics", "English", "Chemistry", "Physics", "Biology", "Economics", "Geography", "Commerce", "Government", "Accounting", "Agriculture"};

UserAnswerHistoryTO[] history = new UserAnswerHistoryTO[11];
double[] judge = new double[11];
double[] position = new double[11];
double[] res = new double[11];

%><%
Collection quest1 ;
UsersTO user2 = (UsersTO)request.getSession().getAttribute("users");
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


Vector grade = new Vector();
FrameworkGeneralLoginLogic123 report21 = new FrameworkGeneralLoginLogic123();
try {
if (null != user2){
quest1  = report21.getMyPerformanceReport(user2.getId());
Iterator it1001 = quest1.iterator();
for (int i=0; it1001.hasNext(); i++ ){   
UserAnswerHistoryTO userAnswerHistoryTO = (UserAnswerHistoryTO)it1001.next();
//history[i] = userAnswerHistoryTO ;
 if (null != userAnswerHistoryTO.getAnswer13()){
if (userAnswerHistoryTO.getAnswer13().equals("OLevel") || userAnswerHistoryTO.getAnswer13().equals("Olevel")){
if (userAnswerHistoryTO.getAnswer5().equals("Mathematics") || userAnswerHistoryTO.getAnswer5().equals("mathematics") ){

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

if (userAnswerHistoryTO.getAnswer5().equals("Biology") || userAnswerHistoryTO.getAnswer5().equals("biology") ){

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

if (userAnswerHistoryTO.getAnswer5().equals("Geography") || userAnswerHistoryTO.getAnswer5().equals("geography") ){

totalScoreExpected7 = totalScoreExpected7 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore7 = realscore7 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[6]=totalScoreExpected7;
lscore[6]= realscore7;

}

if (userAnswerHistoryTO.getAnswer5().equals("Commerce") || userAnswerHistoryTO.getAnswer5().equals("commerce") ){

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

if (userAnswerHistoryTO.getAnswer5().equals("Account") || userAnswerHistoryTO.getAnswer5().equals("account") ){

totalScoreExpected10 = totalScoreExpected10 + new Integer(userAnswerHistoryTO.getAnswer2()).intValue();
realscore10 = realscore10 +  new Integer(userAnswerHistoryTO.getAnswer4()).intValue();
tScore[9]=totalScoreExpected10;
lscore[9]= realscore10;

}

if (userAnswerHistoryTO.getAnswer5().equals("agric") || userAnswerHistoryTO.getAnswer5().equals("Agric") ){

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
<% try {
         //   final double[][] data = new double[][]{   {210, 300, 320, 265, 299},   {200, 304, 201, 201, 340}   };
            DefaultCategoryDataset dataset = new DefaultCategoryDataset();
      for (int p=0; p<subjects.length; p++){
             
             dataset.setValue(lscore[p], "Actual Score Obtained", subjects[p]);
            dataset.setValue(tScore[p], "Total Estimated Score", subjects[p]);
			
	  }
                                /*         String  module = (String)request.getSession().getAttribute("module"); 
                                         String  query4 = (String)request.getSession().getAttribute("query"); 

                                String  year = (String)request.getSession().getAttribute("year"); 
                                String valulesson = "";
                               if (null != year && "" != year ){
                                  valulesson =  "Score History in year " +year + " on module " +module+ " for " +query4 + " Subject";
                                } else {
                                  valulesson = "Score History on Topic " +lesson.getLessonTitle();
                                 }
 */
           // final CategoryDataset dataset = DatasetUtilities.createCategoryDataset(countCtnIn, "", product);

            final JFreeChart chart = ChartFactory.createBarChart3D(user2.getFullName()+" Study and Analysis Pattern So Far",
                   "Prep. Practice For Year 2014/2015 based on O'Level and SSCE Examination", "Score Range", dataset, PlotOrientation.VERTICAL, true, true, false);

            final CategoryPlot plot = chart.getCategoryPlot();
         CategoryAxis xAxis = (CategoryAxis)plot.getDomainAxis();
           xAxis.setCategoryLabelPositions(CategoryLabelPositions.UP_45);
            plot.setForegroundAlpha(0.5f);
          //  plot.setRangeGridLinePaint(new Color(200, 231, 236));
            chart.setBackgroundPaint(new Color(249, 231, 236));
            chart.getTitle().setPaint(Color.blue);
 
     
 
     

            try {
                final ChartRenderingInfo info = new ChartRenderingInfo(new StandardEntityCollection());
                final File file1 = new File("/usr/local/jboss/server/default/deploy/newcgfnspostutme.war/html/images/historyolevelchart.png");
                ChartUtilities.saveChartAsPNG(file1, chart, 600, 500, info);
            } catch (Exception e) {
                out.println(e);
            }

 } catch (Exception e) {
                out.println(e);
            }
tTotalValue =  tScore[0] + tScore[1] + tScore[2] + tScore[3] + tScore[4] + tScore[5] + tScore[6] + tScore[7] + tScore[8] + tScore[9] + tScore[10] ;
tTotalScore = lscore[0] + lscore[1] + lscore[2] + lscore[3] + lscore[4] + lscore[5] + lscore[6] + lscore[7] + lscore[8] + lscore[9] + lscore[10];
ptotalscore = tTotalScore * 5;

%>



	<span class="sitename"><a href="index.html"></a></span>
    <div class="header">

	</div>

	

	<div class="main">
	
		        <table width="100%"><tr align="left"><td width="100%" valign="top"><div align="left" ><table width="100%" border="0"><tr>
		          <td width="2%">&nbsp;</td>
		          <td colspan="3"> <div align="left">Welcome <strong>
		            <input type="hidden" name="channel" value="" id="channel1" /> <input type="hidden" name="channel2" value="" id="channel2" /> <input type="hidden" name="username" value="<%=userP.getUsername()%>" id="user" /><input type="hidden" name="username1" value="" id="chatpartner" />  <c:out value ="${pk.fullName}"/></strong>.</div>    </td>
		          <td> <div align="right"></td>
		          <td>&nbsp;</td>
		          <td><div align="left"><a href="/newcgfnspostutme/portlet_action/newcgfnspostutme/out"> <font color="#0000CC">Logout<img src="<%= request.getContextPath() %>/html/images/logout.jpg"/></font></a> </div></td>
		          <td width="1%">&nbsp;</td>
		        </tr>
		                  <tr>
		                    <td rowspan="3">&nbsp;</td>
		                    <td colspan="6" bgcolor="#CCCCCC">&nbsp;</td>
                            <td rowspan="3">&nbsp;</td>
                  </tr>
		                  <tr>
		                    <td width="16%" ><table  border="1" style="border:thick; border-color:#999999">
 <% if (userP.getSex().equals("Female") && null != userP.getPassportName()){%>
  <tr>
    <td><img src="<%= request.getContextPath() %>/html/images/<%=userP.getPassportName()%>" width="70"/><br/><br/>
<html:form  action="newcgfnspostutme/uploadpic" method="post"  enctype="multipart/form-data">
  <html:file  property="passPortData" styleId="pics"/>
<html:submit/>
</html:form>
</td>
</tr><%}%>
<% if (userP.getSex().equals("Female") && null != userP.getPassportName()){%>
  <tr>
    <td><img src="<%= request.getContextPath() %>/html/images/ssceimages.jpg" width="70"/>
<br/><br/>
<html:form action="newcgfnspostutme/uploadpic" method="post" enctype="multipart/form-data">
  <html:file  property="passPortData" styleId="pics"/>
<html:submit/>
</html:form> 
</td>
  </tr>
<%}%>



<% if (userP.getSex().equals("Male") && null != userP.getPassportName()){%>
  <tr>
    <td><img src="<%= request.getContextPath() %>/html/images/<%=userP.getPassportName()%>" width="70"/><br/><br/>
<html:form action="newcgfnspostutme/uploadpic" method="post" enctype="multipart/form-data">
  <html:file  property="passPortData" styleId="pics"/>
<html:submit/>
</html:form> </td>
</tr><%}%>
<% if (userP.getSex().equals("Male") && null == userP.getPassportName()){%>
  <tr>
    <td><img src="<%= request.getContextPath() %>/html/images/imagesmale.jpg" width="70"/>
<br/><br/>
<html:form action="newcgfnspostutme/uploadpic" method="post" enctype="multipart/form-data">
  <html:file  property="passPortData" styleId="pics"/>
<html:submit/>
</html:form> 
</td>
  </tr>
<%}%>
</table></td>
                            <td width="16%" >&nbsp;</td>
                            <td width="26%" align="right">&nbsp;</td>
			<% String daymessage="Your account balance will be calculated when you login again, thank you.";  %>
                            <td width="20%" align="right"><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/userupdate?id=<%=userid%>"><img src="<%= request.getContextPath() %>/html/images/userp.jpg" width="100"/></a></td>
							<% if (null != daysleft){%>
                            <td width="12%" >You have <strong> <%=daysleft%> </strong> days left.:<div><br/>Chat Connection state: <strong><span id="connection_state"></span></strong></div></td>
                            <td width="14%" ><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/onlinepurchase"><img src="<%= request.getContextPath() %>/html/images/topup.jpg" width="100"/></a> </td>
							<%}%>
							<% if (null == daysleft){%>
                            <td width="40%" ><div align="left"><strong> <%=daymessage%> </strong></div> </td>
                            <td width="14%" ><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/onlinepurchase"><img src="<%= request.getContextPath() %>/html/images/topup.jpg" width="100"/></a> </td>
							<%}%>  </tr>

		                  <tr>
		                    <td colspan="6" bgcolor="#CCCCCC">&nbsp;</td> 
                  </tr>
     <tr>
		                    <td colspan="8" align="center"><br/><br/>
<a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/rschoolhome"><img src="http://applications.oes.com.ng/flash/schoolwork.gif" width="200"/></a> <a href="/newcgfnspostutme/portlet_action/newcgfnspostutme/oesolevelperformance"><img src="http://applications.oes.com.ng/flash/scaschoolwork.gif" width="200"/> </a><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/choosestylee"><img src="http://applications.oes.com.ng/flash/oecsschoolwork.gif" width="200"/> </a><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/choosestylec"><img src="http://applications.oes.com.ng/flash/oesschoolwork.gif" width="200"/> </a>
	</td>
                  </tr>	                  <tr>
		                    <td>&nbsp;</td>
		                    <td colspan="6"><h3 align="left" class="style13">Module Selection. </h3></td>
                            <td>&nbsp;</td>
                  </tr>
		            
		         
		      </table>
		                <table width="100%" border="0">
                       
                          <tr> 
                            <td colspan="3"> <div align="center"><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/oesbest" ><img src="http://applications.oes.com.ng/flash/bestbrains.jpg" width="300" /></a>
      
  
  </div> </td>
                          </tr>
                          <tr>
                            <td colspan="3">

<!-- div class="nav-side-menu">
    <div class="brand">Brand Logo</div>
    <i class="fa fa-bars fa-2x toggle-btn" data-toggle="collapse" data-target="#menu-content"></i>
  
        <div class="menu-list">
  
            <ul id="menu-content" class="menu-content collapse out">
                <li>
                  <a href="#">
                  <i class="fa fa-dashboard fa-lg"></i> Dashboard
                  </a>
                </li>

                <li  data-toggle="collapse" data-target="#products" class="collapsed active">
                  <a href="#"><i class="fa fa-gift fa-lg"></i> UI Elements <span class="arrow"></span></a>
                </li>
                <ul class="sub-menu collapse" id="products">
                    <li class="active"><a href="#">CSS3 Animation</a></li>
                    <li><a href="#">General</a></li>
                    <li><a href="#">Buttons</a></li>
                    <li><a href="#">Tabs & Accordions</a></li>
                    <li><a href="#">Typography</a></li>
                    <li><a href="#">FontAwesome</a></li>
                    <li><a href="#">Slider</a></li>
                    <li><a href="#">Panels</a></li>
                    <li><a href="#">Widgets</a></li>
                    <li><a href="#">Bootstrap Model</a></li>
                </ul>


                <li data-toggle="collapse" data-target="#service" class="collapsed">
                  <a href="#"><i class="fa fa-globe fa-lg"></i> Services <span class="arrow"></span></a>
                </li>  
                <ul class="sub-menu collapse" id="service">
                  <li>New Service 1</li>
                  <li>New Service 2</li>
                  <li>New Service 3</li>
                </ul>


                <li data-toggle="collapse" data-target="#new" class="collapsed">
                  <a href="#"><i class="fa fa-car fa-lg"></i> New <span class="arrow"></span></a>
                </li>
                <ul class="sub-menu collapse" id="new">
                  <li>New New 1</li>
                  <li>New New 2</li>
                  <li>New New 3</li>
                </ul>


                 <li>
                  <a href="#">
                  <i class="fa fa-user fa-lg"></i> Profile
                  </a>
                  </li>

                 <li>
                  <a href="#">
                  <i class="fa fa-users fa-lg"></i> Users
                  </a>
                </li>
            </ul>
     </div>
</div --></td>
                          </tr>
                          <tr>
                            <td colspan="3" align="left"><div>  
 
</div> 
          <div>
               <table align="left">
		          <tr align="right"><td width="956"><div align="center">
                        <table width="938" height="171" align="center" >
                 <% if (module.equals("MSC Bundle")){ %>
                          <tr>
                            <td width="147" rowspan="4"><div align="right" class="style1"></div></td> 
                            <td colspan="2" align="left"><strong>Your OES Master Bundle(s):</strong></td>
                          </tr>
                          <tr>
                            <td width="306" align="left" valign="top"><table width="100%"><tr><td><img src="http://applications.oes.com.ng/flash/images/meebundle.gif"/></td></tr><tr> 
                            <td align="left" valign="top">Change Bundle and Top Up My Account. 
                          </td></tr></table></td>
                            <td width="469" rowspan="3" align="left"><table border="0">
                              <tr>
                                <td colspan="3"><table width="100%">
                                    <tr>
                                      <td><strong>Please note: new questions are being added to the system daily. <br/>
                                            <br/>
                                        Thanks for using OES. <br/>
                                            <br/>
                                        <font color="green">...management.</font> </strong> </td>
                                    </tr>
                                                </tr><tr><td><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/storesoftuser?register=<%=userP.getId()%>_HTML_August/2015/150_Batch1"><img src="http://applications.oes.com.ng/flash/buttonsummer2.jpg" width="200"/> Click It Now To Start Now...</a></td></tr>

                                </table></td>
                              </tr>
                              <tr>
                                <td colspan="2"><strong><u>Go To:</u></strong></td>
                                <td width="198"><strong><u><img src="http://applications.oes.com.ng/flash/enter.gif"/>E-Library: Coming out soon.</u></strong></td>
                              </tr>
                              <tr>
                                <td width="3">&nbsp;</td>
                                <td width="254" valign="top"><table width="100%" border="0"> <tr>
                                      <td colspan="2"><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/rmhome" ><img src="http://applications.oes.com.ng/flash/report1.gif"/>Master Entrance Exams </a></td></tr>
<tr>
                                      <td colspan="2"><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/sathome" ><img src="http://applications.oes.com.ng/flash/report1.gif"/>SAT Exams </a></td></tr>
<tr>
                                      <td colspan="2"><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/ietlshome" ><img src="http://applications.oes.com.ng/flash/report1.gif"/>IETLS Exams</a></td></tr>
<tr>
                                      <td colspan="2"><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/grehome" ><img src="http://applications.oes.com.ng/flash/report1.gif"/>GRE </a></td></tr>
<tr>
                                      <td colspan="2"><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/igcsehome" ><img src="http://applications.oes.com.ng/flash/report1.gif"/>IGCSE </a></td></tr>
<tr>
                                      <td colspan="2"><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/toeflhome" ><img src="http://applications.oes.com.ng/flash/report1.gif"/>TOEFL </a></td></tr></table></td>
                                <td width="198" rowspan="3"><table width="100%" border="0">
                                    <tr>
                                      <td colspan="2"><a href="" >Useful HandBooks on Computer Science (MSc).</a></td>
                                    </tr>
                                    <tr>
                                      <td width="18%"><img src="http://applications.oes.com.ng/flash/report1.gif"/></td>
                                      <td width="82%"><a href="http://applications.oes.com.ng/flash/mscbooks/RISC, CHIP and MIP.docx"><font color="blue">RISC, CHIP and MIP</font></a></td>
                                    </tr>
                                    <tr>
                                      <td><img src="http://applications.oes.com.ng/flash/report1.gif"/></td>
                                      <td><a href="http://applications.oes.com.ng/flash/mscbooks/Rules of Probability.docx"><font color="blue">Rules of Probability</font></a></td>
                                    </tr>
									<tr>
                                      <td><img src="http://applications.oes.com.ng/flash/report1.gif"/></td>
                                      <td><a href="http://applications.oes.com.ng/flash/mscbooks/Signed number representations.docx"><font color="blue">Signed number representations</font></a></td>
                                    </tr>
									<tr>
                                      <td><img src="http://applications.oes.com.ng/flash/report1.gif"/></td>
                                      <td><a href="http://applications.oes.com.ng/flash/mscbooks/SOHO Documents.docx"><font color="blue">SOHO Documents</font></a></td>
                                    </tr>
									<tr>
                                      <td><img src="http://applications.oes.com.ng/flash/report1.gif"/></td>
                                      <td><a href="http://applications.oes.com.ng/flash/mscbooks/10_05_regex.pdf"><font color="blue">10_05_regex</font></a></td>
                                    </tr>
									<tr>
                                      <td><img src="http://applications.oes.com.ng/flash/report1.gif"/></td>
                                      <td><a href="http://applications.oes.com.ng/flash/mscbooks/Automated Logical Reasoning.pdf"><font color="blue">Automated Logical Reasoning</td>
                                    </tr>
									<tr>
                                      <td><img src="http://applications.oes.com.ng/flash/report1.gif"/></td>
                                      <td><a href="http://applications.oes.com.ng/flash/mscbooks/BigOhexamples.pdf"><font color="blue">Big O Examples (Proofing Algorithms)</font></a></td>
                                    </tr>
									<tr>
                                      <td><img src="http://applications.oes.com.ng/flash/report1.gif"/></td>
                                      <td><a href="http://applications.oes.com.ng/flash/mscbooks/Boolean Algebra.pdf"><font color="blue">Boolean Algebra</font></a></td>
                                    </tr>
									<tr>
                                      <td><img src="http://applications.oes.com.ng/flash/report1.gif"/></td>
                                      <td><a href="http://applications.oes.com.ng/flash/mscbooks/CompilerDataStructures99.pdf"><font color="blue">Compiler Data Structures</font></a></td>
                                    </tr>
									<tr>
                                      <td><img src="http://applications.oes.com.ng/flash/report1.gif"/></td>
                                      <td><a href="http://applications.oes.com.ng/flash/mscbooks/context-free.pdf"><font color="blue">Context-Free Graphs </font></a></td>
                                    </tr>
									<tr>
                                      <td><img src="http://applications.oes.com.ng/flash/report1.gif"/></td>
                                      <td><a href="http://applications.oes.com.ng/flash/mscbooks/F8finite state.pdf"><font color="blue">F8 - finite state</font></a></td>
                                    </tr>
									<tr>
                                      <td><img src="http://applications.oes.com.ng/flash/report1.gif"/></td>
                                      <td><a href="http://applications.oes.com.ng/flash/mscbooks/planargraphs.pdf"><font color="blue">Planar Graphs</font></a></td>
                                    </tr>
									<tr>
                                      <td><img src="http://applications.oes.com.ng/flash/report1.gif"/></td>
                                      <td><a href="http://applications.oes.com.ng/flash/mscbooks/lect24-floyd-warshall.pdf"><font color="blue">Floyd-Warshall Algorithms</font></a></td>
                                    </tr>
                                </table></td>
                              </tr>
                              <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                              </tr> 
                              <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                              </tr>
                              <tr>
                                <td colspan="2">&nbsp;</td>
                              </tr>
                            </table></td>
                          </tr>
                        
                          <tr>
                            <td align="left" valign="top">&nbsp;</td>
                          </tr>
<%}%>
                        <% if (module.equals("UPE Bundle")){ %>
                          <tr>
                            <td width="147" rowspan="4"><div align="right" class="style1"></div></td> 
                            <td colspan="2" align="left"><strong>Your OES Bundle(s): Courtesy: JAMB, WAEC, NECO.</strong></td>
                          </tr>
                          <tr>
                            <td width="306" align="left" valign="top"><img src="http://applications.oes.com.ng/flash/images/UPEbundle.gif"/></td>
                            <td width="469" rowspan="3" align="left"><table border="0">
                               <tr>
                                <td colspan="3"><table width="100%">
                                                <tr><td><strong>Please note: new questions are being added to the system. 
                                                              
                                                             <br/> <br/><sup><font color="red">**</font></sup>New Updates on: UPE: <font color="blue">Video Lectures are available on mathematics now.                                                                 <br/> <br/> <font color="red">Our Goal is to make you pass your exams on first sitting. please use the system very well.</font>
                                                                <br/> <br/>Thanks for using OES. You can also add your comments or report on any issue that is affecting the service. <a href="javascript:show('comment')" >Click here</a>.
                                                               <br/> <br/><font color="green">...management. </font>
                                                        </strong>
                                                    </td>
                                                </tr><%-- tr><td><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/storesoftuser?register=<%=userP.getId()%>_HTML_August/2015/150_Batch1"><img src="http://applications.oes.com.ng/flash/buttonsummer2.jpg" width="200"/> Click It Now To Start Now...</a></td></tr --%>
               <% if (null != userP.getParentName()){ %>   
                          </tr><tr><td></td></tr>

            <%}%>

</table>                                </td>
                              </tr>
                              <tr>
                                <td colspan="2"><strong><u>Go To:</u></strong></td>
                                <td width="198"><strong><u><img src="http://applications.oes.com.ng/flash/enter.gif"/>E-Library: Coming out soon.</u></strong></td>
                              </tr>
                              <tr>
                                <td width="3">&nbsp;</td>
                                <td width="254"><!-- a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/rhome" ><img src="http://applications.oes.com.ng/flash/report1.gif"/>Post UTME </a --></td>
                                <td width="198"><a href="http://applications.oes.com.ng/flash/Changchemistry.pdf" >Chemistry Books.</a></td>
                              </tr>
                              <tr> 
                                <td>&nbsp;</td>
                                <td><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/rutmehome">UTME</a></td>
                                <td width="198">Mathematics Books.</td>
                              </tr>
                              <tr>
                                <td>&nbsp;</td>
                                <td><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/rolevelhome">O'Level Exams (WAEC or NECO) </a></td>
                                <td width="198">Physics Books.</td>
                              </tr>
                              <tr> 
                                <td colspan="2">&nbsp;</td> 
                              </tr>
                            </table></td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">Change Bundle and Top Up My Account. <hr/></td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">
<!-- table>
<tr> 
                                <td colspan="3">Welcome! This section will allow you to chat with your classmates. For detail discussions on subjects, topics or questions you are finding difficult, connect with all users on <a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/choosestylec">SCF</a> will empower you to do that.<br/><hr/></td>
                              </tr> 
                                 <tr bgcolor="#cccccc"> 
                                <td>Invite Your Class Group Friends Nationwide</td> <td>Class</td><td>Status</td>
                              </tr -->
                              
                         


            
   
                            
      
<div id="comment3" style="DISPLAY:none"><html:form action ="newcgfnspostutme/commentcontactdetail" method ="Post" enctype="multipart/form-data"><table width="100%">
                                                    <tr><td valign="top"><div align="right">To: </div></td>
                        <td><div align="left">comments@hremsoft.com</div></td></tr>
                        
                         <tr><td valign="top"><div align="right"> </div></td>
                        <td><div align="left"><html:hidden styleClass="teamNoticeBox" property="description" value="OES" /><html:hidden styleClass="teamNoticeBox" property="eventName" value="UPE Bundle" /></div></td></tr>
                      
                      
                                               <tr><td valign="top"><div align="right"> Message</div></td>
                        <td><div align="left"><html:textarea styleClass="teamNoticeBox" property="comment" rows="4" cols="40" /></div></td></tr>
                      
                        <tr>
                        <td  ><div align="right">
                        </div></td>
                        <td  ><div align="left"> 
                                <html:submit>Submit Comment</html:submit>
                        </div></td></html:form></div>
             
    


                          </tr>
<%}%>
                        <% if (module.equals("UBE Bundle")){ %>

                          <tr>
                            <td width="147" rowspan="4"><div align="right" class="style1"></div></td> 
                            <td colspan="2" align="left"><strong>Your OES Bundle(s): Courtesy: WAEC, NECO.</strong></td>
                          </tr>
                          <tr>
                            <td width="259" align="left" valign="top"><img src="http://applications.oes.com.ng/flash/images/ubebundle.gif" /></td>
                            <td width="569" rowspan="3" align="left"><table width="400" border="0">
  <tr>
    <td colspan="3"><strong>Go To: You can also add your comments or report on any issue that is affecting the service. <a href="javascript:show('comment1')" >Click here</a></strong></td>
  </tr>
  <tr>
    <td colspan="2"><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/rjsshome" >Junior Secondary School Exams. (JSS) </a></td>
    <td width="111"><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="<%= request.getContextPath() %>/html/books/Roman Numerals Chart.pdf" >Roman Numerals Chart</a></td>
  </tr>
  <tr>
    <td colspan="2"><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/rubehome">Universal Basic Exams (UBE) Primary 4-6</a></td>
    <td></td>
  </tr>
<tr>
    <td colspan="2"><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/lrubehome">Pre School & Universal Basic Exams (UBE) Classes: Primary 1-3</a></td>
    <td></td>
  </tr>
  <tr>
    <td width="210">&nbsp;</td>
    <td width="0"></td>
    <td></td>
  </tr>
  <!-- tr>
    <td colspan="3"><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/rsofthome"><img src="http://applications.oes.com.ng/flash/buttonsummer2.jpg" width="200"/> Click It Now To Start In August.</a></td>
  </tr -->
  <tr>
    <td colspan="3">&nbsp;</td>
  </tr>
</table></td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">Change Bundle and Top Up My Account. </td>
                          </tr>

                           <tr>
                            <td align="left" valign="top">
                         <div id="comment1" style="DISPLAY:none"><html:form action ="newcgfnspostutme/commentcontactdetail" method ="Post" enctype="multipart/form-data"><table width="100%">
                        
                         <tr><td valign="top"><div align="right">To: </div></td>
                        <td><div align="left">comments@hremsoft.com</div></td></tr>
                        
                         <tr><td valign="top"><div align="right"> </div></td>
                        <td><div align="left"><html:hidden styleClass="teamNoticeBox" property="description" value="OES" /><html:hidden styleClass="teamNoticeBox" property="eventName" value="UBE Bundle" /></div></td></tr>
                      
                      
                                               <tr><td valign="top"><div align="right"> Message</div></td>
                        <td><div align="left"><html:textarea styleClass="teamNoticeBox" property="comment" rows="4" cols="40" /></div></td></tr>
                      
                        <tr>
                        <td  ><div align="right">
                        </div></td>
                        <td  ><div align="left"> 
                                <html:submit>Submit Comment</html:submit>
                        </div></td></html:form></div>   

</td>
                          </tr>
          <%}%>               
                        <% if (module.equals("International Bundle")){ %>


                          <tr>
                            <td width="147"><div align="right" >Select Module: </div></td> 
                            <td colspan="2" align="left"><img name="IGC" src="<%= request.getContextPath() %>/html/images/IGC.gif" width="246" height="100" border="0" id="IGC" usemap="#m_IGC" alt="" /><map name="m_IGC" id="m_IGC">
<area shape="rect" coords="0,0,246,100" href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/nhomeigcse" target="_self" alt="" />
</map></td>
                          </tr>
<%}%>
                        <% if (module.equals("")){ %>
<tr>
                            <td width="147"><div align="right" >Select Module: </div></td> 
                            <td colspan="2" align="left">No Bundle Selected.</td>
                          </tr>
<%}%>
                    </table>
                        <table width="100%" border="0">
                          <tr>
                            <td>&nbsp;</td>
                          </tr>
                        </table>
        </td>
                 </tr>
                          <tr>
                            <td colspan="3"><div class="footer" width="980">

		<span class="left">

		&copy; 2016.</span>

		<span class="right">Powered By: <a href="http://hremsoft.com">Hremsoft Nigeria Limited </a>		</span>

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
		         
    
                  


<div class="chat_box">
<div class="chat_head">Chat With OES Class Colleagues <%=userP.getSchoolClass() %></div>
<div class="chat_body">
                               <%      int num = 0;
Iterator it24 = userfriend.iterator();    
          
 for (; it24.hasNext(); ){ 
    num = num + 1;   
   UsersInfo userfd = (UsersInfo)it24.next();
  if (num < 200 && !userP.getUsername().equals(userfd.getUsername())){
%> 
 
 <div class="user"> 
 <img src="<%= request.getContextPath() %>/html/images/<%=userfd.getPassportName()%>" width="25"/>  <span class="uchname" value="<%=userfd.getFullName()%>_<%=userfd.getUsername()%>" > <%=userfd.getFullName()%>   </span>  <% if (userfd.getAuthorize().booleanValue()){%> <%}else{%>   <%}%>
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


<script src="https://code.jquery.com/jquery-2.1.0-rc1.min.js"></script>



   
<script>

function validateFormOnSubmit(theForm) {
document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/pinnumbera?method=execute"
document.forms[0].submit();

  return true;
} 
</script>

<script type="text/javascript">
$(document).ready(function(){
$("input[type='file']").on("change", function(){
$("#form1").submit();
});
});
</script>


<script>

$(document).ready(function () {
var chat_channel = 'oeschat-'+'<%=userP.getUsername()%>'; 

var channelch23 = document.getElementById("channel1"); 
var channelch24 = document.getElementById("channel2"); 
           
if (channelch24 != "" && channelch23 != ""){
chat_channel = channelch23;
}else if(channelch23 == ""){
chat_channel = channelch24;
}

var subkey ='sub-c-ce334504-8510-11e6-a68c-0619f8945a4f';
var pubkey ='pub-c-9d37fa93-b89f-4e3f-a06e-a4267493950d';
var username ='<%=userP.getUsername()%>';
var country ='Nigeria';
var avatarClassName ='face-' + ((Math.random()* 13 + 1) >>> 0) + 'color-' + ((Math.random()* 10 + 1) >>> 0); 
var myState ={'username': username, 'avatar': avatarClassName, 'location': country};

if (localStorage.getItem('profileExits')){

//initalize the userStte from localstorage...
//youu could also retrieve a user profile from your backend systems

myState.username = localStorage.profileUserName;
myState.avatar = localStorage.profileAvatarClassName;
myState.location = localStorage.profileLocation;

}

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
	},    //end of connect function
	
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
					
					//UI.addChatMessage(msg.text, UI.formatTimeToken(tt), msg.from, msg.avatar);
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

pubnub.addListener({
    
    message: function(m) {
        // handle message
        var channelName = m.actualChannel; // Channel Name if from channel group
        var channelGroup = m.subscribedChannel; // Channel Group if from channel group
        var pubTT = m.timetoken; // Publish timetoken
        var msg = m.message; // The Payload
    },
    presence: function(p) {
        // handle presence
        var action = p.action; // Can be join, leave, state-change or timeout
        var channelName = p.actualChannel; // Channel Name if from channel group
        var occupancy = p.occupancy; // No. of users connected with the channel
        var state = p.state; // User State
        var channelGroup = p.subscribedChannel; // Channel Group if from channel group
        var publishTime = p.timestamp; // Publish timetoken
        var timetoken = p.timetoken;  // Current timetoken
        var uuid = p.uuid; // UUIDs of users who are connected with the channel
    },
    status: function(s) {
        // handle status
    }
})
   


    function publish(){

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

var subj = $('#comment3').val();
;  


if(subj == 'comment'){

show(subj);

} 



</script>