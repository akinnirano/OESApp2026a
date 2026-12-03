<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="http://portals.apache.org/bridges/struts/tags-portlet-html" prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core"%>
<%@ page language="java" %>
<%@ page contentType="text/html; charset=utf-8" language="java" import="java.sql.*" errorPage="" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.*,
com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.FrameworkLoginLogic10, com.hremsoft.cgfns.ejb.entity.framework.lessons.LessonsTO,
com.hremsoft.cgfns.ejb.entity.framework.users.*, com.hremsoft.cgfns.ejb.entity.hosipital.nurse.conuseling.umeuniversity.*, com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.*" %>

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

<%
  HttpSession session1 = request.getSession();
 String user = (String)session1.getAttribute("USER"); 
  String module = (String)session1.getAttribute("bundle");
Integer daysleft= (Integer)session1.getAttribute("daysleft");
 UsersTO userP = (UsersTO)session1.getAttribute("users");
 String  country = userP.getCountryOfOrigin();
 String  state = userP.getStateOfOrigin();
 String  userid = userP.getId().toString();
   FrameworkTeachLogic12 report2 = new FrameworkTeachLogic12();
   Collection allSchool = report2.getAllSchoolForExams();
Collection allLesson = new ArrayList();
Collection sch = new ArrayList();

   Iterator it3= null;
try{

   allLesson = report2.getAllQuestionsForSchool(userP.getParentName());
}catch(Exception e){
e.printStackTrace();
}
   it3= allLesson.iterator();
  sch = allSchool;
   Iterator it1= allSchool.iterator();
   Iterator it2= sch.iterator();
Iterator it5= allSchool.iterator();


%>
  

<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Registration Accepted</title>

<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />

<script src="<%= request.getContextPath() %>/html/common/1289124521.js" type="text/javascript"></script>

<script>

function validateFormOnSubmit(theForm) {

document.forms[0].action = "/oesadmin/portlet_action/oesadmin/usera?method=execute"
           document.forms[0].submit();

  return true;
} 
</script>
<script src="<%= request.getContextPath() %>/html/portlet/hremsoftcgfns/Scripts/AC_RunActiveContent.js" type="text/javascript"></script>
</head>

<body>

<div class="outer-container" align="center">

<div class="inner-container">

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
		          <td><div align="left"><a href="/oesadmin/portlet_action/oesadmin/out"> <font color="#0000CC">Logout</font></a>                              
                                    |               <span>  You have <strong> <%=daysleft%> </strong> days left. </span>   </div></td>
		          <td width="1%">&nbsp;</td>
		        </tr>
		                  <tr> 
		                    <td rowspan="3">&nbsp;</td>
		                    <td colspan="6" bgcolor="#CCCCCC">&nbsp;</td> 
                            <td rowspan="3">&nbsp;</td>  
                  </tr>
		                  <tr>
                            <td width="16%" ><a href="javascript:show('addschool');hide('addteacher');hide('addassignment');hide('addquestion');hide('addattach')" ><img src="<%= request.getContextPath() %>/html/images/schoolc.jpg" width="140" /></a></td>

		            <td width="16%" ><a href="javascript:hide('addschool');show('addteacher');hide('addassignment');hide('addquestion');hide('addattach')" ><img src="<%= request.getContextPath() %>/html/images/teacher.jpg" width="140" /></a></td>
                            <td width="16%" ><a href="javascript:hide('addschool');hide('addteacher');show('addassignment');hide('addquestion');hide('addattach')" ><img src="<%= request.getContextPath() %>/html/images/assignmentc.jpg" width="140" /></a></td>
                            <td width="16%" ><a href="javascript:hide('addschool');hide('addteacher');hide('addassignment');show('addquestion');hide('addattach')" ><img src="<%= request.getContextPath() %>/html/images/assignment.jpg" width="140" /></a></td>
                            <td width="16%" ><a href="javascript:hide('addschool');hide('addteacher');hide('addassignment');hide('addquestion');show('addattach')" ><img src="<%= request.getContextPath() %>/html/images/emailappoint.jpg" width="140" /></a></td>
                            <td width="16%" ><%-- a href="schoolreport" ><img src="<%= request.getContextPath() %>/html/images/reportsheet.jpg" width="140" /></a --%></td>
                        
                  </tr>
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
		                  <tr>
		                    <td rowspan="2">&nbsp;</td>
	                        <td colspan="6">&nbsp;</td>
	                        <td rowspan="2">&nbsp;</td>
	                    </tr>
		         
		      </table>
		                <table width="100%" border="0">
                          <tr>
                            <td colspan="3">&nbsp;</td>
                          </tr>
                           
                          <tr>
                            <td colspan="3">&nbsp;</td>
                          </tr>
                          <tr>
                            <td colspan="3"> <div align="center">
    <h3>&nbsp;</h3> 
  </div> </td>
                          </tr>
                          <tr>
                            <td colspan="3"><div id="addschool" style="DISPLAY:none">
<html:form action ="oesadmin/addschoolcomment" method ="Post" enctype="multipart/form-data">
<table width="100%">
                        
                        
                         <tr><td valign="top"><div align="right"><span><font color="red">***</font></span>Contact Person: </div></td>
                        <td><div align="left"><input name="lead" type="text" id="lead"></div></td></tr>
                          <tr><td valign="top"><div align="right"><span><font color="red">***</font></span>Acromyn Name: </div></td>
                        <td><div align="left"><input name="acromyn" type="text" id="acromyn"> e.g HW</div></td></tr>
                         <tr><td valign="top"><div align="right"><span><font color="red">***</font></span>School Name:  </div></td>
                           
                         <td><div align="left"><input name="school" type="text" id="schoolname"> e.g HoneyWell School<html:hidden styleClass="teamNoticeBox" property="eventName" value="Content Administration" /></div></td></tr>
                       <tr>
                                                 <td valign="top"><div
                                  align="right"><strong>School Logo Picture only </strong></div></td>
                                                   <td><html:file property="fileName" /></td>
                                
                                                 </tr>
                      
                                               <tr><td valign="top"><div align="right"> <span><font color="red">***</font></span>Address / State / LocalGovernment Area:</div></td>
                        <td><div align="left"><html:textarea styleClass="teamNoticeBox" property="comment" rows="4" cols="40" /></div>

