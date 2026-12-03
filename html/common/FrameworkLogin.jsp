<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="/WEB-INF/struts-html.tld" prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>

<%@ page language="java" %>


        <link href="stylesheet/style.css" rel="stylesheet" type="text/css">
<head>
<title><bean:message key="welcome.title"/></title>

        <link href="<html:rewrite page="/stylesheet/style.css" />" rel="stylesheet" type="text/css"> 


</head>
<SCRIPT>function set(target) {document.forms[0].operation.value=target;}</SCRIPT>
<!--SCRIPT>function set(target, application, organisation) {document.forms[0].operation.value=target;document.forms[1].operation.value=application;document.forms[2].operation.value=organisation;}</SCRIPT-->


<logic:notPresent name="org.apache.struts.action.MESSAGE" scope="application"></logic:notPresent>
<table width="800" border="0" align="center" bgcolor="" >
  <tr>
    <td><table width="600" border="0" align="center">
        <tr class="monthCalBodyDayItem">
          <td height="66"><div align="center">
              <html:img page="/images/dangote/careerbar.png" />
          </div></td>
        </tr>
        </table></td>
  </tr>																																																						
  
  <table width="600" border="0" align="center" cellpadding="0" cellspacing="0" >
    <tr>
      <td colspan="3">&nbsp;</td>
    </tr>
    <tr bgcolor="#36566E">
      <div align="left"> </div>
    </td>
    </tr>
    <tr>
      <table width="22%" border="0" align="center" >
          <tr><td align="left" class='subMeun'><a href='javascript:showStyle();'>																																																																																																																																																																																																																																												
            <bean:message key="app.hrem.showstylenlanguage" />
          </a></td></tr>
      </table>
      
    </tr>
    <tr>
        
      <table width="22%" border="0" align="center" class="" >
          <tr><td align="left" class='subMeun'><a href='javascript:showLogin();'>
            <bean:message key="app.hrem.showlogin" />
          </a></td></tr>
      </table>
    </tr>
  </table>
  
  
  
  <tr>
    <td height="100" valign="top"><table width="600" border="0" align="center" class="listview" >
      <tr>
        <td colspan="8"><h3>
            <bean:message key="app.hremsoft.login.career.heading"/>
          </h3>
            <hr></td>
      </tr>
      <tr>
        <td colspan="8" class="dailyCalBodyItems">&nbsp;</td>
      </tr>
      <tr class="shadow">
        <td width="23">&nbsp;</td>
        <td width="102"><html:link action="registerapply" styleClass="">Working in VSSDA </html:link></td>
        <td width="23">&nbsp;</td>
        <td width="112"><html:link action="howtoapply" styleClass="">How to apply</html:link></td>
        <td width="25">&nbsp;</td>
        <td width="131"><html:link action="vacancies" styleClass="">About Our Videos </html:link></td>
        <td width="25">&nbsp;</td>
        <td width="125"><html:link action="research" styleClass="">About Our Audios </html:link></td>
      </tr>
    </table></td>
  </tr>
  <tr>
    <td valign="top"><table width="601" height="100" border="0" align="center" cellpadding="0" cellspacing="0" >
      <tr>
        <td width="601" valign="top"><table width="100%"  border="0" align="center" cellpadding="3" cellspacing="0" bordercolor="#CCCCCC" class="schedulerDiv">
            <tr>
              <td height="" colspan="2" valign="top" ><table width="100%" height="95%" border="0">
                <tr>
                  <td width="347" height="16" valign="" class="listViewCalOtherAppt" ><strong><font color="#FFFFFF">Full Dangote eBusiness Web Solutions</font></strong></td>
                </tr>
                <tr>
                  <td height="67" valign="top" >Contains:
                    <li><a href="http://localhost:8044/hremsoft/dangote"><font color="#0033CC">About Us</font></a></li>
                    <li><a href="http://localhost:8044/hremsoft/webmail"><font color="#0033CC">Connect Email Administration</font></a></li>
                    <li><a href="http://localhost:8044/hremsoft/church/ecommerce"><font color="#0033CC">Our eCommerce Transaction Interface</font></a></li>
