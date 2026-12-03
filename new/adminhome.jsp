<%@ page language="java" contentType="text/html" pageEncoding="utf-8" %>
<%@ page import="java.util.*, java.text.SimpleDateFormat, com.hremsoft.oes.*, com.hremsoft.frameworkbusinesslogic.frameworkaction.nurse.*" %>
<%!
  String esc(String value) {
    if (value == null) return "";
    return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
  }
  String roleOf(Users user) {
    try {
      if (user.getRoleUserFk() != null && user.getRoleUserFk().getName() != null) {
        return user.getRoleUserFk().getName();
      }
    } catch (Exception ignored) {}
    return "";
  }
%>
<%
  String ctx = request.getContextPath();
  String remote = request.getRemoteAddr();
  boolean localPreview = "1".equals(request.getParameter("preview"))
      && ("127.0.0.1".equals(remote) || "0:0:0:0:0:0:0:1".equals(remote) || "::1".equals(remote));
  Users userP = (Users) session.getAttribute("pk");
  if (!localPreview && (userP == null || userP.getLastName() == null)) {
    response.sendRedirect(ctx + "/gview.do");
    return;
  }
  if ("1".equals(String.valueOf(session.getAttribute("oesLocalAdmin")))) {
%>
<jsp:forward page="admindash.jsp"/>
<%
    return;
  }
  if (localPreview && userP == null) {
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Greenfield International School | OES Dashboard</title>
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@500;600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="<%= ctx %>/assets/css/oes-admin.css">
</head>
<body class="oes-admin">
  <div class="shell">
    <aside class="side">
      <a class="brand" href="<%= ctx %>/Welcome.do"><img src="<%= ctx %>/images/logo.png" alt="OES"><div><strong>OES</strong><span>Online Education System</span></div></a>
      <a class="school-switch" href="<%= ctx %>/view.do"><span><small>School</small>Greenfield International School</span><span>▾</span></a>
      <nav class="nav">
        <a class="active" href="<%= ctx %>/new/adminhome.jsp?preview=1">Dashboard</a>
        <a href="<%= ctx %>/view.do">Students</a>
        <a href="<%= ctx %>/view.do">Teachers</a>
        <a href="<%= ctx %>/view.do">Classes</a>
        <a href="<%= ctx %>/view.do">Attendance</a>
        <a href="<%= ctx %>/view.do">Curriculum</a>
        <a href="<%= ctx %>/view.do">Assignments</a>
        <a href="<%= ctx %>/view.do">Tests &amp; Exams</a>
        <a href="<%= ctx %>/view.do">Results</a>
        <a href="<%= ctx %>/view.do">E-Library</a>
        <a href="<%= ctx %>/view.do">Live Classes</a>
        <a href="<%= ctx %>/view.do">Communication</a>
        <a href="<%= ctx %>/view.do">Pickup Management</a>
        <a href="<%= ctx %>/view.do">Health Management</a>
        <div class="muted">MORE</div>
        <a href="<%= ctx %>/view.do">Reports</a>
        <a href="<%= ctx %>/view.do">Calendar</a>
        <a href="<%= ctx %>/view.do">School Settings</a>
        <a href="<%= ctx %>/contact.do">Help &amp; Support</a>
      </nav>
    </aside>
    <section class="main">
      <header class="top">
        <form class="search" action="<%= ctx %>/view.do"><input type="search" placeholder="Search students, teachers, classes, modules..." aria-label="Search"></form>
        <div class="top-meta">
          <span>Saturday, 03 Oct 2026</span>
          <a class="bell" href="<%= ctx %>/contact.do" aria-label="Messages">🔔</a>
          <div class="who"><span class="avatar">D</span><span>Daniel Okafor<small>School Administrator</small></span></div>
        </div>
      </header>
      <div class="content">
        <div class="hello"><h1>Good morning, Daniel 👋</h1><p>Here's what's happening at Greenfield International School today.</p></div>
        <section class="stats">
          <a class="stat" href="<%= ctx %>/view.do"><span class="ico" style="background:#e8f8ee">👥</span><span><b>1,284</b><span>Students</span></span></a>
          <a class="stat" href="<%= ctx %>/view.do"><span class="ico" style="background:#e7f0ff">🎓</span><span><b>86</b><span>Teachers</span></span></a>
          <a class="stat" href="<%= ctx %>/view.do"><span class="ico" style="background:#fff4e5">📚</span><span><b>42</b><span>Classes</span></span></a>
          <a class="stat" href="<%= ctx %>/view.do"><span class="ico" style="background:#f3e8ff">◎</span><span><b>94%</b><span>Attendance Rate</span></span></a>
        </section>
        <section class="layout">
          <div>
            <article class="panel">
              <div class="panel-head"><h2>Quick Actions</h2></div>
              <div class="actions">
                <a href="<%= ctx %>/view.do">+ Add Student</a>
                <a href="<%= ctx %>/view.do">+ Add Teacher</a>
                <a href="<%= ctx %>/view.do">+ Create Class</a>
                <a href="<%= ctx %>/view.do">+ Create Exam</a>
                <a class="ghost" href="<%= ctx %>/view.do">Take Attendance</a>
                <a class="ghost" href="<%= ctx %>/view.do">Create Assignment</a>
                <a class="soft" href="<%= ctx %>/view.do">Generate Pickup QR</a>
                <a class="ghost" href="<%= ctx %>/view.do">View Reports</a>
              </div>
            </article>
            <div class="split" style="margin-top:14px">
              <article class="panel"><div class="panel-head"><h2>Today's Schedule</h2></div><p class="empty">Sign in as a school admin to load today's classes from the scheme of work.</p></article>
              <article class="panel"><div class="panel-head"><h2>Recent Activity</h2></div><p class="empty">Student and teacher activity appears here after you sign in.</p></article>
              <article class="panel"><div class="panel-head"><h2>Attendance Overview</h2></div><p class="empty">Open attendance after sign-in to mark who is present today.</p></article>
            </div>
          </div>
          <div>
            <article class="panel">
              <div class="panel-head"><h2>School Performance</h2><span class="pill soon">This term</span></div>
              <p class="empty">Attendance, test average and assignment completion chart here after results are recorded.</p>
            </article>
            <article class="panel" style="margin-top:14px">
              <div class="panel-head"><h2>Pickup Management</h2></div>
              <a href="<%= ctx %>/view.do" style="display:block;text-align:center;background:#159447;color:#fff;border-radius:12px;padding:12px;font-weight:800">Generate Pickup QR</a>
            </article>
          </div>
        </section>
      </div>
    </section>
  </div>
  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>
</html>
<%
    return;
  }