</div></td></tr>
                      
                        <tr>
                        <td  ><div align="right">
                         </div></td>
                        <td  ><div align="left"> 
                                <html:submit>Submit School Details</html:submit>
                        </div></td></table></html:form></div>

<%-- div id="addadminschool" style="DISPLAY:none">
<html:form action ="oesadmin/addadmin" method ="Post" enctype="multipart/form-data">
<table width="100%">
                        
                        
                         <tr><td valign="top"><div align="right"><span><font color="red">***</font></span>Contact Person: </div></td>
                        <td><div align="left"><input name="lead" type="text" id="lead"></div></td></tr>
                          <tr><td valign="top"><div align="right"><span><font color="red">***</font></span>Acromyn Name: </div></td>
                        <td><div align="left"><input name="acromyn" type="text" id="acromyn"> e.g HW</div></td></tr>
                         <tr><td valign="top"><div align="right"><span><font color="red">***</font></span>School Name:  </div></td>
                                       

                         <td><div align="left"><input name="school" type="text" id="schoolname"> e.g HoneyWell School<html:hidden styleClass="teamNoticeBox" property="eventName" value="Content Administration" /></div></td></tr>
                      
                      
                                               <tr><td valign="top"><div align="right"> <span><font color="red">***</font></span>Address / State / LocalGovernment Area:</div></td>
                        <td><div align="left"><html:textarea styleClass="teamNoticeBox" property="comment" rows="4" cols="40" /></div>

</div></td></tr>
                      
                        <tr>
                        <td  ><div align="right">
                         </div></td>
                        <td  ><div align="left"> 
                                <html:submit>Submit School Details</html:submit>
                        </div></td></table></html:form></div --%>

<div id="addassignment" style="DISPLAY:none">
<html:form action ="oesadmin/lessondetail1" method ="Post" enctype="multipart/form-data"><table width="100%" style="background-image:url(/lesson/html/images/student.jpg); background-position:right; background-repeat:no-repeat">
                        <tr>
                            <td colspan="3" valign="top"><strong>
                                    <a onclick="retrieveURL
                                    ('/lesson/portlet_action/lesson/update');">Find all Registered Lesson</a>
                            </strong></td>
                        </tr>
                        <tr>
                            <td colspan="3" valign="top" class="listViewCalCurrentAppt" height="20"><strong>
                            </strong></td>
            </tr>
                        <tr><td width="38%"><div align="right"> Lesson Name</div></td>
            <td width="62%"><div align="left"><html:text styleClass="teamNoticeBox" property="lessonName"/></div></td></tr>
                        <tr><td><div align="right"> Acronym</div></td>
                        <td><div align="left"><html:text styleClass="teamNoticeBox" property="acronym"/></div></td></tr>
                        
                        <tr><td><div align="right">Lesson Introduction</div></td>
                        <td><div align="left"><html:textarea styleClass="teamNoticeBox" property="lessonDetail"/></div></td></tr>
                        
                        <tr>
                                <td valign="top"><div
align="right"><strong>Question Picture</strong></div></td>
                                <td><html:file property="optionPic" /></td>
                                
                            </tr>
                      <tr>
                               <td><div align="right">Select The School To Attach Assignment</div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="description" styleId="description">
                                  <% for (; it2.hasNext(); ){    
                                    
                                    UmeUniversityTO lessonsEquationTO11 = (UmeUniversityTO)it2.next();
                                           String st = lessonsEquationTO11.getUniversityName();
                                            String[] acro = lessonsEquationTO11.getUniversityNum().split("/");
 
                                    %>
                                              
                                                  <html:option value="<%=acro[0]%>"><%=st%></html:option>
                                              <%}%>                                                         
                                             </html:select></td>					     
                        </tr>                        <td  ><div align="right">
                        </div></td>
                        <td  ><div align="left"> 
                                <html:submit property ="operation"><bean:message key="app.hremsoft.lessonenter"/></html:submit>
                        </div></td>
                        
                      <tr>
                            <td colspan="3" valign="top" class="listViewCalCurrentAppt" height="20"><strong>
                            </strong></td>  
                </table></html:form>

</div>



<div id="addteacher" style="DISPLAY:none" align="center">
   <html:form action ="oesadmin/usera" method ="Post" enctype="multipart/form-data" >
                            <table border="0"cellpadding="3" cellspacing="" bgcolor='' focus="username" style="border:thin; border-top:dotted; border-bottom:dotted;  " width="100%" align="center">

