<%@ taglib uri="/WEB-INF/struts-bean.tld" prefix="bean" %>
<%@ taglib uri="http://portals.apache.org/bridges/struts/tags-portlet-html" prefix="html" %>
<%@ taglib uri="/WEB-INF/struts-logic.tld" prefix="logic" %>
<%@ taglib uri="http://java.sun.com/jstl/functions" prefix="fn" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core"%> 
<%@ taglib uri="/WEB-INF/struts-tiles.tld" prefix="tiles" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, 
com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.FrameworkLoginLogic12, 
com.hremsoft.cgfns.ejb.entity.hosipital.nurse.question.*" %>
<%@ page import="java.util.Collection, javax.servlet.http.HttpSession, java.util.Iterator, 
com.hremsoft.frameworkbusinesslogic.frameworkportletcontroller.frameworkaction.nurse.FrameworkLoginLogic12, 
com.hremsoft.cgfns.ejb.entity.framework.users.*, java.util.StringTokenizer, java.lang.Object" %>


  <c:if test="${empty user.lastName}">
    <c:redirect url="http://naijaexamsecrets.com/web/simulation/Jamb" />
  </c:if>
<c:if test="${!empty user.lastName}">
 <c:redirect url="http://naijaexamsecrets.com/cgfnspostumte/portlet_action/cgfnspostumte/home" />
</c:if>

