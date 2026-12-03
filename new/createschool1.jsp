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


<c:if test="${empty pk.lastName}">
    <c:redirect url="https://applications.oes.com.ng/OESWebApp/gview.do" />
  </c:if>

<c:if test="${!empty pk.lastName}">
 

<%
  HttpSession session1 = request.getSession();
 String user = (String)session1.getAttribute("USER"); 
  String module = (String)session1.getAttribute("bundle");
Integer daysleft= (Integer)session1.getAttribute("daysleft");
  Users userP = (Users)session1.getAttribute("pk");
 int userid = userP.getId().intValue();
String  country = userP.getCountryOfOrigin();
 String  state = userP.getStateOfOrigin();

SchoolDetails schDetailPart = new SchoolDetails();
 try{
schDetailPart  = report22.getASchoolLocalGovernment(userP.getParentName());
 }catch(Exception e){
             e.printStackTrace();
          
           }
%>



<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Registration Accepted</title>

<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
<link href="<%= request.getContextPath() %>/html/common/default.css" rel="stylesheet" type="text/css" />

<link href="../../common/default.css" rel="stylesheet" type="text/css">
<script>

function validateFormOnSubmit(theForm) {

document.forms[0].action = "pinnumbera.do?method=execute"
document.forms[0].submit();

  return true;
} 
</script>
<script src="<%= request.getContextPath() %>/html/portlet/hremsoftcgfns/Scripts/AC_RunActiveContent.js" type="text/javascript"></script>
<link href="../../common/style.css" rel="stylesheet" type="text/css">
</head>

<body>

<div class="outer-container" align="center">

<div class="inner-container">

	<span class="sitename"><a href="index.html"></a></span>
    <div class="header">

	</div>

	

	<div class="main">
	
		        <table width="100%"><tr align="left"><td width="100%" valign="top"><div align="left" ><table width="100%" border="0"><tr>
		          <td width="2%">&nbsp;</td>
		          <td colspan="3"> <div align="left">Welcome <strong>
		            <c:out value ="${pk.fullName}"/></strong>.</div>    </td>
		          <td> <div align="right"></td>
		          <td>&nbsp;</td>
		          <td><div align="left"><a href="out.do"> <font color="#0000CC">Logout</font></a> </div></td>
		          <td width="1%">&nbsp;</td>
		        </tr>
		                  <tr>
		                    <td rowspan="3">&nbsp;</td>
		                    <td colspan="6" bgcolor="#CCCCCC">&nbsp;</td>
                            <td rowspan="3">&nbsp;</td>
                  </tr>
		                  <tr>
		                    <td width="16%" >&nbsp;</td>
                            <td width="16%" >&nbsp;</td>
                            <td width="16%" >&nbsp;</td>
                            <td width="23%" >&nbsp;</td>
                            <td width="12%" >You have days. </td>
                            <td width="14%" ><a href="redirect">Top up my account</a> </td>
                  </tr>
		                  <tr>
		                    <td colspan="6" bgcolor="#CCCCCC">&nbsp;</td>
                  </tr>
		                  <tr>
		                    <td>&nbsp;</td>
		                    <td colspan="6"><h3 align="left" class="style13">Module Selection. </h3></td>
                            <td>&nbsp;</td>
                  </tr>
		                  <tr>
		                    <td colspan="8">&nbsp;</td>
	                    </tr>
		                  <tr>
		                    <td rowspan="2">&nbsp;</td>
	                        <td colspan="6">&nbsp;</td>
	                        <td rowspan="2">&nbsp;</td>
	                    </tr>
		         
		      </table>
		                <table width="100%" border="0">
                          <tr>
                            <td colspan="3">&nbsp;</td>
                          </tr>
                           
                          <tr>
                            <td colspan="3">&nbsp;</td>
                          </tr>
                          <tr>
                            <td colspan="3"> <div align="center">
    <h3>&nbsp;</h3>
  </div> </td>
                          </tr>
                          <tr>
                            <td colspan="3">&nbsp;</td>
                          </tr>
                          <tr>
                            <td colspan="3" align="left"><div>  
 