<tr>
    <td colspan="3" ><div align="center"><h2><font>Admin / Teacher's Information Registration </font></h2></div></td>
    </tr>
	<tr>
                           <td colspan="3" align="right"><div align="left">All Information on this Interface is important. 
							<tr>
                           <td colspan="3" align="right" bgcolor="#CCCCCC"><div align="left">All Information on this Interface is important.</div></td>
                           </tr>
                          <tr>
                            <td width="336" align="right"><sup><font color="red"><strong>*</strong></font></sup><bean:message key ="app.hrem.firstname" /></td>
                            <td colspan="2" align="left"><html:text styleClass="teamNoticeBox" property="firstName" styleId="firstName1" /></td>
                          </tr>
                          <tr>
                            <td align="right" class=""> <sup><font color="red"><strong>*</strong></font></sup><bean:message key ="app.hrem.lastname" />:</td>
                            <td colspan="3" align="left"><html:text styleClass="teamNoticeBox" property="lastName" styleId="lastName1" />                          </tr>
                          
                          <tr>
                            <td align="right">Teacher/Admin Email:</td>
                            <td colspan="1" align="left"><html:text styleClass="teamNoticeBox" property="emailAddress" styleId="emailAddress1" /></td>
                            <td align="left"><div class="monthCalBodyDayItem">It is advisable to enter your email or someone email close to you here. If you lose your password, you can use this email to find it.<div></td>
          
                          
                          
                          <tr>
                            <td align="right" class=""> Sex:</td>
                            <td colspan="2"><html:select styleClass="teamNoticeBox" property="sex">
                                <html:option value="Male">Male</html:option>
                                <html:option value="Female">Female</html:option>
                                </html:select></td>
                          </tr>
					      <tr>
                          <td align="right"><sup><font color="red"><strong>*</strong></font></sup>Telephone Number:</td>
                          <td width="72" align="left"><html:text property = "phone" styleClass="teamNoticeBox"  styleId="phone1"/></td>
                          <td width="370" align="left" class="monthCalBodyDayItem">International Phone Format e.g (2348023238832) without + </td>
					      </tr>
                        <tr>
                           <td colspan="3" align="right" bgcolor="#CCCCCC"><div align="left">Teacher's Administrative Role: It is important for better support on education reports administration.  </div></td>
                           </tr>  
                          
                         <tr>
                            <td align="right" class=""> <sup><font color="red"><strong>*</strong></font></sup>Teacher's Class:</td>
                            <td colspan="2"><html:select styleClass="teamNoticeBox" property="schoolClass" styleId="schoolClass1">
                                <html:option value="Pry4">Pry 4 / Basic 4</html:option>
                                <html:option value="Pry5">Pry 5 / Basic 5</html:option>
                                <html:option value="Pry6">Pry 6 / Basic 6</html:option>
                                <html:option value="JSS1">JSS 1 / Basic 7</html:option>
                                <html:option value="JSS2">JSS 2 / Basic 8</html:option>
                                <html:option value="JSS3">JSS 3 / Basic 9</html:option>
                                <html:option value="SSS1">SSS 1 / Basic 10</html:option>
                                <html:option value="SSS2">SSS 2 / Basic 11</html:option>
                                <html:option value="SSS3">SSS 3 / Basic 12</html:option>
                                <html:option value="UTME">UTME Prep. Class</html:option>
                                <html:option value="Post-UTME">Post-UTME Prep. Class</html:option>
                                <html:option value="Coaching">Out of School Prep Coaching Class</html:option>
                                </html:select></td>
                          </tr>
                          <tr>
                            <td align="right"><sup><font color="red"><strong>*</strong></font></sup>Class's Name:</td>
				<td align="left"><html:select styleClass="teamNoticeBox" property="organisationName" styleId="organisationName1">
                                <html:option value="NA">Not Applicable</html:option>
                                 <html:option value="Admin">Administrative</html:option>
                                <html:option value="Class A">Class A</html:option>
                                <html:option value="Class B">Class B</html:option>
                                <html:option value="Class C">Class C</html:option>
                                <html:option value="Class D">Class D</html:option>
                                <html:option value="Class E">Class E</html:option>
                                
                               
                                </html:select> </td>
                          </tr>
                            <tr>
                            <td align="right"><sup><font color="red"><strong>*</strong></font></sup>Administrator's Type:</td>
				<td align="left"><html:select styleClass="teamNoticeBox" property="schoolName" styleId="schoolName1">
                                <html:option value="Director">School Director</html:option>
                                <html:option value="HeadM">HeadMaster/HeadMistress</html:option>
                                <html:option value="Principal">Principal</html:option>
                                <html:option value="V. Principal">V. Principal</html:option>
                                <html:option value="Secretary">Secretary</html:option>
                                <html:option value="Teacher">Teacher</html:option>
                                <html:option value="Lab. Teacher">Lab. Teacher</html:option>
                                <html:option value="Admin">Admin</html:option>
                                <html:option value="IT">IT</html:option>
                               
                                </html:select> </td>
                          </tr>
                           <tr>
                               <td><div align="right">Select The School To Attach Teacher</div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="parent" styleId="parentName1">
                                  <% for (; it1.hasNext(); ){    
                                    
                                    UmeUniversityTO lessonsEquationTO11 = (UmeUniversityTO)it1.next();
                                            String st = lessonsEquationTO11.getUniversityName();
                                            String[] acro = lessonsEquationTO11.getUniversityNum().split("/");
 
                                    %>
                                               
                                                   <html:option value="<%=acro[0]%>"><%=st%></html:option>
                                              <%}%>                                                         
                                             </html:select></td>					     
                        </tr>
                     

                         <tr>
                           <td colspan="3" align="right" bgcolor="#CCCCCC"><div align="left">Login Details: Login Details: Your username & password should not have space in it. Please note this. In case you forget your username and password, kindly check your mail. </div></td>
                           </tr>
      

       
                         <tr>
                         <td colspan="3">&nbsp;</td>
                         </tr>
	
	
          
                         <tr>
                         <td align="right"><sup><font color="red"><strong>***</strong></font></sup><bean:message key ="app.hrem.username" /></td>
                         <td colspan="2" align="left"><html:text styleClass="teamNoticeBox" property="username" styleId="username1" /> </td>
                         </tr>
                         <tr>
                         <td align="right"><sup><font color="red"><strong>***</strong></font></sup><bean:message key ="app.hrem.password" /></td>
                         <td colspan="2" align="left"><html:password styleClass="teamNoticeBox"  property="password" styleId="password1" /></td>
                         </tr>
                         <tr>
                         <td align="right"><sup><font color="red"><strong>***</strong></font></sup><bean:message key ="app.hrem.reenterpassword" />:</td>
                         <td colspan="2" align="left"><html:password styleClass="teamNoticeBox" property="passwordAgain" styleId="passwordAgain1" /></td>
                        </tr>
      
                          
                          
                          <tr> 
                            <td height="20"></td>
                            <td colspan="2"><html:submit>Submit Teachers Details</html:submit>
