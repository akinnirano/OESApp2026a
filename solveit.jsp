<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="/WEB-INF/struts-html-el"  prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core"%> 
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, 
com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.FrameworkLoginLogic12, 
com.hremsoft.cgfns.ejb.entity.framework.lessons.*, com.hremsoft.cgfns.ejb.entity.framework.users.*, com.hremsoft.question.controller.FrameworkQuestionLogic" %>



<%
  HttpSession session2 = request.getSession();
FrameworkLoginLogic12 report = new FrameworkLoginLogic12();

 



%>

<head>
<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />

<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>..:: Solveit Forum ::..</title>
<link href="HremsoftJamb/web/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />


<link href="file:///D|/church/HremsoftSmS/web/html/common/default.css" rel="stylesheet" type="text/css" />
<link href="file:///D|/church/HremsoftSmS/web/html/common/style.css" rel="stylesheet" type="text/css" />
<style type="text/css">
<!--
.style1 {font-weight: bold}
-->
</style>
<link href="file:///G|/HremsoftPosterJobReqNegst/web/html/common/style.css" rel="stylesheet" type="text/css" />
<style type="text/css">
<!--
.style2 {color: #009900}
-->
</style>
</head> 

<body>

<div class="outer-container" align="center">

<div class="inner-container">

	<span class="sitename"><a href="index.html"></a></span>
    <div><div class="title" align="center">
		      <div class="slogan">
			    <div align="center">
          <h2><img src="<%= request.getContextPath()%>/html/images/BANNER.jpg" width="989" height="124" /></h2>
          <h2><strong><font color="#006600">OES</font></strong>: SolveIT </h2>
			    </div>
        </div>

	  </div>
		
	</div>
    <table width="100%" border="0" align="center">
      <tr>
        <td><table  border="0" cellspacing="0" cellpadding="3" width="986" align="center">
          <tr>
            <td><table width="100%"  border="0" cellspacing="0" cellpadding="3">
              <tr>
                <td colspan="2" align="right" class="cpUnderlineBig"><div align="left"><img src="<%= request.getContextPath()%>/html/images/add_profile.jpg" width="128" height="46" /> | <img src="<%= request.getContextPath()%>/html/images/add_wall.jpg" width="112" height="46" /> | <a 
href="/cgfnssolutionjss/portlet_action/cgfnssolutionjss/home"><img src="<%= request.getContextPath()%>/html/images/e-_study.jpg" width="245" height="50" /></a></div></td>
                  </tr>
              <tr>
                <td colspan="2" align="right" class="cpUnderlineBig"><div align="left">All Registered <span class="style2">Comments</span><font color="blue">:</font></div></td>
                </tr>
              <tr align="left">
                <td colspan="2" class="cpPartTab"><% 
						UsersTO userDetail = (UsersTO)session2.getAttribute("users");
                        if (userDetail.getPassportName() != null){
%>
                          
                          <img src='<%= request.getContextPath() %>/html/images/<c:out 
value="${users.passportName}" />' height="100" width="100" />  
                <%}else {%>
                          
                                  <img src="<%= request.getContextPath() %>/html/images/defaultpic.jpg"  height="100" width="100"/>
                <%}%>
</td>
                </tr>
<%

%>
              
              <c:choose>
                <c:when test="${co !=null}">
                  <c:forEach var="receipt" items="${users.theGroupType.theComments}"> 
                    <tr align="right">
                      <td width="325" height="12">
                        
                        
                        <table width="100%"  border="0" cellpadding="3" cellspacing="0" >
                          <tr class="cpSecondaryTabLite">
                            <td align="right"><div align="center">
                              <table width="100%" border="0" cellspacing="0" cellpadding="0">
                                <tr>
                                  <th scope="col"><table width="100%" border="0" cellspacing="0" cellpadding="0">
                                    <tr>
                                      <th scope="col"><a href='<%=request.getContextPath()%>/portlet_action/career/aboutshow?id=<c:out value="${receipt.id}"/>' ><% 
						userDetail = (UsersTO)session2.getAttribute("users");
                        if (userDetail.getPassportName() != null){
%>
                          
                          <img src='<%= request.getContextPath() %>/html/images/<c:out 
value="${users.passportName}" />' height="100" width="100" />  
                <%}else {%>
                          
                                  <img src="<%= request.getContextPath() %>/html/images/defaultpic.jpg"  height="100" width="100"/>
                <%}%>
                          
 </a></th>
                            </tr>
                                    
                                    </table></th>
                          </tr>
                                </table>
                    </div></td>
                  </tr>
                          </table>              </td>
                  <td width="643" align="left"><table width="100%"  border="0" cellpadding="3" cellspacing="0" >
                    <tr class="cpSecondaryTabLite">
                      <td align="right"><div align="left">
                        <table width="100%" border="0" cellspacing="0" cellpadding="0">
                          <tr>
                            <td>&nbsp;</td>
                            </tr>
                          <tr>
                            <td>&nbsp;</td>
                          </tr>
                        </table>
                      </div></td>
                  </tr>
                    </table></td>
                </tr>   
                    </c:forEach>
                  </c:when>
                <c:otherwise>
                  <tr>
                    <td >&nbsp;</td>
                        <td colspan="5" ><span class="style1"> No News Available </span></td>
                      </tr>
                  </c:otherwise>
                </c:choose>
              <tr align="right">
                <td colspan="2">
</td>
                  </tr>
              
            </table>              
            <table width="100%" border="0" cellspacing="0" cellpadding="0">
                <tr>
                  <th scope="col"><html:form action ="cgfnssolutionjss/commentcontactdetail" method ="Post" enctype="multipart/form-data"><table width="63%">
                        
                         
                        
                         <tr><td valign="top"><div align="right"> </div></td>
                        <td><div align="left"><html:hidden styleClass="teamNoticeBox" property="eventName" value="JSS" /></div></td></tr>
                      
                      
                                               <tr><td valign="top"><div align="right"> Message</div></td>
                        <td><div align="left"><html:textarea styleClass="teamNoticeBox" property="comment" rows="4" cols="40" /></div></td></tr>
                      
                        <tr>
                        <td  ><div align="right">
                        </div></td>
                        <td  ><div align="left"> 
                                <html:submit property ="operation"><bean:message key="app.hremsoft.commententer"/></html:submit>
                        </div></td>
                        
                        
                </table></html:form></th>
                  </tr>
              </table></td>
            </tr>
        </table></td>
      </tr>
    </table>
</div>

</div>


  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</html>



