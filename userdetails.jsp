<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="/WEB-INF/struts-html-el"  prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %><head>
<title>Members Registration</title>
<link href="<%= request.getContextPath() %>/html/common/style.css" rel="stylesheet" type="text/css" />
</head>

<html:form action ="cgfnssolutionjamb1/userdetail12" method ="Post" enctype="multipart/form-data">


<table width="100%"  border="0" cellspacing="0" cellpadding="3">
  <tr>
    <td width="100%" height="28"><h3><div align="center">User Information </div></h3></td>
    </tr>
  <tr>
    <td height="20">
           </td>
  </tr>
  <tr>
    <td><table width="100%"  border="0" align="center" cellpadding="3" cellspacing="0" class="style1">
      <tr>
        <td colspan="7" class="listViewCalCurrentApptLgnd">&nbsp;</td>
      </tr>
<tr><td colspan="4"><div align="left">User personal Information</div> </td></tr>
      <tr>
        <td width="31%"><div align="right">
          <bean:message key ="app.hrem.firstname" />
        </div></td>
        <td colspan="4"><div align="left">
          <html:text styleClass="teamNoticeBox" property="firstName"/>
        </div></td>
        <td width="16%">&nbsp;</td>
        <td width="45%">&nbsp;</td>
      </tr>
      <tr>
        <td><div align="right">
          <bean:message key ="app.hrem.lastname" />
        </div></td>
        <td><html:text styleClass="teamNoticeBox" property="lastName"/>        <div align="left"></div></td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        </tr>
      <tr>
        <td><div align="right">
          <bean:message key ="app.hrem.emailaddress" />
        </div></td>
        <td><html:text styleClass="teamNoticeBox" property="emailAddress"/>
          <div align="left"></div></td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        </tr>
        
        <tr>
        <td><div align="right">
          Sex
        </div></td>
        <td><html:select styleClass="teamNoticeBox" property="sex">
                <html:option value="Male">Male</html:option>
                <html:option value="Female">Female</html:option>
            </html:select>
            </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        </tr>
      <tr>
        <td><div align="center"></div></td>
        <td colspan="-1"><bean:message key ="app.hrem.day" /></td>
        <td><bean:message key ="app.hrem.month" /></td>
        <td width="45%" colspan="-1"><bean:message key ="app.hrem.year" /></td>
        </tr>
      <tr>
        <td><div align="right">
          <bean:message key ="app.hrem.dateofbirth" />
        </div></td>
        <td width="8%" colspan="-1"><html:select property= "day" >
            <html:option  value="">-Select day-</html:option>
            <html:option  value="1">1</html:option>
            <html:option  value="2">2</html:option>
            <html:option  value="3">3</html:option>
            <html:option  value="4">4</html:option>
            <html:option  value="5">5</html:option>
            <html:option  value="6">6</html:option>
            <html:option  value="7">7</html:option>
            <html:option  value="8">8</html:option>
            <html:option  value="9">9</html:option>
            <html:option  value="10">10</html:option>
            <html:option  value="11">11</html:option>
            <html:option  value="12">12</html:option>
            <html:option  value="13">13</html:option>
            <html:option  value="14">14</html:option>
            <html:option  value="15">15</html:option>
            <html:option  value="16">16</html:option>
            <html:option  value="17">17</html:option>
            <html:option  value="18">18</html:option>
            <html:option  value="19">19</html:option>
            <html:option  value="20">20</html:option>
            <html:option  value="21">21</html:option>
            <html:option  value="22">22</html:option>
            <html:option  value="23">23</html:option>
            <html:option  value="24">24</html:option>
            <html:option  value="25">25</html:option>
            <html:option  value="26">26</html:option>
            <html:option  value="27">27</html:option>
            <html:option  value="28">28</html:option>
            <html:option  value="29">29</html:option>
            <html:option  value="30">30</html:option>
            <html:option  value="31">31</html:option>
        </html:select></td>
        <td><html:select property="month">
            <html:option  value="">-Select Month-</html:option>
            <html:option  value="1">Jaunary</html:option>
            <html:option  value="2">Feberary</html:option>
            <html:option  value="3">March</html:option>
            <html:option  value="4">April</html:option>
            <html:option  value="5">May</html:option>
            <html:option  value="6">June</html:option>
            <html:option  value="7">July</html:option>
            <html:option  value="8">August</html:option>
            <html:option  value="9">September</html:option>
            <html:option  value="10">October</html:option>
            <html:option  value="11">November</html:option>
            <html:option  value="12">December</html:option>
        </html:select></td>
        <td colspan="-1"><html:select property="year">
            <html:option  value="">-Select Year-</html:option>
            <html:option  value="1975">1975</html:option>
            <html:option  value="1976">1976</html:option>
            <html:option  value="1977">1977</html:option>
            <html:option  value="1978">1978</html:option>
            <html:option  value="1979">1979</html:option>
            <html:option  value="1980">1980</html:option>
            <html:option  value="1981">1981</html:option>
            <html:option  value="1982">1982</html:option>
            <html:option  value="1983">1983</html:option>
            <html:option  value="1984">1984</html:option>
            <html:option  value="1985">1985</html:option>
            <html:option  value="1986">1986</html:option>
            <html:option  value="1987">1987</html:option>
            <html:option  value="1988">1988</html:option>
            <html:option  value="1989">1989</html:option>
            <html:option  value="1990">1990</html:option>
            <html:option  value="1991">1991</html:option>
            <html:option  value="1992">1992</html:option>
            <html:option  value="1993">1993</html:option>
            <html:option  value="1994">1994</html:option>
            <html:option  value="1995">1995</html:option>
            <html:option  value="1996">1996</html:option>
            <html:option  value="1997">1997</html:option>
            <html:option  value="1998">1998</html:option>
            <html:option  value="1999">1999</html:option>
            <html:option  value="2000">2000</html:option>
            <html:option  value="2001">2001</html:option>
            <html:option  value="2002">2002</html:option>
            <html:option  value="2003">2003</html:option>
            <html:option  value="2004">2004</html:option>
            <html:option  value="2005">2005</html:option>
            <html:option  value="2006">2006</html:option>
        </html:select></td>
        </tr>
      <tr>
        <td><div align="right"></div></td>
        <td colspan="4">&nbsp;</td>
      </tr>
    </table>
    <p>&nbsp;</p></td>
    </tr>
  <tr>
    <td height="147"><table width="99%"  border="0" cellspacing="0" cellpadding="3">
      <tr>
        <td colspan="3"><div align="left"><bean:message key = "app.hrem.notemessage2" /> </div>          <div align="center"></div></td>
        </tr>
      <tr>
        <td width="38%">
          <div align="right"><bean:message key ="app.hrem.username" /></div></td>
        <td colspan="2"><div align="left">
            <html:text styleClass="teamNoticeBox" property="username"/>
        </div></td>
      </tr>
      <tr>
        <td><div align="right"><bean:message key ="app.hrem.password" /></div></td>
        <td colspan="2"><div align="left">
		<html:password styleClass="teamNoticeBox"  property="password"/></div></td>
      </tr>
      <tr>
        <td><div align="right"><bean:message key ="app.hrem.reenterpassword" /></div></td>
        <td width="25%"><div align="left">
		<html:password styleClass="teamNoticeBox" property="passwordAgain"/></div></td>
        <td width="37%" class="lastView"><bean:message key ="app.hrem.notlessthan6characters" /> </td>
      </tr>
    </table>    </td>
    </tr>
  <tr>
    <td><table width="99%"  border="0" cellspacing="0" cellpadding="3">
      <tr>
        <td colspan="3">        
          <div align="left"><bean:message key = "app.hrem.notemessage3" /></div></td>
        </tr>
      <%--tr>
        <td width="48%">
          <div align="right"><bean:message key ="app.hrem.salarypa" /></div></td>
        <td colspan="2">
          <div align="left">
            <html:text property = "salarypa" styleClass="teamNoticeBox"/>
        </div></td>
      </tr--%>
      <!-- tr>
        <td><div align="right"><bean:message key ="app.hrem.organisation" /> Sector</div></td>
        <td width="17%"><html:select property="name">
		            <html:option  value="">-Not Applicable-</html:option>

                <html:optionsCollection styleClass="teamNoticeBox"  property="sectorAreaInfo" label="organisationSector" value="id" />
            </html:select></td>
        <td width="35%">&nbsp;</td>
      </tr -->
      <tr>
        <td><div align="right">Home <bean:message key ="app.hrem.street" /></div></td>
        <td colspan="2"><html:text property = "street" styleClass="teamNoticeBox"/></td>
      </tr>
      <tr>
        <td width="48%"><div align="right">Home <bean:message key ="app.hremsoft.state" /></div></td>
        <td colspan="2"><html:select property="state">
		            <html:option  value="">-Select a State-</html:option>

                <html:optionsCollection styleClass="teamNoticeBox"  property="stateInfo" label="stateName" value="id" />
            </html:select></td>
      </tr>
      
      <tr>
        <td width="48%"><div align="right">Home <bean:message key ="app.hremsoft.country" /></div></td>
        <td colspan="2"><html:select property="country">
		            <html:option  value="">-Select a Country-</html:option>

                <html:optionsCollection styleClass="teamNoticeBox"  property="countryInfo" label="countryName" value="id" />
            </html:select></td>
      </tr>
      
      <%--tr>
        <td width="37%"><div align="right"><bean:message key ="app.hrem.city" /></div></td>
        <td colspan="2"><html:select property="languageName">
                <html:optionsCollection styleClass="teamNoticeBox"  property="languageInfo" label="languageName" value="id" />
            </html:select></td>
      </tr--%>
      <tr>
        <td><div align="right"><bean:message key ="app.hrem.hobbies" /></div></td>
        <td colspan="2"><html:text property = "hobby" styleClass="teamNoticeBox"/></td>
      </tr>
      <tr>
        <td width="48%"><div align="right"><bean:message key ="app.hrem.localgovernment" /></div></td>
        <td colspan="2"><html:select property="localGovernmentName">
		            <html:option  value="">-Select a Local Government -</html:option>

                <html:optionsCollection styleClass="teamNoticeBox"  property="localGovernmentInfo" label="localGovernmentName" value="id" />
            </html:select></td>
      </tr>
      <tr>
        <td width="48%"><div align="right"><bean:message key ="app.hrem.state" /></div></td>
        <td colspan="2"><html:select property="stateName">
		            <html:option  value="">-Select a State-</html:option>

                <html:optionsCollection styleClass="teamNoticeBox"  property="stateInfo" label="stateName" value="id" />
            </html:select></td>
      </tr>
      
      <tr>
        <td width="48%"><div align="right"><bean:message key ="app.hrem.country" /></div></td>
        <td colspan="2"><html:select property="countryName">
		            <html:option  value="">-Select a Country-</html:option>

                <html:optionsCollection styleClass="teamNoticeBox"  property="countryInfo" label="countryName" value="countryName" />
            </html:select></td>
      </tr>
      
            
	  <tr>
          <td colspan="3" valign="top"><strong><bean:message key ="app.hremsoft.uploadpassport" /></strong></td>
        </tr>
        
		 <tr >
          <td>&nbsp;</td>
          <td colspan="2"><span ><bean:message key ="app.hremsoft.passport" /></span></td>
        </tr>
	      <tr class="leftColumnModuleS3">
          <td><div align="right" class="lastView"><bean:message key ="app.hremsoft.userpassport" /></div></td>
          <td><html:file property = "passport" /></td>
          <td></td>
        </tr>
      <tr>
        <td colspan="3"><div align="right"><html:submit /></div></td>
        </tr>
      <tr>
        <td colspan="3" class="listViewCalCurrentApptLgnd">&nbsp;</td>
        </tr>
	  <tr>
	  <td></td>
	  </tr>
    </table>  
    <p></td>
    </tr>
</table> 
</html:form>