</td>
                          </tr>
                        </table>
                 </html:form></div>



<div id="addquestion" style="DISPLAY:none" align="center">

 <table width="700" height="100%"  border="0" align="center" cellpadding="3" cellspacing="0">
                <tr>
                    <td width="100%" height="14" align="center"><table width="70%" border="0" align="center">
       <tr>   
         <td colspan="4"><div align="center">All Assignments / Test Topic Title Uploaded</div></td>
       </tr>
       <tr>
         <td colspan="4">&nbsp;</td>
       </tr>
       
       <tr>
         <td width="22%"><strong>Test Key</strong></td>
         <td width="25%"><strong>Assignment / Test Title</strong></td>
         <td width="28%"><strong>Assignment / Test Acromyn</strong></td>
         <td width="25%"><strong>Assignment  Subject</strong></td>
       </tr>
       <tr bgcolor="#CCCCCC">
         <td>&nbsp;</td>
         <td>&nbsp;</td>
         <td>&nbsp;</td>
         <td>&nbsp;</td>
       </tr>
	    <% if(null != it3){ for (; it3.hasNext(); ){    
                                    
                                    LessonsTO lessonsEquationTO11 = (LessonsTO)it3.next();
                                         
                                    %>

	   <tr>
         <td><%= lessonsEquationTO11.getId() %></td>
         <td><%= lessonsEquationTO11.getLessonTitle() %></td>
         <td><%= lessonsEquationTO11.getLessonIntro() %></td>
         <td><%= lessonsEquationTO11.getLessonDetail() %></td>       </tr>
	   <%}}%>
     </table>


</td>
                </tr>
                
                <tr>
                    <td height="14"><hr/><h2>
                            <div align="center" class="style1">
                                Upload Bulk Questions Interface
                            </div>
                    </h2></td>
                </tr>
                <tr>
                <td>
<br />
<br />
<html:form action ="oesadmin/addquestbulk" method ="Post" enctype="multipart/form-data"><table width="100%">
                        <tr>
                            <td colspan="3" valign="top"><strong>
                                    <a onclick="retrieveURL
                                    ('/pin/portlet_action/pin/update');"></a>
                            </strong></td>
                        </tr>
                        <tr>
                            <td colspan="3" valign="top"><strong>
                                    <bean:message key ="app.hremsoft.uploadpindetail" />
                            </strong></td>
                        </tr>
                        <tr><td><div align="right"> Upload Excel Question:</div></td>
                        <td><div align="left"><html:file styleClass="teamNoticeBox" property="fileName"/></div></td></tr>
                       
                        <tr>
                        <td  ><div align="right">
                        </div></td>
                        <td  ><div align="left"> 
                                <html:submit property ="operation"><bean:message key="app.hremsoft.questionenter"/></html:submit>
                        </div></td>
                        
                        
                </table></html:form>
                
          
     
                <tr>
                    <td colspan="3"><div align="right"><span id="pinlist"></span>
                             
                    </div></td>
                </tr>
                
                <tr>
                    <td></td>
                </tr>
            </table></td>
            </tr>
            <tr>
                <td><p></td>
            </tr>
            </table> 
</div>

<div id="addattach" style="DISPLAY:none" align="center">
  <html:form action ="oesadmin/1userat" method ="Post" enctype="multipart/form-data" onsubmit="return validateFormOnSubmit(this);" styleId="myfor"  style="border:thin; border-top:dotted; border-bottom:dotted;  ">
                            <table border="0"cellpadding="3" cellspacing="" bgcolor='' focus="username">

<tr>
    <td colspan="3" ><div align="center"><h2><font>Student's Information Registration </font></h2></div></td>
    </tr>

	<tr>
                           <td colspan="3" align="right"><div align="left">All Information on this Interface is important. However, you can choose to leave out your parent and instructor email address.</div></td>
                           </tr>
                          <tr>
							<tr>
                           <td colspan="3" align="right" bgcolor="#CCCCCC"><div align="left">All Information on this Interface is important.</div></td>
                           </tr>
                          <tr>
                            <td width="336" align="right"><sup><font color="red"><strong>*</strong></font></sup><bean:message key ="app.hrem.firstname" /></td>
                            <td colspan="2" align="left"><html:text styleClass="teamNoticeBox" property="firstName" styleId="firstName" /></td>
                          </tr>
                          <tr>
                            <td align="right" class=""> <sup><font color="red"><strong>*</strong></font></sup><bean:message key ="app.hrem.lastname" />:</td>
                            <td colspan="3" align="left"><html:text styleClass="teamNoticeBox" property="lastName" styleId="lastName" />                          </tr>
                          
                          <tr>
                            <td align="right">Guardian Email:</td>
                            <td colspan="1" align="left"><html:text styleClass="teamNoticeBox" property="emailAddress" styleId="emailAddress" /></td>
                            <td align="left"><div class="monthCalBodyDayItem">It is advisable to enter your email or someone email close to you here. If you lose your password, you can use this email to find it.<div></td>
          
                          </tr>
                           <tr>
                            <td align="right"><sup><font color="red"></font></sup>Instructor Email:</td>
                            <td colspan="1" align="left"><html:text styleClass="teamNoticeBox" property="instructor" styleId="instructor"/> </td>
                            <td width="370" align="left"><a href="javascript:show('addemail')" >Click Here To Assign Teachers To Receive Emails For Subjects</a></td>
                          </tr>
                           <tr>
                            <td align="center" colspan="3" ><div id="addemail" style="DISPLAY:none" align="center"> 
