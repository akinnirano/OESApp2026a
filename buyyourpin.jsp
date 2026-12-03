<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="http://portals.apache.org/bridges/struts/tags-portlet-html" prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>

<%@ page language="java" %>
<%@ page contentType="text/html; charset=utf-8" language="java" import="java.sql.*" errorPage="" %>


<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Bible Corresponding Login Page</title>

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

<!--Start of Tawk.to Script-->
<script type="text/javascript">
var Tawk_API=Tawk_API||{}, Tawk_LoadStart=new Date();
(function(){
var s1=document.createElement("script"),s0=document.getElementsByTagName("script")[0];
s1.async=true;
s1.src='https://embed.tawk.to/58d1073366272e0ab0734c66/default';
s1.charset='UTF-8';
s1.setAttribute('crossorigin','*');
s0.parentNode.insertBefore(s1,s0);
})();
</script>
<!--End of Tawk.to Script-->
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

			<h3 align="left">Instructions on Card Purchase. </h3><br/>
          			Thank you for using our site. Please, purchase your card from any nearby bank or schools listed in this interface. Your can also make an option to buy your session via your mobile phones. Coming up with this very soon.

		  <div class="descr"><table>
		          <tr align="right"><td width="400"><div align="center"><html:form action="cgfnssolutionjamb1/pinnumber">
                        <table focus="pinnumber">
                          <tr>
                            <td>Pin Number: &nbsp;&nbsp;                           </td>
                          <td align="left"><!--html:hidden  property="operation" value="login"/-->
                            <html:text property="pinnumberTest"/>                            </td>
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

	<div class="footer"><span class="left">

		&copy; 2020 Exams Online</span>

		<span class="right">Powered By: <a href="http://www.hremsoft.com">Hremsoft Online Exams Simulation Limited </a>		</span>

	    <div class="clearer"></div>

	</div>

</div>

</div>


  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>

</html>