%>
<%
  String rolename = roleOf(userP);
  if (rolename.length() == 0 && userP.getStateOfOrigin() != null) rolename = userP.getStateOfOrigin();
  boolean schoolAdmin = "Administrator".equals(rolename) || "Proprietor".equals(rolename)
      || "Prioprietor".equals(rolename) || "University-Administrator".equals(rolename);
  if (!schoolAdmin) {
    response.sendRedirect(ctx + "/dashboard.do?classic=1");
    return;
  }

  int studentCount = 0;
  int teacherCount = 0;
  Set classNames = new HashSet();
  List recentStudents = new ArrayList();
  String schoolName = userP.getParentName() == null ? "Your school" : userP.getParentName();
  boolean localAdmin = "1".equals(String.valueOf(session.getAttribute("oesLocalAdmin")));
  if (!localAdmin) try {
    DBFrameworkGeneralLogin report = new DBFrameworkGeneralLogin();
    Collection people = report.getAllOESSchoolStudents("General", userP.getParentName());
    if (people != null) {
      Iterator peopleIt = people.iterator();
      while (peopleIt.hasNext()) {
        Users person = (Users) peopleIt.next();
        String personRole = roleOf(person);
        if ("Teacher".equals(personRole) || "Teachers".equals(personRole) || "Lecturer".equals(personRole)) {
          teacherCount++;
        } else if ("Student".equals(personRole) || "University-Student".equals(personRole)) {
          studentCount++;
          if (person.getSchoolClass() != null && person.getSchoolClass().trim().length() > 0) {
            classNames.add(person.getSchoolClass().trim());
          }
          if (recentStudents.size() < 4 && person.getFirstName() != null) recentStudents.add(person);
        }
      }
      if (studentCount == 0 && teacherCount == 0) {
        studentCount = people.size();
        Iterator recentIt = people.iterator();
        while (recentIt.hasNext() && recentStudents.size() < 4) {
          Users person = (Users) recentIt.next();
          if (person.getFirstName() != null) recentStudents.add(person);
          if (person.getSchoolClass() != null && person.getSchoolClass().trim().length() > 0) {
            classNames.add(person.getSchoolClass().trim());
          }
        }
      }
    }
    SchoolDetails school = report.getASchoolLocalGovernment(userP.getParentName());
    if (school != null && school.getSchoolName() != null && school.getSchoolName().trim().length() > 0) {
      schoolName = school.getSchoolName();
    }
  } catch (Exception ignored) {}

  int classCount = classNames.size();
  String fullName = ((userP.getFirstName() == null ? "" : userP.getFirstName()) + " " + userP.getLastName()).trim();
  String firstName = userP.getFirstName() == null ? "there" : userP.getFirstName();
  int hour = Calendar.getInstance().get(Calendar.HOUR_OF_DAY);
  String greeting = hour < 12 ? "Good morning" : hour < 17 ? "Good afternoon" : "Good evening";
  String today = new SimpleDateFormat("EEEE, dd MMM yyyy").format(new Date());
  String roleLabel = "University-Administrator".equals(rolename) ? "University Administrator" : "School Administrator";
  String initial = fullName.length() == 0 ? "A" : fullName.substring(0, 1).toUpperCase();
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><%= esc(schoolName) %> | OES Dashboard</title>
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@500;600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="<%= ctx %>/assets/css/oes-admin.css">
</head>
<body class="oes-admin">
  <div class="shell">
    <aside class="side" id="side">
      <a class="brand" href="<%= ctx %>/dashboard.do">
        <img src="<%= ctx %>/images/logo.png" alt="OES">
        <div><strong>OES</strong><span>Online Education System</span></div>
      </a>
      <a class="school-switch" href="<%= ctx %>/schooledit.do">
        <span><small>School</small><%= esc(schoolName) %></span>
        <span>▾</span>
      </a>
      <nav class="nav">
        <a class="active" href="<%= ctx %>/dashboard.do">Dashboard</a>
        <a href="<%= ctx %>/createstudent.do">Students</a>
        <a href="<%= ctx %>/createteacher.do">Teachers</a>
        <a href="<%= ctx %>/classarm.do">Classes</a>
        <a href="<%= ctx %>/attendance.do">Attendance</a>
        <a href="<%= ctx %>/scheme.do">Curriculum</a>
        <a href="<%= ctx %>/createassignment.do">Assignments</a>
        <a href="<%= ctx %>/createexamination.do">Tests &amp; Exams</a>
        <a href="<%= ctx %>/report.do">Results</a>
        <a href="<%= ctx %>/booklist.do">E-Library</a>
        <a href="<%= ctx %>/lecture.do">Live Classes</a>
        <a href="<%= ctx %>/communication.do">Communication</a>
        <a href="<%= ctx %>/pickup.do">Pickup Management</a>
        <a href="<%= ctx %>/health.do">Health Management</a>
        <div class="muted">MORE</div>
        <a href="<%= ctx %>/report.do">Reports</a>
        <a href="<%= ctx %>/calendarview.do">Calendar</a>
        <a href="<%= ctx %>/schooledit.do">School Settings</a>
        <a href="<%= ctx %>/contact.do">Help &amp; Support</a>
        <a href="<%= ctx %>/dashboard.do?classic=1">All modules</a>
      </nav>
    </aside>
    <section class="main">
      <header class="top">
        <button class="side-toggle" type="button" aria-label="Open menu" onclick="document.getElementById('side').classList.toggle('open')">☰</button>
        <form class="search" action="<%= ctx %>/createstudent.do" method="get">
          <input type="search" name="q" placeholder="Search students, teachers, classes, modules..." aria-label="Search school records">
        </form>
        <div class="top-meta">
          <span><%= esc(today) %></span>
          <a class="bell" href="<%= ctx %>/communication.do" aria-label="Messages">🔔</a>
          <div class="who">
            <button type="button" onclick="document.getElementById('userMenu').classList.toggle('open')" style="display:flex;align-items:center;gap:8px;border:0;background:transparent;cursor:pointer;font:inherit;color:inherit;text-align:left">
              <% if (userP.getPassportName() != null) { %>
                <img src="<%= ctx %>/images/<%= esc(userP.getPassportName()) %>" alt="">
              <% } else { %>
                <span class="avatar"><%= esc(initial) %></span>
              <% } %>
              <span><%= esc(fullName) %><small><%= esc(roleLabel) %></small></span>
            </button>
            <div class="menu" id="userMenu">
              <a href="<%= ctx %>/newuserupdatea.do">Update profile</a>
              <a href="<%= ctx %>/signout.jsp">Sign out</a>
            </div>
          </div>
        </div>
      </header>
      <div class="content">
        <div class="hello">
          <h1><%= greeting %>, <%= esc(firstName) %> 👋</h1>
          <p>Here's what's happening at <%= esc(schoolName) %> today.</p>
        </div>
        <section class="stats">
          <a class="stat" href="<%= ctx %>/createstudent.do"><span class="ico" style="background:#e8f8ee">👥</span><span><b><%= studentCount %></b><span>Students</span></span></a>
          <a class="stat" href="<%= ctx %>/createteacher.do"><span class="ico" style="background:#e7f0ff">🎓</span><span><b><%= teacherCount %></b><span>Teachers</span></span></a>
          <a class="stat" href="<%= ctx %>/classarm.do"><span class="ico" style="background:#fff4e5">📚</span><span><b><%= classCount %></b><span>Classes</span></span></a>
          <a class="stat" href="<%= ctx %>/attendance.do"><span class="ico" style="background:#f3e8ff">◎</span><span><b>Open</b><span>Attendance</span></span></a>
        </section>
        <section class="layout">
          <div>
            <article class="panel">
              <div class="panel-head"><h2>Quick Actions</h2><a href="<%= ctx %>/dashboard.do?classic=1">View all</a></div>
              <div class="actions">
                <a href="<%= ctx %>/createstudent.do">+ Add Student</a>
                <a href="<%= ctx %>/createteacher.do">+ Add Teacher</a>
                <a href="<%= ctx %>/classarm.do">+ Create Class</a>
                <a href="<%= ctx %>/createexamination.do">+ Create Exam</a>
                <a class="ghost" href="<%= ctx %>/attendance.do">Take Attendance</a>
                <a class="ghost" href="<%= ctx %>/createassignment.do">Create Assignment</a>
                <a class="soft" href="<%= ctx %>/createqr.do">Generate Pickup QR</a>
                <a class="ghost" href="<%= ctx %>/report.do">View Reports</a>
              </div>
            </article>
            <div class="split" style="margin-top:14px">
              <article class="panel">
                <div class="panel-head"><h2>Today's Schedule</h2><a href="<%= ctx %>/scheme.do">View all</a></div>
                <p class="empty">No timetable has been published yet. Add the scheme of work to show today's classes here.</p>
              </article>
              <article class="panel">
                <div class="panel-head"><h2>Recent Activity</h2><a href="<%= ctx %>/createstudent.do">View all</a></div>
                <% if (recentStudents.isEmpty()) { %>
                  <p class="empty">Student and teacher activity will show here as records are added.</p>
                <% } else { %>
                  <table>
                    <% for (int i = 0; i < recentStudents.size(); i++) {
                         Users student = (Users) recentStudents.get(i);
                         String studentName = ((student.getFirstName() == null ? "" : student.getFirstName()) + " " + (student.getLastName() == null ? "" : student.getLastName())).trim();
                    %>
                    <tr>
                      <td><%= esc(studentName) %></td>
                      <td><%= esc(student.getSchoolClass()) %></td>
                      <td><span class="pill ok">On record</span></td>
                    </tr>
                    <% } %>
                  </table>
                <% } %>
              </article>
              <article class="panel">
                <div class="panel-head"><h2>Attendance Overview</h2><a href="<%= ctx %>/attendance.do">This week</a></div>
                <p class="empty">Open attendance to mark who is present, late or absent today.</p>
                <p><a class="actions" href="<%= ctx %>/attendance.do"><span class="ghost" style="display:inline-block;padding:10px 12px;border-radius:10px;background:#eef8f1;color:#0f7a3a;font-weight:800">Take attendance</span></a></p>
              </article>
            </div>
          </div>
          <div>
            <article class="panel">
              <div class="panel-head"><h2>School Performance</h2><span class="pill soon">This term</span></div>
              <svg class="chart" viewBox="0 0 320 170" role="img" aria-label="School performance chart">
                <path d="M28 20 V140 H300" fill="none" stroke="#e5edf4" stroke-width="1.5"/>
                <text x="36" y="158" fill="#8aa0b3" font-size="10">Jan</text>
                <text x="100" y="158" fill="#8aa0b3" font-size="10">Mar</text>
                <text x="168" y="158" fill="#8aa0b3" font-size="10">May</text>
                <text x="250" y="158" fill="#8aa0b3" font-size="10">Jun</text>
              </svg>
              <div class="legend"><span><i style="background:#34d399"></i>Attendance</span><span><i style="background:#60a5fa"></i>Test average</span><span><i style="background:#a78bfa"></i>Assignments</span></div>
              <p class="empty">The lines fill in after this term's attendance and results are recorded.</p>
            </article>
            <article class="panel" style="margin-top:14px">
              <div class="panel-head"><h2>Pickup Management</h2><a href="<%= ctx %>/pickup.do">View all</a></div>
              <div class="pickup-stats">
                <div><b>—</b><span>Pending</span></div>
                <div><b>—</b><span>Completed</span></div>
                <div><b>—</b><span>Missed</span></div>
              </div>
              <a href="<%= ctx %>/createqr.do" style="display:block;text-align:center;background:#159447;color:#fff;border-radius:12px;padding:12px;font-weight:800">Generate Pickup QR</a>
              <p class="empty">Today's pickup list opens in Pickup Management. Counts appear there as students are collected.</p>
            </article>
          </div>
        </section>
      </div>
    </section>
  </div>
  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>
</html>