<table width="50%" border="0" align="center">
  <tr>
    <td colspan="2" > <div align="center" ><strong>Class Teachers Emails To Receive Feedback Emails On This Student </strong></div></td>
  </tr>
  <tr>
    <td width="40%"><div align="right">Mathematics:</div></td>
    <td width="60%"><input name= "mathsemail" /></td>
  </tr>
  <tr>
    <td><div align="right">English:</div></td>
    <td><input name= "englishemail" /></td>
  </tr>
  <tr>
    <td><div align="right">Chemistry:</div></td>
    <td><input name= "chemistryemail" /></td>
  </tr>
  <tr>
    <td><div align="right">Physics:</div></td>
    <td><input name= "physicsemail" /></td>
  </tr>
  <tr>
    <td><div align="right">Biology:</div></td> 
    <td><input name= "biologyemail" /></td>
  </tr>
  <tr>
    <td><div align="right">Economics:</div></td>
    <td><input name= "economicsemail" /></td>
  </tr>
  <tr>
    <td><div align="right">Commerce:</div></td>
    <td><input name= "commerceemail" /></td>
  </tr>
  <tr>
    <td><div align="right">History:</div></td>
    <td><input name= "historyemail" /></td>
  </tr>
  <tr>
    <td><div align="right">Literature:</div></td>
    <td><input name= "literaturemail" /></td>
  </tr>
 <tr>
    <td><div align="right">Computer:</div></td>
    <td><input name= "computeremail" /></td>
  </tr>
</table>
                            </div></td>
                          </tr>
                          <tr>
                            <td align="right">
                            <sup><font color="red"></font></sup>Parent Email:</td>
                            <td colspan="2" align="left"><html:text styleClass="teamNoticeBox" property="parent" styleId="parent"/></td>
                          </tr>
                          
                          <tr>
                            <td align="right" class=""> Sex:</td>
                            <td colspan="2"><html:select styleClass="teamNoticeBox" property="sex">
                                <html:option value="Male">Male</html:option>
                                <html:option value="Female">Female</html:option>
                                </html:select></td>
                          </tr>
					      <tr>
                          <td align="right"><sup><font color="red"><strong>*</strong></font></sup>Telephone Number:</td>
                          <td width="72" align="left"><html:text property = "phone" styleClass="teamNoticeBox"  styleId="phone"/></td>
                          <td width="370" align="left" class="monthCalBodyDayItem">International Phone Format e.g (2348023238832) without + </td>
					      </tr>
                        <tr>
                           <td colspan="3" align="right" bgcolor="#CCCCCC"><div align="left">Demography Details: It is important for better support on education reports. The more you select an area the more focus administrators attach to that area.  </div></td>
                           </tr>  
                          
                         <tr>
                            <td align="right" class=""> <sup><font color="red"><strong>*</strong></font></sup>Student Class:</td>
                            <td colspan="2"><html:select styleClass="teamNoticeBox" property="schoolClass" styleId="schoolClass">
                                <html:option value="Pry4">Pry 4 / Basic 4</html:option>
                                <html:option value="Pry5">Pry 5 / Basic 5</html:option>
                                <html:option value="Pry6">Pry 6 / Basic 6</html:option>
                                <html:option value="JSS1">JSS 1 / Basic 7</html:option>
                                <html:option value="JSS2">JSS 2 / Basic 8</html:option>
                                <html:option value="JSS3">JSS 3 / Basic 9</html:option>
                                <html:option value="SSS1">SSS 1 </html:option>
                                <html:option value="SSS2">SSS 2 </html:option>
                                 <html:option value="SSS3">SSS 3 </html:option> 
                                <html:option value="UTME">UTME Prep. Class</html:option>
                                <html:option value="Post-UTME">Post-UTME Prep. Class</html:option>
                                <html:option value="Coaching">Out of School Prep Coaching Class</html:option>
                                </html:select></td> 
                          </tr>
                          <tr>
                            <td align="right"><sup><font color="red"><strong>*</strong></font></sup>Class Name:</td>
				<td align="left"><html:select  styleClass="teamNoticeBox" property="schoolName" >
                                <html:option value="Class A">Class A</html:option>
                                <html:option value="Class B">Class B</html:option>
                                <html:option value="Class C">Class C</html:option>
                                <html:option value="Class D">Class D</html:option>
                                <html:option value="Class E">Class E</html:option>
                                
                               
                                </html:select> </td>
                          </tr>
 
          <tr>
                               <td><div align="right">Select The School To Attach Student</div></td>
                                    <td><html:select styleClass="teamNoticeBox" property="salarypa" styleId="parentName">
                                  <% if (null != it5){ for (; it5.hasNext(); ){    
                                    
                                    UmeUniversityTO lessonsEquationTO11 = (UmeUniversityTO)it5.next();
                                            String st = lessonsEquationTO11.getUniversityName();
                                            String[] acro = lessonsEquationTO11.getUniversityNum().split("/");
                                           if(userP.getParentName().equals(acro[0])){
                                    %>
                                               
                                                  <html:option value="<%=acro[0]%>"><%=st%></html:option>
                                              <%}} }%>                                                         
                                             </html:select></td>					     
                        </tr>

                          <tr>
                              <td colspan="3" align="right">&nbsp;</td>
                              </tr>
                      
					     

                     <tr>
                          <td align="right"> <sup><font color="red"><strong>*</strong></font></sup>Select Country (with states):</td>
                          <td width="72" align="left"> <html:select property ="countryName" styleId="country" value="Nigeria" ></html:select>
