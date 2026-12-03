<%@ page language="java" contentType="text/html" pageEncoding="utf-8" %>
<%@ page import="com.hremsoft.oes.Users, java.util.Calendar, java.text.SimpleDateFormat, java.util.Date" %>
<%
  String ctx = request.getContextPath();
  Users userP = (Users) session.getAttribute("pk");
  if (userP == null || userP.getLastName() == null) {
    response.sendRedirect(ctx + "/gview.do");
    return;
  }
  if (!"1".equals(String.valueOf(session.getAttribute("oesLocalParent")))) {
    if ("1".equals(String.valueOf(session.getAttribute("oesLocalTeacher")))) response.sendRedirect(ctx + "/new/teacherhome.jsp");
    else if ("1".equals(String.valueOf(session.getAttribute("oesLocalStudent")))) response.sendRedirect(ctx + "/new/studenthome.jsp");
    else response.sendRedirect(ctx + "/new/admindash.jsp");
    return;
  }
  if (!"1".equals(String.valueOf(session.getAttribute("oesPaid"))) && !com.hremsoft.oes.local.SiteAccess.isFree(application)) {
    response.sendRedirect(ctx + "/pinpurchase.do");
    return;
  }
  boolean sample = userP.getUsername() != null && "parent".equals(userP.getUsername());
  String parentName = userP.getFullName() == null || userP.getFullName().length() == 0 ? ((userP.getFirstName() == null ? "" : userP.getFirstName()) + " " + userP.getLastName()).trim() : userP.getFullName();
  String parentUser = userP.getUsername() == null ? "" : userP.getUsername();
  String parentEmail = userP.getEmail() == null ? "" : userP.getEmail();
  String parentSchool = userP.getParentName() == null ? "" : userP.getParentName();
  String initialA = userP.getFirstName() == null || userP.getFirstName().length() == 0 ? "" : userP.getFirstName().substring(0, 1);
  String initialB = userP.getLastName() == null || userP.getLastName().length() == 0 ? "" : userP.getLastName().substring(0, 1);
  String initials = (initialA + initialB).toUpperCase();
  int hour = Calendar.getInstance().get(Calendar.HOUR_OF_DAY);
  String hello = hour < 12 ? "Good morning" : hour < 17 ? "Good afternoon" : "Good evening";
  String today = new SimpleDateFormat("EEEE, d MMM yyyy").format(new Date());
  String childName = sample ? "David" : "your child";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Parent | Greenfield International School</title>
  <jsp:include page="../includes/oes-tailwind.jsp"/>
