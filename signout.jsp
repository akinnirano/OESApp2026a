<%@ page language="java" contentType="text/html" pageEncoding="utf-8" %>
<%
  if (session != null) session.invalidate();
  response.sendRedirect(request.getContextPath() + "/view.do");
%>