</td>
                          <td width="370" align="left"></td>
					      </tr> 
<tr>
                          <td align="right"><sup><font color="red"><strong>*</strong></font></sup> Select State (with Local Government):</td>
                          <td width="72" align="left"><html:select property ="stateName" styleId="state" onchange="retrieveURL('/oesadmin/portlet_action/oesadmin/showlocal?id=' + this.value);"></html:select>
 <script language="javascript">
populateCountries("country", "state");
 </script></td>
                          <td width="370" align="left"></td>
					      </tr>
                         <tr><td align="left"></td>
                          <td align="center" colnspan="2">
                          <div align="center"><span id="model"></span>                   </div>
                         </td>
					      </tr>

                         <tr>
                           <td colspan="3" align="right" bgcolor="#CCCCCC"><div align="left">Login Details: Login Details: Your username & password should not have space in it. Please note this. In case you forget your username and password, kindly check your mail. </div></td>
                           </tr>
      

      
                         <tr>
                         <td colspan="3">&nbsp;</td>
                         </tr>
	
	
          
                         <tr>
                         <td align="right"><sup><font color="red"><strong>***</strong></font></sup><bean:message key ="app.hrem.username" /></td>
                         <td colspan="2" align="left"><html:text styleClass="teamNoticeBox" property="username" styleId="username" /> </td>
                         </tr>
                         <tr>
                         <td align="right"><sup><font color="red"><strong>***</strong></font></sup><bean:message key ="app.hrem.password" /></td>
                         <td colspan="2" align="left"><html:password styleClass="teamNoticeBox"  property="password" styleId="password" /></td>
                         </tr>
                         <tr>
                         <td align="right"><sup><font color="red"><strong>***</strong></font></sup><bean:message key ="app.hrem.reenterpassword" />:</td>
                         <td colspan="2" align="left"><html:password styleClass="teamNoticeBox" property="passwordAgain" styleId="passwordAgain" /></td>
                        </tr>
      
                         
                         
 <tr>
                            <td height="20"></td>
                            <td colspan="2"><html:submit>Submit Student Details</html:submit>
</td>
                          </tr>


                        </table>
                 </html:form>
</div>



</td>
                          </tr>
                          <tr>
                            <td colspan="3" align="left"><div>  
 
</div>  
          <div>
               <table align="left">
		          <tr align="right"><td width="400"><div align="center">
                        <table width="938" height="171" align="center" >

                        <% if (module.equals("Fedreports")){ %>
                          <tr>
                            <td width="147" rowspan="4"><div align="right" class="style1"></div></td> 
                            <td colspan="2" align="left"><strong>Your OES Reports Bundle For Federal Educational Board:</strong></td>
                          </tr>
                          <tr>
                            <td width="306" align="left" valign="top"><img src="http://applications.oes.com.ng/flash/internalreports.jpg" width="320"/></td>
                            <td width="469" rowspan="3" align="left"><table border="0">
                               <tr>
                                <td colspan="3"><table width="100%">
                                                <tr><td><strong>Please note: the reports specified here are based on the students interaction with OES student interface. 
                                                               <br/> <br/>Thanks for using OES.
                                                               <br/> <br/><font color="green">...management.</font>
                                                        </strong>
                                                    </td>
                                                </tr>
                                                </table>
                                </td>
                              </tr>
                              <tr>
                                <td colspan="2"><strong><u>Go To:</u></strong></td>
                                <td width="198"><strong><u></u></strong></td>
                              </tr>
                              <tr>
                                <td width="3">&nbsp;</td>
                                <td width="254"><a href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/ruhome?st=<%=country%>_UEE"><img src="http://applications.oes.com.ng/flash/report1.gif"/>Post UTME Nation Based Report & Study Patterns </a></td>
                                <td width="198"><a href="http://applications.oes.com.ng/flash/Changchemistry.pdf" ></a></td>
                              </tr>
                              <tr> 
                                <td>&nbsp;</td>
                                <td><a href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/rutmeuhome?st=<%=country%>_UPE">UTME Nation Based Report & Study Patterns </a></td>
                                <td width="198"></td>
 
                              </tr>
                              <tr>
                                <td>&nbsp;</td>
                                <td><a href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/roleveluhome?st=<%=country%>_OLevel"><img src="http://applications.oes.com.ng/flash/report1.gif"/>WAEC Nation Based Report & Study Patterns </a></td>
                                <td width="198"></td>

                              </tr>
       <tr>
                                <td>&nbsp;</td>
                                <td><a href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/rjssuhome?st=<%=country%>_JSS"><img src="http://applications.oes.com.ng/flash/report1.gif"/>JSS Nation Based Report & Study Patterns </a></td>
                                <td width="198"></td>

                              </tr>                              <tr> 
                                <td colspan="2">&nbsp;</td>
                              </tr>
                            </table></td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">Change Bundle to State Based Reports. You must have the role to do this. </td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">&nbsp;</td>
                          </tr>
<%}%>
                        <% if (module.equals("Statereports")){ %> 

                          <tr>
                            <td width="147" rowspan="4"><div align="right" class="style1"></div></td> 
                            <td colspan="2" align="left"><strong>Your OES Bundle(s) Reports:</strong></td>
                          </tr>
                          <tr>
                            <td width="306" align="left" valign="top"><img src="http://applications.oes.com.ng/flash/internalreports.jpg" width="300"/></td>
                            <td width="469" rowspan="3" align="left"><table width="335" border="0">
                              <tr>
                                <td colspan="2"><strong>Go To:</strong></td>
                              </tr>
                             <tr>
                                <td width="3">&nbsp;</td>
                                <td width="254"><a href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/rshome?st=<%=state%>_UEE" ><img src="http://applications.oes.com.ng/flash/report1.gif"/>Post UTME State Based Report & Study Patterns </a></td>
                                <td width="198"><a href="http://applications.oes.com.ng/flash/Changchemistry.pdf" ></a></td>
                              </tr>
                              <tr> 
                                <td>&nbsp;</td>
                                <td><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/rutmeshome?st=<%=state%>_UPE">UTME State Based Report & Study Patterns </a></td>
                                <td width="198"></td>
 
                              </tr>
                              <tr>
                                <td>&nbsp;</td>
                                <td><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/rolevelshome?st=<%=state%>_OLevel">WAEC State Based Report & Study Patterns </a></td>
                                <td width="198"></td>

                              </tr>
       <tr>
                                <td>&nbsp;</td>
                                <td><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/rjssshome?st=<%=state%>_JSS">JSS Nation Based Report & Study Patterns </a></td>
                                <td width="198"></td>

                              </tr>
                              <tr>
                                <td colspan="2">&nbsp;</td>
                              </tr>
                            </table></td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">Change Bundle </td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">&nbsp;</td>
                          </tr>
          <%}%>        