</head>
<body class="m-0 bg-[#f4f7fb] font-sans text-[#17324d] antialiased">
  <div class="min-h-screen lg:grid lg:grid-cols-[248px_1fr]">
    <aside id="side" class="sticky top-0 hidden h-screen flex-col overflow-y-auto bg-[#0c3b2c] px-3 py-4 text-white lg:flex">
      <a class="mb-5 flex items-center gap-2.5 px-2" href="#dashboard">
        <img class="h-11 w-11 rounded-full bg-white object-contain" src="<%= ctx %>/images/logo.png" alt="OES">
        <span class="text-sm font-bold leading-tight">Online Education System</span>
      </a>
      <nav id="sideNav" class="flex flex-1 flex-col gap-1 text-sm font-semibold">
        <a class="nav-link flex items-center gap-2.5 rounded-xl bg-[#1f9d55] px-3 py-2.5 text-white" data-view="dashboard" href="#dashboard"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 10.5 12 4l8 6.5V20H4z"/><path d="M9 20v-6h6v6"/></svg>Dashboard</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="child" href="#child"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="8" r="2.4"/><path d="M6 19c.7-2.6 2.8-4 6-4s5.3 1.4 6 4"/></svg>My Child</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="attendance" href="#attendance"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M8 3v3M16 3v3M4 8h16"/><rect x="4" y="5" width="16" height="15" rx="2"/></svg>Attendance</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="assignments" href="#assignments"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M7 3h7l5 5v13H7z"/><path d="M14 3v5h5"/></svg>Assignments</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="exams" href="#exams"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M8 4h8v16l-4-2-4 2z"/></svg>Tests &amp; Exams</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="results" href="#results"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 19V5M4 19h16"/><path d="M8 16v-4M12 16V8M16 16v-6"/></svg>Results</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="mentoring" href="#mentoring"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="12" r="8"/><path d="M12 8v4l3 2"/></svg>Mentoring</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="resources" href="#resources"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M5 5h9a3 3 0 0 1 3 3v12H8a3 3 0 0 0-3 3z"/><path d="M5 5v15"/></svg>Learning Resources</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="live" href="#live"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="3" y="6" width="12" height="12" rx="2"/><path d="M15 10l6-3v10l-6-3z"/></svg>Live Classes</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="communication" href="#communication"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M5 16a4 4 0 0 1 0-8 5 5 0 0 1 9.6-1.5A3.5 3.5 0 0 1 18 16H5z"/></svg>Communication</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="pickup" href="#pickup"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="4" y="4" width="6" height="6"/><rect x="14" y="4" width="6" height="6"/><rect x="4" y="14" width="6" height="6"/><path d="M14 17h6"/></svg>Pickup / QR Code</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="calendar" href="#calendar"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="4" y="5" width="16" height="15" rx="2"/><path d="M8 3v4M16 3v4M4 9h16"/></svg>Calendar</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="updates" href="#updates"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M6 8h12v10H6z"/><path d="M9 8V6h6v2"/></svg>School Updates</a>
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
          <input id="topSearch" class="h-11 w-full max-w-xl rounded-full border border-[#e6eef5] bg-[#f7f9fc] pl-10 pr-4 text-sm" type="search" placeholder="Search classes, assignments, notices..." aria-label="Search">
          <div id="searchResults" class="absolute left-0 top-12 z-30 hidden w-full max-w-xl overflow-hidden rounded-2xl border border-[#e6eef5] bg-white shadow-sm"></div>
        </label>
        <div id="noticeWrap" class="relative">
          <button id="noticeBtn" class="relative grid h-10 w-10 place-items-center rounded-full border border-[#e6eef5] bg-white" type="button" aria-label="Notifications" aria-expanded="false">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M6 16V10a6 6 0 1 1 12 0v6l1.5 2H4.5z"/><path d="M10 19a2 2 0 0 0 4 0"/></svg>
            <span id="noticeDot" class="absolute right-1.5 top-1.5 h-2.5 w-2.5 rounded-full bg-red-500"></span>
          </button>
          <div id="noticePanel" class="absolute right-0 top-12 z-30 hidden overflow-hidden rounded-2xl border border-[#e6eef5] bg-white shadow-sm" style="width:min(22rem,calc(100vw-2rem))" role="dialog" aria-label="Notifications">
            <div class="flex items-center justify-between gap-3 border-b border-[#eef2f6] px-4 py-3">
              <strong class="text-sm">Notifications</strong>
              <button id="noticeRead" class="text-xs font-bold text-[#159447]" type="button">Mark all read</button>
            </div>
            <ul id="noticeList" class="m-0 max-h-80 list-none overflow-auto p-0"></ul>
          </div>
        </div>
        <div id="accountWrap" class="relative">
          <button id="accountBtn" class="flex items-center gap-2" type="button" aria-haspopup="true" aria-expanded="false" aria-controls="accountMenu">
            <span class="grid h-10 w-10 place-items-center rounded-full bg-[#d9f5e4] text-sm font-bold text-[#0d7a38]"><%= initials %></span>
            <span class="hidden text-left text-sm leading-tight sm:block"><strong class="block"><%= parentName %></strong><span class="text-xs font-semibold text-[#6b7f93]">Parent</span></span>
          </button>
          <div id="accountMenu" class="absolute right-0 top-12 z-30 hidden w-44 overflow-hidden rounded-2xl border border-[#e6eef5] bg-white py-1 shadow-sm" role="menu">
            <a class="block px-4 py-2.5 text-sm font-semibold text-[#e11d48] hover:bg-[#f7f9fc]" role="menuitem" href="<%= ctx %>/signout.jsp">Sign out</a>
          </div>
        </div>
      </header>

      <div id="view-home" class="p-4 lg:p-6">
        <%
          request.setAttribute("profileName", parentName);
          request.setAttribute("profileUser", parentUser);
          request.setAttribute("profileRole", "Parent");
          request.setAttribute("profileEmail", parentEmail);
          request.setAttribute("profileSchool", parentSchool);
          request.setAttribute("profileExtraLabel", "");
          request.setAttribute("profileExtra", "");
        %>
        <jsp:include page="/includes/oes-own-profile.jsp"/>
        <jsp:include page="/includes/oes-pin-card.jsp"/>
        <div class="mb-4 flex flex-wrap items-end justify-between gap-3">
          <div>
            <h1 class="m-0 text-2xl font-extrabold tracking-tight"><span id="helloWord"><%= hello %></span>, <%= parentName %> 👋</h1>
            <p class="m-0 mt-1 text-sm text-[#6b7f93]">Here's an overview of <%= childName %>'s school activity.</p>
          </div>
          <p id="todayLabel" class="m-0 text-sm font-semibold text-[#6b7f93]"><%= today %></p>
        </div>
