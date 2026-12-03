<%@ page language="java" contentType="text/html" pageEncoding="utf-8" %>
<%@ page import="com.hremsoft.oes.Users" %>
<%
  String ctx = request.getContextPath();
  Users userP = (Users) session.getAttribute("pk");
  if (userP == null || userP.getLastName() == null) {
    response.sendRedirect(ctx + "/gview.do");
    return;
  }
  if (!"1".equals(String.valueOf(session.getAttribute("oesLocalTeacher")))) {
    if ("1".equals(String.valueOf(session.getAttribute("oesLocalParent")))) response.sendRedirect(ctx + "/new/parenthome.jsp");
    else if ("1".equals(String.valueOf(session.getAttribute("oesLocalStudent")))) response.sendRedirect(ctx + "/new/studenthome.jsp");
    else response.sendRedirect(ctx + "/new/admindash.jsp");
    return;
  }
  if (!"1".equals(String.valueOf(session.getAttribute("oesPaid"))) && !com.hremsoft.oes.local.SiteAccess.isFree(application)) {
    response.sendRedirect(ctx + "/pinpurchase.do");
    return;
  }
  boolean sample = userP.getUsername() != null && "teacher".equals(userP.getUsername());
  String teacherName = userP.getFullName() == null || userP.getFullName().length() == 0 ? ((userP.getFirstName() == null ? "" : userP.getFirstName()) + " " + userP.getLastName()).trim() : userP.getFullName();
  String teacherUser = userP.getUsername() == null ? "" : userP.getUsername();
  String teacherEmail = userP.getEmail() == null ? "" : userP.getEmail();
  String teacherSchool = userP.getParentName() == null ? "" : userP.getParentName();
  String teacherSubject = userP.getSchoolClass() == null ? "" : userP.getSchoolClass();
  String initialA = userP.getFirstName() == null || userP.getFirstName().length() == 0 ? "" : userP.getFirstName().substring(0, 1);
  String initialB = userP.getLastName() == null || userP.getLastName().length() == 0 ? "" : userP.getLastName().substring(0, 1);
  String initials = (initialA + initialB).toUpperCase();
  int hour = java.util.Calendar.getInstance().get(java.util.Calendar.HOUR_OF_DAY);
  String hello = hour < 12 ? "Good morning" : hour < 17 ? "Good afternoon" : "Good evening";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Teacher | Greenfield International School</title>
  <jsp:include page="../includes/oes-tailwind.jsp"/>
</head>
<body class="m-0 bg-[#f4f7fb] font-sans text-[#17324d] antialiased" data-super="0" data-role="teacher" data-full="<%= teacherName.replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;") %>" data-user="<%= userP.getUsername() == null ? "" : userP.getUsername().replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;") %>">
  <div class="min-h-screen lg:grid lg:grid-cols-[248px_1fr]">
    <aside id="side" class="sticky top-0 hidden h-screen flex-col overflow-y-auto bg-[#0c3b2c] px-3 py-4 text-white lg:flex">
      <a class="mb-4 flex items-center gap-2.5 px-2" href="#dashboard">
        <img class="h-11 w-11 rounded-full bg-white object-contain" src="<%= ctx %>/images/logo.png" alt="OES">
        <span class="text-sm font-bold leading-tight">Online Education System</span>
      </a>
      <button id="schoolBtn" class="mb-4 flex w-full items-center gap-2 rounded-xl bg-white/10 px-3 py-2.5 text-left" type="button">
        <span class="grid h-8 w-8 place-items-center rounded-lg bg-white/10"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 20V9l8-5 8 5v11"/><path d="M9 20v-6h6v6"/></svg></span>
        <span id="schoolLabel" class="min-w-0 flex-1 text-[13px] font-semibold leading-tight"><%= teacherSchool.replace("&","&amp;").replace("<","&lt;") %></span><span>▾</span>
      </button>
      <div id="schoolMenu" class="mb-2 hidden rounded-xl bg-[#145c40] p-1 text-sm"><button class="block w-full rounded-lg px-3 py-2 text-left font-semibold" type="button" data-school="Greenfield International School">Greenfield International School</button></div>
      <nav id="sideNav" class="flex flex-1 flex-col gap-0.5 text-sm font-semibold">
        <a class="nav-link flex items-center gap-2.5 rounded-xl bg-[#1f9d55] px-3 py-2.5 text-white" data-view="dashboard" href="#dashboard"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 10.5 12 4l8 6.5V20H4z"/><path d="M9 20v-6h6v6"/></svg>Dashboard</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="classes" href="#classes"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 6h16M4 12h16M4 18h10"/></svg>My Classes</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="students" href="#students"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="9" cy="8" r="3"/><path d="M3 19c1-3 3-4.5 6-4.5s5 1.5 6 4.5"/><circle cx="17" cy="9" r="2"/><path d="M17 13.5c2.2.2 3.6 1.4 4.2 3.5"/></svg>Students</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="promotion" href="#promotion"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M12 19V5M6 11l6-6 6 6"/></svg>Promotion</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2 pl-3 text-[13px] hover:bg-white/10" data-view="curriculum" href="#curriculum">Curriculum</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="lectures" href="#lectures"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M5 5h9a3 3 0 0 1 3 3v12H8a3 3 0 0 0-3 3z"/></svg>Lectures</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="health" href="#health"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M12 21s-7-4.4-7-10a4 4 0 0 1 7-2 4 4 0 0 1 7 2c0 5.6-7 10-7 10z"/></svg>Health</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="attendance" href="#attendance"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="4" y="5" width="16" height="15" rx="2"/><path d="M8 3v4M16 3v4M8 13l2 2 4-4"/></svg>Attendance</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="assignments" href="#assignments"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M7 3h7l5 5v13H7z"/><path d="M14 3v5h5"/></svg>Assignments</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="exams" href="#exams"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M8 4h8v16l-4-2-4 2z"/></svg>Tests &amp; Exams</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="resources" href="#resources"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M5 5h9a3 3 0 0 1 3 3v12H8a3 3 0 0 0-3 3z"/></svg>Notes &amp; Resources</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="live" href="#live"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="3" y="6" width="12" height="12" rx="2"/><path d="M15 10l6-3v10l-6-3z"/></svg>Live Classes</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="communication" href="#communication"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M5 16a4 4 0 0 1 0-8 5 5 0 0 1 9.6-1.5A3.5 3.5 0 0 1 18 16H5z"/></svg>Communication</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="pickup" href="#pickup"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="4" y="4" width="6" height="6"/><rect x="14" y="4" width="6" height="6"/><path d="M14 17h6"/></svg>Pickup / QR Code</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="calendar" href="#calendar"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="4" y="5" width="16" height="15" rx="2"/><path d="M8 3v4M16 3v4M4 9h16"/></svg>Calendar</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="reports" href="#reports"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 19V5M4 19h16"/><path d="M8 16v-4M12 16V8M16 16v-6"/></svg>Reports</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="profile" href="#profile"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="8" r="3"/><path d="M5 19c1-3 3.2-4.5 7-4.5S18 16 19 19"/></svg>Profile</a>
        <a class="nav-link mt-auto flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="settings" href="#settings"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="12" r="3"/><path d="M12 3v2M12 19v2M3 12h2M19 12h2"/></svg>Settings</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="help" href="#help"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="12" r="8"/><path d="M12 11v5M12 8h.01"/></svg>Help &amp; Support</a>
      </nav>
    </aside>

    <div class="min-w-0">
      <header class="sticky top-0 z-20 flex items-center gap-3 border-b border-[#e6eef5] bg-white px-4 py-3 lg:px-6">
        <button class="grid h-10 w-10 place-items-center rounded-xl bg-[#f3f6f9] lg:hidden" type="button" aria-label="Open menu" onclick="document.getElementById('side').classList.toggle('hidden');document.getElementById('side').classList.toggle('flex')">☰</button>
        <label class="relative min-w-0 flex-1">
          <svg class="absolute left-3 top-2.5 text-[#8aa0b4]" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="11" cy="11" r="7"/><path d="M20 20l-3.5-3.5"/></svg>
          <input id="topSearch" class="h-11 w-full max-w-xl rounded-full border border-[#e6eef5] bg-[#f7f9fc] pl-10 pr-4 text-sm" type="search" placeholder="Search students, classes, assignments, notes..." aria-label="Search">
          <div id="searchResults" class="absolute left-0 top-12 z-30 hidden max-h-80 w-full max-w-xl overflow-auto rounded-2xl border border-[#e6eef5] bg-white shadow-sm"></div>
        </label>
        <div id="noticeWrap" class="relative">
          <button id="noticeBtn" class="relative grid h-10 w-10 place-items-center rounded-full border border-[#e6eef5] bg-white" type="button" aria-label="Notifications" aria-expanded="false">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M6 16V10a6 6 0 1 1 12 0v6l1.5 2H4.5z"/><path d="M10 19a2 2 0 0 0 4 0"/></svg>
            <span id="noticeDot" class="absolute right-1.5 top-1.5 h-2.5 w-2.5 rounded-full bg-red-500"></span>
          </button>
          <div id="noticePanel" class="absolute right-0 top-12 z-30 hidden overflow-hidden rounded-2xl border border-[#e6eef5] bg-white shadow-sm" style="width:min(22rem,calc(100vw-2rem))" role="dialog" aria-label="Notifications">
            <div class="flex items-center justify-between border-b border-[#eef2f6] px-4 py-3"><strong class="text-sm">Notifications</strong><button id="noticeRead" class="text-xs font-bold text-[#159447]" type="button">Mark all read</button></div>
            <ul id="noticeList" class="m-0 max-h-80 list-none overflow-auto p-0"></ul>
          </div>
        </div>
        <div id="accountWrap" class="relative">
          <button id="accountBtn" class="flex items-center gap-2" type="button" aria-expanded="false">
            <span class="relative grid h-10 w-10 shrink-0">
              <span data-teacher-initials class="<%= sample ? "hidden " : "" %>grid h-10 w-10 place-items-center rounded-full bg-[#143d86] text-sm font-bold text-white"><%= initials %></span>
              <img data-teacher-photo class="<%= sample ? "" : "hidden " %>h-10 w-10 rounded-full object-cover" style="position:absolute;left:0;top:0" src="<%= sample ? ctx + "/images/oes/james.png" : "" %>" alt="">
            </span>
            <span class="hidden text-left text-sm leading-tight sm:block"><strong class="block"><%= teacherName %></strong><span class="text-xs font-semibold text-[#6b7f93]">Teacher</span></span>
          </button>
          <div id="accountMenu" class="absolute right-0 top-12 z-30 hidden w-44 overflow-hidden rounded-2xl border border-[#e6eef5] bg-white py-1 shadow-sm">
            <button class="block w-full px-4 py-2.5 text-left text-sm font-semibold hover:bg-[#f7f9fc]" type="button" data-jump="profile">Profile</button>
            <a class="block px-4 py-2.5 text-sm font-semibold text-[#e11d48] hover:bg-[#f7f9fc]" href="<%= ctx %>/signout.jsp">Sign out</a>
          </div>
        </div>
      </header>

      <div id="view-home" class="p-4 lg:p-6">
        <%
          request.setAttribute("profileName", teacherName);
          request.setAttribute("profileUser", teacherUser);
          request.setAttribute("profileRole", "Teacher");
          request.setAttribute("profileEmail", teacherEmail);
          request.setAttribute("profileSchool", teacherSchool);
          request.setAttribute("profileExtraLabel", teacherSubject.length() == 0 ? "" : "Subject");
          request.setAttribute("profileExtra", teacherSubject);
        %>
        <jsp:include page="/includes/oes-own-profile.jsp"/>
        <jsp:include page="/includes/oes-pin-card.jsp"/>