<% if (module.equals("Schoolreports")){ %>

                          <tr>
                            <td width="147" rowspan="4"><div align="right" class="style1"></div></td> 
                            <td colspan="2" align="left"><strong>Your OES Bundle(s) Reports:</strong></td>
                          </tr>
                          <tr>
                            <td width="306" align="left" valign="top"><img src="http://applications.oes.com.ng/flash/internalreports.jpg" width="300"/></td>
                            <td width="469" rowspan="3" align="left"><table width="335" border="0">
                              <tr>
                                <td colspan="2"><strong>Go To:</strong></td>
                              </tr>
                             <tr>
                                <td width="3">&nbsp;</td>
                                <td width="254"><a href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/rtuhome?id=<%=userid%>_UPE Bundle_T"><img src="http://applications.oes.com.ng/flash/report1.gif"/>Post UTME School Prep. Based Report & Study Patterns Review </a></td>
                                <td width="198"><a href="http://applications.oes.com.ng/flash/Changchemistry.pdf" ></a></td>
                              </tr>
                              <tr> 
                                <td>&nbsp;</td>
                                <td><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/rutmetuhome?id=<%=userid%>_UPE Bundle_T">UTME School Prep. Based Report & Study Patterns Review </a></td>
                                <td width="198"></td>
 
                              </tr>
                              <tr>
                                <td>&nbsp;</td>
                                <td><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/roleveltuhome?id=<%=userid%>_UPE Bundle_T">WAEC School Prep. Based Report & Study Patterns Review </a></td>
                                <td width="198"></td>

                              </tr>
       <tr>
                                <td>&nbsp;</td>
                                <td><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/rjsstuhome?id=<%=userid%>_UBE Bundle_T">JSS School Prep. Based Report & Study Patterns Review </a></td>
                                <td width="198"></td>

                              </tr>
                              <tr>
                                <td colspan="2">&nbsp;</td>
                              </tr>
                            </table></td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">Change Bundle and Top Up My Account. </td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">&nbsp;</td>
                          </tr>
          <%}%>        