<% if (!sample) { %>
        <article class="rounded-2xl border border-[#edf2f7] bg-white p-6 shadow-sm">
          <h2 class="m-0 text-lg font-extrabold">No child record yet</h2>
          <p class="mt-2 max-w-xl text-sm text-[#6b7f93]">Attendance, results, assignments and the pickup code appear here after the school publishes them to this parent account.</p>
        </article>
<% } else { %>
        <div class="grid items-start gap-4 xl:grid-cols-[minmax(0,1.7fr)_340px]">
          <div class="grid gap-4">
            <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
              <div class="flex flex-wrap items-center gap-3">
                <img class="h-16 w-16 rounded-full object-cover" src="<%= ctx %>/images/oes/david.png" alt="David Okafor">
                <div class="min-w-0 flex-1">
                  <h2 class="m-0 text-lg font-extrabold">David Okafor</h2>
                  <p class="m-0 text-sm font-semibold text-[#52667b]">JSS 2A</p>
                  <p class="m-0 text-xs text-[#6b7f93]">Greenfield International School</p>
                </div>
                <button class="rounded-xl border border-[#e6eef5] px-3 py-2 text-sm font-bold text-[#159447]" type="button" data-jump="child">View Full Profile →</button>
              </div>
              <div class="mt-4 grid gap-3 sm:grid-cols-2 xl:grid-cols-4">
                <div class="min-w-0 break-words rounded-2xl bg-[#e8f8ee] p-3"><div class="text-xs font-semibold text-[#0d7a38]">96%</div><b class="block text-sm">Attendance</b><div class="text-xs font-semibold text-[#159447]">↑ +2% this term</div></div>
                <div class="min-w-0 break-words rounded-2xl bg-[#fff4e5] p-3"><div class="text-xs font-semibold text-[#d97706]">84%</div><b class="block text-sm">Performance</b><div class="text-xs font-semibold text-[#159447]">↑ +6% this term</div></div>
                <div class="min-w-0 break-words rounded-2xl bg-[#f3e8ff] p-3"><div class="text-xs font-semibold text-[#7c3aed]">4 / 5</div><b class="block text-sm">Assignments</b><div class="text-xs font-semibold text-[#e11d48]">1 pending</div></div>
                <div class="min-w-0 break-words rounded-2xl bg-[#e7f1ff] p-3"><div class="text-xs font-semibold text-[#2563eb]">Good</div><b class="block text-sm">Conduct</b><div class="text-xs text-[#6b7f93]">No issues</div></div>
              </div>
            </article>

            <div class="grid gap-4 lg:grid-cols-2">
              <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
                <div class="mb-3 flex items-center justify-between gap-2"><h3 class="m-0 text-sm font-extrabold">Today's Schedule</h3><button class="text-xs font-bold text-[#159447]" type="button" data-jump="calendar">View All</button></div>
                <ul class="m-0 list-none space-y-2 p-0 text-sm">
                  <li class="flex items-center justify-between gap-2"><span><b>08:00</b> Mathematics <span class="text-[#6b7f93]">JSS 2A</span></span><span class="rounded-full bg-[#e7f1ff] px-2 py-0.5 text-xs font-bold text-[#2563eb]">In Progress</span></li>
                  <li class="flex items-center justify-between gap-2"><span><b>10:00</b> English <span class="text-[#6b7f93]">JSS 2A</span></span><span class="rounded-full bg-[#f1f5f9] px-2 py-0.5 text-xs font-bold text-[#52667b]">Upcoming</span></li>
                  <li class="flex items-center justify-between gap-2"><span><b>12:00</b> Basic Science <span class="text-[#6b7f93]">JSS 2A</span></span><span class="rounded-full bg-[#f1f5f9] px-2 py-0.5 text-xs font-bold text-[#52667b]">Upcoming</span></li>
                  <li class="flex items-center justify-between gap-2"><span><b>14:00</b> Civic Education <span class="text-[#6b7f93]">JSS 2A</span></span><span class="rounded-full bg-[#f1f5f9] px-2 py-0.5 text-xs font-bold text-[#52667b]">Upcoming</span></li>
                </ul>
              </article>
              <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
                <div class="mb-3 flex items-center justify-between gap-2"><h3 class="m-0 text-sm font-extrabold">Recent Activity</h3><button class="text-xs font-bold text-[#159447]" type="button" data-jump="updates">View All</button></div>
                <ul class="m-0 list-none space-y-2 p-0 text-sm">
                  <li><b>Mathematics Test</b> <span class="text-[#6b7f93]">Score: 78% · 2 hours ago</span></li>
                  <li><b>English Assignment</b> <span class="text-[#6b7f93]">Submitted · 5 hours ago</span></li>
                  <li><b>Attendance Update</b> <span class="text-[#6b7f93]">Present today · 1 day ago</span></li>
                  <li><b>New Note Uploaded</b> <span class="text-[#6b7f93]">Civic Education · 1 day ago</span></li>
                  <li><b>School Notice</b> <span class="text-[#6b7f93]">End of term examination timetable · 2 days ago</span></li>
                </ul>
              </article>
            </div>

            <div class="grid gap-4 lg:grid-cols-2">
              <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
                <div class="mb-2 flex items-center justify-between gap-2"><h3 class="m-0 text-sm font-extrabold">Performance Overview</h3><span class="rounded-full bg-[#e8f8ee] px-2 py-0.5 text-xs font-bold text-[#159447]">This Term</span></div>
                <div class="flex items-end gap-3">
                  <svg class="h-28 min-w-0 flex-1" viewBox="0 0 280 120" aria-label="Performance from January to June">
                    <polygon fill="#e8f8ee" points="8,96 48,84 96,72 144,58 192,40 240,26 272,18 272,112 8,112"></polygon>
                    <polyline fill="none" stroke="#159447" stroke-width="3" points="8,96 48,84 96,72 144,58 192,40 240,26 272,18"></polyline>
                    <text x="8" y="118" font-size="10" fill="#6b7f93">Jan</text>
                    <text x="48" y="118" font-size="10" fill="#6b7f93">Feb</text>
                    <text x="96" y="118" font-size="10" fill="#6b7f93">Mar</text>
                    <text x="140" y="118" font-size="10" fill="#6b7f93">Apr</text>
                    <text x="188" y="118" font-size="10" fill="#6b7f93">May</text>
                    <text x="236" y="118" font-size="10" fill="#6b7f93">Jun</text>
                  </svg>
                  <div class="shrink-0 text-right text-xs leading-5">
                    <b class="block text-lg text-[#159447]">84%</b><span class="text-[#6b7f93]">Average Score</span>
                    <b class="mt-1 block">3rd</b><span class="text-[#6b7f93]">Class Position</span>
                    <b class="mt-1 block">A-</b><span class="text-[#6b7f93]">Overall Grade</span>
                  </div>
                </div>
              </article>
              <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
                <div class="mb-3 flex items-center justify-between gap-2"><h3 class="m-0 text-sm font-extrabold">Subject mentoring</h3><button class="text-xs font-bold text-[#159447]" type="button" data-jump="mentoring">Open mentoring</button></div>
                <p id="homeMentor" class="m-0 text-sm text-[#6b7f93]"></p>
              </article>
              <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
                <div class="mb-3 flex items-center justify-between gap-2"><h3 class="m-0 text-sm font-extrabold">Assignments</h3><button class="text-xs font-bold text-[#159447]" type="button" data-jump="assignments">View All</button></div>
                <ul class="m-0 list-none space-y-2 p-0 text-sm">
                  <li class="flex items-center justify-between gap-2"><span>Mathematics Assignment</span><span class="rounded-full bg-[#ffe8ee] px-2 py-0.5 text-xs font-bold text-[#e11d48]">Due Today</span></li>
                  <li class="flex items-center justify-between gap-2"><span>English Essay</span><span class="rounded-full bg-[#fff4e5] px-2 py-0.5 text-xs font-bold text-[#d97706]">Due 12 Jun</span></li>
                  <li class="flex items-center justify-between gap-2"><span>Basic Science Project</span><span class="rounded-full bg-[#fff4e5] px-2 py-0.5 text-xs font-bold text-[#d97706]">Due 14 Jun</span></li>
                  <li class="flex items-center justify-between gap-2"><span>Civic Education Assignment</span><span class="rounded-full bg-[#e8f8ee] px-2 py-0.5 text-xs font-bold text-[#159447]">Completed</span></li>
                </ul>
              </article>
            </div>
          </div>

          <div class="grid gap-4">
            <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
              <div class="mb-3 flex items-center justify-between gap-2">
                <h3 class="m-0 text-sm font-extrabold">Pickup / QR Code</h3>
                <button class="text-xs font-bold text-[#159447]" type="button" data-jump="pickup">View Pickup History</button>
              </div>
              <div class="flex items-center gap-3">
                <div id="qrBox" class="grid h-28 w-28 shrink-0 place-items-center rounded-xl border border-[#e6eef5] bg-white"></div>
                <div class="min-w-0">
                  <b class="block">David Okafor</b>
                  <span class="text-sm text-[#6b7f93]">JSS 2A</span>
                  <p class="m-0 mt-2 text-xs font-semibold text-[#159447]">Valid for this pickup only</p>
                  <p id="qrExpiry" class="m-0 text-xs text-[#6b7f93]">Expires in 15 minutes</p>
                </div>
              </div>
              <button id="generateQr" class="mt-3 h-11 w-full rounded-xl bg-[#159447] text-sm font-bold text-white" type="button">Generate New Pickup QR</button>
              <p id="qrNote" class="mt-3 rounded-xl bg-[#e7f6ff] p-3 text-xs leading-snug text-[#2563eb]">A new QR code is generated each time you come to pick up your child. Once scanned and completed, the code becomes invalid.</p>
            </article>
            <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
              <div class="mb-3 flex items-center justify-between gap-2"><h3 class="m-0 text-sm font-extrabold">Recent Pickups</h3><button class="text-xs font-bold text-[#159447]" type="button" data-jump="pickup">View All</button></div>
              <table class="w-full text-left text-xs">
                <thead class="text-[#6b7f93]"><tr><th class="py-1 font-semibold">Date &amp; Time</th><th class="py-1 font-semibold">Picked Up By</th><th class="py-1 font-semibold">Status</th></tr></thead>
                <tbody id="pickupBody">
                  <tr class="border-t border-[#eef2f6]"><td class="py-2">10 Jun 2024, 2:15 PM</td><td>Mrs. Okafor (Mother)</td><td class="font-bold text-[#159447]">Completed</td></tr>
                  <tr class="border-t border-[#eef2f6]"><td class="py-2">7 Jun 2024, 2:10 PM</td><td>Mr. James (Father)</td><td class="font-bold text-[#159447]">Completed</td></tr>
                  <tr class="border-t border-[#eef2f6]"><td class="py-2">5 Jun 2024, 2:05 PM</td><td>Mrs. Okafor (Mother)</td><td class="font-bold text-[#159447]">Completed</td></tr>
                  <tr class="border-t border-[#eef2f6]"><td class="py-2">3 Jun 2024, 2:18 PM</td><td>Auntie Nike</td><td class="font-bold text-[#159447]">Completed</td></tr>
                </tbody>
              </table>
            </article>
            <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
              <div class="mb-3 flex items-center justify-between gap-2"><h3 class="m-0 text-sm font-extrabold">Messages &amp; Notices</h3><button class="text-xs font-bold text-[#159447]" type="button" data-jump="communication">View All</button></div>
              <ul class="m-0 list-none space-y-3 p-0 text-sm">
                <li><b class="block">End of Term Examination Timetable</b><span class="text-xs text-[#6b7f93]">Please find the updated timetable for the end of term exams. 9 Jun 2024</span></li>
                <li><b class="block">Parent-Teacher Meeting</b><span class="text-xs text-[#6b7f93]">Scheduled for next week. Please confirm your attendance. 7 Jun 2024</span></li>
                <li><b class="block">New Learning Resources</b><span class="text-xs text-[#6b7f93]">Additional materials have been uploaded for JSS 2A. 5 Jun 2024</span></li>
              </ul>
            </article>
          </div>
        </div>
<% } %>
      </div>

      <section id="view-module" class="hidden p-4 lg:p-6">
        <p id="moduleCrumb" class="m-0 text-sm text-[#6b7f93]"></p>
        <h1 id="moduleTitle" class="mb-1 mt-2 text-2xl font-extrabold"></h1>
        <p id="moduleLead" class="m-0 text-sm text-[#6b7f93]"></p>
        <div id="moduleStats" class="mt-4 grid gap-3 sm:grid-cols-2 xl:grid-cols-4"></div>
        <div id="mentoringBoard" class="mt-4 hidden"></div>
        <article id="pickupCard" class="mt-4 hidden rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
          <div class="flex flex-wrap items-center gap-4">
            <div id="qrBoxModule" class="grid h-36 w-36 place-items-center rounded-xl border border-[#e6eef5]"></div>
            <div>
              <b id="pickupChild">David Okafor · JSS 2A</b>
              <p id="qrExpiryModule" class="m-0 text-sm text-[#6b7f93]">Expires in 15 minutes</p>
              <p id="pickupCode" class="m-0 text-sm font-bold text-[#159447]"></p>
              <button id="generateQrModule" class="mt-3 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="button">Generate New Pickup QR</button>
              <button id="pickupReport" class="mt-3 ml-2 h-10 rounded-xl border border-[#b7e7c8] px-4 text-sm font-bold text-[#159447]" type="button">Download report</button>
            </div>
          </div>
          <p id="qrNoteModule" class="mt-3 text-sm text-[#6b7f93]"></p>
        </article>
        <article id="moduleTableCard" class="mt-4 overflow-x-auto rounded-2xl border border-[#edf2f7] bg-white shadow-sm">
          <div class="flex items-center justify-between gap-3 px-4 py-3"><h2 id="moduleTableTitle" class="m-0 text-sm font-extrabold"></h2></div>
          <table class="w-full min-w-[36rem] text-left text-sm">
            <thead id="moduleHead" class="bg-[#f7f9fc] text-xs uppercase text-[#6b7f93]"></thead>
            <tbody id="moduleBody"></tbody>
          </table>
        </article>
        <article id="moduleDetail" class="mt-4 hidden rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm"></article>
        <form id="settingsForm" class="mt-4 hidden max-w-lg rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
          <label class="block text-sm font-semibold">Display name<input id="setName" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3" value="<%= parentName %>"></label>
          <label class="mt-3 block text-sm font-semibold">Email for notices<input id="setEmail" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3" value="<%= sample ? "mary.okafor@greenfieldschool.edu.ng" : (userP.getEmail() == null ? "" : userP.getEmail()) %>"></label>
          <label class="mt-3 flex items-center gap-2 text-sm font-semibold"><input id="setAlerts" type="checkbox" checked> Email me when a pickup code is used</label>
          <button class="mt-4 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="submit">Save</button>
          <p id="settingsNote" class="mt-3 hidden text-sm font-semibold text-[#159447]"></p>
          <a class="mt-4 inline-block text-sm font-bold text-[#e11d48]" href="<%= ctx %>/signout.jsp">Sign out</a>
        </form>
      </section>
    </div>
  </div>
  <script src="<%= ctx %>/assets/js/qrcode.js"></script>
  <script src="<%= ctx %>/assets/js/oes-mentoring.js?v=mentor1"></script>
  <script src="<%= ctx %>/assets/js/oes-usercode.js"></script>
  <script>
    var sample = <%= sample ? "true" : "false" %>;
    var parentName = "<%= parentName.replace("\\", "\\\\").replace("\"", "\\\"") %>";
    var parentUser = "<%= parentUser.replace("\\", "\\\\").replace("\"", "\\\"") %>";
    var parentEmail = "<%= parentEmail.replace("\\", "\\\\").replace("\"", "\\\"") %>";
    var parentSchool = "<%= parentSchool.replace("\\", "\\\\").replace("\"", "\\\"") %>";
    var initials = "<%= initials.replace("\\", "\\\\").replace("\"", "\\\"") %>";
    var pickup = { code: "PK-4821", seconds: 15 * 60, note: "" };
    var issuedCodes = [];
    function qrSvg(seed) {
      return oesUserCode.svg(seed, 112);
    }
    function expiryText() {
      var m = Math.floor(pickup.seconds / 60), s = pickup.seconds % 60;
      if (pickup.seconds <= 0) return "This code has expired. Generate a new one.";
      return "Expires in " + m + " min" + (s ? " " + s + " sec" : "");
    }
    function paintPickup() {
      var svg = qrSvg(oesUserCode.payload(pickup.code, "David Okafor", "Pickup"));
      var box = document.getElementById("qrBox");
      var box2 = document.getElementById("qrBoxModule");
      if (box) box.innerHTML = svg;
      if (box2) box2.innerHTML = svg;
      var label = expiryText();
      var a = document.getElementById("qrExpiry"), b = document.getElementById("qrExpiryModule"), c = document.getElementById("pickupCode");
      if (a) a.textContent = label;
      if (b) b.textContent = label;
      if (c) c.textContent = pickup.code;
      var note = document.getElementById("qrNoteModule");
      if (note) note.textContent = pickup.note;
    }
    function rememberPickup() {
      if (!sample) return;
      oesUserCode.remember(issuedCodes, pickup.code, "David Okafor", "Pickup");
    }
    function newPickup() {
      pickup.code = "PK-" + Math.floor(1000 + Math.random() * 9000);
      pickup.seconds = 15 * 60;
      pickup.note = "A new code was generated. The previous code is no longer valid. The QR code is attached to the pickup report.";
      rememberPickup();
      var homeNote = document.getElementById("qrNote");
      if (homeNote) homeNote.textContent = pickup.note;
      paintPickup();
    }
    if (sample) setInterval(function () { if (pickup.seconds > 0) pickup.seconds--; paintPickup(); }, 1000);

    var childFull = "<%= sample ? "David Okafor" : "" %>";
    var childClass = "<%= sample ? "JSS 2A" : "" %>";
    var modules = {
      child: {title:"My Child", lead:"David Okafor, JSS 2A, Greenfield International School.", table:"Profile", columns:["Item","Detail"], rows:[["Class","JSS 2A"],["Class teacher","Mr. James Kelvin"],["Attendance","96%"],["Performance","84%, 3rd in class"],["Conduct","Good, no issues"],["School","Greenfield International School"]], stats:[["96%","Attendance"],["84%","Performance"],["3rd","Position"],["A-","Grade"]]},
      attendance: {title:"Attendance", lead:"David's attendance this term.", table:"Recent days", columns:["Date","Status","Note"], rows:[["10 Jun 2024","Present","Marked this morning"],["9 Jun 2024","Present",""],["6 Jun 2024","Present",""],["5 Jun 2024","Absent","Sick note received"],["4 Jun 2024","Present",""]], stats:[["96%","This term"],["+2%","From last term"],["1","Absent day"],["Present","Today"]]},
      assignments: {title:"Assignments", lead:"Work set for David in JSS 2A.", table:"Assignments", columns:["Title","Subject","Due","Status"], rows:[["Mathematics Assignment","Mathematics","Today","Due Today"],["English Essay","English","12 Jun","Due"],["Basic Science Project","Basic Science","14 Jun","Due"],["Civic Education Assignment","Civic Education","3 Jun","Completed"]], stats:[["4 / 5","Submitted"],["1","Pending"],["Today","Next due"],["JSS 2A","Class"]]},
      exams: {title:"Tests & Exams", lead:"Tests already taken and papers still ahead.", table:"Papers", columns:["Paper","Date","Score","Status"], rows:[["Mathematics Test","10 Jun","78%","Marked"],["English Test","4 Jun","86%","Marked"],["Basic Science CA","21 Jun","—","Scheduled"],["End of term exams","24 Jun","—","Timetable sent"]], stats:[["78%","Latest test"],["2","Marked"],["2","Coming up"],["24 Jun","Exams"]]},
      results: {title:"Results", lead:"Third term scores for JSS 2A.", table:"Subjects", columns:["Subject","Score","Grade"], rows:[["Mathematics","78%","B"],["English","86%","A"],["Basic Science","84%","A"],["Civic Education","88%","A"]], stats:[["84%","Average"],["3rd","Class position"],["A-","Overall"],["4","Subjects"]]},
      mentoring: {title:"Personal Subject Mentoring", lead:"Recommendations from how David's results are perceived.", table:"", columns:[], rows:[], stats:[]},
      resources: {title:"Learning Resources", lead:"Files uploaded for David's class.", table:"Resources", columns:["Title","Subject","Added"], rows:[["Fractions worksheet","Mathematics","5 Jun"],["Essay guide","English","5 Jun"],["Living things notes","Basic Science","2 Jun"],["Civic duties slides","Civic Education","1 Jun"]], stats:[["4","New this month"],["JSS 2A","Class"],["5 Jun","Latest"],["Open","From this list"]]},
      live: {title:"Live Classes", lead:"Online lessons David can join.", table:"Sessions", columns:["Time","Subject","Teacher","Status"], rows:[["08:00","Mathematics","Mr. James Kelvin","In progress"],["10:00","English","Mrs. Sarah Johnson","Upcoming"],["Thu 16:00","Revision","Mr. James Kelvin","Scheduled"]], stats:[["1","Live now"],["2","Later"],["JSS 2A","Class"],["Join","From the row"]]},
      communication: {title:"Communication", lead:"Notices sent to parents.", table:"Messages", columns:["Subject","Date","From"], rows:[["End of Term Examination Timetable","9 Jun 2024","School"],["Parent-Teacher Meeting","7 Jun 2024","JSS 2A"],["New Learning Resources","5 Jun 2024","Teachers"]], stats:[["3","Unread"],["9 Jun","Latest"],["Meeting","Next week"],["Parent","You"]]},
      pickup: {title:"Pickup / QR Code", lead:"Show this code when you collect David. Generating a new code cancels the previous one.", table:"Pickup history", columns:["Date & Time","Picked Up By","Status"], rows:[["10 Jun 2024, 2:15 PM","Mrs. Okafor (Mother)","Completed"],["7 Jun 2024, 2:10 PM","Mr. James (Father)","Completed"],["5 Jun 2024, 2:05 PM","Mrs. Okafor (Mother)","Completed"],["3 Jun 2024, 2:18 PM","Auntie Nike","Completed"]], stats:[["1","Active code"],["15 min","Validity"],["4","Completed"],["David","JSS 2A"]]},
      calendar: {title:"Calendar", lead:"David's week at school.", table:"Events", columns:["When","Event","Place"], rows:[["10 Jun, 08:00","Mathematics","JSS 2A"],["10 Jun, 10:00","English","JSS 2A"],["10 Jun, 12:00","Basic Science","JSS 2A"],["10 Jun, 14:00","Civic Education","JSS 2A"],["Next week","Parent-Teacher Meeting","Hall"]], stats:[["4","Lessons today"],["1","In progress"],["1","Meeting"],["Jun","Term"]]},
      updates: {title:"School Updates", lead:"What changed for David recently.", table:"Activity", columns:["Update","Detail","When"], rows:[["Mathematics Test","Score 78%","2 hours ago"],["English Assignment","Submitted","5 hours ago"],["Attendance Update","Present today","1 day ago"],["New Note Uploaded","Civic Education","1 day ago"],["School Notice","End of term examination timetable","2 days ago"]], stats:[["5","Updates"],["Present","Today"],["78%","Latest score"],["1","Notice"]]},
      profile: {title:"Profile", lead:"Details for the account you signed in with.", table:"Account", columns:["Item","Detail"], rows:[["Name", parentName],["Username", parentUser],["Role","Parent"],["Email", parentEmail],["School", parentSchool]], stats:[["Parent","Role"],["1","Account"],[initials,"Initials"],["Active","Signed in"]]},
      settings: {title:"Settings", lead:"How this parent account receives school notices.", table:"", columns:[], rows:[], stats:[]},
      help: {title:"Help & Support", lead:"How to use the parent home.", table:"Topics", columns:["Topic","What to do"], rows:[["Pickup","Open Pickup / QR Code and generate a code when you arrive"],["Assignments","Open Assignments to see what is still due"],["Results","Open Results for this term's scores"],["Notices","Use the bell for unread school messages"],["Sign out","Settings, then Sign out"]], stats:[["info@oes.com.ng","Email"],["Parent","Signed in as"],["David","Child"],["JSS 2A","Class"]]}
    };
    if (!sample) {
      Object.keys(modules).forEach(function (key) {
        if (key === "profile") return;
        modules[key].lead = "Nothing has been published to this account yet.";
        modules[key].rows = [];
        modules[key].stats = [];
      });
    }
    function showView(name) {
      if (name !== "dashboard" && !modules[name]) name = "dashboard";
      document.getElementById("view-home").classList.toggle("hidden", name !== "dashboard");
      document.getElementById("view-module").classList.toggle("hidden", name === "dashboard");
      var links = document.querySelectorAll("#sideNav .nav-link");
      for (var i = 0; i < links.length; i++) {
        var on = links[i].getAttribute("data-view") === name;
        links[i].classList.toggle("bg-[#1f9d55]", on);
        links[i].classList.toggle("text-white", on);
        links[i].classList.toggle("hover:bg-white/10", !on);
      }
      if (location.hash !== "#" + name) history.replaceState(null, "", "#" + name);
      if (name === "dashboard") return;
      var module = modules[name];
      document.getElementById("moduleCrumb").innerHTML = "Dashboard <span class='px-1'>›</span> <span class='font-semibold text-[#17324d]'>" + module.title + "</span>";
      document.getElementById("moduleTitle").textContent = module.title;
      document.getElementById("moduleLead").textContent = module.lead;
      var mentoringBoard = document.getElementById("mentoringBoard");
      if (mentoringBoard) {
        mentoringBoard.classList.toggle("hidden", name !== "mentoring");
        if (name === "mentoring" && window.oesMentoring) {
          module.lead = oesMentoring.lead(childFull, childClass);
          document.getElementById("moduleLead").textContent = module.lead;
          oesMentoring.render(mentoringBoard, childFull, childClass);
        }
      }
      document.getElementById("moduleStats").classList.toggle("hidden", name === "mentoring");
      document.getElementById("moduleStats").innerHTML = module.stats.map(function (stat) {
        return "<article class='min-w-0 break-words rounded-2xl border border-[#edf2f7] bg-white p-3.5 shadow-sm'><b class='block text-2xl'>" + stat[0] + "</b><div class='text-xs font-semibold text-[#6b7f93]'>" + stat[1] + "</div></article>";
      }).join("");
      document.getElementById("pickupCard").classList.toggle("hidden", name !== "pickup");
      document.getElementById("moduleTableCard").classList.toggle("hidden", name === "mentoring" || module.columns.length === 0);
      document.getElementById("settingsForm").classList.toggle("hidden", name !== "settings");
      document.getElementById("moduleTableTitle").textContent = module.table;
      document.getElementById("moduleHead").innerHTML = "<tr>" + module.columns.map(function (column) { return "<th class='px-3 py-3'>" + column + "</th>"; }).join("") + "</tr>";
      document.getElementById("moduleBody").innerHTML = module.rows.map(function (row, index) {
        return "<tr class='border-t border-[#eef2f6]' data-row='" + index + "'>" + row.map(function (cell) { return "<td class='break-words px-3 py-3'>" + cell + "</td>"; }).join("") + "</tr>";
      }).join("") || "<tr><td class='px-3 py-4 text-[#6b7f93]'>No records yet.</td></tr>";
      document.getElementById("moduleDetail").classList.add("hidden");
      if (name === "pickup") paintPickup();
    }
    function closest(event, selector) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      return el && el.closest ? el.closest(selector) : null;
    }
    document.getElementById("sideNav").addEventListener("click", function (event) {
      var link = closest(event, "[data-view]");
      if (!link) return;
      event.preventDefault();
      showView(link.getAttribute("data-view"));
    });
    document.body.addEventListener("click", function (event) {
      var jump = closest(event, "[data-jump]");
      if (!jump) return;
      showView(jump.getAttribute("data-jump"));
    });
    document.getElementById("moduleBody").addEventListener("click", function (event) {
      var row = closest(event, "[data-row]");
      if (!row) return;
      var name = (location.hash || "#dashboard").replace("#", "");
      var module = modules[name];
      if (!module) return;
      var cells = module.rows[parseInt(row.getAttribute("data-row"), 10)];
      var detail = document.getElementById("moduleDetail");
      detail.classList.remove("hidden");
      detail.innerHTML = "<h3 class='m-0 text-base font-extrabold'>" + cells[0] + "</h3><p class='mt-2 text-sm text-[#6b7f93]'>" + cells.slice(1).join(" · ") + "</p>";
    });
    var gen = document.getElementById("generateQr");
    if (gen) gen.addEventListener("click", newPickup);
    document.getElementById("generateQrModule").addEventListener("click", newPickup);

    var notices = sample ? [
      {title:"End of Term Examination Timetable", detail:"Updated timetable sent on 9 Jun.", view:"communication"},
      {title:"Parent-Teacher Meeting", detail:"Next week. Please confirm attendance.", view:"calendar"},
      {title:"New Learning Resources", detail:"New files for JSS 2A.", view:"resources"}
    ] : [];
    var noticeRead = {};
    function paintNotices() {
      var left = notices.length - Object.keys(noticeRead).length;
      document.getElementById("noticeDot").classList.toggle("hidden", left === 0);
      document.getElementById("noticeBtn").setAttribute("aria-label", left ? left + " unread notifications" : "Notifications");
      document.getElementById("noticeList").innerHTML = notices.map(function (item, index) {
        return "<li><button class='flex w-full items-start gap-3 px-4 py-3 text-left hover:bg-[#f7f9fc]' type='button' data-notice='" + index + "'><span class='notice-mark mt-1.5 h-2 w-2 shrink-0 rounded-full " + (noticeRead[index] ? "" : "bg-red-500") + "'></span><span><strong class='block text-sm'>" + item.title + "</strong><span class='block text-xs text-[#6b7f93]'>" + item.detail + "</span></span></button></li>";
      }).join("") || "<li class='px-4 py-3 text-sm text-[#6b7f93]'>No notifications.</li>";
    }
    document.getElementById("accountBtn").addEventListener("click", function (event) {
      event.stopPropagation();
      var open = document.getElementById("accountMenu").classList.toggle("hidden") === false;
      this.setAttribute("aria-expanded", open ? "true" : "false");
      document.getElementById("noticePanel").classList.add("hidden");
    });
    document.getElementById("noticeBtn").addEventListener("click", function (event) {
      event.stopPropagation();
      var open = document.getElementById("noticePanel").classList.toggle("hidden") === false;
      this.setAttribute("aria-expanded", open ? "true" : "false");
      document.getElementById("accountMenu").classList.add("hidden");
      document.getElementById("accountBtn").setAttribute("aria-expanded", "false");
    });
    document.getElementById("noticeRead").addEventListener("click", function (event) {
      event.stopPropagation();
      notices.forEach(function (_, index) { noticeRead[index] = true; });
      paintNotices();
    });
    document.getElementById("noticeList").addEventListener("click", function (event) {
      var button = closest(event, "[data-notice]");
      if (!button) return;
      var item = notices[parseInt(button.getAttribute("data-notice"), 10)];
      noticeRead[button.getAttribute("data-notice")] = true;
      paintNotices();
      document.getElementById("noticePanel").classList.add("hidden");
      showView(item.view);
    });
    document.addEventListener("click", function (event) {
      if (!document.getElementById("noticeWrap").contains(event.target)) {
        document.getElementById("noticePanel").classList.add("hidden");
      }
      if (!document.getElementById("accountWrap").contains(event.target)) {
        document.getElementById("accountMenu").classList.add("hidden");
        document.getElementById("accountBtn").setAttribute("aria-expanded", "false");
      }
      if (!closest(event, "label")) document.getElementById("searchResults").classList.add("hidden");
    });
    var catalog = [];
    Object.keys(modules).forEach(function (key) {
      modules[key].rows.forEach(function (row) {
        catalog.push({label: row.join(" · "), view: key});
      });
    });
    document.getElementById("topSearch").addEventListener("input", function () {
      var q = this.value.trim().toLowerCase();
      var box = document.getElementById("searchResults");
      if (!q) { box.classList.add("hidden"); return; }
      var hits = catalog.filter(function (item) { return item.label.toLowerCase().indexOf(q) >= 0; }).slice(0, 6);
      box.innerHTML = hits.map(function (item) {
        return "<button class='block w-full px-4 py-2 text-left text-sm hover:bg-[#f7f9fc]' type='button' data-view='" + item.view + "'>" + item.label + "</button>";
      }).join("") || "<div class='px-4 py-3 text-sm text-[#6b7f93]'>No matches.</div>";
      box.classList.remove("hidden");
    });
    document.getElementById("searchResults").addEventListener("click", function (event) {
      var button = closest(event, "[data-view]");
      if (!button) return;
      this.classList.add("hidden");
      showView(button.getAttribute("data-view"));
    });
    document.getElementById("settingsForm").addEventListener("submit", function (event) {
      event.preventDefault();
      var note = document.getElementById("settingsNote");
      note.textContent = "Saved settings for " + document.getElementById("setName").value + ".";
      note.classList.remove("hidden");
    });
    var localHour = new Date().getHours();
    var helloWord = document.getElementById("helloWord");
    if (helloWord) helloWord.textContent = localHour < 12 ? "Good morning" : localHour < 17 ? "Good afternoon" : "Good evening";
    var todayLabel = document.getElementById("todayLabel");
    if (todayLabel) todayLabel.textContent = new Date().toLocaleDateString("en-GB", {weekday:"long", day:"numeric", month:"short", year:"numeric"});
    document.body.addEventListener("click", function (event) {
      var button = event.target && event.target.closest ? event.target.closest("#pickupReport") : null;
      if (!button) return;
      oesUserCode.download("parent-pickup-report.html", oesUserCode.file("Pickup report", ["David Okafor · JSS 2A"], issuedCodes));
    });
    if (sample) rememberPickup();
    var homeMentor = document.getElementById("homeMentor");
    if (homeMentor && window.oesMentoring) homeMentor.textContent = oesMentoring.summary(childFull, childClass);
    paintNotices();
    paintPickup();
    showView((location.hash || "#dashboard").replace("#", "") || "dashboard");
  </script>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>
</html>
