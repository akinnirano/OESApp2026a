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

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Successful Registration</title>
<style type="text/css">
<!--
.style13 {color: #006600}
-->
</style>



<head>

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

<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />

<link href="../../common/default.css" rel="stylesheet" type="text/css">
<script>

function validateFormOnSubmit(theForm) {

document.forms[0].action = "/newcgfnspostutme/portlet_action/newcgfnspostutme/pinnumbera?method=execute"
document.forms[0].submit();

  return true;
} 
</script>
<script src="<%= request.getContextPath() %>/html/portlet/hremsoftcgfns/Scripts/AC_RunActiveContent.js" type="text/javascript"></script>
<link href="../../common/style.css" rel="stylesheet" type="text/css">
</head>

<body>
<c:if test="${empty pk.lastName}">
    <c:redirect url="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/gview" />
  </c:if>

<c:if test="${!empty pk.lastName}">
<div class="outer-container" align="center">

<div class="inner-container">
<%
  HttpSession session1 = request.getSession();
 String user = (String)session1.getAttribute("USER"); 
String module = "";
  module = (String)session1.getAttribute("bundle");
 UsersTO userP = (UsersTO)session1.getAttribute("pk");
 int userid = userP.getId().intValue();

Integer daysleft= (Integer)session1.getAttribute("daysleft");

%>
 
<%
QuestionGeneralSubmitPin answerquestion1= (QuestionGeneralSubmitPin)session1.getAttribute("answerquestion1");

if (null == answerquestion1){
  module = (String)session1.getAttribute("bundle");

}else{
  module = answerquestion1.getBundle();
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
		            <c:out value ="${pk.fullName}"/></strong>.</div>    </td>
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
                            <td width="16%" >&nbsp;</td>
                            <td width="26%" align="right">&nbsp;</td>
			<% String daymessage="Your account balance will be calculated when you login again, thank you.";  %>
                            <td width="20%" align="right"><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/userupdate?id=<%=userid%>"><img src="<%= request.getContextPath() %>/html/images/userp.jpg" width="100"/></a></td>
							<% if (null != daysleft){%>
                            <td width="12%" >You have <strong> <%=daysleft%> </strong> days left. </td>
                            <td width="14%" ><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/onlinepurchase"><img src="<%= request.getContextPath() %>/html/images/topup.jpg" width="100"/></a> </td>
							<%}%>
							<% if (null == daysleft){%>
                            <td width="40%" ><div align="left"><strong> <%=daymessage%> </strong></div></td>
                            <td width="14%" ><a href="http://applications.oes.com.ng/newcgfnspostutme/portlet_action/newcgfnspostutme/onlinepurchase"><img src="<%= request.getContextPath() %>/html/images/topup.jpg" width="100"/></a> </td>
							<%}%>  </tr>

		                  <tr>
		                    <td colspan="6" bgcolor="#CCCCCC">&nbsp;</td>
                  </tr>
		                  <tr>
		                    <td>&nbsp;</td>
		                    <td colspan="6"><h3 align="left" class="style13">Module Selection. </h3></td>
                            <td>&nbsp;</td>
                  </tr>
		                  <tr>
		                    <td colspan="8">&nbsp;</td>
	                    </tr>
		               
		         
		      </table>
		                <table width="100%" border="0">
                       
                          <tr> 
                            <td colspan="3"> <div align="center"><!-- img src="http://applications.oes.com.ng/flash/2015/august1.jpg" width="980" / -->
      <!-- object classid="clsid:D27CDB6E-AE6D-11cf-96B8-444553540000" codebase="http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,19,0" width="400" height="390">
        <param name="movie" value="http://applications.oes.com.ng/flash/ad/samcrony1.swf" />
        <param name="quality" value="high" />
        <embed src="http://applications.oes.com.ng/flash/ad/samcrony1.swf" quality="high" pluginspage="http://www.macromedia.com/go/getflashplayer" type="application/x-shockwave-flash" width="400" height="390"></embed>
      </object -->


   <table width="700" border="0" align="center" style="border-bottom-style:dotted";>

  <tr>
    <td colspan="12"><div align="center"><h2><font color="red">OES BEST 10 (OES BEST BRAINS - WATCH OUT: Starting From January, 2017) </font></h2> : </div></td>
  </tr>
 <tr>
    <td colspan="5">For SSS 1-3 on O'Level Exams</td>
    
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>

    <td>&nbsp;</td>
    <td>&nbsp;</td>
  </tr>
  <tr bgcolor="#00CC00">
    <td colspan="12" bgcolor="#006600">&nbsp;</td>
  </tr>
  <tr>
    <td colspan="5"></td>
    
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>

    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <td colspan="12"><table width="700" border="0">
      <tr>
        <td width="6%"><div align="center"><strong>Position</strong></div></td>
        <td width="12%"><div align="center"><strong>Country</strong></div></td>
        <td width="9%"><div align="center"><strong>State</strong></div></td>
        <td width="17%"><div align="center"><strong>School</strong></div></td>
        <td width="10%"><div align="center"><strong>Student Name</strong></div></td>

        <td width="10%"><div align="center"><strong>Class</strong></div></td>
        <td width="10%"><div align="center"><strong>Score</strong></div></td>
        <td width="13%"><div align="center"><strong>Total Score <br/>Expected </strong></div></td>
        <td width="8%"><div align="center"><strong>Percetage % </strong></div></td>
        <td width="8%"><div align="center"><strong>Points</strong></div></td>
        <td width="7%"><div align="center"><strong>Points % </strong>   </div>       </td>
        </tr>
      <tr bgcolor="#0033CC">
        <td class="style3">&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    <td>&nbsp;</td>

        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        </tr>

<%
if (null != colUsers ){
Iterator it = colUsers.iterator();
DeductionsTO ded = new DeductionsTO();
UsersTO userTO = new UsersTO();
int i5 = 0;
for (int i2=0; it.hasNext(); i2++){ 
                       
       ded = (DeductionsTO)it.next();
     System.out.println("value of users "+ded.getMonthAffected() );
     String[] dateCred = ded.getDueDate().split("/");
     String[] userCred = ded.getMonthAffected().split("/");
   if (userCred[1].equals("OLevel")){
 ++i5; 
          float percent = new Integer(ded.getAmount()).intValue()* 100f / new Integer(ded.getReason()).intValue();
      int pointV = new Integer(ded.getAmount()).intValue()* 5;
    try{
     userTO = report211.getUserDoc(new Integer(userCred[2]));
        
      }catch(Exception e){
      e.printStackTrace();
      }


%>

      <tr>
        <td><%=i5%></td>
        <td><%=dateCred[0]%></td>
        <td><%=dateCred[1]%></td>
        <td><%=userTO.getSchoolName()%></td>
        <td><%=userTO.getFullName()%></td>
        <td><%=userTO.getSchoolClass()%></td>

        <td><%=ded.getAmount()%></td>
        <td><%=ded.getReason()%></td>
        <td><%=percent%></td>
        <td><%=pointV%></td>
        <td><%=percent%></td>
        </tr>
<%}}}%>
    </table></td>
  </tr>
  <tr>
    <td colspan="12" bgcolor="#006600">&nbsp;</td>
  </tr>
<tr>
    <td colspan="12" >&nbsp;</td>
  </tr>
<tr>
    <td colspan="12" >&nbsp;</td>
  </tr>
 <tr>
    <td colspan="5">For JSS 1-3 Exams. </td>
    
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>

    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
  </tr>
  <tr bgcolor="#00CC00">
    <td colspan="12" bgcolor="#FF00CC">&nbsp;</td>
  </tr>
  <tr>
    <td colspan="5"></td>
    
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>

    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <td colspan="12"><table width="700" border="0">
      <tr>
        <td width="6%"><div align="center"><strong>Position</strong></div></td>
        <td width="12%"><div align="center"><strong>Country</strong></div></td>
        <td width="9%"><div align="center"><strong>State</strong></div></td>
        <td width="17%"><div align="center"><strong>School</strong></div></td>
        <td width="10%"><div align="center"><strong>Student Name</strong></div></td>

        <td width="10%"><div align="center"><strong>Class</strong></div></td>
        <td width="10%"><div align="center"><strong>Score</strong></div></td>
        <td width="13%"><div align="center"><strong>Total Score <br/>Expected </strong></div></td>
        <td width="8%"><div align="center"><strong>Percetage % </strong></div></td>
        <td width="8%"><div align="center"><strong>Points</strong></div></td>
        <td width="7%"><div align="center"><strong>Points % </strong>   </div>       </td>
        </tr>
      <tr bgcolor="#0033CC">
        <td class="style3">&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    <td>&nbsp;</td>

        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        </tr>

<%
if (null != colUsers ){
Iterator it = colUsers.iterator();
DeductionsTO ded = new DeductionsTO();
UsersTO userTO = new UsersTO();
int i5 = 0;
for (int i2=0; it.hasNext(); i2++){ 
                      
       ded = (DeductionsTO)it.next();
     System.out.println("value of users "+ded.getMonthAffected() );
     String[] dateCred = ded.getDueDate().split("/");
     String[] userCred = ded.getMonthAffected().split("/");
if (userCred[1].equals("JSS")){
 ++i5;  
          float percent = new Integer(ded.getAmount()).intValue()* 100f / new Integer(ded.getReason()).intValue();
      int pointV = new Integer(ded.getAmount()).intValue()* 5;
    try{
     userTO = report211.getUserDoc(new Integer(userCred[2]));
        
      }catch(Exception e){
      e.printStackTrace();
      }


%>

      <tr>
        <td><%=i5%></td>
        <td><%=dateCred[0]%></td>
        <td><%=dateCred[1]%></td>
        <td><%=userTO.getSchoolName()%></td>
        <td><%=userTO.getFullName()%></td>
        <td><%=userTO.getSchoolClass()%></td>

        <td><%=ded.getAmount()%></td>
        <td><%=ded.getReason()%></td>
        <td><%=percent%></td>
        <td><%=pointV%></td>
        <td><%=percent%></td>
        </tr>
<%}}}%>
    </table></td>
  </tr>
  <tr>
    <td colspan="12" bgcolor="#FF00CC">&nbsp;</td>
  </tr>


<tr>
    <td colspan="12" >&nbsp;</td>
  </tr>
<tr>
    <td colspan="12" >&nbsp;</td>
  </tr>
 <tr>
    <td colspan="5">For Primary 4-6 Common Entrance Exams.</td>
    
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>

    <td>&nbsp;</td>
  </tr>
  <tr bgcolor="#00CC00">
    <td colspan="12" bgcolor="#FF0000">&nbsp;</td>
  </tr>
  <tr>
    <td colspan="5"></td>
    
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
  </tr>
  <tr>
    <td colspan="12"><table width="700" border="0">
      <tr>
        <td width="6%"><div align="center"><strong>Position</strong></div></td>
        <td width="12%"><div align="center"><strong>Country</strong></div></td>
        <td width="9%"><div align="center"><strong>State</strong></div></td>
        <td width="17%"><div align="center"><strong>School</strong></div></td>
        <td width="10%"><div align="center"><strong>Student Name</strong></div></td>

        <td width="10%"><div align="center"><strong>Class</strong></div></td>
        <td width="10%"><div align="center"><strong>Score</strong></div></td>
        <td width="13%"><div align="center"><strong>Total Score <br/>Expected </strong></div></td>
        <td width="8%"><div align="center"><strong>Percetage % </strong></div></td>
        <td width="8%"><div align="center"><strong>Points</strong></div></td>
        <td width="7%"><div align="center"><strong>Points % </strong>   </div>       </td>
        </tr>
      <tr bgcolor="#0033CC">
        <td class="style3">&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>

        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        </tr>

<%
if (null != colUsers ){
Iterator it = colUsers.iterator();
DeductionsTO ded = new DeductionsTO();
UsersTO userTO = new UsersTO();
int i5 = 0;
for (int i2=0; it.hasNext(); i2++){ 
                         
       ded = (DeductionsTO)it.next();
     System.out.println("value of users "+ded.getMonthAffected() );
     String[] dateCred = ded.getDueDate().split("/");
     String[] userCred = ded.getMonthAffected().split("/");
if (userCred[1].equals("PRI")){
++i5;
          float percent = new Integer(ded.getAmount()).intValue()* 100f / new Integer(ded.getReason()).intValue();
      int pointV = new Integer(ded.getAmount()).intValue()* 5;
    try{
     userTO = report211.getUserDoc(new Integer(userCred[2]));
        
      }catch(Exception e){
      e.printStackTrace();
      }


%>

      <tr>
        <td><%=i5%></td>
        <td><%=dateCred[0]%></td>
        <td><%=dateCred[1]%></td>
        <td><%=userTO.getSchoolName()%></td>
        <td><%=userTO.getFullName()%></td>
        <td><%=userTO.getSchoolClass()%></td>

        <td><%=ded.getAmount()%></td>
        <td><%=ded.getReason()%></td>
        <td><%=percent%></td>
        <td><%=pointV%></td>
        <td><%=percent%></td>
        </tr>
<%}}}%>
    </table></td>
  </tr>
  <tr>
    <td colspan="12" bgcolor="#FF0000">&nbsp;</td>
  </tr>


</table>
  
  </div> </td>
                          </tr>
                          <tr>
                            <td colspan="3">&nbsp;</td>
                          </tr>
                          <tr>
                            <td colspan="3" align="left"><div>  
 
</div> 
          <div>
               <table align="left">
		          <tr align="right"><td width="956"><div align="center">
                       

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