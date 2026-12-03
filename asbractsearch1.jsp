<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%> 
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean" %>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<%@ taglib uri="http://struts.apache.org/tags-logic" prefix="logic" %>

<%@ page language="java" %>
<%@ page contentType="text/html" %>
<%@ page pageEncoding="utf-8" %>
<%@ page errorPage="" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession" %>


<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, com.hremsoft.entity.*,
 com.hremsoft.book.controller.*" %>
<head>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<meta http-equiv="Content-Security-Policy" content="upgrade-insecure-requests"> 


</head>
<%
  HttpSession session1 = request.getSession();
  String[] loca = (String[])session.getAttribute("collectall");




%>
<html>

<body>
                     <html:form action="addschoolaction.do">
                        
                         <table> <tr>
                            <td height="20" align="right" class="">Local Government:                           </td>
                            <td align="left"><html:select property="localGovernmentName" >     
<%
for (int i=0; i<loca.length; i++){
%>
                                                       <html:option value="<%=loca[i]%>"><%=loca[i]%> </html:option>
                                  <% } %>
                        </html:select>
 
                       </td>
                          </tr> </div></table>


</html:form>

  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</html>

