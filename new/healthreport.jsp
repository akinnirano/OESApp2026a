<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%> 
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean" %>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<%@ taglib uri="http://struts.apache.org/tags-logic" prefix="logic" %>

<%@ page language="java" %>
<%@ page contentType="text/html" %>
<%@ page pageEncoding="utf-8" %>
<%@ page errorPage="" %>


<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, com.hremsoft.frameworkbusinesslogic.frameworkaction.nurse.*,
 com.hremsoft.cgfns.controller.formbean.*,
com.hremsoft.oes.*" %>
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
<html>

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=Edge">
    <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
    <title>OES | Health Report From eThermometer</title>
    <!-- Favicon-->
    <link rel="icon" href="favicon.ico" type="image/x-icon">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css?family=Roboto:400,700&subset=latin,cyrillic-ext" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" type="text/css">

    <!-- Bootstrap Core Css -->
    <link href="<%= request.getContextPath() %>/new/plugins/bootstrap/css/bootstrap.css" rel="stylesheet">

    <!-- Waves Effect Css -->
    <link href="<%= request.getContextPath() %>/new/plugins/node-waves/waves.css" rel="stylesheet" />

    <!-- Animation Css -->
    <link href="<%= request.getContextPath() %>/new/plugins/animate-css/animate.css" rel="stylesheet" />

    <!-- Morris Chart Css-->
    <link href="<%= request.getContextPath() %>/new/plugins/morrisjs/morris.css" rel="stylesheet" />

    <!-- Custom Css -->
    <link href="<%= request.getContextPath() %>/new/css/style.css" rel="stylesheet">

    <!-- AdminBSB Themes. You can choose a theme from css/themes instead of get all themes -->
    <link href="<%= request.getContextPath() %>/new/css/themes/all-themes.css" rel="stylesheet" />

    <script>
function validateFormOnSubmit(theForm) {
var reason = "";

var studentfee= document.getElementById ("studentfee").value; 
if(studentfee== "" ){ alert('Please enter the School Fees'); return false; }  
	
var testdone= document.getElementById ("classarm"); if(testdone.value  == "" )  { alert('Please enter classroom associated with');  return false;    }   

document.forms[0].action = "addoutstandingaction.do?method=execute";  
document.forms[0].submit();
  return true;
} 
 
<%

  HttpSession session1 = request.getSession();
SchoolHealth shealth = (SchoolHealth)session1.getAttribute("schoolhealth");

%>

 </script>
</head>

<body>
<style>
	.rows{
		display: flex;
	}

	.rows:nth-child(2n){
		background: #ccc;
	}
	
	.rows .col{
		width: 45%;
		padding: 5%;
	}

	.rows .col:first-child{
		border-right: 1px solid #e1e1e1;
	}

.full-width{
	width: 50%;
}


</style>

Thank your for using OES e-thermometer. You information has been registered. Should there be an issue, we will contact you.
		<div class = "full-width>
<div class = "rows">
				<div class = "col">
                                 Parameter
				</div>

				<div class = "col">
                                  Values
				</div>
			</div>
			<div class = "rows">
				<div class = "col">
                                 SchoolCode
				</div>

				<div class = "col">
                                  <%=shealth.getSchoolcode() %>
				</div>
			</div><div class = "rows">
				<div  class = "col">
                                 Test Type
				</div>

				<div>
                                  <%=shealth.getLabtest() %>
				</div>
			</div>
                        <div class = "rows">
				<div  class = "col">
                                 QR CODE
				</div>

				<div>
                                  <%=shealth.getQrcode() %>
				</div>
			</div>
          <div class = "rows">
				<div  class = "col">
                                Temperature
				</div>

				<div>
                                  <%=shealth.getTemperature() %>
				</div>
			</div>

    <div class = "rows">
				<div  class = "col">
                                Date
				</div>

				<div>
                                  <%=shealth.getDateCreated() %>
				</div>
			</div>

		<div>

  
  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>

</html>

<%-- /c:if --%>