</div> 






          <div>
               <table align="left">
		          <tr align="right"><td width="400"><div align="center">
                        <table width="938" height="171" align="center" >

                        <% if (module.equals("Federalreports")){ %>
                         <tr>
                            <td width="147" rowspan="4"><div align="right" class="style1"></div></td> 
                            <td colspan="2" align="left"><strong>Your OES Bundle(s):</strong></td>
                          </tr>
                          <tr>
                            <td width="306" align="left" valign="top"><img src="<%= request.getContextPath() %>/html/images/internalreports.jpg" width="320"/></td>
                            <td width="469" rowspan="3" align="left"><table border="0">
                               <tr>
                                <td colspan="3"><table width="100%">
                                                <tr><td><strong>Please note: new reports are being added to the system everytime your student studies. 
                                                        
                                                    </td>
                                                </tr>
                                                </table>
                                </td>
                              </tr>
                              <tr>
                                <td colspan="2"><strong><u>Go To:</u></strong></td>
                                <td width="198"><strong><u></u></strong></td>
                              </tr>
                              <tr>
                                <td width="3">&nbsp;</td>
                                <td width="254"><a href="ruhome.do?id=<%=userid%>"><img src="/images/report1.gif"/>Post UTME Nation Based Report & Study Patterns </a></td>
                                <td width="198"><a href="/images/Changchemistry.pdf" ></a></td>
                              </tr>
                              <tr> 
                                <td>&nbsp;</td>
                                <td><a href="rutmeuhome.do?id=<%=userid%>">UTME Nation Based Report & Study Patterns </a></td>
                                <td width="198"></td>
 
                              </tr>
                              <tr>
                                <td>&nbsp;</td>
                                <td><a href="roleveluhome.do?id=<%=userid%>"><img src="<%= request.getContextPath() %>/html/images/report1.gif"/>WAEC Nation Based Report & Study Patterns </a></td>
                                <td width="198"></td>

                              </tr>
       <tr>
                                <td>&nbsp;</td>
                                <td><a href="rjssuhome.do?id=<%=userid%>"><img src="<%= request.getContextPath() %>/html/images/report1.gif"/>JSS Nation Based Report & Study Patterns </a></td>
                                <td width="198"></td>                             <tr>
                                <td colspan="2">&nbsp;</td>
                              </tr>
                            </table></td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">Change Bundle and Top Up My Account. </td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">&nbsp;</td>
                          </tr>
<%}%>
                        <% if (module.equals("Statereports")){ %>

                          <tr>
                            <td width="147" rowspan="4"><div align="right" class="style1"></div></td> 
                            <td colspan="2" align="left"><strong>Your OES Bundle(s):</strong></td>
                          </tr>
                          <tr>
                            <td width="306" align="left" valign="top"><img src="<%= request.getContextPath() %>/html/images/internalreports.jpg" width="320"/></td>
                            <td width="469" rowspan="3" align="left"><table width="335" border="0">
                              <tr>
                                <td colspan="2"><strong>Go To:</strong></td>
                              </tr>
                             <tr>
                                <td width="3">&nbsp;</td>
                                <td width="254"><a href="/rshome.do?id=<%=state%>_UEE" ><img src="<%= request.getContextPath() %>/html/images/report1.gif"/>Post UTME State Based Report & Study Patterns </a></td>
                                <td width="198"><a href="/images/Changchemistry.pdf" ></a></td>
                              </tr>
                              <tr> 
                                <td>&nbsp;</td>
                                <td><img src="<%= request.getContextPath() %>/html/images/report1.gif"/><a href="rutmeshome?id=<%=state%>_UTME">UTME State Based Report & Study Patterns </a></td>
                                <td width="198"></td>
 
                              </tr>
                              <tr>
                                <td>&nbsp;</td>
                                <td><img src="<%= request.getContextPath() %>/html/images/report1.gif"/><a href="rolevelshome?id=<%=state%>_OLevel">WAEC State Based Report & Study Patterns </a></td>
                                <td width="198"></td>

                              </tr>
       <tr>
                                <td>&nbsp;</td>
                                <td><img src="<%= request.getContextPath() %>/html/images/report1.gif"/><a href="rjssshome?id=<%=state%>_JSS">JSS Nation Based Report & Study Patterns </a></td>
                                <td width="198"></td>

                              </tr>
                              <tr>
                                <td colspan="2">&nbsp;</td>
                              </tr>
                            </table></td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">Change Bundle and Top Up My Account. </td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">&nbsp;</td>
                          </tr>
          <%}%>        
 <% if (module.equals("Schoolreports")){ %>
                         <tr>
                            <td width="147" rowspan="4"><div align="right" class="style1"></div></td> 
                            <td colspan="2" align="left"><strong>Your OES Bundle(s):</strong></td>
                          </tr>
                          <tr>
                            <td width="306" align="left" valign="top"><img src="<%= request.getContextPath() %>/html/images/internalreports.jpg" width="320"/></td>
                            <td width="469" rowspan="3" align="left"><table border="0">
                               <tr>
                                <td colspan="3"><table width="100%">
                                                <tr><td><strong>Please note: new reports are being added to the system. 
                                                              
                                                               <br/> <br/><font color="green">...management.</font>
                                                        </strong>
                                                    </td>
                                                </tr>
                                                </table>
                                </td>
                              </tr>
                              <tr>
                                <td colspan="2"><strong><u>Go To:</u></strong></td>
                                <td width="198"><strong><u>E-Library: Coming out soon.</u></strong></td>
                              </tr>
                             <tr>
                                <td width="3">&nbsp;</td>
                                <td width="254"><a href="/rtuhome.do?id=<%=userid%>_UPE Bundle"><img src="<%= request.getContextPath() %>/html/images/report1.gif"/>Post UTME School Prep. Based Report & Study Patterns </a></td>
                                <td width="198"><a href="/images/Changchemistry.pdf" ></a></td>
                              </tr>
                              <tr> 
                                <td>&nbsp;</td>
                                <td><img src="/images/report1.gif"/><a href="rutmetuhome.do?id=<%=userid%>_UPE Bundle">UTME School Prep. Based Report & Study Patterns </a></td>
                                <td width="198"></td>
 
                              </tr>
                              <tr>
                                <td>&nbsp;</td>
                                <td><img src="/images/report1.gif"/><a href="roleveltuhome.do?id=<%=userid%>_UPE Bundle">WAEC School Prep. Based Report & Study Patterns </a></td>
                                <td width="198"></td>

                              </tr>
       <tr>
                                <td>&nbsp;</td>
                                <td><img src="/images/report1.gif"/><a href="rjsstuhome.do?id=<%=userid%>_UBE Bundle">JSS School Prep. Based Report & Study Patterns </a></td>
                                <td width="198"></td>

                              </tr>
                              <tr>
                                <td colspan="2">&nbsp;</td>
                              </tr>
                            </table></td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">Change Bundle and Top Up My Account. </td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">&nbsp;</td>
                          </tr>
<%}%>
<% if (module.equals("Parentreports")){ %>
 
                          <tr>
                            <td width="147" rowspan="4"><div align="right" class="style1"></div></td> 
                            <td colspan="2" align="left"><strong>Your OES Bundle(s) Reports:</strong></td>
                          </tr>
                          <tr>
                            <td width="306" align="left" valign="top"><img src="<%= request.getContextPath() %>/html/images/internalreports.jpg" width="300"/></td>
                            <td width="469" rowspan="3" align="left"><table width="335" border="0">
                              <tr>
                                <td colspan="2"><strong>Go To:</strong></td>
                              </tr>
                            <tr>
                                <td width="3">&nbsp;</td>
                                <td width="254"><a href="/rpuhome.do?id=<%=userid%>"><img src="<%= request.getContextPath() %>/html/images/report1.gif"/>Post UTME Based Report & Study Patterns For Your Child </a></td>
                                <td width="198"><a href="<%= request.getContextPath() %>/html/images/Changchemistry.pdf" ></a></td>
                              </tr>
                              <tr> 
                                <td>&nbsp;</td>
                                <td><img src="<%= request.getContextPath() %>/html/images/report1.gif"/><a href="rutmepuhome?id=<%=userid%>">UTME State Based Report & Study Patterns For Your Child </a></td>
                                <td width="198"></td>
 
                              </tr>
                              <tr>
                                <td>&nbsp;</td>
                                <td><img src="<%= request.getContextPath() %>/html/images/report1.gif"/><a href="rolevelpuhome?id=<%=userid%>">WAEC Based Report & Study Patterns For Your Child</a></td>
                                <td width="198"></td>

                              </tr>
       <tr>
                                <td>&nbsp;</td>
                                <td><img src="<%= request.getContextPath() %>/html/images/report1.gif"/><a href="rjsspuhome.do?id=<%=userid%>">JSS Based Report & Study Patterns For Your Child</a></td>
                                <td width="198"></td>

                              </tr>
                              <tr>
                                <td colspan="2">&nbsp;</td>
                              </tr>
                            </table></td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">Change Bundle and Top Up My Account. </td>
                          </tr>
                          <tr>
                            <td align="left" valign="top">&nbsp;</td>
                          </tr>
          <%}%>               
       
       
                        <% if (module.equals("International Bundle")){ %>


                          <tr>
                            <td width="147"><div align="right" >Select Module: </div></td> 
                            <td colspan="2" align="left"><img name="IGC" src="<%= request.getContextPath() %>/html/images/IGC.gif" width="246" height="100" border="0" id="IGC" usemap="#m_IGC" alt="" /><map name="m_IGC" id="m_IGC">
<area shape="rect" coords="0,0,246,100" href="nhomeigcse.do" target="_self" alt="" />
</map></td>
                          </tr>
<%}%>
                        <% if (module.equals("")){ %>
<tr>
                            <td width="147"><div align="right" >Select Module: </div></td> 
                            <td colspan="2" align="left">No Bundle Selected.</td>
                          </tr>
<%}%>
                    </table>
                        <table width="100%" border="0">
                          <tr>
                            <td>&nbsp;</td>
                          </tr>
                        </table>
        </td>
                 </tr>
                          <tr>
                            <td colspan="3"><div class="footer" width="980">

		<span class="left">

		&copy; 2023.</span>

		<span class="right">Powered By: <a href="http://hremsoft.com">Hremsoft OES Limited </a>		</span>

		<div class="clearer"></div>

	</div></td>
                          </tr>
            </table>
		        </div></td>
		            </tr>
                          <tr>
                            <td colspan="3"></td>
                          </tr>
		      </table>
	  <div class="content">
	
		<div class="descr"></div>

	    <div align="right"><tr>
		      <td>
	          </td>
			</tr>
	    </div>
			</p>
	 
<div>  </td></tr>
  
<div>
               <table>
		        
        
                  



  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>

</html>


</c:if>