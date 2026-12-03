<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="http://portals.apache.org/bridges/struts/tags-portlet-html" prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>

<%@ page language="java" %>
<%@ page contentType="text/html; charset=utf-8" language="java" import="java.sql.*" errorPage="" %>


<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>OES Ex-Login Page</title>

<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />

<link href="../../common/default.css" rel="stylesheet" type="text/css">
<style type="text/css">
<!--
.style1 {color: #FF0000}
.style2 {color: #000099}
.style3 {
	font-family: "Comic Sans MS";
	color: #FFCC00;
}
.style4 {color: #660000}
.style5 {
	font-family: "Comic Sans MS";
	color: #009933;
}
.style6 {color: #FFFFFF}
-->
</style>
<script src="Scripts/AC_RunActiveContent.js" type="text/javascript"></script>
</head>

<body>

<div class="outer-container" align="center">

<div class="inner-container">

	<span class="sitename"><a href="index.html"></a></span>
    <div class="header"><div class="title" align="center">
		      <div class="slogan">
			    <div align="center">
			      <h2 class="style6">Pin Information</h2>
			    </div>
        </div>

	  </div>
		
	</div>

     
  <div class="main">		
		
		<div class="content">

			<h3 align="left">Please Enter Pin Again. </h3><br/>
                         <font color="red">Please, enter your pin number. The login limit of the one you entered is exceeded. <br/>You need the pin to access the resources. Thank you.</font>

		  <div class="descr"><table>
		          <tr align="right"><td width="400"><div align="center"><html:form action="newcgfnspostutme/pinnumber">
                        <table focus="pinnumber">
                          <tr>
                            <%-- td>     <a href="http://naijaexamsecrets.com/c/portal/layout?p_l_id=PUB.1011.22"> Need a pin, click here. </a>                    </td>
                          <td align="left"> <a href="http://naijaexamsecrets.com/c/portal/layout?p_l_id=PUB.1011.22"><img alt="" width="77" height="74" src="/image/image_gallery?img_id=31" /></a>                         </td><td><font color="red">Important for participation</font></td --%>
                          </tr>
                          <tr>
                            <td>Pin:                           </td>
                          <td align="left"><!--html:hidden  property="operation" value="login"/-->
                            <html:password property="pinnumberTest"/>                            </td><td></td>
                          </tr>
                          <tr>
                            <td>Please, Specify Your Favourite Instructor's Email Address: &nbsp;&nbsp;                           </td>
                          <td align="left"><!--html:hidden  property="operation" value="login"/-->
                            <html:text property="section"/>                            </td><td>Please note a mail will be sent to your instructor for your assessment.</td>
                          </tr>
                          <tr>
                            <td></td>
                            <td><html:submit/>

                            </td>
                          </tr>

                        </table>
                      </html:form></div></td>
				  </tr>
			  </table></div>

	  </div>
<div class="navigation">

			

			
	  </div>


	</div>

	

</div>

</div>


  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>

</html>


