<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="/WEB-INF/struts-html-el"  prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core"%> 
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, 
com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.FrameworkLoginLogicJob12, 
com.hremsoft.cgfns.ejb.entity.framework.lessons.*, com.hremsoft.cgfns.ejb.entity.nlt.topic.*,
com.hremsoft.cgfns.ejb.entity.nlt.subtopic.*, com.hremsoft.cgfns.ejb.entity.framework.users.*" %>


<%
  HttpSession session1 = request.getSession();
FrameworkLoginLogicJob12 report = new FrameworkLoginLogicJob12();

   Collection book = report.getAllBooks();                 
			//Iterator it10 = school3.iterator(); 
   System.out.println(""+book);
           session1.setAttribute("co", book);



%>

<head>
<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />

<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>..:: Home - HSC Health Journal ::..</title>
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
    <div class="header"><div class="title" align="center">
		      <div class="slogan">
			    <div align="center">
          <h2><img src="BANNER.jpg" width="989" height="124" /></h2>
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
                <td colspan="2" align="right" class="cpUnderlineBig"><div align="left"><img src="add_profile.jpg" width="128" height="46" /> | <img src="add_wall.jpg" width="112" height="46" /> | <img src="e-_study.jpg" width="245" height="50" /></div></td>
                  </tr>
              <tr>
                <td colspan="2" align="right" class="cpUnderlineBig"><div align="left">All Registered <span class="style2">Comments</span><font color="blue">:</font></div></td>
                </tr>
              <tr align="right">
                <td colspan="2" class="cpPartTab"><a href="ppp" class="cpULink"></a></td>
                </tr>
              
              <c:choose>
                <c:when test="${co !=null}">
                  <c:forEach var="receipt" items="${co}"> 
                    <tr align="right">
                      <td width="203" height="12">
                        
                        
                        <table width="100%"  border="0" cellpadding="3" cellspacing="0" >
                          <tr class="cpSecondaryTabLite">
                            <td align="right"><div align="center">
                              <table width="100%" border="0" cellspacing="0" cellpadding="0">
                                <tr>
                                  <th scope="col"><table width="100%" border="0" cellspacing="0" cellpadding="0">
                                    <tr>
                                      <th scope="col"><a href='<%=request.getContextPath()%>/portlet_action/career/aboutshow?id=<c:out value="${receipt.id}"/>' > <img src='<%= request.getContextPath()%>/html/images/<c:out value="${receipt.bookpicture}" />' width="100" height="105"/> </a></th>
                            </tr>
                                    
                                    </table></th>
                          </tr>
                                </table>
                    </div></td>
                  </tr>
                          </table>              </td>
                  <td width="765" align="left"><table width="100%"  border="0" cellpadding="3" cellspacing="0" >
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
                <td colspan="2">&nbsp;</td>
                  </tr>
              
            </table>              
            <table width="100%" border="0" cellspacing="0" cellpadding="0">
                <tr>
                  <th scope="col">&nbsp;</th>
                    <th scope="col">&nbsp;</th>
                  </tr>
              </table></td>
            </tr>
        </table></td>
      </tr>
    </table>
</div>

</div>

</body>
</html>



