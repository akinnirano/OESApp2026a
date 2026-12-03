<%@ page language="java" contentType="text/html" pageEncoding="utf-8" %>
<%
  String loginRole = request.getParameter("role");
  if (loginRole == null || loginRole.length() == 0) loginRole = "Administrator";
  String loginNotice = request.getParameter("notice");
  if (loginNotice == null) loginNotice = "";
%>
<jsp:include page="includes/oes-login.jsp">
  <jsp:param name="role" value="<%= loginRole %>"/>
  <jsp:param name="notice" value="<%= loginNotice %>"/>
</jsp:include>
