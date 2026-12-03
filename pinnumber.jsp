<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="http://portals.apache.org/bridges/struts/tags-portlet-html" prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>

<%@ page language="java" %>
<%@ page contentType="text/html; charset=utf-8" language="java" import="java.sql.*" errorPage="" %>


<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>OES Pin Page</title>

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
			      <h2 class="style6"></h2>
			    </div>
        </div>

	  </div>
		
	</div>

     
  <div class="main">		
		
		<div class="content">

			<h3 align="left">Please Enter Pin For Post University Preparation Exams (Post-UTME) </h3><br/>
          			Please, enter your pin. You need the pin to access the resources. Thank you.
             <div><table width="813" border="0" align="center" bordercolor="#CCCCCC" style="WIDTH: 800px; HEIGHT: 132px">
    <!-- tbody>
        <tr>
            <td><font color="#ff0000">****New: Breaking News Information</font>&nbsp;<br />
            <marquee style="WIDTH: 510px; HEIGHT: 98px" direction="up" scrolldelay="500">Students are all advised to visit the JAMB / UTME Centers / Office to obtain a change of School Form a week after exams if the needs arises. This will help them to update their information with the UTME body &nbsp;before the final allocation to school&nbsp;is done.<br />
           
 <br />
            Students will not be allowed to bring any devices, calculator, pencil or sheets to the exams Hall. If any students is caught, their result may be nullify. So, please be warned.<br />
         <br />
            Students are advised not to depend on <font color="blue"><em>"Orijo"</em></font>. This can mislead them to the wrong answers. The board blacklisted Omoku in Rivers State and Afroc International Secondary School Akwu-Achi,[and] Oji Local Government Area of Enugu State due to widespread cheating and those towns are not being used for this examination<br />
            <br />
            In a press conference held in Abuja yesterday, Dibu Ojerinde, Registrar of the Joint Admission and Matriculation Board (JAMB) the examination body that organizes the UTME, said a total of 1,375,642 candidates registered for the examination. This is lower than last year's figure. </marquee><br />
             
 <br />


            </td>
        </tr>
    </tbody -->

 <tr>
    <td colspan="4" class="monthCalBodyDayItem">Your Online Exams Simulation Scratch Card Information </td>
  </tr>
  <tr>
    <td width="25%">&nbsp;</td>
    <td width="74%">&nbsp;</td>
   
    <td width="1%">&nbsp;</td>
  </tr>
  <tr>
    <td><strong>Pin Cost</strong></td>
    <td><font color="blue">You purchased <c:out value="${price}" /></font></td>
   
    <td>&nbsp;</td>
  </tr>
  <tr>
    <td><strong>No of Logins now</strong></td>
    <td><font color="blue">You have used up to <c:out value="${noOfLogins}" /></font> out of <c:out value="${limitLogins}" /></td>
   
    <td>&nbsp;</td>
  </tr>
  <tr>
    <td><strong>Your Pin Login Limits </strong></td>
    <td><font color="blue"><c:out value="${limitLogins}" /> times</font></td>
   
    <td>&nbsp;</td>
  </tr>
  <tr>
    <td><strong>OES Management Message </strong></td>
    <td><font color="blue"><c:out value="${messagepin}" /></font></td>
  
    <td>&nbsp;</td>
  </tr>
  <tr>
    <td height="21"><strong>Our Advice </strong></td>
    <td><font color="blue"><c:out value="${advice}" /></font></td>
   
    <td>&nbsp;</td>
  </tr>
</table></div>
		  <div class="descr"><table>
		          <tr align="right"><td width="400"><div align="center"><html:form action="newcgfnspostutme/pinnumbera">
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
                            <td>Please, Specify Your Parent / Guardian's Email Address: &nbsp;&nbsp;                           </td>
                          <td align="left"><!--html:hidden  property="operation" value="login"/-->
                            <html:text property="umeyear"/>                            </td>
                          <td>Please note a mail will be sent to your Parents / Guardian for your assessment also.</td>
                          </tr>
<tr>
                            <td>Coaching Type: &nbsp;&nbsp;                           </td>
                          <td align="left"><!--html:hidden  property="operation" value="login"/-->
                            <html:select property="umesubject" styleClass="teamNoticeBox">    
                <html:option value="Interactive Coaching">Interactive Coaching</html:option>
                        </html:select></td>
                          <td></td>
                          </tr>


                          <tr>
                            <td></td>
                            <td><html:submit value="Activate Pin" />

                            </td>
                          </tr>

                        </table>
                      </html:form></div></td>
				  </tr>
			  </table></div>

	  </div>



	</div>

	<div class="footer"><span class="left">

		&copy; 2012 Exams Online</span>

		<span class="right">Designed By: <a href="http://www.hremsoft.com">Hremsoft Nigeria Limited </a>		</span>

	    <div class="clearer"></div>

	</div>

</div>

</div>


  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>

</html>