<% if (!sample) { %>
        <h1 class="m-0 text-2xl font-extrabold"><span id="helloWord"><%= hello %></span>, <%= teacherName %></h1>
        <article class="mt-4 rounded-2xl border border-[#edf2f7] bg-white p-6 shadow-sm"><p class="m-0 text-sm text-[#6b7f93]">Your classes, assignments and pickup codes appear here after the school publishes them to this account.</p></article>
<% } else { %>
        <div class="mb-3 flex items-center justify-end"><p id="todayLabel" class="m-0 text-sm font-semibold text-[#6b7f93]"></p></div>
        <article class="flex flex-wrap items-center gap-4 rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
          <img data-teacher-photo class="h-16 w-16 rounded-full object-cover" src="<%= ctx %>/images/oes/james.png" alt="Mr. James Kelvin">
          <div class="min-w-[12rem] flex-1">
            <h1 class="m-0 text-2xl font-extrabold"><span id="helloWord"><%= hello %></span>, <%= teacherName.replace("<","") %> 👋</h1>
            <p class="m-0 text-sm text-[#6b7f93]">Here's your teaching overview for today.</p>
          </div>
        </article>
        <div class="mt-4 grid gap-3 sm:grid-cols-2 xl:grid-cols-5">
          <button class="flex items-center gap-3 rounded-2xl border border-[#edf2f7] bg-white p-3 text-left shadow-sm" type="button" data-jump="classes"><span class="grid h-10 w-10 shrink-0 place-items-center rounded-full bg-[#e8f8ee]"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#159447" stroke-width="1.8" stroke-linecap="round"><circle cx="9" cy="8" r="2.2"/><circle cx="15.2" cy="9.1" r="1.6"/><path d="M4.6 18c.8-2.6 2.5-4 4.4-4s3.6 1.4 4.4 4"/><path d="M14 14.5c1.4-.2 2.6.2 3.5 1.3"/></svg></span><span><b id="statClasses" class="text-2xl">5</b><span class="block text-xs font-semibold text-[#6b7f93]">My Classes</span></span></button>
          <button class="flex items-center gap-3 rounded-2xl border border-[#edf2f7] bg-white p-3 text-left shadow-sm" type="button" data-jump="students"><span class="grid h-10 w-10 shrink-0 place-items-center rounded-full bg-[#f3e8ff]"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#7c3aed" stroke-width="1.8" stroke-linecap="round"><circle cx="9" cy="9" r="2.4"/><circle cx="16" cy="10" r="1.8"/><path d="M4 19c.8-2.8 2.6-4 5-4s4.2 1.2 5 4"/><path d="M14.5 15.2c1.2-.2 2.4.2 3.2 1.4.5.8.9 1.6 1.1 2.4"/></svg></span><span><b id="statStudents" class="text-2xl">128</b><span class="block text-xs font-semibold text-[#6b7f93]">Students</span><span class="text-xs text-[#6b7f93]">Across all classes</span></span></button>
          <button class="flex items-center gap-3 rounded-2xl border border-[#edf2f7] bg-white p-3 text-left shadow-sm" type="button" data-jump="assignments"><span class="grid h-10 w-10 shrink-0 place-items-center rounded-full bg-[#fff4e5]"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#d97706" stroke-width="1.8" stroke-linecap="round"><rect x="6.5" y="5" width="11" height="15" rx="2"/><path d="M9 5.2V4a3 3 0 0 1 6 0v1.2"/><path d="M9.5 12h5M9.5 15.5h3.5"/></svg></span><span><b id="statAssignments" class="text-2xl">6</b><span class="block text-xs font-semibold text-[#6b7f93]">Assignments</span><span id="statPending" class="text-xs font-semibold text-[#e11d48]">2 pending</span></span></button>
          <button class="flex items-center gap-3 rounded-2xl border border-[#edf2f7] bg-white p-3 text-left shadow-sm" type="button" data-jump="exams"><span class="grid h-10 w-10 shrink-0 place-items-center rounded-full bg-[#fde8f3]"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#e11d48" stroke-width="1.8" stroke-linecap="round"><path d="M7 3.5h7.2L19 8.2V20.5H7z"/><path d="M14 3.5V8.5h5"/><path d="M10 12.5h5M10 16h4"/></svg></span><span><b id="statTests" class="text-2xl">3</b><span class="block text-xs font-semibold text-[#6b7f93]">Tests</span><span class="text-xs text-[#6b7f93]">This term</span></span></button>
          <button class="flex items-center gap-3 rounded-2xl border border-[#edf2f7] bg-white p-3 text-left shadow-sm" type="button" data-jump="attendance"><span class="grid h-10 w-10 shrink-0 place-items-center rounded-full bg-[#e7f1ff]"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#2563eb" stroke-width="2.2" stroke-linecap="round"><path d="M5 19V11M12 19V6M19 19V9"/></svg></span><span><b id="statRate" class="text-2xl">94%</b><span class="block text-xs font-semibold text-[#6b7f93]">Attendance Rate</span><span class="text-xs text-[#159447]">This month</span></span></button>
        </div>
        <div class="mt-4 grid items-start gap-4 xl:grid-cols-[minmax(0,1.65fr)_340px]">
          <div class="grid gap-4">
            <div class="grid gap-4 lg:grid-cols-2">
              <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
                <div class="mb-3 flex items-center justify-between"><h2 class="m-0 flex items-center gap-2 text-sm font-extrabold"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#159447" stroke-width="1.8"><rect x="4" y="5" width="16" height="15" rx="2"/><path d="M8 3v4M16 3v4"/></svg>Today's Classes</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="classes">View Timetable</button></div>
                <div class="overflow-x-auto"><table class="w-full text-left text-xs"><thead class="text-[#6b7f93]"><tr><th class="py-1">Time</th><th class="py-1">Subject</th><th class="py-1">Class</th><th class="py-1">Room</th><th class="py-1">Action</th></tr></thead><tbody id="scheduleBody"></tbody></table></div>
              </article>
              <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
                <div class="mb-3 flex items-center justify-between"><h2 class="m-0 flex items-center gap-2 text-sm font-extrabold"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#159447" stroke-width="1.8"><rect x="4" y="4" width="7" height="7" rx="1.4"/><rect x="13" y="4" width="7" height="7" rx="1.4"/><rect x="4" y="13" width="7" height="7" rx="1.4"/><rect x="13" y="13" width="7" height="7" rx="1.4"/></svg>My Classes</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="classes">View All</button></div>
                <ul id="classList" class="m-0 list-none space-y-3 p-0 text-sm"></ul>
              </article>
            </div>
            <div class="grid gap-4 lg:grid-cols-2">
              <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
                <div class="mb-3 flex items-center justify-between"><h2 class="m-0 flex items-center gap-2 text-sm font-extrabold"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#159447" stroke-width="1.8"><rect x="6.5" y="5" width="11" height="15" rx="2"/><path d="M9 5.2V4a3 3 0 0 1 6 0v1.2"/></svg>Recent Assignments</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="assignments">View All</button></div>
                <ul id="assignmentList" class="m-0 list-none space-y-3 p-0 text-sm"></ul>
              </article>
              <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
                <div class="mb-3 flex items-center justify-between"><h2 class="m-0 flex items-center gap-2 text-sm font-extrabold"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#159447" stroke-width="2.2" stroke-linecap="round"><path d="M5 19V11M12 19V6M19 19V9"/></svg>Attendance Overview</h2>
                  <select id="attendWeek" class="h-8 rounded-full border border-[#e6eef5] px-2 text-xs font-semibold" aria-label="Attendance range"><option>This Week</option><option>Last Week</option></select>
                </div>
                <div class="flex items-center gap-4">
                  <svg id="attendRing" width="92" height="92" viewBox="0 0 36 36" aria-label="Attendance rate"><circle cx="18" cy="18" r="14" fill="none" stroke="#e8f8ee" stroke-width="4"/><circle id="attendArc" cx="18" cy="18" r="14" fill="none" stroke="#159447" stroke-width="4" stroke-linecap="round" transform="rotate(-90 18 18)"/><text id="attendRate" x="18" y="17" text-anchor="middle" font-size="7" font-weight="700" fill="#17324d">94%</text><text x="18" y="22" text-anchor="middle" font-size="3" fill="#6b7f93">Overall</text></svg>
                  <ul class="m-0 list-none space-y-1 p-0 text-xs">
                    <li class="flex items-center gap-2"><span class="h-2 w-2 rounded-full bg-[#159447]"></span>Present <b id="attendPresent" class="ml-auto">120</b></li>
                    <li class="flex items-center gap-2"><span class="h-2 w-2 rounded-full bg-[#f59e0b]"></span>Late <b id="attendLate" class="ml-auto">5</b></li>
                    <li class="flex items-center gap-2"><span class="h-2 w-2 rounded-full bg-[#e11d48]"></span>Absent <b id="attendAbsent" class="ml-auto">8</b></li>
                    <li class="flex items-center gap-2"><span class="h-2 w-2 rounded-full bg-[#94a3b8]"></span>Not Marked <b id="attendOpen" class="ml-auto">3</b></li>
                  </ul>
                </div>
                <h3 class="mb-2 mt-4 text-sm font-extrabold">Quick Actions</h3>
                <div class="grid grid-cols-4 gap-2 text-center text-[11px] font-semibold">
                  <button class="rounded-2xl bg-[#e8f8ee] px-1 py-3 text-[#159447]" type="button" data-action="attendance"><span class="mx-auto mb-1 grid h-9 w-9 place-items-center rounded-xl bg-[#159447] text-white"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="8" r="2.4"/><path d="M7 18c.6-2.4 2.2-3.6 5-3.6s4.4 1.2 5 3.6"/></svg></span>Take Attendance</button>
                  <button class="rounded-2xl bg-[#e7f1ff] px-1 py-3 text-[#2563eb]" type="button" data-action="assignment"><span class="mx-auto mb-1 grid h-9 w-9 place-items-center"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#2563eb" stroke-width="1.8"><path d="M7 3.5h7.2L19 8.2V20.5H7z"/><path d="M14 3.5V8.5h5"/><path d="M10 12.5h5M10 16h4"/></svg></span>Create Assignment</button>
                  <button class="rounded-2xl bg-[#fff4e5] px-1 py-3 text-[#d97706]" type="button" data-action="test"><span class="mx-auto mb-1 grid h-9 w-9 place-items-center"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#d97706" stroke-width="1.8"><rect x="6.5" y="4" width="11" height="16" rx="2"/><path d="M9 4.2V3.2a3 3 0 0 1 6 0v1"/><path d="M9.5 11h5M9.5 14.5h3"/></svg></span>Create Test</button>
                  <button class="rounded-2xl bg-[#f3e8ff] px-1 py-3 text-[#7c3aed]" type="button" data-action="notes"><span class="mx-auto mb-1 grid h-9 w-9 place-items-center rounded-xl bg-[#7c3aed] text-white"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M12 16V7"/><path d="M8.2 10.4 12 6.6l3.8 3.8"/><path d="M5 19h14"/></svg></span>Upload Notes</button>
                </div>
              </article>
            </div>
          </div>
          <div class="grid content-start gap-4">
            <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
              <div class="mb-3 flex items-center justify-between"><h2 class="m-0 flex items-center gap-2 text-sm font-extrabold"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#159447" stroke-width="1.8" stroke-linecap="round"><path d="M4 14.2 6.2 9.4A2 2 0 0 1 8 8h8a2 2 0 0 1 1.8 1.4L20 14.2"/><path d="M4 14.2h16V17a1 1 0 0 1-1 1H5a1 1 0 0 1-1-1z"/><circle cx="7.5" cy="16.5" r="1.2"/><circle cx="16.5" cy="16.5" r="1.2"/></svg>Student Pickup QR Code</h2><button id="managePickup" class="text-xs font-bold text-[#159447]" type="button">Manage Pickup</button></div>
              <div class="mb-3 grid grid-cols-2 gap-2">
                <label class="text-xs font-semibold text-[#6b7f93]">Select Class<select id="pickupClass" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] bg-white px-2 text-sm font-semibold text-[#17324d]"></select></label>
                <label class="text-xs font-semibold text-[#6b7f93]">Select Student<select id="pickupStudent" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] bg-white px-2 text-sm font-semibold text-[#17324d]"></select></label>
              </div>
              <div class="flex items-center gap-3">
                <div id="qrBox" class="grid h-28 w-28 shrink-0 place-items-center rounded-xl border border-[#e6eef5]"></div>
                <div class="min-w-0 flex-1">
                  <span class="flex items-center gap-2"><img id="qrAvatar" class="h-8 w-8 rounded-full object-cover" src="<%= ctx %>/images/oes/david.png" alt=""><span id="qrAvatarMark" class="hidden grid h-8 w-8 place-items-center rounded-full bg-[#e7f1ff]"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#2563eb" stroke-width="1.8"><circle cx="12" cy="8" r="3"/><path d="M6 19c1-3 3-4.5 6-4.5s5 1.5 6 4.5"/></svg></span><span><b id="qrStudent" class="block text-sm">David Okafor</b><span id="qrClass" class="block text-xs text-[#6b7f93]">JSS 1A</span></span></span>
                  <p class="mb-0 mt-2 flex items-start gap-2 rounded-xl bg-[#e8f8ee] p-2 text-xs text-[#159447]"><svg class="mt-0.5 shrink-0" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#159447" stroke-width="1.8"><path d="M12 3.2 19 6.2v5.4c0 4.2-2.8 7.1-7 8.8-4.2-1.7-7-4.6-7-8.8V6.2z"/><path d="M8.7 12.1 11 14.4 15.4 10"/></svg><span><b class="block">Valid for this pickup only</b><span id="qrExpiry">Expires in 15 minutes</span><span id="qrCode" class="mt-1 block font-bold text-[#17324d]"></span></span></p>
                </div>
              </div>
              <button id="generateQr" class="mt-3 flex h-11 w-full items-center justify-center gap-2 rounded-xl bg-[#159447] text-sm font-bold text-white" type="button"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M20 12a8 8 0 1 1-2.2-5.5"/><path d="M20 4.2V9.5h-5.3"/></svg>Generate New Pickup QR</button>
              <p id="qrHelp" class="mt-3 flex items-start gap-2 rounded-xl bg-[#e7f6ff] p-3 text-xs leading-snug text-[#2563eb]"><svg class="mt-0.5 shrink-0" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#2563eb" stroke-width="1.8"><circle cx="12" cy="12" r="8"/><path d="M12 11v5"/><path d="M12 8h.01"/></svg><span>A new QR code is generated each time a parent/guardian picks up a student. Once scanned, it becomes invalid automatically.</span></p>
            </article>
            <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
              <div class="mb-3 flex items-center justify-between"><h2 class="m-0 flex items-center gap-2 text-sm font-extrabold"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#159447" stroke-width="1.8"><circle cx="12" cy="12" r="8"/><path d="M12 8v4.6l3 1.8"/></svg>Today's Pickup Activity (My Classes)</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="pickup">View All</button></div>
              <div class="overflow-x-auto"><table class="w-full table-fixed text-left text-[11px]"><thead class="text-[#6b7f93]"><tr><th class="w-16 py-1">Time</th><th class="py-1">Student</th><th class="py-1">Picked Up By</th><th class="w-20 py-1">Status</th></tr></thead><tbody id="pickupBody"></tbody></table></div>
            </article>
            <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
              <div class="mb-3 flex items-center justify-between"><h2 class="m-0 flex items-center gap-2 text-sm font-extrabold"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#159447" stroke-width="1.8"><path d="M4 10v4h3l6 4V6L7 10H4z"/><path d="M16.2 9.2a3.4 3.4 0 0 1 0 5.6"/></svg>Messages &amp; Notifications</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="communication">View All</button></div>
              <ul id="messageList" class="m-0 list-none space-y-3 p-0 text-sm"></ul>
            </article>
          </div>
        </div>
<% } %>
      </div>

      <section id="view-module" class="hidden p-4 lg:p-6">
        <p id="moduleCrumb" class="m-0 text-xs text-[#6b7f93]">Dashboard</p>
        <div class="mt-2 flex flex-wrap items-end justify-between gap-3">
          <div><h1 id="moduleTitle" class="m-0 text-2xl font-extrabold"></h1><p id="moduleLead" class="m-0 text-sm text-[#6b7f93]"></p></div>
          <button class="text-sm font-bold text-[#159447]" type="button" data-jump="dashboard">Back to dashboard</button>
        </div>
        <div id="academicsStudio" class="mt-4 hidden"></div>
        <article id="moduleTableCard" class="mt-4 overflow-x-auto rounded-2xl border border-[#edf2f7] bg-white shadow-sm">
          <table class="w-full min-w-[36rem] text-left text-sm"><thead id="moduleHead" class="bg-[#f7f9fc] text-xs uppercase text-[#6b7f93]"></thead><tbody id="moduleBody"></tbody></table>
        </article>
        <article id="moduleDetail" class="mt-4 hidden rounded-2xl border border-[#edf2f7] bg-white p-4 text-sm shadow-sm"></article>
        <form id="settingsForm" class="mt-4 hidden max-w-lg rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
          <label class="block text-sm font-semibold">Session<select id="setSession" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] bg-white px-3"><option>2024/2025</option><option>2025/2026</option></select></label>
          <label class="mt-3 flex items-center gap-2 text-sm font-semibold"><input id="setAlerts" type="checkbox" checked> Email me when a student submits work</label>
          <button class="mt-4 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="submit">Save</button>
          <p id="settingsNote" class="mt-3 hidden text-sm font-semibold text-[#159447]"></p>
          <div class="mt-6 border-t border-[#eef2f6] pt-4">
            <p class="m-0 text-sm font-semibold">Profile picture</p>
            <div class="mt-3 flex items-center gap-3">
              <span class="relative grid h-16 w-16 shrink-0">
                <span data-teacher-initials class="<%= sample ? "hidden " : "" %>grid h-16 w-16 place-items-center rounded-full bg-[#143d86] text-sm font-bold text-white"><%= initials %></span>
                <img id="photoPreview" data-teacher-photo class="<%= sample ? "" : "hidden " %>h-16 w-16 rounded-full object-cover" style="position:absolute;left:0;top:0" src="<%= sample ? ctx + "/images/oes/james.png" : "" %>" alt="">
              </span>
              <label class="cursor-pointer rounded-xl bg-[#e8f8ee] px-3 py-2 text-sm font-bold text-[#159447]">Upload picture<input id="photoInput" class="hidden" type="file" accept="image/*"></label>
            </div>
            <p id="photoNote" class="mt-2 hidden text-sm font-semibold text-[#159447]"></p>
          </div>
          <a class="mt-4 inline-block text-sm font-bold text-[#e11d48]" href="<%= ctx %>/signout.jsp">Sign out</a>
        </form>
      </section>
    </div>
  </div>

  <div id="editor" class="fixed inset-0 z-40 hidden items-center justify-center bg-black/40 p-4">
    <form id="editorForm" class="w-full max-w-md rounded-2xl bg-white p-5 shadow-lg">
      <h3 id="editorTitle" class="m-0 text-lg font-extrabold"></h3>
      <div id="editorFields" class="mt-4 grid gap-3"></div>
      <div class="mt-4 flex justify-end gap-2">
        <button id="editorClose" class="h-10 rounded-xl border border-[#e6eef5] px-4 text-sm font-bold" type="button">Cancel</button>
        <button class="h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="submit">Save</button>
      </div>
    </form>
  </div>
  <span class="hidden inline-flex h-6 w-6 gap-1 whitespace-nowrap align-top table-fixed rounded-lg bg-[#e8f8ee] bg-[#ffe8ee] bg-[#fff4e5] bg-[#f3e8ff] bg-[#e7f1ff] bg-[#fde8f3] bg-[#eef2f6] px-2 py-0.5 text-xs font-bold text-[#159447] text-[#e11d48] text-[#d97706] text-[#2563eb] text-[#7c3aed]" aria-hidden="true"></span>
  <script src="<%= ctx %>/assets/js/qrcode.js"></script>
  <script src="<%= ctx %>/assets/js/oes-promotion.js"></script>
  <script src="<%= ctx %>/assets/js/oes-academics.js?v=attend1"></script>
  <script src="<%= ctx %>/assets/js/oes-usercode.js"></script>
  <script src="<%= ctx %>/assets/js/oes-institutions.js?v=7"></script>
  <script>if (window.oesInstitutions) oesInstitutions.fillMenu();</script>
  <script>
    var sample = <%= sample ? "true" : "false" %>;
    var teacherName = "<%= teacherName.replace("\\", "\\\\").replace("\"", "\\\"") %>";
    var teacherUser = "<%= teacherUser.replace("\\", "\\\\").replace("\"", "\\\"") %>";
    var teacherEmail = "<%= teacherEmail.replace("\\", "\\\\").replace("\"", "\\\"") %>";
    var teacherSchool = "<%= teacherSchool.replace("\\", "\\\\").replace("\"", "\\\"") %>";
    var teacherSubject = "<%= teacherSubject.replace("\\", "\\\\").replace("\"", "\\\"") %>";
    var initials = "<%= initials.replace("\\", "\\\\").replace("\"", "\\\"") %>";
    var defaultPhoto = "<%= sample ? ctx + "/images/oes/james.png" : "" %>";
    var teacherPhotoUrl = "";
    var lessons = [
      {time:"08:00 AM", subject:"Mathematics", cls:"JSS 1A", room:"Room 101", status:"Start"},
      {time:"10:00 AM", subject:"Mathematics", cls:"JSS 2B", room:"Room 203", status:"Start"},
      {time:"12:00 PM", subject:"Further Maths", cls:"SS 1A", room:"Room 305", status:"Start"},
      {time:"02:00 PM", subject:"Mathematics", cls:"SS 2A", room:"Room 210", status:"Start"}
    ];
    var classGroups = [
      {cls:"JSS 1A", subject:"Mathematics", students:32, room:"Room 101", tone:"#f3e8ff"},
      {cls:"JSS 2B", subject:"Mathematics", students:28, room:"Room 203", tone:"#e7f1ff"},
      {cls:"SS 1A", subject:"Further Mathematics", students:36, room:"Room 305", tone:"#fde8f3"},
      {cls:"SS 2A", subject:"Mathematics", students:24, room:"Room 210", tone:"#fff4e5"},
      {cls:"SS 3A", subject:"Mathematics", students:8, room:"Room 110", tone:"#e8f8ee"}
    ];
    var roster = {
      "JSS 1A": ["David Okafor", "Sarah James", "Grace Paul", "Tunde Ade"],
      "JSS 2B": ["Emmanuel John", "Adaeze Nwosu", "Chinedu Okonkwo"],
      "SS 1A": ["Fatima Bello", "Peter Obi"],
      "SS 2A": ["Amaka Eze", "John Paul"],
      "SS 3A": ["Kemi Adebayo"]
    };
    var tasks = [
      {title:"Algebra Practice Questions", meta:"JSS 1A · Mathematics", badge:"2 pending", tone:"pending"},
      {title:"Quadratic Equations", meta:"JSS 2B · Mathematics", badge:"All submitted", tone:"done"},
      {title:"Further Maths Project", meta:"SS 1A · Mathematics", badge:"5 pending", tone:"pending"},
      {title:"Past Questions Review", meta:"SS 2A · Mathematics", badge:"3 pending", tone:"pending"},
      {title:"Geometry Worksheet", meta:"JSS 1A · Mathematics", badge:"All submitted", tone:"done"},
      {title:"Statistics Quiz", meta:"SS 3A · Mathematics", badge:"All submitted", tone:"done"}
    ];
    var tests = [
      ["Mathematics Test", "JSS 2B", "Tomorrow", "Upcoming"],
      ["Algebra Test", "JSS 1A", "Friday", "Upcoming"],
      ["Further Mathematics", "SS 1A", "Next week", "Upcoming"]
    ];
    var notes = [
      ["Algebra class notes", "Notes", "JSS 1A"],
      ["Quadratic worksheet", "Notes", "JSS 2B"]
    ];
    var messages = [
      {title:"Class Test Reminder", detail:"Mathematics test for JSS 2B tomorrow.", when:"2 hours ago", unread:true},
      {title:"New Assignment Submitted", detail:"12 students have submitted Algebra Practice Questions.", when:"5 hours ago", unread:true},
      {title:"Parent Message", detail:"Mrs. Okafor: Will David have extra classes tomorrow?", when:"1 day ago", unread:true}
    ];
    var pickups = [
      ["2:15 PM", "David Okafor (JSS 1A)", "Mrs. Okafor (Mother)", "Completed"],
      ["1:45 PM", "Sarah James (JSS 1A)", "Mr. James (Father)", "Completed"],
      ["12:50 PM", "Emmanuel John (JSS 2B)", "Auntie Nike", "Completed"],
      ["12:00 PM", "Grace Paul (JSS 1A)", "Mr. Paul (Father)", "Completed"]
    ];
    var attendance = {present:120, late:5, absent:8, unmarked:3, students:128};
    var counts = {assignments:6, pending:2, tests:3};
    var pickup = {code:"PK-4821", seconds:15 * 60, expiresAt: Date.now() + 15 * 60 * 1000};
    var issuedCodes = [];
    var editorMode = "";
    var qrMarkup = "", qrKey = "";
    var davidPhoto = "<%= ctx %>/images/oes/david.png";
    function icon(name, color) {
      var c = color || "currentColor";
      var body = {
        people: "<circle cx='9' cy='8' r='2.2'/><circle cx='15.2' cy='9.1' r='1.6'/><path d='M4.6 18c.8-2.6 2.5-4 4.4-4s3.6 1.4 4.4 4'/><path d='M14 14.5c1.4-.2 2.6.2 3.5 1.3.6.7 1 1.6 1.2 2.2'/>",
        doc: "<path d='M7 3.5h7.2L19 8.2V20.5H7z'/><path d='M14 3.5V8.5h5'/><path d='M10 12.5h5M10 16h4'/>",
        clip: "<rect x='6.5' y='5' width='11' height='15' rx='2'/><path d='M9 5.2V4a3 3 0 0 1 6 0v1.2'/><path d='M9.5 12h5M9.5 15.5h3.5'/>",
        calendar: "<rect x='4' y='5' width='16' height='15' rx='2'/><path d='M8 3.5v4M16 3.5v4M4 10h16'/>",
        grid: "<rect x='4' y='4' width='7' height='7' rx='1.4'/><rect x='13' y='4' width='7' height='7' rx='1.4'/><rect x='4' y='13' width='7' height='7' rx='1.4'/><rect x='13' y='13' width='7' height='7' rx='1.4'/>",
        bars: "<path d='M5 19V11M12 19V6M19 19V9' stroke-width='2.4'/>",
        chevron: "<path d='M9 6l6 6-6 6'/>",
        shield: "<path d='M12 3.2 19 6.2v5.4c0 4.2-2.8 7.1-7 8.8-4.2-1.7-7-4.6-7-8.8V6.2z'/><path d='M8.7 12.1 11 14.4 15.4 10'/>",
        clock: "<circle cx='12' cy='12' r='8'/><path d='M12 8v4.6l3 1.8'/>",
        mega: "<path d='M4 10v4h3l6 4V6L7 10H4z'/><path d='M16.2 9.2a3.4 3.4 0 0 1 0 5.6'/>",
        check: "<circle cx='12' cy='12' r='8'/><path d='M8.2 12.2 10.8 14.8 15.8 9.4'/>",
        info: "<circle cx='12' cy='12' r='8'/><path d='M12 11v5'/><path d='M12 8h.01'/>",
        refresh: "<path d='M20 12a8 8 0 1 1-2.2-5.5'/><path d='M20 4.2V9.5h-5.3'/>",
        upload: "<path d='M12 16V7'/><path d='M8.2 10.4 12 6.6l3.8 3.8'/><path d='M5 19h14'/>",
        chat: "<path d='M5 6.5h14v8.5H8.5L5 18z'/>",
        car: "<path d='M4 14.2 6.2 9.4A2 2 0 0 1 8 8h8a2 2 0 0 1 1.8 1.4l2.2 4.8'/><path d='M4 14.2h16v3.2a1 1 0 0 1-1 1h-1.2'/><path d='M6.2 18.4H4.8'/><circle cx='7.5' cy='16.6' r='1.3'/><circle cx='16.5' cy='16.6' r='1.3'/>"
      };
      return "<svg width='18' height='18' viewBox='0 0 24 24' fill='none' stroke='" + c + "' stroke-width='1.8' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'>" + (body[name] || body.doc) + "</svg>";
    }
    var classMarks = [
      {bg:"#f3e8ff", color:"#7c3aed", kind:"people"},
      {bg:"#e7f1ff", color:"#2563eb", kind:"people"},
      {bg:"#fff4e5", color:"#d97706", kind:"doc"},
      {bg:"#fde8f3", color:"#e11d48", kind:"doc"},
      {bg:"#e8f8ee", color:"#159447", kind:"people"}
    ];
    var taskMarks = [
      {bg:"#ffe8ee", color:"#e11d48", kind:"doc"},
      {bg:"#e8f8ee", color:"#159447", kind:"clip"},
      {bg:"#fff4e5", color:"#d97706", kind:"doc"},
      {bg:"#e7f1ff", color:"#2563eb", kind:"doc"}
    ];
    var messageMarks = [
      {bg:"#e8f8ee", color:"#159447", kind:"calendar"},
      {bg:"#ffe8ee", color:"#e11d48", kind:"doc"},
      {bg:"#e7f1ff", color:"#2563eb", kind:"chat"}
    ];

    function tokenText() {
      var student = document.getElementById("pickupStudent");
      var cls = document.getElementById("pickupClass");
      var name = student ? student.value : "David Okafor";
      var room = cls ? cls.value : "JSS 1A";
      return "OES|PICKUP|" + pickup.code + "|" + name.toUpperCase() + "|" + room + "|" + pickup.expiresAt;
    }
    function qrSvg() {
      var text = tokenText();
      if (text === qrKey && qrMarkup) return qrMarkup;
      var qr = qrcode(0, "H");
      qr.addData(text);
      qr.make();
      var n = qr.getModuleCount(), quiet = 2, size = n + quiet * 2, rects = "";
      for (var y = 0; y < n; y++) for (var x = 0; x < n; x++) if (qr.isDark(y, x)) rects += "<rect fill='#17324d' x='" + (x + quiet) + "' y='" + (y + quiet) + "' width='1' height='1'/>";
      qrKey = text;
      qrMarkup = "<span class='relative grid place-items-center'><svg viewBox='0 0 " + size + " " + size + "' width='104' height='104' shape-rendering='crispEdges' role='img' aria-label='Pickup token " + pickup.code + "'><rect width='" + size + "' height='" + size + "' fill='#fff'/>" + rects + "</svg><span class='absolute grid h-8 w-8 place-items-center rounded-lg bg-[#159447] text-white'>" + icon("car", "#ffffff") + "</span></span>";
      return qrMarkup;
    }
    function paintQr() {
      var box = document.getElementById("qrBox");
      if (!box) return;
      var student = document.getElementById("pickupStudent");
      var cls = document.getElementById("pickupClass");
      box.innerHTML = qrSvg();
      box.setAttribute("data-token", tokenText());
      var m = Math.floor(pickup.seconds / 60), s = pickup.seconds % 60;
      var expiry = pickup.seconds <= 0 ? "This code has expired." : "Expires in " + m + " min" + (s ? " " + s + " sec" : "");
      var label = document.getElementById("qrExpiry");
      if (label) label.textContent = expiry;
      var code = document.getElementById("qrCode");
      if (code) code.textContent = pickup.code;
      var who = document.getElementById("qrStudent");
      if (who && student) who.textContent = student.value;
      var which = document.getElementById("qrClass");
      if (which && cls) which.textContent = cls.value;
      var avatar = document.getElementById("qrAvatar");
      if (avatar && student) {
        var isDavid = student.value === "David Okafor";
        avatar.src = isDavid ? davidPhoto : "";
        avatar.classList.toggle("hidden", !isDavid);
        var fallback = document.getElementById("qrAvatarMark");
        if (fallback) fallback.classList.toggle("hidden", isDavid);
      }
    }
    function fillStudents() {
      var cls = document.getElementById("pickupClass");
      var student = document.getElementById("pickupStudent");
      if (!cls || !student) return;
      var names = roster[cls.value] || [];
      var current = student.value;
      student.innerHTML = names.map(function (name) { return "<option>" + name + "</option>"; }).join("");
      if (names.indexOf(current) >= 0) student.value = current;
    }
    function fillClasses() {
      var cls = document.getElementById("pickupClass");
      if (!cls || cls.options.length) return;
      cls.innerHTML = classGroups.map(function (item) { return "<option>" + item.cls + "</option>"; }).join("");
      cls.value = "JSS 1A";
      fillStudents();
    }
    function paintSchedule() {
      var body = document.getElementById("scheduleBody");
      if (!body) return;
      body.innerHTML = lessons.map(function (row, index) {
        var live = row.status !== "Start";
        var action = live ? "<span class='rounded-full bg-[#e7f1ff] px-2 py-1 text-xs font-bold text-[#2563eb]'>In progress</span>" : "<button class='rounded-full bg-[#159447] px-3 py-1 text-xs font-bold text-white' type='button' data-start='" + index + "'>Start Class</button>";
        return "<tr class='border-t border-[#eef2f6]'><td class='py-2'>" + row.time + "</td><td>" + row.subject + "</td><td>" + row.cls + "</td><td>" + row.room + "</td><td>" + action + "</td></tr>";
      }).join("");
    }
    function paintClasses() {
      var list = document.getElementById("classList");
      if (!list) return;
      list.innerHTML = classGroups.slice(0, 4).map(function (item, index) {
        var mark = classMarks[index] || classMarks[0];
        return "<li><button class='flex w-full items-center gap-3 text-left' type='button' data-class='" + index + "'><span class='grid h-9 w-9 shrink-0 place-items-center rounded-xl' style='background:" + mark.bg + "'>" + icon(mark.kind, mark.color) + "</span><span class='min-w-0 flex-1'><b class='block'>" + item.cls + "</b><span class='block text-xs text-[#6b7f93]'>" + item.subject + "</span><span class='block text-xs text-[#6b7f93]'>" + item.students + " Students</span></span>" + icon("chevron", "#94a3b8") + "</button></li>";
      }).join("");
    }
    function paintTasks() {
      var list = document.getElementById("assignmentList");
      if (!list) return;
      list.innerHTML = tasks.slice(0, 4).map(function (item, index) {
        var mark = taskMarks[index % taskMarks.length];
        var tone = item.tone === "done" ? "bg-[#e8f8ee] text-[#159447]" : "bg-[#ffe8ee] text-[#e11d48]";
        return "<li><button class='flex w-full items-center gap-3 text-left' type='button' data-task='" + index + "'><span class='grid h-9 w-9 shrink-0 place-items-center rounded-xl' style='background:" + mark.bg + "'>" + icon(mark.kind, mark.color) + "</span><span class='min-w-0 flex-1'><b class='block'>" + item.title + "</b><span class='block text-xs text-[#6b7f93]'>" + item.meta + "</span></span><span class='rounded-full px-2 py-0.5 text-xs font-bold " + tone + "'>" + item.badge + "</span></button></li>";
      }).join("");
    }
    function paintPickups() {
      var body = document.getElementById("pickupBody");
      if (!body) return;
      body.innerHTML = pickups.slice(0, 4).map(function (row, index) {
        var done = row[3] === "Completed";
        var name = row[1].replace(/ \(.*/, "");
        var face = name === "David Okafor" ? "<img class='h-6 w-6 rounded-full object-cover' src='" + davidPhoto + "' alt=''>" : "<span class='grid h-6 w-6 place-items-center rounded-full bg-[#e7f1ff]'>" + icon("people", "#2563eb").replace("width='18' height='18'", "width='14' height='14'") + "</span>";
        var status = done ? "<span class='inline-flex items-center gap-1 font-bold text-[#159447]'>" + icon("check", "#159447").replace("width='18' height='18'", "width='14' height='14'") + "Completed</span>" : "<span class='font-bold text-[#d97706]'>" + row[3] + "</span>";
        return "<tr class='border-t border-[#eef2f6]'><td class='py-2 align-top'><button class='text-left' type='button' data-pickup='" + index + "'>" + row[0] + "</button></td><td class='align-top'><span class='flex items-center gap-1'>" + face + row[1] + "</span></td><td class='align-top'>" + row[2] + "</td><td class='align-top'>" + status + "</td></tr>";
      }).join("");
    }
    function paintMessages() {
      var list = document.getElementById("messageList");
      if (!list) return;
      list.innerHTML = messages.map(function (item, index) {
        var mark = messageMarks[index % messageMarks.length];
        return "<li><button class='flex w-full items-start gap-3 text-left' type='button' data-message='" + index + "'><span class='grid h-9 w-9 shrink-0 place-items-center rounded-xl' style='background:" + mark.bg + "'>" + icon(mark.kind, mark.color) + "</span><span class='min-w-0 flex-1'><b class='block'>" + item.title + "</b><span class='block text-xs text-[#6b7f93]'>" + item.detail + "</span></span><span class='text-right text-xs text-[#6b7f93]'>" + item.when + (item.unread ? "<span class='ml-1 inline-block h-2 w-2 rounded-full bg-red-500'></span>" : "") + "</span></button></li>";
      }).join("");
    }
    function paintAttendance() {
      var rate = attendance.students ? Math.round(attendance.present / attendance.students * 100) : 0;
      var arc = document.getElementById("attendArc");
      var label = document.getElementById("attendRate");
      var circ = 2 * Math.PI * 14;
      if (arc) arc.setAttribute("stroke-dasharray", (circ * rate / 100) + " " + circ);
      if (label) label.textContent = rate + "%";
      var present = document.getElementById("attendPresent");
      if (present) present.textContent = attendance.present;
      var late = document.getElementById("attendLate");
      if (late) late.textContent = attendance.late;
      var absent = document.getElementById("attendAbsent");
      if (absent) absent.textContent = attendance.absent;
      var open = document.getElementById("attendOpen");
      if (open) open.textContent = attendance.unmarked;
      var stat = document.getElementById("statRate");
      if (stat) stat.textContent = rate + "%";
    }
    function paintStats() {
      var assignments = document.getElementById("statAssignments");
      if (assignments) assignments.textContent = counts.assignments;
      var pending = document.getElementById("statPending");
      if (pending) pending.textContent = counts.pending + " pending";
      var testsLabel = document.getElementById("statTests");
      if (testsLabel) testsLabel.textContent = counts.tests;
      var classes = document.getElementById("statClasses");
      if (classes) classes.textContent = classGroups.length;
    }
    function paintHome() {
      paintSchedule();
      paintClasses();
      paintTasks();
      paintPickups();
      paintMessages();
      paintAttendance();
      paintStats();
      paintQr();
    }
    function moduleFor(name) {
      if (name === "classes") return {title:"My Classes", lead:"Classes you teach this term.", columns:["Class","Subject","Students","Room"], rows: classGroups.map(function (item) { return [item.cls, item.subject, String(item.students), item.room]; })};
      if (name === "students") {
        var rows = [];
        classGroups.forEach(function (item) { (roster[item.cls] || []).forEach(function (student) { rows.push([student, item.cls, item.subject]); }); });
        return {title:"Students", lead: attendance.students + " students across your classes. Class lists you can open from here.", columns:["Student","Class","Subject"], rows: rows};
      }
      if (name === "promotion") {
        var promotions = oesPromotion.load();
        return {title:"Promotion", lead:"You start the move. The school administrator completes it and the student changes class.", columns:["Student","From","To","Status",""], rows: promotions.map(function (item) { return [item.student, item.from, item.to, item.status, item.id]; })};
      }
      if (oesAcademics.spec(name)) {
        var academic = oesAcademics.spec(name);
        return {title: academic.title, lead: academic.lead, columns: academic.columns, rows: oesAcademics.rows(name), academic: true};
      }
      if (name === "attendance") return {title:"Attendance", lead:"This month is " + (attendance.students ? Math.round(attendance.present / attendance.students * 100) : 0) + "%.", columns:["Mark","Count"], rows:[["Present", String(attendance.present)],["Late", String(attendance.late)],["Absent", String(attendance.absent)],["Not Marked", String(attendance.unmarked)]]};
      if (name === "assignments") return {title:"Assignments", lead:"Work set for your classes.", columns:["Title","Class","Status"], rows: tasks.map(function (item) { return [item.title, item.meta, item.badge]; })};
      if (name === "exams") return {title:"Tests & Exams", lead:"Papers you have set this term.", columns:["Paper","Class","When","Status"], rows: tests};
      if (name === "resources") return {title:"Notes & Resources", lead:"Notes uploaded for your classes.", columns:["Title","Type","Class"], rows: notes};
      if (name === "live") return {title:"Live Classes", lead:"Lessons you can start from today's timetable.", columns:["Time","Subject","Class","Room","Status"], rows: lessons.map(function (row) { return [row.time, row.subject, row.cls, row.room, row.status === "Start" ? "Not started" : "In progress"]; })};
      if (name === "communication") return {title:"Communication", lead:"Messages from the school and parents.", columns:["Subject","Detail","When"], rows: messages.map(function (item) { return [item.title, item.detail, item.when]; })};
      if (name === "pickup") return {title:"Pickup / QR Code", lead:"Generate a code when a parent arrives.", columns:["Time","Student","Picked Up By","Status"], rows: pickups};
      if (name === "calendar") return {title:"Calendar", lead:"Today's teaching timetable.", columns:["Time","Subject","Class","Room"], rows: lessons.map(function (row) { return [row.time, row.subject, row.cls, row.room]; })};
      if (name === "reports") return {title:"Reports", lead:"Summary for your classes this week.", columns:["Report","Figure"], rows:[["Classes", String(classGroups.length)],["Students", String(attendance.students)],["Attendance", (attendance.students ? Math.round(attendance.present / attendance.students * 100) : 0) + "%"],["Assignments", String(counts.assignments)],["Tests", String(counts.tests)]]};
      if (name === "profile") return {title:"Profile", lead:"Details for the account you signed in with.", columns:["Item","Detail"], rows:[["Name", teacherName],["Username", teacherUser],["Role","Teacher"],["Email", teacherEmail],["School", teacherSchool],["Subject", teacherSubject]], photo:true};
      if (name === "help") return {title:"Help & Support", lead:"How to use the teacher home.", columns:["Topic","What to do"], rows:[["Start a class","Today's Classes, then Start Class"],["Attendance","Quick Actions, then Take Attendance"],["Pickup","Choose a student and generate a QR code"],["Sign out","Your name, then Sign out"]]};
      return {title:"Settings", lead:"", columns:[], rows:[]};
    }
    function showView(name) {
      if (name !== "dashboard" && name !== "settings" && !moduleFor(name).title) name = "dashboard";
      var home = document.getElementById("view-home");
      var module = document.getElementById("view-module");
      home.classList.toggle("hidden", name !== "dashboard");
      module.classList.toggle("hidden", name === "dashboard");
      var links = document.querySelectorAll("#sideNav .nav-link");
      for (var i = 0; i < links.length; i++) {
        var on = links[i].getAttribute("data-view") === name;
        links[i].classList.toggle("bg-[#1f9d55]", on);
        links[i].classList.toggle("text-white", on);
        links[i].classList.toggle("hover:bg-white/10", !on);
      }
      if (location.hash !== "#" + name) history.replaceState(null, "", "#" + name);
      if (name === "dashboard") { if (sample) paintHome(); return; }
      var data = moduleFor(name);
      document.getElementById("moduleCrumb").innerHTML = "Dashboard <span class='px-1'>›</span> <span class='font-semibold text-[#17324d]'>" + data.title + "</span>";
      document.getElementById("moduleTitle").textContent = data.title;
      document.getElementById("moduleLead").textContent = data.lead;
      document.getElementById("moduleTableCard").classList.toggle("hidden", !data.columns.length);
      document.getElementById("settingsForm").classList.toggle("hidden", name !== "settings");
      document.getElementById("moduleHead").innerHTML = "<tr>" + data.columns.map(function (column) { return "<th class='px-3 py-3'>" + column + "</th>"; }).join("") + "</tr>";
      var studio = document.getElementById("academicsStudio");
      if (studio) studio.classList.toggle("hidden", !data.academic);
      if (data.academic) {
        window.oesAcademicsRefresh = function () { showView(name); };
        oesAcademics.mount(studio, "teacher", name, teacherName);
      }
      if (name === "promotion") {
        document.getElementById("moduleBody").innerHTML = data.rows.map(function (row) {
          var tone = row[3] === "Promoted" || row[3] === "Ready" ? "font-bold text-[#159447]" : row[3] === "Review" ? "font-bold text-[#d97706]" : row[3] === "Returned" ? "font-bold text-[#e11d48]" : "font-bold";
          var action = row[3] === "Returned" ? "<button class='rounded-lg border border-[#b7e7c8] px-2 py-1 text-xs font-bold text-[#159447]' type='button' data-promote-edit='" + oesPromotion.esc(row[4]) + "'>Send again</button>" : "<span class='text-xs text-[#6b7f93]'>" + (row[3] === "Promoted" ? "Completed by admin" : "Waiting on admin") + "</span>";
          return "<tr class='border-t border-[#eef2f6]'><td class='px-3 py-3'>" + oesPromotion.esc(row[0]) + "</td><td class='px-3 py-3'>" + oesPromotion.esc(row[1]) + "</td><td class='px-3 py-3'>" + oesPromotion.esc(row[2]) + "</td><td class='px-3 py-3 " + tone + "'>" + oesPromotion.esc(row[3]) + "</td><td class='px-3 py-3'>" + action + "</td></tr>";
        }).join("") || "<tr><td class='px-3 py-4 text-[#6b7f93]'>No promotions yet. Start one below.</td></tr>";
      } else if (data.academic) {
        document.getElementById("moduleBody").innerHTML = data.rows.map(function (row) {
          var last = row.length - 1;
          var cells = row.slice(0, last).map(function (cell, index) {
            var body = index === last - 1 ? oesAcademics.statusCell(cell) : oesAcademics.esc(cell);
            return "<td class='px-3 py-3'>" + body + "</td>";
          }).join("");
          return "<tr class='border-t border-[#eef2f6]'>" + cells + oesAcademics.actionCell("teacher", name, row[last]) + "</tr>";
        }).join("") || "<tr><td class='px-3 py-4 text-[#6b7f93]'>Nothing here yet. Use the form above.</td></tr>";
      } else {
        document.getElementById("moduleBody").innerHTML = data.rows.map(function (row) {
          return "<tr class='border-t border-[#eef2f6]'>" + row.map(function (cell) { return "<td class='break-words px-3 py-3'>" + cell + "</td>"; }).join("") + "</tr>";
        }).join("") || "<tr><td class='px-3 py-4 text-[#6b7f93]'>No records yet.</td></tr>";
      }
      var detail = document.getElementById("moduleDetail");
      detail.classList.add("hidden");
      detail.innerHTML = "";
      if (name === "promotion") {
        var people = [];
        Object.keys(roster).forEach(function (cls) {
          (roster[cls] || []).forEach(function (student) {
            if (!people.some(function (person) { return person.name === student; })) people.push({name: student, cls: cls});
          });
        });
        var gradeOptions = oesPromotion.grades.map(function (grade) { return "<option>" + oesPromotion.esc(grade) + "</option>"; }).join("");
        var studentField = people.length
          ? "<select id='promoteStudent' class='mt-1 h-10 w-full rounded-xl border border-[#e6eef5] bg-white px-3'>" + people.map(function (person) { return "<option value='" + oesPromotion.esc(person.name) + "' data-class='" + oesPromotion.esc(person.cls) + "'>" + oesPromotion.esc(person.name) + "</option>"; }).join("") + "</select>"
          : "<input id='promoteStudent' class='mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3' placeholder='Student name'>";
        var fromField = people.length
          ? "<input id='promoteFrom' class='mt-1 h-10 w-full rounded-xl border border-[#e6eef5] bg-[#f7f9fc] px-3' readonly>"
          : "<select id='promoteFrom' class='mt-1 h-10 w-full rounded-xl border border-[#e6eef5] bg-white px-3'>" + gradeOptions + "</select>";
        detail.classList.remove("hidden");
        detail.innerHTML = "<h3 class='m-0 font-extrabold'>Start a promotion</h3><p class='mt-1 text-[#6b7f93]'>Choose the next class. The school administrator is the one who completes the move.</p><div class='mt-3 grid gap-3 sm:grid-cols-2'><label class='text-sm font-semibold'>Student" + studentField + "</label><label class='text-sm font-semibold'>From" + fromField + "</label><label class='text-sm font-semibold'>To<select id='promoteTo' class='mt-1 h-10 w-full rounded-xl border border-[#e6eef5] bg-white px-3'>" + gradeOptions + "</select></label><label class='text-sm font-semibold'>Note for the administrator<input id='promoteNote' class='mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3' placeholder='Optional'></label></div><button id='promoteStart' class='mt-3 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white' type='button'>Start promotion</button><p id='promoteMsg' class='mt-2 hidden font-semibold'></p>";
        var studentBox = document.getElementById("promoteStudent");
        var fromBox = document.getElementById("promoteFrom");
        var toBox = document.getElementById("promoteTo");
        function fillMove() {
          var from = people.length ? (studentBox.options[studentBox.selectedIndex].getAttribute("data-class") || "") : fromBox.value;
          if (people.length) fromBox.value = from;
          var next = oesPromotion.nextClass(from);
          for (var i = 0; i < toBox.options.length; i++) if (toBox.options[i].text === next) toBox.selectedIndex = i;
        }
        studentBox.addEventListener("change", fillMove);
        if (!people.length) fromBox.addEventListener("change", fillMove);
        fillMove();
      }
      if (name === "profile" || name === "settings") paintTeacherPhoto();
      if (name === "profile") {
        detail.classList.remove("hidden");
        detail.innerHTML = "<div class='flex items-center gap-3'><span class='relative grid h-16 w-16 shrink-0'><span data-teacher-initials class='grid h-16 w-16 place-items-center rounded-full bg-[#143d86] text-sm font-bold text-white'>" + initials + "</span><img data-teacher-photo class='hidden h-16 w-16 rounded-full object-cover' style='position:absolute;left:0;top:0' alt=''></span><label class='cursor-pointer rounded-xl bg-[#e8f8ee] px-3 py-2 text-sm font-bold text-[#159447]'>Upload picture<input class='photo-input hidden' type='file' accept='image/*'></label></div><p class='photo-note mt-2 hidden text-sm font-semibold text-[#159447]'></p><a class='mt-4 inline-block text-sm font-bold text-[#e11d48]' href='<%= ctx %>/signout.jsp'>Sign out</a>";
        bindPhotoInput(detail.querySelector(".photo-input"), detail.querySelector(".photo-note"));
        paintTeacherPhoto();
      }
      if (name === "attendance") {
        detail.classList.remove("hidden");
        detail.innerHTML = "<p class='m-0 font-semibold'>Mark a student</p><div class='mt-3 flex flex-wrap gap-2'><select id='markClass' class='h-10 rounded-xl border border-[#e6eef5] px-3'>" + classGroups.map(function (item) { return "<option>" + item.cls + "</option>"; }).join("") + "</select><select id='markStudent' class='h-10 rounded-xl border border-[#e6eef5] px-3'></select><button class='h-10 rounded-xl bg-[#159447] px-3 text-sm font-bold text-white' type='button' data-mark='present'>Present</button><button class='h-10 rounded-xl bg-[#fff4e5] px-3 text-sm font-bold text-[#d97706]' type='button' data-mark='late'>Late</button><button class='h-10 rounded-xl bg-[#ffe8ee] px-3 text-sm font-bold text-[#e11d48]' type='button' data-mark='absent'>Absent</button></div><p id='markNote' class='mt-3 hidden font-semibold text-[#159447]'></p>";
        var markClass = document.getElementById("markClass");
        var markStudent = document.getElementById("markStudent");
        markStudent.innerHTML = (roster[markClass.value] || []).map(function (student) { return "<option>" + student + "</option>"; }).join("");
        markClass.addEventListener("change", function () { markStudent.innerHTML = (roster[markClass.value] || []).map(function (student) { return "<option>" + student + "</option>"; }).join(""); });
      }
      if (name === "pickup") {
        detail.classList.remove("hidden");
        detail.innerHTML = "<div class='flex flex-wrap items-center gap-3'><div>" + qrSvg() + "</div><div><b>" + (document.getElementById("pickupStudent") ? document.getElementById("pickupStudent").value : "") + "</b><p class='m-0 text-[#6b7f93]'>" + pickup.code + "</p><button id='generateQrModule' class='mt-2 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white' type='button'>Generate New Pickup QR</button></div></div>";
      }
      if (name === "reports") {
        detail.classList.remove("hidden");
        detail.innerHTML = "<p class='m-0'>Every pickup code created for your classes is attached to this report.</p>" + oesUserCode.cards(issuedCodes) + "<button id='exportReport' class='mt-3 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white' type='button'>Export report</button>";
      }
    }
    function closest(event, selector) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      return el && el.closest ? el.closest(selector) : null;
    }
    function classOptions() {
      return classGroups.map(function (item) { return "<option>" + item.cls + "</option>"; }).join("");
    }
    function openEditor(mode) {
      editorMode = mode;
      var title = document.getElementById("editorTitle");
      var fields = document.getElementById("editorFields");
      var editor = document.getElementById("editor");
      if (mode === "assignment") {
        title.textContent = "Create Assignment";
        fields.innerHTML = "<label class='text-sm font-semibold'>Title<input name='title' required class='mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3'></label><label class='text-sm font-semibold'>Class<select name='cls' class='mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3'>" + classOptions() + "</select></label>";
      } else if (mode === "test") {
        title.textContent = "Create Test";
        fields.innerHTML = "<label class='text-sm font-semibold'>Title<input name='title' required class='mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3'></label><label class='text-sm font-semibold'>Class<select name='cls' class='mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3'>" + classOptions() + "</select></label><label class='text-sm font-semibold'>When<input name='when' required class='mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3' placeholder='Friday, 10:00 AM'></label>";
      } else {
        title.textContent = "Upload Notes";
        fields.innerHTML = "<label class='text-sm font-semibold'>Title<input name='title' required class='mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3'></label><label class='text-sm font-semibold'>Class<select name='cls' class='mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3'>" + classOptions() + "</select></label>";
      }
      editor.classList.remove("hidden");
      editor.classList.add("flex");
    }
    function rememberPickup() {
      var student = document.getElementById("pickupStudent");
      var name = student && student.value ? student.value : "David Okafor";
      oesUserCode.remember(issuedCodes, pickup.code, name, "Pickup", tokenText());
    }
    function newCode() {
      pickup.code = "PK-" + Math.floor(1000 + Math.random() * 9000);
      pickup.seconds = 15 * 60;
      pickup.expiresAt = Date.now() + pickup.seconds * 1000;
      qrKey = "";
      var student = document.getElementById("pickupStudent");
      var cls = document.getElementById("pickupClass");
      pickups.unshift(["Now", (student ? student.value : "Student") + " (" + (cls ? cls.value : "") + ")", "New code " + pickup.code, "Pending"]);
      rememberPickup();
      paintQr();
      paintPickups();
    }
    function paintNotices() {
      var list = document.getElementById("noticeList");
      var unread = messages.filter(function (item) { return item.unread; }).length;
      document.getElementById("noticeDot").classList.toggle("hidden", unread === 0);
      list.innerHTML = messages.map(function (item, index) {
        return "<li><button class='block w-full px-4 py-3 text-left hover:bg-[#f7f9fc]' type='button' data-notice='" + index + "'><b class='block text-sm'>" + item.title + "</b><span class='block text-xs text-[#6b7f93]'>" + item.detail + "</span></button></li>";
      }).join("");
    }
    document.getElementById("sideNav").addEventListener("click", function (event) {
      var link = closest(event, "[data-view]");
      if (!link) return;
      event.preventDefault();
      showView(link.getAttribute("data-view"));
    });
    document.body.addEventListener("click", function (event) {
      var academicView = (location.hash || "#dashboard").replace("#", "");
      if (oesAcademics.spec(academicView) && oesAcademics.handle(event, "teacher", academicView)) return;
      var edit = closest(event, "[data-promote-edit]");
      if (edit) {
        var again = oesPromotion.load().filter(function (item) { return item.id === edit.getAttribute("data-promote-edit"); })[0];
        showView("promotion");
        if (again) {
          var studentBox = document.getElementById("promoteStudent");
          var fromBox = document.getElementById("promoteFrom");
          var toBox = document.getElementById("promoteTo");
          var noteBox = document.getElementById("promoteNote");
          if (studentBox && studentBox.tagName === "SELECT") {
            var matched = false;
            for (var i = 0; i < studentBox.options.length; i++) {
              if (studentBox.options[i].value === again.student) { studentBox.selectedIndex = i; matched = true; }
            }
            if (!matched) {
              var extra = document.createElement("option");
              extra.value = again.student;
              extra.text = again.student;
              extra.setAttribute("data-class", again.from);
              studentBox.appendChild(extra);
              studentBox.selectedIndex = studentBox.options.length - 1;
            }
          } else if (studentBox) studentBox.value = again.student;
          if (fromBox) fromBox.value = again.from;
          if (toBox) {
            for (var j = 0; j < toBox.options.length; j++) if (toBox.options[j].text === again.to) toBox.selectedIndex = j;
          }
          if (noteBox) noteBox.value = again.note || "";
        }
        return;
      }
      var startPromotion = event.target && event.target.id === "promoteStart" ? event.target : null;
      if (startPromotion) {
        var studentEl = document.getElementById("promoteStudent");
        var fromEl = document.getElementById("promoteFrom");
        var toEl = document.getElementById("promoteTo");
        var noteEl = document.getElementById("promoteNote");
        var msg = document.getElementById("promoteMsg");
        var studentName = studentEl ? (studentEl.value || "").trim() : "";
        var result = studentName ? oesPromotion.start({
          student: studentName,
          from: fromEl ? fromEl.value : "",
          to: toEl ? toEl.value : "",
          note: noteEl ? noteEl.value : "",
          startedBy: teacherName,
          session: "2024/2025"
        }) : {ok: false, reason: "name"};
        showView("promotion");
        if (result.ok) rebuildCatalog();
        msg = document.getElementById("promoteMsg");
        if (msg) {
          msg.classList.remove("hidden");
          msg.className = "mt-2 font-semibold " + (result.ok ? "text-[#159447]" : "text-[#d97706]");
          msg.textContent = result.ok ? studentName + " is ready for the administrator to complete." : result.reason === "name" ? "Enter the student name." : studentName + " is already waiting for the administrator.";
        }
        return;
      }
      var jump = closest(event, "[data-jump]");
      if (jump) { showView(jump.getAttribute("data-jump")); return; }
      var start = closest(event, "[data-start]");
      if (start) {
        var lesson = lessons[parseInt(start.getAttribute("data-start"), 10)];
        lesson.status = "In progress";
        paintSchedule();
        showView("live");
        document.getElementById("moduleDetail").classList.remove("hidden");
        document.getElementById("moduleDetail").innerHTML = "<h3 class='m-0 text-base font-extrabold'>" + lesson.subject + " is in progress</h3><p class='mt-1 text-[#6b7f93]'>" + lesson.time + " · " + lesson.cls + " · " + lesson.room + "</p>";
        return;
      }
      var task = closest(event, "[data-task]");
      if (task) {
        var item = tasks[parseInt(task.getAttribute("data-task"), 10)];
        showView("assignments");
        document.getElementById("moduleDetail").classList.remove("hidden");
        document.getElementById("moduleDetail").innerHTML = "<h3 class='m-0 text-base font-extrabold'>" + item.title + "</h3><p class='mt-1 text-[#6b7f93]'>" + item.meta + " · " + item.badge + "</p>";
        return;
      }
      var message = closest(event, "[data-message]");
      if (message) {
        var note = messages[parseInt(message.getAttribute("data-message"), 10)];
        note.unread = false;
        paintMessages();
        paintNotices();
        showView("communication");
        return;
      }
      var ride = closest(event, "[data-pickup]");
      if (ride) {
        var stop = pickups[parseInt(ride.getAttribute("data-pickup"), 10)];
        showView("pickup");
        return;
      }
      var group = closest(event, "[data-class]");
      if (group) {
        var chosen = classGroups[parseInt(group.getAttribute("data-class"), 10)];
        showView("classes");
        document.getElementById("moduleDetail").classList.remove("hidden");
        document.getElementById("moduleDetail").innerHTML = "<h3 class='m-0 text-base font-extrabold'>" + chosen.cls + "</h3><p class='mt-1 text-[#6b7f93]'>" + chosen.subject + " · " + chosen.students + " students · " + chosen.room + "</p><p class='mt-2'>" + (roster[chosen.cls] || []).join(", ") + "</p>";
        return;
      }
      var action = closest(event, "[data-action]");
      if (action) {
        var kind = action.getAttribute("data-action");
        if (kind === "attendance") showView("attendance");
        else openEditor(kind);
        return;
      }
      var mark = closest(event, "[data-mark]");
      if (mark) {
        var bucket = mark.getAttribute("data-mark");
        var markedName = document.getElementById("markStudent").value;
        if (attendance.unmarked > 0) attendance.unmarked--;
        attendance[bucket]++;
        if (window.oesAcademics) oesAcademics.recordAttendance({student: markedName, cls: document.getElementById("markClass").value, status: bucket.charAt(0).toUpperCase() + bucket.slice(1), by: teacherName});
        paintAttendance();
        showView("attendance");
        var markNote = document.getElementById("markNote");
        if (markNote) { markNote.textContent = markedName + " marked " + bucket + "."; markNote.classList.remove("hidden"); }
        return;
      }
      if (closest(event, "#generateQr") || closest(event, "#generateQrModule")) { newCode(); showView("pickup"); }
      if (closest(event, "#managePickup")) showView("pickup");
      if (closest(event, "#exportReport")) {
        var lines = ["Classes: " + classGroups.length, "Students: " + attendance.students, "Attendance: " + (attendance.students ? Math.round(attendance.present / attendance.students * 100) : 0) + "%", "Assignments: " + counts.assignments];
        oesUserCode.download("teacher-report.html", oesUserCode.file("Teacher report", lines, issuedCodes));
      }
    });
    var pickupClass = document.getElementById("pickupClass");
    if (pickupClass) {
      fillClasses();
      pickupClass.addEventListener("change", function () { fillStudents(); qrKey = ""; paintQr(); });
      document.getElementById("pickupStudent").addEventListener("change", function () { qrKey = ""; paintQr(); });
    }
    var week = document.getElementById("attendWeek");
    if (week) week.addEventListener("change", function () {
      var last = week.value === "Last Week";
      attendance.present = last ? 118 : 120;
      attendance.late = last ? 4 : 5;
      attendance.absent = last ? 6 : 8;
      attendance.unmarked = last ? 0 : 3;
      paintAttendance();
    });
    document.getElementById("editorClose").addEventListener("click", function () {
      document.getElementById("editor").classList.add("hidden");
      document.getElementById("editor").classList.remove("flex");
    });
    document.getElementById("editorForm").addEventListener("submit", function (event) {
      event.preventDefault();
      var data = new FormData(event.target);
      if (editorMode === "assignment") {
        tasks.unshift({title: data.get("title"), meta: data.get("cls") + " · Mathematics", badge:"1 pending", tone:"pending"});
        counts.assignments++;
        counts.pending++;
        paintTasks();
        paintStats();
        showView("assignments");
      } else if (editorMode === "test") {
        tests.unshift([data.get("title"), data.get("cls"), data.get("when"), "Upcoming"]);
        counts.tests++;
        paintStats();
        showView("exams");
      } else {
        notes.unshift([data.get("title"), "Notes", data.get("cls")]);
        showView("resources");
      }
      rebuildCatalog();
      document.getElementById("editor").classList.add("hidden");
      document.getElementById("editor").classList.remove("flex");
    });
    function paintTeacherPhoto() {
      var url = teacherPhotoUrl || defaultPhoto;
      if (!url) return;
      var photos = document.querySelectorAll("[data-teacher-photo]");
      for (var i = 0; i < photos.length; i++) {
        photos[i].src = url;
        photos[i].classList.remove("hidden");
      }
      var marks = document.querySelectorAll("[data-teacher-initials]");
      for (var j = 0; j < marks.length; j++) marks[j].classList.add("hidden");
    }
    function bindPhotoInput(input, note) {
      if (!input || input.getAttribute("data-bound")) return;
      input.setAttribute("data-bound", "1");
      input.addEventListener("change", function () {
        var file = input.files && input.files[0];
        if (!file) return;
        if (file.type.indexOf("image/") !== 0) {
          if (note) { note.textContent = "Choose a picture file."; note.classList.remove("hidden"); }
          return;
        }
        var reader = new FileReader();
        reader.onload = function () {
          var image = new Image();
          image.onload = function () {
            var canvas = document.createElement("canvas");
            var side = Math.min(image.width, image.height);
            canvas.width = 256;
            canvas.height = 256;
            canvas.getContext("2d").drawImage(image, (image.width - side) / 2, (image.height - side) / 2, side, side, 0, 0, 256, 256);
            teacherPhotoUrl = canvas.toDataURL("image/jpeg", 0.85);
            try { sessionStorage.setItem("oesTeacherPhoto", teacherPhotoUrl); } catch (ignore) {}
            paintTeacherPhoto();
            var notes = document.querySelectorAll("#photoNote, .photo-note");
            for (var n = 0; n < notes.length; n++) { notes[n].textContent = "Picture updated."; notes[n].classList.remove("hidden"); }
          };
          image.src = reader.result;
        };
        reader.readAsDataURL(file);
      });
    }
    document.getElementById("settingsForm").addEventListener("submit", function (event) {
      event.preventDefault();
      var note = document.getElementById("settingsNote");
      note.textContent = "Saved for " + document.getElementById("setSession").value + ".";
      note.classList.remove("hidden");
    });
    document.getElementById("noticeBtn").addEventListener("click", function () {
      document.getElementById("noticePanel").classList.toggle("hidden");
      this.setAttribute("aria-expanded", document.getElementById("noticePanel").classList.contains("hidden") ? "false" : "true");
    });
    document.getElementById("noticeRead").addEventListener("click", function () {
      messages.forEach(function (item) { item.unread = false; });
      paintNotices();
      paintMessages();
    });
    document.getElementById("noticeList").addEventListener("click", function (event) {
      var button = closest(event, "[data-notice]");
      if (!button) return;
      messages[parseInt(button.getAttribute("data-notice"), 10)].unread = false;
      paintNotices();
      document.getElementById("noticePanel").classList.add("hidden");
      showView("communication");
    });
    document.getElementById("accountBtn").addEventListener("click", function () {
      document.getElementById("accountMenu").classList.toggle("hidden");
    });
    document.getElementById("schoolBtn").addEventListener("click", function () {
      document.getElementById("schoolMenu").classList.toggle("hidden");
    });
    document.getElementById("schoolMenu").addEventListener("click", function (event) {
      var button = closest(event, "[data-school]");
      if (!button) return;
      document.getElementById("schoolLabel").textContent = button.getAttribute("data-school");
      document.getElementById("schoolMenu").classList.add("hidden");
    });
    document.addEventListener("click", function (event) {
      if (!document.getElementById("noticeWrap").contains(event.target)) document.getElementById("noticePanel").classList.add("hidden");
      if (!document.getElementById("accountWrap").contains(event.target)) document.getElementById("accountMenu").classList.add("hidden");
      if (!document.getElementById("schoolBtn").contains(event.target) && !document.getElementById("schoolMenu").contains(event.target)) document.getElementById("schoolMenu").classList.add("hidden");
      if (!closest(event, "label")) document.getElementById("searchResults").classList.add("hidden");
    });
    var catalog = [];
    function rebuildCatalog() {
      catalog = [];
      ["classes","students","promotion","assignments","exams","resources","live","communication","pickup"].forEach(function (key) {
        moduleFor(key).rows.forEach(function (row) { catalog.push({label: row.join(" · "), view: key}); });
      });
    }
    document.getElementById("topSearch").addEventListener("input", function () {
      var q = this.value.trim().toLowerCase();
      var box = document.getElementById("searchResults");
      if (!q) { box.classList.add("hidden"); return; }
      var hits = catalog.filter(function (item) { return item.label.toLowerCase().indexOf(q) >= 0; }).slice(0, 6);
      box.innerHTML = hits.map(function (item) { return "<button class='block w-full px-4 py-2 text-left text-sm hover:bg-[#f7f9fc]' type='button' data-view='" + item.view + "'>" + item.label + "</button>"; }).join("") || "<div class='px-4 py-3 text-sm text-[#6b7f93]'>No matches.</div>";
      box.classList.remove("hidden");
    });
    document.getElementById("searchResults").addEventListener("click", function (event) {
      var button = closest(event, "[data-view]");
      if (!button) return;
      this.classList.add("hidden");
      showView(button.getAttribute("data-view"));
    });
    var now = new Date();
    var helloWord = document.getElementById("helloWord");
    if (helloWord) helloWord.textContent = now.getHours() < 12 ? "Good morning" : now.getHours() < 17 ? "Good afternoon" : "Good evening";
    var todayLabel = document.getElementById("todayLabel");
    if (todayLabel) todayLabel.textContent = now.toLocaleDateString("en-GB", {weekday:"long", day:"numeric", month:"short", year:"numeric"});
    if (!sample) {
      lessons = []; classGroups = []; roster = {}; tasks = []; tests = []; notes = []; messages = []; pickups = [];
      attendance = {present:0, late:0, absent:0, unmarked:0, students:0};
      counts = {assignments:0, pending:0, tests:0};
    }
    rebuildCatalog();
    paintNotices();
    if (sample) {
      fillClasses();
      rememberPickup();
      paintHome();
      setInterval(function () { if (pickup.seconds > 0) pickup.seconds--; paintQr(); }, 1000);
    }
    try { teacherPhotoUrl = sessionStorage.getItem("oesTeacherPhoto") || ""; } catch (ignore) {}
    bindPhotoInput(document.getElementById("photoInput"), document.getElementById("photoNote"));
    paintTeacherPhoto();
    showView((location.hash || "#dashboard").replace("#", "") || "dashboard");
    window.addEventListener("storage", function (event) {
      if (event.key === oesPromotion.key && (location.hash || "") === "#promotion") showView("promotion");
    });
  </script>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>
</html>
