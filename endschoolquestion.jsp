<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="/WEB-INF/struts-html-el"  prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core"%> 
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, 
com.hremsoft.question.controller.*, com.hremsoft.cgfns.ejb.entity.framework.lessons.*, com.hremsoft.question.controller.FrameworkQuestionLogic" %>

<head>
<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />

<link href="../../../../../jboss-4.0.4.GA/jboss-4.0.4.GA/server/default/deploy/facultynames.war/html/common/style.css" rel="stylesheet" type="text/css" />
<style type="text/css">
<!--
.style1 {color: #3399FF}
-->
</style>
<script src="<%= request.getContextPath()%>/html/common/questiontype.js" language="javascript"></script> 

</head>
<%
  HttpSession session1 = request.getSession();
 FrameworkQuestionLogic report = new FrameworkQuestionLogic();

   Collection school3 = report.getAllLessons();                 
			Iterator it = school3.iterator(); 
  
  
  %>
<html:errors property="org.apache.struts.action.GLOBAL_ERROR"/>


<body> 
            <table width="527" border="0" align="center">
                <tr>
                    <td colspan="4"><div align="center"><strong>QUESTION FORM </strong></div></td>
                </tr>
                <tr>
                    <td colspan="4" class="teamNoticeBox">&nbsp;</td>
                </tr>
				<tr>
                    <td colspan="4"><a href ='Javascript:showWithGraphic();' >There are Options With Graphics.</a></td>
                </tr>
                <tr>
                    <td colspan="4"><a href ='Javascript:showWithoutGraphic();' >There are Options without Graphics.</a></td>
                </tr>
                <tr>
                    <td colspan="4"><html:link action ="/question/listq" >List All Questions.</html:link></td>
                </tr>
                 <tr>
                    <td colspan="4"><html:link action ="/question/enterqwithp" >Enter Question with Picture.</html:link></td>
                </tr>
				
                <tr>
                    <td colspan="4"><html:form action = "question/addquest3" method="Post" enctype="multipart/form-data">
                        <table width="100%" border="0">
    
    <tr>
         <td valign="top" colspan=""><div align="right"> Applicable Lesson:</div></td>
         
 		<td colspan="4"><html:select property="lesson">
             
             <html:option  value="">-Select a Lesson-</html:option>
             <% for (; it.hasNext(); ){  
             LessonsInfo lesson = (LessonsInfo)it.next();
             String id = lesson.getId().toString();
             String st = lesson.getLessonTitle();
             %>
             <html:option value="<%=id%>"><%=st%></html:option>   
         <% } %>	 </html:select></td>			 
</tr>
<tr>
                                <td valign="top"><div align="right"><strong>Instructions:</strong></div></td>
                                <td><html:textarea property="instruction" /></td>
                                <td>&nbsp;</td>
                                <td>Should be less than 500 Words.;</td>
                            </tr><tr>
                                <td colspan="4" valign="top"><div align="center"><strong><font color="red">UPLOAD QUESTION PICTURE 
</font>: Please, let the picture be of size 400 x 300 pixels. </strong></div></td>
                            </tr>
                            <tr>
                                <td valign="top"><div align="right"><strong>Question Picture</strong></div></td>
                                <td><html:file property="optionPic" /></td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td valign="top"><div align="right"><strong>Question Type 
</strong></div></td>
                                <td><html:select property="questiontype">
                                        <html:option value="normal">Normal Question with no Picture</html:option>
                                        <html:option value="Pic">Question with emphasis Picture</html:option>

                                        
                                </html:select>		 </td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <%-- tr>
                                <td valign="top"><div align="right"><strong>In-Line Question Emphasis</strong></div></td>
                                <td><html:file property="inlinePic" /></td>
                                <td colspan="2">Only use when Question Type selection is with Picture</td>

                            </tr --%>
                            <tr>
                                <td width="29%" valign="top"><div 
align="right"><strong>Question:</strong></div></td>
                                <td width="27%"><html:textarea property="question" /></td>
                                <td width="23%">&nbsp;</td>
                                <td width="21%">&nbsp;</td>
                            </tr>
                            <%-- tr>
                                <td width="29%" valign="top"><div 
align="right"><strong>Question Contd:</strong></div></td>
                                <td width="27%"><html:textarea property="question2" /></td>
                                <td width="23%">&nbsp;</td>
                                <td width="21%">&nbsp;</td>
                            </tr>
                           <tr>
                                <td width="29%" valign="top"><div 
align="right"><strong>Question Ephasis:</strong></div></td>
                                <td width="27%"><html:textarea property="question3" /></td>
                                <td width="23%">&nbsp;</td>
                                <td width="21%">&nbsp;</td>
                            </tr --%> 
							<tr><td colspan="4">
						   <div id="withgraphic" Style='display:none'><table width="531"> 
						     <tr>
                               <td width="210" valign="top"><div align="right"><strong>Option A: </strong></div></td>
                               <td width="151"><html:file property="optionAP" /></td>
                                <td width="84">&nbsp;</td>
                                <td width="66">&nbsp;</td>
                            </tr>
                            <tr>
                                <td valign="top"><div align="right"><strong>Option B: </strong></div></td>
                                <td><html:file property="optionBP"/></td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td valign="top"><div align="right"><strong>Option C: 
</strong></div></td>
                                <td><html:file property="optionCP" /></td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td valign="top"><div align="right"><strong>Option D: 
</strong></div></td>
                                <td><html:file property="optionDP" /></td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            
                            <tr>
                                <td valign="top"><div align="right"><strong>Option E: 
</strong></div></td>
                                <td><html:file property="optionEP" /></td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr> </table></div></td></tr>
                           <tr><td colspan="4"><div id="withoutgraphic" style='display:'>
						   <table width="531"> 
						     <tr>
                               <td width="210" valign="top"><div align="right"><strong>Option A: </strong></div></td>
                               <td width="151"><html:textarea property="optionA" /></td>
                                <td width="84">&nbsp;</td>
                                <td width="66">&nbsp;</td>
                            </tr>
                            <tr>
                                <td valign="top"><div align="right"><strong>Option B: </strong></div></td>
                                <td><html:textarea property="optionB"/></td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td valign="top"><div align="right"><strong>Option C: 
</strong></div></td>
                                <td><html:textarea property="optionC" /></td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td valign="top"><div align="right"><strong>Option D: 
</strong></div></td>
                                <td><html:textarea property="optionD" /></td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            
                            <tr>
                                <td valign="top"><div align="right"><strong>Option E: 
</strong></div></td>
                                <td><html:textarea property="optionE" /></td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr> </table></div></td></tr>
                            <tr>

         <td valign="top" colspan=""><div align="right"> select section:</div></td>
         
 		<td colspan="4"><html:select property="section">
             
             <html:option  value="">-Select a Section / Exams -</html:option>
           <html:option value="UEE">UEE</html:option>
                <html:option value="UPE">UPE</html:option>
                <html:option value="O'Level">O'Level</html:option>
                <html:option value="JSS">JSS</html:option>
                <html:option value="UBE">UBE</html:option>
  
	 </html:select></td>			 
</tr>
                            <tr>
                            <td align="right">
                               UME Subject:&nbsp;&nbsp;
                               </td>
                            <td align="left"><html:select styleClass="teamNoticeBox" property="umesubject">
                <html:option value="">--Choose a Subject--</html:option>
                <html:option value="Mathematics">Mathematics</html:option>
                <html:option value="English">English</html:option>
                <html:option value="Literature in English">Literature in English</html:option>
                <html:option value="Chemistry">Chemistry</html:option>
                <html:option value="Economics">Economics</html:option>
                <html:option value="Physics">Physics</html:option>
                <html:option value="Geography">Geography</html:option>
                <html:option value="History">History</html:option>
                <html:option value="Bible">Bible</html:option>
                <html:option value="Biology">Biology</html:option>
                 <html:option value="Government">Government</html:option>
                <html:option value="Accounting">Accounting</html:option>
                <html:option value="Futher Mathematics">Futher Mathematics</html:option>
                <html:option value="Commerce">Commerce</html:option>
                <html:option value="Business Studies">Business Studies</html:option>
                <html:option value="Social Studies">Social Studies</html:option>
                <html:option value="Computer Studies">Computer Studies</html:option>
                <html:option value="Integrated Science">Business Science</html:option>
                <html:option value="Introductory Technology">Introductory Technology</html:option>
                <html:option value="Agriculture Science">Agriculture Science</html:option>
                <html:option value="Home Economics">Home Economics</html:option>
                <html:option value="Fine Arts">Fine Arts</html:option>



              
            </html:select> </td>
                             <td>&nbsp;</td>
                                <td>&nbsp;</td>
                          </tr>
                            
                            <tr>
                            <td align="right">
                               UME Year:&nbsp;&nbsp;
                               </td>
                            <td align="left"><html:select styleClass="teamNoticeBox" property="umeyear">
                <html:option value="1978">1978</html:option>
                <html:option value="1979">1979</html:option>
                <html:option value="1980">1980</html:option>
                <html:option value="1981">1981</html:option>
                <html:option value="1982">1982</html:option>
                <html:option value="1983">1983</html:option>
                <html:option value="1984">1984</html:option>
                <html:option value="1985">1985</html:option>
                <html:option value="1986">1986</html:option>
                <html:option value="1987">1987</html:option>
                <html:option value="1988">1988</html:option>
                <html:option value="1989">1989</html:option>
                <html:option value="1990">1990</html:option>
                <html:option value="1991">1991</html:option>
                <html:option value="1992">1992</html:option>
                <html:option value="1993">1993</html:option>
                <html:option value="1994">1994</html:option>
                <html:option value="1995">1995</html:option>
                <html:option value="1996">1996</html:option>
                <html:option value="1997">1997</html:option>
                <html:option value="1998">1998</html:option>
                <html:option value="1999">1999</html:option>
                <html:option value="2000">2000</html:option>
                <html:option value="2001">2001</html:option>
                <html:option value="2002">2002</html:option>
                <html:option value="2003">2003</html:option>
                <html:option value="2004">2004</html:option>
                <html:option value="2005">2005</html:option>
                <html:option value="2006">2006</html:option>
                <html:option value="2007">2007</html:option>
                <html:option value="2008">2008</html:option>
                <html:option value="2009">2009</html:option>
                <html:option value="2010">2010</html:option>
 <html:option value="2011">2011</html:option>
                <html:option value="2012">2012</html:option>
                <html:option value="2013">2013</html:option>
                <html:option value="2014">2014</html:option>
                <html:option value="2015">2015</html:option>
                <html:option value="2016">2016</html:option>
                <html:option value="2017">2017</html:option>
            </html:select> </td>
                           <td>&nbsp;</td>
                           <td>&nbsp;</td>
                          </tr>
                          
                            <tr>
                                <td valign="top"><div align="right"><strong>Description Option / Question Type
</strong></div></td>
                                <td><html:select property="descriptionOption">
                                        <html:option value="Radio">Objective Questions</html:option>
                                        <html:option value="Theory">Theory Questions</html:option>
                                        <%-- html:option value="Gap">Fill in the Gap</html:option --%>
                                        
                                </html:select>		 </td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td valign="top">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            
                            <tr>
                                <td valign="top">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            
                            <tr>
                                <td colspan="4" valign="top"><div align="center"><strong>ANSWER FORM 
</strong></div></td>
                            </tr>
                            <tr>
                                <td valign="top"><div 
align="right"><strong>Answer:</strong></div></td>
                                <td><html:textarea property="answer" /></td>
                                <td>Please, copy exact correct answer option you have and paste it here. </td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td valign="top"><div 
align="right"><strong>Reasons:</strong></div></td>
                                <td><html:textarea property="reasons" /></td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td valign="top"><div align="right"><strong>Answer Picture</strong></div></td>
                                <td><html:file property="ansPic" /></td>
                                <td>Please note that there is a standard no Picture jpg.</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td valign="top">&nbsp;</td>
                                <td><html:submit property="operation"><bean:message key="app.hremsoft.questionenter"/></html:submit></td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                    </table></html:form></td>
                </tr>
                
                <tr>
                    <td colspan="4">&nbsp;</td>
                </tr>
                
                <tr>
                    <td colspan="4" class="teamNoticeBox">&nbsp;</td>
                </tr>
            </table>
        
  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
		
		<script language="javascript" >
function showWithGraphic(id) {
		document.getElementById("withgraphic").style.display = "";
		document.getElementById("withoutgraphic").style.display = "none";
   }

 function showWithoutGraphic() {
		document.getElementById("withgraphic").style.display = "none";
		document.getElementById("withoutgraphic").style.display = "";
   }

</script>