<% if (module.equals("Parentreports")){ %>

                          <tr>
                            <td width="147" rowspan="4"><div align="right" class="style1"></div></td> 
                            <td colspan="2" align="left"><strong>Your OES Bundle(s) Reports:</strong></td>
                          </tr>
                          <tr>
                            <td width="306" align="left" valign="top"><img src="http://applications.oes.com.ng/flash/internalreports.jpg" width="300"/></td>
                            <td width="469" rowspan="3" align="left"><table width="335" border="0">
                              <tr>
                                <td colspan="2"><strong>Go To:</strong></td>
                              </tr>
                            <tr>
                                <td width="3">&nbsp;</td>
                                <td width="254"><a href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/rpuhome?id=<%=userid%>_UPE Bundle_P"><img src="http://applications.oes.com.ng/flash/report1.gif"/>Post UTME Based Report & Study Patterns For Your Child </a></td>
                                <td width="198"><a href="http://applications.oes.com.ng/flash/Changchemistry.pdf" ></a></td>
                              </tr>
                              <tr> 
                                <td>&nbsp;</td>
                                <td><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/rutmepuhome?id=<%=userid%>_UPE Bundle_P">UTME Based Report & Study Patterns For Your Child </a></td>
                                <td width="198"></td>
 
                              </tr>
                              <tr>
                                <td>&nbsp;</td>
                                <td><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/rolevelpuhome?id=<%=userid%>_UPE Bundle_P">WAEC Based Report & Study Patterns For Your Child</a></td>
                                <td width="198"></td>

                              </tr>
       <tr>
                                <td>&nbsp;</td>
                                <td><img src="http://applications.oes.com.ng/flash/report1.gif"/><a href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/rjsspuhome?id=<%=userid%>_UBE Bundle_P">JSS Based Report & Study Patterns For Your Child</a></td>
                                <td width="198"></td>

                              </tr>
                              <tr>
                                <td colspan="2">&nbsp;</td>
                              </tr>
                            </table></td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">Change Bundle and Top Up My Account. </td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">&nbsp;</td>
                          </tr>
          <%}%>               
       
       
                        <% if (module.equals("International Bundle")){ %>


                          <tr>
                            <td width="147"><div align="right" >Select Module: </div></td> 
                            <td colspan="2" align="left"><img name="IGC" src="<%= request.getContextPath() %>/html/images/IGC.gif" width="246" height="100" border="0" id="IGC" usemap="#m_IGC" alt="" /><map name="m_IGC" id="m_IGC">
<area shape="rect" coords="0,0,246,100" href="http://applications.oes.com.ng/oesadmin/portlet_action/oesadmin/nhomeigcse" target="_self" alt="" />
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

		&copy; 2012.</span>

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
		        
        
                  



  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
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
if(subj == 'addschool'){

show(subj);hide('addteacher');hide('addassignment');hide('addquestion');hide('addattach')

} 

if(subj == 'addteacher'){

show(subj);hide('addschool');hide('addassignment');hide('addquestion');hide('addattach')

}

if(subj == 'addassignment'){

show(subj);hide('addschool');hide('addteacher');hide('addquestion');hide('addattach')

}

if(subj == 'addquestion'){

show(subj);hide('addschool');hide('addassignment');hide('addteacher');hide('addattach')

}


if(subj == 'addattach'){

show(subj);hide('addschool');hide('addassignment');hide('addquestion');hide('addteacher')

}

</script>

<script>

function validateFormOnSubmit(theForm) {
var reason = "";

var notValid= "";



var firstName= document.getElementById ("firstName"); if(firstName.value  == "" )  { alert('Please enter your first name ');    }   
alert('Please enter your first name '+firstName.value); 
            var lastName= document.getElementById ("lastName"); if(lastName.value  == "" ){ alert('Please enter your Last name. ');  }  
            var phone= document.getElementById ("phone"); if(phone.value  == "" ){ alert('Please enter your Phone name. ');  }  

	
	//var emailAddress= document.getElementById ("emailAddress"); if(emailAddress.value  == "" )  { alert('Please enter the Student email address');    }   
 
	//var instructor= document.getElementById ("instructor"); if(instructor.value  == "" )  { alert('Please enter the Instructor email address');  return false;    }   
	//var parent= document.getElementById ("parent"); if(parent.value  == "" )  { alert('Please enter the Parent email address');  return false;    }   

            var username= document.getElementById ("username"); if(username.value  == "" ){ alert('Please enter your username. '); }  
	
	var password= document.getElementById ("password"); if(password.value  == "" )  { alert('Please enter your password');      }   
 
		var passwordAgain= document.getElementById ("passwordAgain"); if(passwordAgain.value  == "" )  { alert('Please enter your password again');  notValid = 'notValid';   }
		 if(passwordAgain.value  != password.value )  { alert('Please enter your password again, the password is not the same.');   notValid = 'notValid'; }
if(password.value  != passwordAgain.value  )  { alert('Please enter the same password ');   notValid = 'notValid'; } 

 // reason += validateEmail(instructor);
 // reason += validateEmail(parent);

 // reason += validateEmail(emailAddress);
  reason += validatePhone(phone);
  reason += notValid;

      
  if (reason != "") { 
    alert("Some fields need correction:\n" + reason);
  }else{

        alert('You are using Chrome');
document.forms[0].action = "/oesadmin/portlet_action/oesadmin/1userat?method=execute";
document.forms[0].submit();
     return true;




}


}




function validatePhone(fld) {
    var error = "";
    var stripped = fld.value.replace(/[\(\)\.\-\ ]/g, '');     

   if (fld.value == "") {
        error = "You didn't enter a phone number.\n";
        fld.style.background = 'Yellow';
    } else if (isNaN(parseInt(stripped))) {
        error = "The phone number contains illegal characters.\n";
        fld.style.background = 'Yellow';
    } else if (!(stripped.length == 13)) {
        error = "The phone number is the wrong length. Make sure you included an area code.\n";
        fld.style.background = 'Yellow';
    } 
    return error;
}

function trim(s)
{
  return s.replace(/^\s+|\s+$/, '');
} 

function validateEmail(fld) {
    var error="";
    var tfld = trim(fld.value);                        // value of field with whitespace trimmed off
    var emailFilter = /^[^@]+@[^@.]+\.[^@]*\w\w$/ ;
    var illegalChars= /[\(\)\<\>\,\;\:\\\"\[\]]/ ;
    
    if (fld.value == "") {
        fld.style.background = 'Yellow';
        error = "You didn't enter an email address.\n";
    } else if (!emailFilter.test(tfld)) {              //test email for illegal characters
        fld.style.background = 'Yellow';
        error = "Please enter a valid email address.\n";
    } else if (fld.value.match(illegalChars)) {
        fld.style.background = 'Yellow';
        error = "The email address contains illegal characters.\n";
    } else {
        fld.style.background = 'White';
    }
    return error;
}

function validatePassword(fld) {
    var error = "";
    var illegalChars = /[\W_]/; // allow only letters and numbers 
 
    if (fld.value == "") {
        fld.style.background = 'Yellow';
        error = "You didn't enter a password.\n";
    } else if ((fld.value.length < 7) || (fld.value.length > 15)) {
        error = "The password is the wrong length. \n";
        fld.style.background = 'Yellow';
    } else if (illegalChars.test(fld.value)) {
        error = "The password contains illegal characters.\n";
        fld.style.background = 'Yellow';
    } else if (!((fld.value.search(/(a-z)+/)) && (fld.value.search(/(0-9)+/)))) {
        error = "The password must contain at least one numeral.\n";
        fld.style.background = 'Yellow';
    } else {
        fld.style.background = 'White';
    }
   return error;
}  
</script>