</li>


					
					</td>
                </tr>
              </table></td>
              <td width="29%" rowspan="3" valign="top"><table width="22%" border="0" align="center" class="teamNoticeBox">
                  <tr>
                    <td height="211" colspan="3"/>    
                    <div align="center" id ="LoginBox" style="">
                      <html:form action="frameworkVideo">
                        <table width="100%" height="74" border="0" cellpadding="3" cellspacing="" bgcolor='' focus="username" class="myArea">
                          <tr>
                            <td height="20" align="right" class=""><bean:message key="app.hrem.username"/>                            </td>
                            <td align="left"><!--html:hidden  property="operation" value="login"/-->
                                <html:text property="username"/>                            </td>
                          </tr>
                          <tr>
                            <td height="20" align="right" class=""><bean:message key="app.hrem.password"/>                            </td>
                            <td align="left"><html:password property="password"/>                            </td>
                          </tr>
                          <tr>
                            <td height="20"></td>
                            <td><html:submit property ="operation" >
                                <bean:message key="app.hrem.login"/>
                            </html:submit></td>
                          </tr>
                        </table>
                      </html:form>
                    </div>
                  </tr>
                  <tr>
                    <td></td>
                  </tr>
                  <tr>
                    <td height="235" colspan="4" align="center"/>    
                    <div align ="center" id="StyleDisplay" style="display:none;">
                      <html:form action="frameworkstyle">
                        <table width="100%" height="74" border="0" cellpadding="3" cellspacing="0" class="myArea">
                          <tr>
                            <td width="49%" height="25" align="right"><bean:message key="app.hrem.style"/></td>
                            <td width="51%" align="left"><!--html:hidden  property="operation" value="changeTheme"/-->
                                <html:select property="name">
                                  <html:optionsCollection
                      property="styleInfo" label="name" value="id" />
                                </html:select>                            </td>
                          </tr>
                          <tr>
                            <td height="25" align="right"><bean:message key="app.hrem.language"/></td>
                            <td align="left" ><html:select property="languageName">
                                <html:optionsCollection
                      property="languageInfo" label="languageName" value="id" />
                              </html:select>                            </td>
                          </tr>
                          <tr>
                            <td height="13">&nbsp;</td>
                            <td><html:submit property ="operation">
                                <bean:message key="app.hrem.style"/>
                            </html:submit></td>
                          </tr>
                        </table>
                      </html:form>
                    </div>
                  </tr>
              </table></td>
            </tr>
            <tr>
              <td height="56" colspan="2" valign="top" background="file:///C|/development/HremsoftDangote/web/images/dangote/recuitment.gif"><hr></td>
            </tr>
            <tr>
              <td width="35%" height="257"><html:img page="/images/dangote/care.png " /></td>
              <td width="36%" height="257" valign="top">&nbsp;</td>
            </tr>
            <tr>
              <td height="25" colspan="3"><hr></td>
            </tr>
            <tr>
              <td height="25" colspan="3">&nbsp;</td>
            </tr>
        </table></td>
      </tr>
    </table></td>
  </tr>
  <tr>
    <td valign="top" class="listViewCalCurrentAppt">&nbsp;</td>
  </tr>
  <tr>
    <td valign="top"><div align="center">&copy; 2006, VSSDA Church. All rights reserved.</div></td>
  </tr>
</table>


<script language="javascript" >
function showStyle() {
		document.getElementById("StyleDisplay").style.display = "";
		document.getElementById("LoginBox").style.display = "none";
   }

 function showLogin() {
		document.getElementById("StyleDisplay").style.display = "none";
		document.getElementById("LoginBox").style.display = "";
   }

</script>