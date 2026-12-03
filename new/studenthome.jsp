<%@ page language="java" contentType="text/html" pageEncoding="utf-8" %>
<%@ page import="com.hremsoft.oes.Users" %>
<%
  String ctx = request.getContextPath();
  Users userP = (Users) session.getAttribute("pk");
  if (userP == null || userP.getLastName() == null) {
    response.sendRedirect(ctx + "/gview.do");
    return;
  }
  if ("1".equals(String.valueOf(session.getAttribute("oesLocalTeacher")))) {
    response.sendRedirect(ctx + "/new/teacherhome.jsp");
    return;
  }
  if ("1".equals(String.valueOf(session.getAttribute("oesLocalParent")))) {
    response.sendRedirect(ctx + "/new/parenthome.jsp");
    return;
  }
  if (!"1".equals(String.valueOf(session.getAttribute("oesLocalStudent")))) {
    response.sendRedirect(ctx + "/new/admindash.jsp");
    return;
  }
  boolean sample = userP.getUsername() != null && "student".equals(userP.getUsername());
  boolean accessPaid = "1".equals(String.valueOf(session.getAttribute("oesPaid"))) || com.hremsoft.oes.local.SiteAccess.isFree(application);
  if (!sample && !"1".equals(String.valueOf(session.getAttribute("oesPaid"))) && !com.hremsoft.oes.local.SiteAccess.isFree(application)) {
    response.sendRedirect(ctx + "/new/admindash.jsp");
    return;
  }
  String first = userP.getFirstName() == null || userP.getFirstName().length() == 0 ? userP.getLastName() : userP.getFirstName();
  String studentName = userP.getFullName() == null || userP.getFullName().length() == 0 ? ((userP.getFirstName() == null ? "" : userP.getFirstName()) + " " + userP.getLastName()).trim() : userP.getFullName();
  String className = userP.getSchoolClass() == null || userP.getSchoolClass().length() == 0 ? "" : userP.getSchoolClass();
  String studentEmail = userP.getEmail() == null ? "" : userP.getEmail();
  String studentUser = userP.getUsername() == null ? "" : userP.getUsername();
  String studentSchool = userP.getParentName() == null ? "" : userP.getParentName();
  String initialA = first == null || first.length() == 0 ? "" : first.substring(0, 1);
  String initialB = userP.getLastName() == null || userP.getLastName().length() == 0 ? "" : userP.getLastName().substring(0, 1);
  String initials = (initialA + initialB).toUpperCase();
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Student | Greenfield International School</title>
  <jsp:include page="../includes/oes-tailwind.jsp"/>
</head>
<body class="m-0 bg-[#f4f7fb] font-sans text-[#17324d] antialiased" data-super="0" data-role="student" data-full="<%= studentName.replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;") %>" data-user="<%= userP.getUsername() == null ? "" : userP.getUsername().replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;") %>">
  <div class="min-h-screen lg:grid lg:grid-cols-[248px_1fr]">
    <aside id="side" class="sticky top-0 hidden h-screen flex-col overflow-y-auto bg-[#0c3b2c] px-3 py-4 text-white lg:flex">
      <a class="mb-4 flex items-center gap-2.5 px-2" href="#dashboard">
        <img class="h-11 w-11 rounded-full bg-white object-contain" src="<%= ctx %>/images/logo.png" alt="OES">
        <span class="text-sm font-bold leading-tight">Online Education System</span>
      </a>
      <button id="schoolBtn" class="mb-4 flex w-full items-center gap-2 rounded-xl bg-white/10 px-3 py-2.5 text-left" type="button">
        <span class="grid h-8 w-8 place-items-center rounded-lg bg-white/10"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 20V9l8-5 8 5v11"/><path d="M9 20v-6h6v6"/></svg></span>
        <span id="schoolLabel" class="min-w-0 flex-1 text-[13px] font-semibold leading-tight"><%= studentSchool.replace("&","&amp;").replace("<","&lt;") %></span>
      </button>
      <div id="schoolMenu" class="mb-2 hidden rounded-xl bg-[#145c40] p-1 text-sm"><button class="block w-full rounded-lg px-3 py-2 text-left font-semibold" type="button" data-school="Greenfield International School">Greenfield International School</button></div>
      <nav id="sideNav" class="flex flex-1 flex-col gap-0.5 text-sm font-semibold">
        <a class="nav-link flex items-center gap-2.5 rounded-xl bg-[#1f9d55] px-3 py-2.5 text-white" data-view="dashboard" href="#dashboard"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 10.5 12 4l8 6.5V20H4z"/><path d="M9 20v-6h6v6"/></svg>Dashboard</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="leaderboard" href="#leaderboard"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M8 20V10M12 20V4M16 20v-6"/></svg>Leaderboard</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="finance" href="#finance"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="12" r="8"/><path d="M12 8v8M9.5 10.5c.4-1 1.4-1.5 2.5-1.5 1.4 0 2.5.8 2.5 2s-1.1 2-2.5 2-2.5.8-2.5 2 1.1 2 2.5 2c1.1 0 2.1-.5 2.5-1.5"/></svg>Finance</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="library" href="#library"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M5 5h9a3 3 0 0 1 3 3v12H8a3 3 0 0 0-3 3z"/></svg>Library</a>
        <a class="nav-link hidden items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="classes" href="#classes"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 6h16M4 12h16M4 18h10"/></svg>My Classes</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="lectures" href="#lectures"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 5h12a4 4 0 0 1 4 4v10H8a4 4 0 0 0-4 4z"/><path d="M8 5v14"/></svg>Lectures</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="assignments" href="#assignments"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M7 3h7l5 5v13H7z"/><path d="M14 3v5h5"/></svg>Assignments</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="exams" href="#exams"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M8 4h8v16l-4-2-4 2z"/></svg>Tests &amp; Exams</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="results" href="#results"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 19V5M4 19h16"/><path d="M8 16v-4M12 16V8M16 16v-6"/></svg>Results</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="mentoring" href="#mentoring"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="12" r="8"/><path d="M12 8v4l3 2"/></svg>Mentoring</a>
        <a class="nav-link hidden items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="resources" href="#resources"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M5 5h9a3 3 0 0 1 3 3v12H8a3 3 0 0 0-3 3z"/></svg>Learning Resources</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="live" href="#live"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="3" y="6" width="12" height="12" rx="2"/><path d="M15 10l6-3v10l-6-3z"/></svg>Live Classes</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="attendance" href="#attendance"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="4" y="5" width="16" height="15" rx="2"/><path d="M8 3v4M16 3v4M4 9h16"/></svg>Attendance</a>
        <a class="nav-link hidden items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="communication" href="#communication"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M5 16a4 4 0 0 1 0-8 5 5 0 0 1 9.6-1.5A3.5 3.5 0 0 1 18 16H5z"/></svg>Communication</a>
        <a class="nav-link hidden items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="pickup" href="#pickup"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="4" y="4" width="6" height="6"/><rect x="14" y="4" width="6" height="6"/><path d="M14 17h6"/></svg>Pickup / QR Code</a>
        <a class="nav-link flex items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="profile" href="#profile"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="8" r="3"/><path d="M5 19c1-3 3.2-4.5 7-4.5S18 16 19 19"/></svg>Profile</a>
        <a class="nav-link mt-auto hidden items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="settings" href="#settings"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="12" r="3"/><path d="M12 3v2M12 19v2M3 12h2M19 12h2"/></svg>Settings</a>
        <a class="nav-link hidden items-center gap-2.5 rounded-xl px-3 py-2.5 hover:bg-white/10" data-view="help" href="#help"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="12" r="8"/><path d="M12 11v5M12 8h.01"/></svg>Help &amp; Support</a>
      </nav>
    </aside>

    <div class="min-w-0">
      <header class="sticky top-0 z-20 flex items-center gap-3 border-b border-[#e6eef5] bg-white px-4 py-3 lg:px-6">
        <button class="grid h-10 w-10 place-items-center rounded-xl bg-[#f3f6f9] lg:hidden" type="button" aria-label="Open menu" onclick="document.getElementById('side').classList.toggle('hidden');document.getElementById('side').classList.toggle('flex')">☰</button>
        <label class="relative min-w-0 flex-1">
          <svg class="absolute left-3 top-2.5 text-[#8aa0b4]" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="11" cy="11" r="7"/><path d="M20 20l-3.5-3.5"/></svg>
          <input id="topSearch" class="h-11 w-full max-w-xl rounded-full border border-[#e6eef5] bg-[#f7f9fc] pl-10 pr-4 text-sm" type="search" placeholder="Search classes, assignments, notes, teachers..." aria-label="Search">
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
              <span data-student-initials class="<%= sample ? "hidden " : "" %>grid h-10 w-10 place-items-center rounded-full bg-[#143d86] text-sm font-bold text-white"><%= initials %></span>
              <img data-student-photo class="<%= sample ? "" : "hidden " %>h-10 w-10 rounded-full object-cover" style="position:absolute;left:0;top:0" src="<%= sample ? ctx + "/images/oes/david.png" : "" %>" alt="">
            </span>
            <span class="hidden text-left text-sm leading-tight sm:block"><strong class="block"><%= studentName %></strong><span class="text-xs font-semibold text-[#6b7f93]">Student</span></span>
          </button>
          <div id="accountMenu" class="absolute right-0 top-12 z-30 hidden w-44 overflow-hidden rounded-2xl border border-[#e6eef5] bg-white py-1 shadow-sm">
            <button class="block w-full px-4 py-2.5 text-left text-sm font-semibold hover:bg-[#f7f9fc]" type="button" data-jump="profile">Profile</button>
            <a class="block px-4 py-2.5 text-sm font-semibold text-[#e11d48] hover:bg-[#f7f9fc]" href="<%= ctx %>/signout.jsp">Sign out</a>
          </div>
        </div>
      </header>

      <div id="view-home" class="p-4 lg:p-6">
        <h1 class="m-0 text-2xl font-extrabold">Welcome back, <%= first.replace("&","&amp;").replace("<","&lt;") %></h1>
        <p class="m-0 mt-1 text-sm text-[#6b7f93]"><%= className.length() == 0 ? "Your class is not set yet." : className.replace("&","&amp;").replace("<","&lt;") %><%= studentSchool.length() == 0 ? "" : " · " + studentSchool.replace("&","&amp;").replace("<","&lt;") %></p>
        <div class="mt-4 grid gap-3 sm:grid-cols-2 xl:grid-cols-4">
          <button class="min-w-0 rounded-2xl border border-[#edf2f7] bg-white p-4 text-left shadow-sm" type="button" data-jump="live"><b id="statLessons" class="block text-2xl">0</b><span class="text-xs font-semibold text-[#6b7f93]">Lessons</span><span id="statLessonDelta" class="mt-1 block text-xs font-bold text-[#159447]">↑ For your class</span></button>
          <button class="min-w-0 rounded-2xl border border-[#edf2f7] bg-white p-4 text-left shadow-sm" type="button" data-jump="assignments"><b id="statTasks" class="block text-2xl">0</b><span class="text-xs font-semibold text-[#6b7f93]">Assignments</span><span id="statTaskDelta" class="mt-1 block text-xs font-bold text-[#159447]">↑ This term</span></button>
          <button class="min-w-0 rounded-2xl border border-[#edf2f7] bg-white p-4 text-left shadow-sm" type="button" data-jump="exams"><b id="statTests" class="block text-2xl">0</b><span class="text-xs font-semibold text-[#6b7f93]">Tests</span><span id="statTestDelta" class="mt-1 block text-xs font-bold text-[#159447]">↑ Ready to take</span></button>
          <button class="min-w-0 rounded-2xl border border-[#edf2f7] bg-white p-4 text-left shadow-sm" type="button" data-jump="attendance"><b id="statAttend" class="block text-2xl">0%</b><span class="text-xs font-semibold text-[#6b7f93]">Attendance Rate</span><span id="statAttendDelta" class="mt-1 block text-xs font-bold text-[#159447]">↑ This term</span></button>
        </div>
        <div class="mt-4 grid gap-4 lg:grid-cols-2">
          <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
            <div class="mb-3 flex items-center justify-between"><h2 class="m-0 text-sm font-extrabold">Lessons for your class</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="live">Open class</button></div>
            <ul id="scheduleList" class="m-0 list-none space-y-2 p-0 text-sm"></ul>
          </article>
          <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
            <div class="mb-3 flex items-center justify-between"><h2 class="m-0 text-sm font-extrabold">Lectures</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="lectures">View all</button></div>
            <ul id="homeLectures" class="m-0 list-none space-y-2 p-0 text-sm"></ul>
          </article>
          <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
            <div class="mb-3 flex items-center justify-between"><h2 class="m-0 text-sm font-extrabold">Assignments</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="assignments">View all</button></div>
            <ul id="homeTasks" class="m-0 list-none space-y-2 p-0 text-sm"></ul>
          </article>
          <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
            <div class="mb-3 flex items-center justify-between"><h2 class="m-0 text-sm font-extrabold">Tests</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="exams">View all</button></div>
            <ul id="testList" class="m-0 list-none space-y-2 p-0 text-sm"></ul>
          </article>
          <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
            <div class="mb-3 flex items-center justify-between"><h2 class="m-0 text-sm font-extrabold">Leaderboard</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="leaderboard">View all</button></div>
            <ol id="homeBoard" class="m-0 list-none space-y-2 p-0 text-sm"></ol>
          </article>
          <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
            <div class="mb-3 flex items-center justify-between"><h2 class="m-0 text-sm font-extrabold">Finance</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="finance">Pay for access</button></div>
            <p id="homeAccessState" class="m-0 text-sm text-[#6b7f93]"></p>
            <p id="homeAccessPrice" class="m-0 mt-1 text-lg font-extrabold"></p>
          </article>
          <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm lg:col-span-2">
            <div class="mb-3 flex items-center justify-between"><h2 class="m-0 text-sm font-extrabold">Subject mentoring</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="mentoring">Open mentoring</button></div>
            <p id="homeMentor" class="m-0 text-sm text-[#6b7f93]"></p>
          </article>
          <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm lg:col-span-2">
            <div class="mb-3 flex items-center justify-between"><h2 class="m-0 text-sm font-extrabold">Library</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="library">View all</button></div>
            <ul id="homeLibrary" class="m-0 list-none space-y-2 p-0 text-sm"></ul>
          </article>
        </div>
      </div>

      <section id="view-module" class="hidden p-4 lg:p-6">
        <div id="accountCards" class="hidden">
        <div class="mb-4 flex items-center gap-3 rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
          <span class="relative grid h-16 w-16 shrink-0">
            <span data-student-initials class="<%= sample ? "hidden " : "" %>grid h-16 w-16 place-items-center rounded-full bg-[#143d86] text-sm font-bold text-white"><%= initials %></span>
            <img id="photoPreview" data-student-photo class="<%= sample ? "" : "hidden " %>h-16 w-16 rounded-full object-cover" style="position:absolute;left:0;top:0" src="<%= sample ? ctx + "/images/oes/david.png" : "" %>" alt="">
          </span>
          <div>
            <p class="m-0 text-sm font-semibold">Profile picture</p>
            <label class="mt-2 inline-block cursor-pointer rounded-xl bg-[#e8f8ee] px-3 py-2 text-sm font-bold text-[#159447]">Change picture<input id="photoInput" class="hidden" type="file" accept="image/*"></label>
            <p id="photoNote" class="mt-2 hidden text-sm font-semibold text-[#159447]"></p>
          </div>
        </div>
        <%
          request.setAttribute("profileName", studentName);
          request.setAttribute("profileUser", studentUser);
          request.setAttribute("profileRole", "Student");
          request.setAttribute("profileEmail", studentEmail);
          request.setAttribute("profileSchool", studentSchool);
          request.setAttribute("profileExtraLabel", className.length() == 0 ? "" : "Class");
          request.setAttribute("profileExtra", className);
        %>
        <jsp:include page="/includes/oes-own-profile.jsp"/>
        <jsp:include page="/includes/oes-pin-card.jsp"/>
        </div>
        <p id="moduleCrumb" class="m-0 text-sm text-[#6b7f93]"></p>
        <h1 id="moduleTitle" class="mb-1 mt-2 text-2xl font-extrabold"></h1>
        <p id="moduleLead" class="m-0 text-sm text-[#6b7f93]"></p>
        <div id="lectureBoard" class="mt-4 hidden"></div>
        <div id="schoolBoard" class="mt-4 hidden"></div>
        <div id="mentoringBoard" class="mt-4 hidden"></div>
        <section id="accessPay" class="mt-4 hidden max-w-xl rounded-2xl border border-[#edf2f7] bg-white p-5 shadow-sm">
          <p id="accessActive" class="<%= accessPaid ? "" : "hidden " %>m-0 text-sm font-semibold text-[#159447]">Your access to OES is active. Pay again when it expires.</p>
          <div id="accessForm">
            <p class="m-0 mt-2 text-sm text-[#6b7f93]">Pay for access to OES. Use this when your access expires.</p>
            <div class="mt-4 flex flex-wrap gap-2" role="group" aria-label="Access period">
              <button class="access-period h-9 rounded-full border border-[#e6eef5] px-3 text-sm font-bold" type="button" data-access-months="1">1 month</button>
              <button class="access-period h-9 rounded-full border border-[#e6eef5] px-3 text-sm font-bold" type="button" data-access-months="3">3 months</button>
              <button class="access-period h-9 rounded-full border border-[#e6eef5] px-3 text-sm font-bold" type="button" data-access-months="6">6 months</button>
              <button class="access-period h-9 rounded-full bg-[#159447] px-3 text-sm font-bold text-white" type="button" data-access-months="12">1 year</button>
            </div>
            <p class="m-0 mt-4 text-3xl font-extrabold"><span id="accessPrice">₦30,000</span> <span id="accessPeriod" class="text-base font-semibold text-[#6b7f93]">/year</span></p>
            <div class="mt-4 flex flex-wrap gap-2">
              <button class="access-gateway h-9 rounded-full bg-[#159447] px-4 text-sm font-bold text-white" type="button" data-access-gateway="paystack">Paystack</button>
              <button class="access-gateway h-9 rounded-full border border-[#e6eef5] px-4 text-sm font-bold" type="button" data-access-gateway="flutterwave">Flutterwave</button>
            </div>
            <label class="mt-4 flex items-center gap-2 text-sm"><input id="accessTerms" type="checkbox"> I agree to the payment terms.</label>
            <button id="accessPayNow" class="mt-4 h-11 w-full rounded-xl bg-[#159447] text-sm font-bold text-white" type="button">Pay for OES access</button>
            <p id="accessNote" class="m-0 mt-3 hidden text-sm font-semibold text-[#d97706]"></p>
          </div>
        </section>
        <div id="classOverview" class="mt-4 hidden"></div>
        <article id="moduleTableCard" class="mt-4 overflow-x-auto rounded-2xl border border-[#edf2f7] bg-white shadow-sm">
          <table class="w-full min-w-[36rem] text-left text-sm"><thead id="moduleHead" class="bg-[#f7f9fc] text-xs uppercase text-[#6b7f93]"></thead><tbody id="moduleBody"></tbody></table>
        </article>
        <article id="moduleDetail" class="mt-4 hidden rounded-2xl border border-[#edf2f7] bg-white p-4 text-sm shadow-sm"></article>
        <form id="settingsForm" class="mt-4 hidden max-w-lg rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
          <label class="block text-sm font-semibold">Session<select id="setSession" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] bg-white px-3"><option>2024/2025</option><option>2025/2026</option></select></label>
          <label class="mt-3 flex items-center gap-2 text-sm font-semibold"><input id="setAlerts" type="checkbox" checked> Email me when an assignment is due</label>
          <button class="mt-4 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="submit">Save</button>
          <p id="settingsNote" class="mt-3 hidden text-sm font-semibold text-[#159447]"></p>
          <a class="mt-4 inline-block text-sm font-bold text-[#e11d48]" href="<%= ctx %>/signout.jsp">Sign out</a>
        </form>
      </section>
    </div>
  </div>
  <span class="hidden rounded-lg border border-[#b7e7c8] bg-[#e8f8ee] bg-[#e7f1ff] bg-[#fff4e5] bg-[#f3e8ff] bg-[#fde8f3] bg-[#e7fbf4] bg-[#fff1e6] bg-[#eefbe8] px-3 py-1 text-xs font-bold text-[#159447]" aria-hidden="true"></span>
  <script src="<%= ctx %>/assets/js/qrcode.js"></script>
  <script src="<%= ctx %>/assets/js/oes-usercode.js"></script>
  <script src="<%= ctx %>/assets/js/oes-academics.js?v=attend1"></script>
  <script src="<%= ctx %>/assets/js/oes-mentoring.js?v=mentor1"></script>
  <jsp:include page="../includes/oes-ng-payments.jsp"/>
  <jsp:include page="../includes/oes-paysuccess.jsp"/>
  <script src="<%= ctx %>/assets/js/oes-institutions.js?v=7"></script>
  <script>
    var sample = <%= sample ? "true" : "false" %>;
    var studentName = "<%= studentName.replace("\\", "\\\\").replace("\"", "\\\"") %>";
    var studentUser = "<%= studentUser.replace("\\", "\\\\").replace("\"", "\\\"") %>";
    var studentEmail = "<%= studentEmail.replace("\\", "\\\\").replace("\"", "\\\"") %>";
    var studentSchool = "<%= studentSchool.replace("\\", "\\\\").replace("\"", "\\\"") %>";
    var className = "<%= className.replace("\\", "\\\\").replace("\"", "\\\"") %>";
    var tasks = [
      ["Mathematics Assignment", "Algebra Practice Questions", "Today", "Due Today"],
      ["English Essay", "Write about Nigerian Culture", "12 Jun", "Due 12 Jun"],
      ["Basic Science Project", "Community Service", "3 Jun", "Submitted"]
    ];
    var lessons = [
      ["08:00", "Mathematics", "JSS 2A", "In Progress", "Mr. James Kelvin"],
      ["10:00", "English", "JSS 2A", "Upcoming", "Mrs. Sarah Johnson"],
      ["12:00", "Basic Science", "JSS 2A", "Upcoming", "Mrs. Fatima Bello"],
      ["14:00", "Civic Education", "JSS 2A", "Upcoming", "Mr. Chinedu Okafor"]
    ];
    var tests = [
      ["Mathematics Test", "Algebra and Equations", "14 Jun 2024", "10:00 AM"],
      ["English Test", "Comprehension", "20 Jun 2024", "10:00 AM"],
      ["Basic Science Test", "Human Body Systems", "25 Jun 2024", "10:00 AM"]
    ];
    var messages = [
      {title:"End of Term Examination Timetable", detail:"Please find the updated timetable for all classes.", date:"9 Jun 2024", view:"communication", unread:true, icon:"📘"},
      {title:"New Learning Resources", detail:"Additional materials have been uploaded.", date:"7 Jun 2024", view:"resources", unread:true, icon:"📗"},
      {title:"School Event", detail:"Inter-house sports next week. Be ready!", date:"5 Jun 2024", view:"classes", unread:true, icon:"📣"}
    ];
    var subjects = [
      ["Mathematics", "#e8f8ee", "📗"], ["English", "#e7f1ff", "📘"], ["Basic Science", "#fff4e5", "🧪"], ["Civic Education", "#fde8f3", "👥"],
      ["Agric Science", "#e8f8ee", "🌿"], ["Computer", "#e7fbf4", "💻"], ["Home Economics", "#fff1e6", "🏠"], ["French", "#f3e8ff", "🌐"]
    ];
    var pickups = [
      ["10 Jun 2024, 2:15 PM", "Mrs. Okafor (Mother)", "Completed"],
      ["7 Jun 2024, 2:10 PM", "Mr. James (Father)", "Completed"],
      ["5 Jun 2024, 2:05 PM", "Auntie Nike", "Completed"],
      ["3 Jun 2024, 2:18 PM", "Mrs. Okafor (Mother)", "Completed"]
    ];
    var pickup = {code: "PK-4821", seconds: 15 * 60, expiresAt: Date.now() + 15 * 60 * 1000};
    var issuedCodes = [];
    var modules = {
      classes: {title:"My Classes", lead:"Full timetable for JSS 2A.", columns:["Time","Subject","Class","Status"], rows:[["08:00","Mathematics","JSS 2A","In Progress"],["10:00","English","JSS 2A","Upcoming"],["12:00","Basic Science","JSS 2A","Upcoming"],["14:00","Civic Education","JSS 2A","Upcoming"],["Next week","Inter-house sports","All","Event"]]},
      lectures: {title:"Lectures", lead:"Approved lessons for your class.", columns:[], rows:[]},
      assignments: {title:"Assignments", lead:"Submit work that is still due.", columns:["Title","Detail","Due","Status"], rows:tasks},
      exams: {title:"Tests & Exams", lead:"Upcoming papers and scores already released.", columns:["Paper","Focus","When","Status"], rows:[["Mathematics Test","Algebra and equations","14 Jun 2024, 10:00 AM","Upcoming"],["English Test","Comprehension","20 Jun 2024, 10:00 AM","Upcoming"],["Basic Science Test","Human body systems","25 Jun 2024, 10:00 AM","Upcoming"],["Mathematics CA","Fractions","10 Jun 2024","Marked 78%"]]},
      results: {title:"Results", lead:"Scores for the selected term.", columns:["Subject","Score","Grade"], rows:[["Mathematics","78%","B"],["English","86%","A"],["Basic Science","84%","A"],["Civic Education","88%","A"],["Overall","84%","A-"]]},
      mentoring: {title:"Personal Subject Mentoring", lead:"Recommendations from how this student's results are perceived.", columns:[], rows:[]},
      resources: {title:"Learning Resources", lead:"Notes, library books, videos and past questions.", columns:["Title","Type","Subject"], rows:[["Algebra practice","Notes","Mathematics"],["Essay guide","Notes","English"],["New General Mathematics","E-Library","Mathematics"],["Fractions lesson","Video Lessons","Mathematics"],["JSS 2 Mathematics 2023","Past Questions","Mathematics"]]},
      live: {title:"Live Classes", lead:"Join the lesson that is in progress.", columns:["Time","Subject","Teacher","Status"], rows:[["08:00","Mathematics","Mr. James Kelvin","In progress"],["10:00","English","Mrs. Sarah Johnson","Upcoming"]]},
      leaderboard: {title:"Leaderboard", lead:"Class positions from results the administrator recorded.", columns:[], rows:[]},
      finance: {title:"Finance", lead:"Pay for access to OES.", columns:[], rows:[]},
      library: {title:"Library", lead:"Books the administrator placed on the shelf for this class.", columns:[], rows:[]},
      attendance: {title:"Attendance", lead:"Each action you take on OES is recorded here as attendance performance.", columns:["When","Action","Performance"], rows:[]},
      communication: {title:"Messages & Notices", lead:"School messages for JSS 2A.", columns:["Subject","Detail","Date"], rows:[["End of Term Examination Timetable","Updated timetable for all classes","9 Jun 2024"],["New Learning Resources","Additional materials uploaded","7 Jun 2024"],["School Event","Inter-house sports next week","5 Jun 2024"]]},
      pickup: {title:"Pickup / QR Code", lead:"Show this code to the gate when you are collected.", columns:["Date & Time","Picked Up By","Status"], rows:pickups},
      subjects: {title:"My Subjects", lead:"Subjects offered this term.", columns:["Subject","Class","Teacher"], rows:[["Mathematics","JSS 2A","Mr. James Kelvin"],["English","JSS 2A","Mrs. Sarah Johnson"],["Basic Science","JSS 2A","Mrs. Fatima Bello"],["Civic Education","JSS 2A","Mr. Chinedu Okafor"],["Agric Science","JSS 2A","Mr. Peter Obi"]]},
      profile: {title:"Profile", lead:"Details for the account you signed in with.", columns:["Item","Detail"], rows:[["Name", studentName],["Username", studentUser],["Role","Student"],["Email", studentEmail],["School", studentSchool],["Class", className]]},
      settings: {title:"Settings", lead:"Session and notices for this student account.", columns:[], rows:[]},
      help: {title:"Help & Support", lead:"How to use the student home.", columns:["Topic","What to do"], rows:[["Submit work","Assignments, then Submit"],["Pickup","Generate a new QR code when your parent arrives"],["Results","Open Results"],["Sign out","Your name, then Sign out"]]}
    };
    if (!sample) Object.keys(modules).forEach(function (key) { if (key !== "profile") modules[key].rows = []; });
    var qrMarkup = "";
    var qrKey = "";
    function tokenText() {
      return "OES|PICKUP|" + pickup.code + "|" + studentName.toUpperCase() + "|" + className + "|" + pickup.expiresAt;
    }
    function qrSvg() {
      var text = tokenText();
      if (text === qrKey) return qrMarkup;
      var qr = qrcode(0, "M");
      qr.addData(text);
      qr.make();
      var n = qr.getModuleCount(), quiet = 2, size = n + quiet * 2, rects = "";
      for (var y = 0; y < n; y++) for (var x = 0; x < n; x++) if (qr.isDark(y, x)) rects += "<rect fill='#17324d' x='" + (x + quiet) + "' y='" + (y + quiet) + "' width='1' height='1'/>";
      qrKey = text;
      qrMarkup = "<svg viewBox='0 0 " + size + " " + size + "' width='104' height='104' shape-rendering='crispEdges' role='img' aria-label='Pickup token " + pickup.code + "'><rect width='" + size + "' height='" + size + "' fill='#fff'/>" + rects + "</svg>";
      return qrMarkup;
    }
    function paintQr() {
      var box = document.getElementById("qrBox");
      if (!box) return;
      box.innerHTML = qrSvg();
      box.setAttribute("data-token", tokenText());
      var m = Math.floor(pickup.seconds / 60), s = pickup.seconds % 60;
      var expiry = pickup.seconds <= 0 ? "This code has expired." : "Expires in " + m + " min" + (s ? " " + s + " sec" : "");
      var label = document.getElementById("qrExpiry");
      if (label) label.textContent = expiry;
      var code = document.getElementById("qrCode");
      if (code) code.textContent = pickup.code;
      var moduleExpiry = document.getElementById("moduleExpiry");
      if (moduleExpiry) moduleExpiry.textContent = expiry;
    }
    var appCtx = "<%= ctx %>";
    function storedList(key) {
      try {
        var parsed = JSON.parse(localStorage.getItem(key) || "null");
        return parsed && parsed.length ? parsed : [];
      } catch (ignore) { return []; }
    }
    function text(value) { return window.oesAcademics ? oesAcademics.esc(value || "") : String(value || ""); }
    function money(value) { return "₦" + Number(value || 0).toLocaleString("en-NG"); }
    function forThisClass(itemClass) {
      var label = String(itemClass || "").trim();
      if (!label || /^all(\b|\s)/i.test(label)) return true;
      return window.oesAcademics && className ? oesAcademics.sameClassScope(className, label) : false;
    }
    function leaderboardRows() {
      var totals = {};
      storedList("oes-results-v1").forEach(function (row) {
        if (!forThisClass(row.cls)) return;
        var name = String(row.student || "").trim();
        if (!name) return;
        if (!totals[name]) totals[name] = {name: name, sum: 0, count: 0};
        totals[name].sum += Number(row.score) || 0;
        totals[name].count += 1;
      });
      return Object.keys(totals).map(function (name) {
        var row = totals[name];
        return {name: row.name, average: Math.round(row.sum / row.count)};
      }).sort(function (a, b) { return b.average - a.average || (a.name < b.name ? -1 : 1); });
    }
    function libraryRows() {
      return storedList("oes-library-v1").filter(function (book) { return forThisClass(book.cls); });
    }
    function boardMarkup(limit) {
      var rows = leaderboardRows();
      if (limit) rows = rows.slice(0, limit);
      if (!rows.length) return "<li class='list-none text-sm text-[#6b7f93]'>The administrator has not published results for your class yet.</li>";
      return rows.map(function (row, index) {
        var you = row.name.toLowerCase() === studentName.trim().toLowerCase();
        return "<li class='" + (you ? "font-extrabold text-[#159447]" : "") + "'><span class='mr-2 text-[#6b7f93]'>" + (index + 1) + ".</span>" + text(row.name) + (you ? " · You" : "") + "<span class='float-right'>" + row.average + "%</span></li>";
      }).join("");
    }
    var accessPaid = <%= accessPaid ? "true" : "false" %>;
    var accessMonths = 12;
    var accessGateway = "paystack";
    var accessPrices = {1: 3000, 3: 9000, 6: 15000, 12: 30000};
    function accessMoney(amount) { return "₦" + Number(amount || 0).toLocaleString("en-NG"); }
    function paintAccess() {
      var amount = accessPrices[accessMonths] || accessPrices[12];
      var period = accessMonths === 12 ? "/year" : accessMonths === 1 ? "/month" : "/" + accessMonths + " months";
      var state = document.getElementById("homeAccessState");
      var price = document.getElementById("homeAccessPrice");
      if (state) state.textContent = accessPaid ? "Access is active. Pay again when it expires." : "Pay for access to OES.";
      if (price) price.textContent = accessMoney(amount) + " " + period;
      var priceEl = document.getElementById("accessPrice");
      var periodEl = document.getElementById("accessPeriod");
      if (priceEl) priceEl.textContent = accessMoney(amount);
      if (periodEl) periodEl.textContent = period;
      var periods = document.querySelectorAll(".access-period");
      for (var i = 0; i < periods.length; i++) {
        var on = String(accessMonths) === periods[i].getAttribute("data-access-months");
        periods[i].className = "access-period h-9 rounded-full px-3 text-sm font-bold " + (on ? "bg-[#159447] text-white" : "border border-[#e6eef5]");
      }
      var gates = document.querySelectorAll(".access-gateway");
      for (var g = 0; g < gates.length; g++) {
        var chosen = gates[g].getAttribute("data-access-gateway") === accessGateway;
        gates[g].className = "access-gateway h-9 rounded-full px-4 text-sm font-bold " + (chosen ? "bg-[#159447] text-white" : "border border-[#e6eef5]");
      }
    }
    function libraryMarkup() {
      var rows = libraryRows();
      if (!rows.length) return "<li class='text-sm text-[#6b7f93]'>The administrator has not placed a book on the shelf for your class yet.</li>";
      return rows.map(function (book, index) {
        return "<li class='flex items-center justify-between gap-2'><span><b>" + text(book.title) + "</b><span class='block text-xs text-[#6b7f93]'>" + text(book.subject) + " · " + text(book.cls) + "</span></span><button class='h-8 rounded-lg bg-[#159447] px-3 text-xs font-bold text-white' type='button' data-read-book='" + index + "'>Read</button></li>";
      }).join("");
    }
    function openBook(index) {
      var book = libraryRows()[index];
      if (!book) return;
      recordAction("Read a library book", book.title);
      if (book.pdf) { window.open(appCtx + "/book-feed?pdf=" + encodeURIComponent(book.pdf), "_blank", "noopener"); return; }
      if (book.link) { window.open(book.link, "_blank", "noopener"); return; }
      window.open(appCtx + "/book-feed?find=" + encodeURIComponent(book.title), "_blank", "noopener");
    }
    function paintHome() {
      var pack = window.oesAcademics ? oesAcademics.forStudent(className, studentName) : {lectures: [], assignments: [], tests: []};
      var mine = window.oesAcademics ? oesAcademics.lessonsForClass(className) : [];
      function text(value) { return window.oesAcademics ? oesAcademics.esc(value || "") : String(value || ""); }
      var schedule = document.getElementById("scheduleList");
      if (schedule) schedule.innerHTML = mine.length ? mine.map(function (item) {
        var tone = item.status === "Ongoing" ? "bg-[#e7f1ff] text-[#2563eb]" : "bg-[#f4f7fb] text-[#52667b]";
        return "<li><button class='flex w-full items-center justify-between gap-2 rounded-xl px-1 py-1 text-left hover:bg-[#f7f9fc]' type='button' data-jump='live'><span><b>" + text(item.time) + "</b> " + text(item.title) + " <span class='text-[#6b7f93]'>" + text(item.teacher) + "</span></span><span class='rounded-full px-2 py-0.5 text-xs font-bold " + tone + "'>" + (item.status === "Ongoing" ? "In progress" : "Upcoming") + "</span></button></li>";
      }).join("") : "<li class='text-sm text-[#6b7f93]'>No lesson for your class yet.</li>";
      var lectures = document.getElementById("homeLectures");
      if (lectures) lectures.innerHTML = pack.lectures.length ? pack.lectures.map(function (item) {
        return "<li><button class='w-full rounded-xl px-1 py-1 text-left hover:bg-[#f7f9fc]' type='button' data-jump='lectures'><b>" + text(item.title) + "</b><span class='block text-xs text-[#6b7f93]'>" + text(item.subject) + " · " + text(item.cls) + "</span></button></li>";
      }).join("") : "<li class='text-sm text-[#6b7f93]'>No lecture for your class yet.</li>";
      var list = document.getElementById("homeTasks");
      if (list) list.innerHTML = pack.assignments.length ? pack.assignments.map(function (item) {
        var sent = item.submissions && item.submissions[studentName];
        return "<li class='flex items-center justify-between gap-2 rounded-xl px-1 py-1'><span><b>" + text(item.title) + "</b><span class='block text-xs text-[#6b7f93]'>" + text(item.subject) + (item.due ? " · " + text(item.due) : "") + "</span></span><span class='text-xs font-bold " + (sent ? "text-[#159447]" : "text-[#e11d48]") + "'>" + (sent ? "Submitted" : "Due") + "</span></li>";
      }).join("") : "<li class='text-sm text-[#6b7f93]'>No assignment for your class yet.</li>";
      var testsBox = document.getElementById("testList");
      if (testsBox) testsBox.innerHTML = pack.tests.length ? pack.tests.map(function (item) {
        return "<li><button class='w-full rounded-xl px-1 py-1 text-left hover:bg-[#f7f9fc]' type='button' data-jump='exams'><b>" + text(item.title) + "</b><span class='block text-xs text-[#6b7f93]'>" + text(item.subject) + (item.when ? " · " + text(item.when) : "") + "</span></button></li>";
      }).join("") : "<li class='text-sm text-[#6b7f93]'>No test for your class yet.</li>";
      var board = document.getElementById("homeBoard");
      if (board) board.innerHTML = boardMarkup(5);
      var lessonStat = document.getElementById("statLessons");
      if (lessonStat) lessonStat.textContent = String(mine.length);
      var lessonDelta = document.getElementById("statLessonDelta");
      if (lessonDelta) {
        var liveNow = mine.filter(function (item) { return item.status === "Ongoing"; }).length;
        lessonDelta.textContent = liveNow ? "↑ " + liveNow + " in progress" : "↑ For your class";
      }
      var taskStat = document.getElementById("statTasks");
      var due = pack.assignments.filter(function (item) { return !(item.submissions && item.submissions[studentName]); }).length;
      if (taskStat) taskStat.textContent = String(pack.assignments.length);
      var taskDelta = document.getElementById("statTaskDelta");
      if (taskDelta) taskDelta.textContent = due ? "↑ " + due + " still due" : "↑ Submitted";
      var testStat = document.getElementById("statTests");
      var waiting = pack.tests.filter(function (item) {
        return !((item.attempts || []).some(function (attempt) { return attempt.student === studentName; }));
      }).length;
      if (testStat) testStat.textContent = String(pack.tests.length);
      var testDelta = document.getElementById("statTestDelta");
      if (testDelta) testDelta.textContent = waiting ? "↑ " + waiting + " ready to take" : "↑ Taken";
      var acts = performanceRows();
      var attendStat = document.getElementById("statAttend");
      var attendRate = acts.length ? Math.round(acts.filter(function (item) { return item.status !== "Absent"; }).length / acts.length * 100) : 0;
      if (attendStat) attendStat.textContent = attendRate + "%";
      var attendDelta = document.getElementById("statAttendDelta");
      if (attendDelta) attendDelta.textContent = acts.length ? "↑ " + acts.length + " this term" : "↑ Recorded as you work";
      paintAccess();
      var mentor = document.getElementById("homeMentor");
      if (mentor && window.oesMentoring) mentor.textContent = oesMentoring.summary(studentName, className);
      var shelf = document.getElementById("homeLibrary");
      if (shelf) shelf.innerHTML = libraryMarkup();
    }
    function recordAction(action, detail) {
      if (!window.oesAcademics || !oesAcademics.logPerformance || !studentName) return;
      oesAcademics.logPerformance({student: studentName, cls: className, action: action, detail: detail || ""});
    }
    function performanceRows() {
      if (!window.oesAcademics) return [];
      return oesAcademics.forStudent(className, studentName).attendance.filter(function (item) {
        return item.kind === "performance";
      });
    }
    function paintPerf() {
      var last = document.getElementById("perfRange") && document.getElementById("perfRange").value === "Last Term";
      var values = last
        ? {perfAvg:"78%", perfPos:"5th", perfGrade:"B", perfAttend:"90%", perfDelta:"↑ +2%", perfScore:"78%", perfDeltaTerm:"↑ +2% last term"}
        : {perfAvg:"84%", perfPos:"3rd", perfGrade:"A-", perfAttend:"92%", perfDelta:"↑ +6%", perfScore:"84%", perfDeltaTerm:"↑ +6% this term"};
      Object.keys(values).forEach(function (id) {
        var el = document.getElementById(id);
        if (el) el.textContent = values[id];
      });
    }
    var actionViews = {lectures:"Opened lectures", assignments:"Opened assignments", exams:"Opened tests", results:"Opened results", mentoring:"Opened mentoring", live:"Opened live classes", library:"Opened library", leaderboard:"Opened leaderboard", finance:"Opened finance", profile:"Opened profile", attendance:"Opened attendance", subjects:"Opened subjects", resources:"Opened resources", settings:"Opened settings"};
    function showView(name) {
      if (name !== "dashboard" && !modules[name]) name = "dashboard";
      if (actionViews[name]) recordAction(actionViews[name], className);
      document.getElementById("view-home").classList.toggle("hidden", name !== "dashboard");
      document.getElementById("view-module").classList.toggle("hidden", name === "dashboard");
      var accountCards = document.getElementById("accountCards");
      if (accountCards) accountCards.classList.toggle("hidden", name !== "profile");
      var links = document.querySelectorAll("#sideNav .nav-link");
      for (var i = 0; i < links.length; i++) {
        var on = links[i].getAttribute("data-view") === name;
        links[i].classList.toggle("bg-[#1f9d55]", on);
        links[i].classList.toggle("text-white", on);
        links[i].classList.toggle("hover:bg-white/10", !on);
      }
      if (location.hash !== "#" + name) history.replaceState(null, "", "#" + name);
      if (name === "dashboard") { paintHome(); return; }
      var module = modules[name];
      if (window.oesAcademics && name === "exams") {
        module.lead = className ? "Tests prepared for " + className + "." : "Your class is not set on this account yet.";
        module.rows = oesAcademics.forStudent(className, studentName).tests.map(function (item) {
          var mine = (item.attempts || []).filter(function (attempt) { return attempt.student === studentName; })[0];
          return [oesAcademics.esc(item.title), oesAcademics.esc(item.subject), oesAcademics.esc(item.when), mine ? "Taken " + mine.score + "%" : "Ready", item.id];
        });
      }
      if (sample && window.oesAcademics) {
        var pack = oesAcademics.forStudent(className, studentName);
        if (name === "assignments") module.rows = pack.assignments.map(function (item) {
          var state = item.submissions && item.submissions[studentName] ? "Submitted" : "Due";
          return [oesAcademics.esc(item.title), oesAcademics.esc(item.subject), oesAcademics.esc(item.due), state, item.id];
        }).concat(tasks);
      }
      if (name === "attendance") {
        var acts = performanceRows();
        var present = acts.filter(function (item) { return item.status !== "Absent"; }).length;
        var rate = acts.length ? Math.round(present / acts.length * 100) : 0;
        module.lead = acts.length ? rate + "% attendance performance from " + acts.length + (acts.length === 1 ? " action" : " actions") + " on OES." : "Each action you take on OES is recorded here as attendance performance.";
        module.columns = ["When", "Action", "Performance"];
        module.rows = acts.map(function (item) {
          return [oesAcademics.esc(item.when || "Today"), oesAcademics.esc(item.note || item.action || "Activity"), oesAcademics.esc(item.status || "Present")];
        });
        document.getElementById("moduleLead").textContent = module.lead;
      }
      document.getElementById("moduleCrumb").innerHTML = "Dashboard <span class='px-1'>›</span> <span class='font-semibold text-[#17324d]'>" + module.title + "</span>";
      document.getElementById("moduleTitle").textContent = module.title;
      document.getElementById("moduleLead").textContent = module.lead;
      document.getElementById("moduleTableCard").classList.toggle("hidden", name === "lectures" || name === "live" || name === "leaderboard" || name === "finance" || name === "library" || name === "mentoring" || !module.columns.length);
      var mentoringBoard = document.getElementById("mentoringBoard");
      if (mentoringBoard) {
        mentoringBoard.classList.toggle("hidden", name !== "mentoring");
        if (name === "mentoring" && window.oesMentoring) {
          module.lead = oesMentoring.lead(studentName, className);
          document.getElementById("moduleLead").textContent = module.lead;
          oesMentoring.render(mentoringBoard, studentName, className);
        }
      }
      var schoolBoard = document.getElementById("schoolBoard");
      if (schoolBoard) {
        var schoolPage = name === "leaderboard" || name === "library";
        schoolBoard.classList.toggle("hidden", !schoolPage);
        if (name === "leaderboard") schoolBoard.innerHTML = "<ol class='m-0 list-none space-y-2 rounded-2xl border border-[#edf2f7] bg-white p-4 text-sm shadow-sm'>" + boardMarkup() + "</ol>";
        if (name === "library") schoolBoard.innerHTML = "<ul class='m-0 list-none space-y-3 rounded-2xl border border-[#edf2f7] bg-white p-4 text-sm shadow-sm'>" + libraryMarkup() + "</ul>";
      }
      var accessPay = document.getElementById("accessPay");
      if (accessPay) accessPay.classList.toggle("hidden", name !== "finance");
      var classOverview = document.getElementById("classOverview");
      if (classOverview) {
        classOverview.classList.toggle("hidden", name !== "live");
        if (name === "live" && window.oesAcademics) {
          module.lead = className ? "All lessons and lectures for " + className + " and that class level." : "Your class is not set on this account yet.";
          var mine = oesAcademics.lessonsForClass(className);
          module.rows = mine.map(function (item) { return [item.time, item.subject, item.teacher, item.status === "Ongoing" ? "In progress" : "Upcoming"]; });
          oesAcademics.renderClassOverview(classOverview, className);
          document.getElementById("moduleLead").textContent = module.lead;
        }
      }
      var lectureBoard = document.getElementById("lectureBoard");
      if (lectureBoard) {
        lectureBoard.classList.toggle("hidden", name !== "lectures");
        if (name === "lectures" && window.oesAcademics) oesAcademics.renderCourses(lectureBoard, className, studentName);
      }
      document.getElementById("settingsForm").classList.toggle("hidden", name !== "settings");
      document.getElementById("moduleHead").innerHTML = "<tr>" + module.columns.map(function (column) { return "<th class='px-3 py-3'>" + column + "</th>"; }).join("") + (name === "assignments" || name === "exams" ? "<th class='px-3 py-3'>Action</th>" : "") + "</tr>";
      document.getElementById("moduleBody").innerHTML = module.rows.map(function (row, index) {
        var shown = row.slice(0, 4);
        var cells = shown.map(function (cell) { return "<td class='break-words px-3 py-3'>" + cell + "</td>"; }).join("");
        if (name === "assignments") {
          if (row[4]) cells += "<td class='px-3 py-3'>" + (row[3] === "Submitted" ? "<span class='text-xs font-bold text-[#159447]'>Sent</span>" : "<button class='rounded-lg bg-[#159447] px-3 py-1 text-xs font-bold text-white' type='button' data-ac-work='" + row[4] + "'>Submit</button>") + "</td>";
          else cells += "<td class='px-3 py-3'>" + (row[3] === "Submitted" ? "<span class='text-xs font-bold text-[#159447]'>Sent</span>" : "<button class='rounded-lg border border-[#b7e7c8] px-3 py-1 text-xs font-bold text-[#159447]' type='button' data-submit='" + index + "'>Submit</button>") + "</td>";
        }
        if (name === "exams" && row[4]) cells += "<td class='px-3 py-3'>" + (String(row[3]).indexOf("Taken") === 0 ? "<span class='text-xs font-bold text-[#159447]'>Done</span>" : "<button class='rounded-lg bg-[#159447] px-3 py-1 text-xs font-bold text-white' type='button' data-ac-test='" + row[4] + "'>Take test</button>") + "</td>";
        return "<tr class='cursor-pointer border-t border-[#eef2f6] hover:bg-[#f7f9fc]' data-row='" + index + "'>" + cells + "</tr>";
      }).join("") || "<tr><td class='px-3 py-4 text-[#6b7f93]'>No records yet.</td></tr>";
      var detail = document.getElementById("moduleDetail");
      detail.classList.add("hidden");
      if (name === "pickup") { detail.classList.remove("hidden"); detail.innerHTML = "<div class='flex items-center gap-3'><div data-token='" + tokenText() + "'>" + qrSvg() + "</div><div><b>" + pickup.code + "</b><p class='m-0 text-[#6b7f93]' id='moduleExpiry'></p><button id='generateQrModule' class='mt-2 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white' type='button'>Generate New Pickup QR</button><button id='pickupReport' class='mt-2 ml-2 h-10 rounded-xl border border-[#b7e7c8] px-4 text-sm font-bold text-[#159447]' type='button'>Download report</button></div></div><p class='mt-3 text-sm text-[#6b7f93]'>Every pickup code created for this account is attached to the report.</p>" + oesUserCode.cards(issuedCodes); document.getElementById("moduleExpiry").textContent = document.getElementById("qrExpiry") ? document.getElementById("qrExpiry").textContent : ""; }
      if (name === "profile" && window.oesAcademics) {
        detail.classList.remove("hidden");
        detail.innerHTML = oesAcademics.profileHtml(className, studentName);
      }
    }
    function closest(event, selector) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      return el && el.closest ? el.closest(selector) : null;
    }
    function rememberCode() {
      if (!sample) return;
      oesUserCode.remember(issuedCodes, pickup.code, studentName, "Pickup", tokenText());
    }
    function newCode() {
      pickup.code = "PK-" + Math.floor(1000 + Math.random() * 9000);
      pickup.seconds = 15 * 60;
      pickup.expiresAt = Date.now() + pickup.seconds * 1000;
      pickups.unshift(["Now", "New code " + pickup.code, "Pending"]);
      modules.pickup.rows = pickups;
      rememberCode();
      paintQr();
      paintHome();
    }
    document.querySelector("aside a[href='#dashboard']").addEventListener("click", function (event) {
      event.preventDefault();
      showView("dashboard");
    });
    window.addEventListener("hashchange", function () {
      showView((location.hash || "#dashboard").replace("#", "") || "dashboard");
    });
    document.getElementById("sideNav").addEventListener("click", function (event) {
      var link = closest(event, "[data-view]");
      if (!link) return;
      event.preventDefault();
      showView(link.getAttribute("data-view"));
    });
    function openDetail(view, text) {
      showView(view);
      var detail = document.getElementById("moduleDetail");
      detail.classList.remove("hidden");
      detail.innerHTML = text;
    }
    document.body.addEventListener("click", function (event) {
      var joined = closest(event, "[data-join-lesson]");
      if (joined) { recordAction("Joined live class", joined.getAttribute("data-join-lesson")); return; }
      var readBook = closest(event, "[data-read-book]");
      if (readBook) { openBook(parseInt(readBook.getAttribute("data-read-book"), 10)); return; }
      var work = closest(event, "[data-ac-work]");
      if (work) {
        var workId = work.getAttribute("data-ac-work");
        var workItem = oesAcademics.forStudent(className, studentName).assignments.filter(function (item) { return item.id === workId; })[0];
        oesAcademics.submitWork(workId, studentName);
        recordAction("Submitted assignment", workItem ? workItem.title : "");
        showView("assignments");
        return;
      }
      var test = closest(event, "[data-ac-test]");
      if (test) {
        var paper = oesAcademics.forStudent(className, studentName).tests.filter(function (item) { return item.id === test.getAttribute("data-ac-test"); })[0];
        recordAction("Started test", paper ? paper.title : "");
        showView("exams");
        var detail = document.getElementById("moduleDetail");
        detail.classList.remove("hidden");
        detail.innerHTML = oesAcademics.paperHtml(paper);
        return;
      }
      var submitPaper = closest(event, "[data-ac-submit-paper]");
      if (submitPaper) {
        var paperId = submitPaper.getAttribute("data-ac-submit-paper");
        var sitting = oesAcademics.forStudent(className, studentName).tests.filter(function (item) { return item.id === paperId; })[0];
        var answers = sitting && sitting.questions ? sitting.questions.map(function (question, index) {
          var picked = document.querySelector("input[name='q" + index + "']:checked");
          return picked ? picked.value : "";
        }) : [];
        if (!answers.length || answers.some(function (answer) { return !answer; })) {
          var warn = document.getElementById("paperWarn");
          if (warn) { warn.textContent = "Answer every question before you submit."; warn.classList.remove("hidden"); }
          return;
        }
        var mark = oesAcademics.scoreTest(paperId, studentName, answers);
        recordAction("Submitted test", (sitting ? sitting.title + " · " : "") + mark + "%");
        showView("exams");
        var done = document.getElementById("moduleDetail");
        done.classList.remove("hidden");
        done.innerHTML = "<h3 class='m-0 font-extrabold'>Test submitted</h3><p class='mt-2 text-sm text-[#159447]'>Your score is " + mark + "%. The school administrator can see it.</p>";
        return;
      }
      var submit = closest(event, "[data-submit]");
      if (submit && !closest(event, "#moduleBody")) {
        var done = tasks[parseInt(submit.getAttribute("data-submit"), 10)];
        done[3] = "Submitted";
        recordAction("Submitted assignment", done[0]);
        openDetail("assignments", "<h3 class='m-0 text-base font-extrabold'>" + done[0] + "</h3><p class='mt-2 font-semibold text-[#159447]'>Submitted.</p>");
        return;
      }
      var lesson = closest(event, "[data-lesson]");
      if (lesson) {
        var row = lessons[parseInt(lesson.getAttribute("data-lesson"), 10)];
        recordAction(row[3] === "In Progress" ? "Joined live class" : "Opened lesson", row[1]);
        openDetail(row[3] === "In Progress" ? "live" : "classes", "<h3 class='m-0 text-base font-extrabold'>" + row[1] + "</h3><p class='mt-1 text-[#6b7f93]'>" + row[0] + " · " + row[2] + " · " + row[4] + " · " + row[3] + "</p>" + (row[3] === "In Progress" ? "<p class='mt-3'>This lesson is open. Stay on Live Classes until 10:00.</p>" : "<p class='mt-3'>This lesson is later today.</p>"));
        return;
      }
      var task = closest(event, "[data-task]");
      if (task) {
        var index = parseInt(task.getAttribute("data-task"), 10);
        var item = tasks[index];
        openDetail("assignments", "<h3 class='m-0 text-base font-extrabold'>" + item[0] + "</h3><p class='mt-1 text-[#6b7f93]'>" + item[1] + " · " + item[3] + "</p>" + (item[3] === "Submitted" ? "<p class='mt-3 font-semibold text-[#159447]'>Already submitted.</p>" : "<button class='mt-3 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white' type='button' data-submit='" + index + "'>Submit</button>"));
        return;
      }
      var test = closest(event, "[data-test]");
      if (test) {
        var paper = tests[parseInt(test.getAttribute("data-test"), 10)];
        openDetail("exams", "<h3 class='m-0 text-base font-extrabold'>" + paper[0] + "</h3><p class='mt-1 text-[#6b7f93]'>" + paper[1] + "</p><p class='mt-3'>" + paper[2] + " at " + paper[3] + ", JSS 2A.</p>");
        return;
      }
      var note = closest(event, "[data-message]");
      if (note) {
        var msg = messages[parseInt(note.getAttribute("data-message"), 10)];
        msg.unread = false;
        openDetail(msg.view, "<h3 class='m-0 text-base font-extrabold'>" + msg.title + "</h3><p class='mt-1 text-[#6b7f93]'>" + msg.date + "</p><p class='mt-3'>" + msg.detail + "</p>");
        return;
      }
      var ride = closest(event, "[data-pickup]");
      if (ride) {
        var stop = pickups[parseInt(ride.getAttribute("data-pickup"), 10)];
        openDetail("pickup", "<h3 class='m-0 text-base font-extrabold'>" + stop[2] + "</h3><p class='mt-1 text-[#6b7f93]'>" + stop[0] + " · " + stop[1] + "</p>");
        return;
      }
      var rowLink = closest(event, "[data-row]");
      if (rowLink && !closest(event, "[data-submit]")) {
        var viewName = (location.hash || "#dashboard").replace("#", "") || "dashboard";
        var record = modules[viewName] && modules[viewName].rows[parseInt(rowLink.getAttribute("data-row"), 10)];
        if (record) {
          if (viewName !== "attendance") recordAction("Opened " + viewName.replace(/s$/, ""), record[0]);
          var detailRow = document.getElementById("moduleDetail");
          detailRow.classList.remove("hidden");
          detailRow.innerHTML = "<h3 class='m-0 text-base font-extrabold'>" + record[0] + "</h3><p class='mt-1 text-[#6b7f93]'>" + record.slice(1).join(" · ") + "</p>";
          if (viewName === "live") detailRow.innerHTML += "<p class='mt-3 font-semibold text-[#159447]'>" + (String(record[3]).indexOf("progress") >= 0 ? "This live class is open." : "This class has not started.") + "</p>";
          if (viewName === "resources") detailRow.innerHTML += "<p class='mt-3'>Opened " + record[1] + " for " + record[2] + ".</p>";
          if (viewName === "results") detailRow.innerHTML += "<p class='mt-3'>Score " + record[1] + ", grade " + record[2] + ".</p>";
          if (viewName === "attendance") detailRow.innerHTML += "<p class='mt-3'>Attendance for this day is " + record[1] + ".</p>";
        }
        return;
      }
      var jump = closest(event, "[data-jump]");
      if (jump) { showView(jump.getAttribute("data-jump")); return; }
      var subject = closest(event, "[data-subject]");
      if (subject) {
        showView("subjects");
        var detail = document.getElementById("moduleDetail");
        detail.classList.remove("hidden");
        detail.textContent = subject.getAttribute("data-subject") + " is one of your JSS 2A subjects this term.";
        return;
      }
      var resource = closest(event, "[data-resource]");
      if (resource) {
        showView("resources");
        var box = document.getElementById("moduleDetail");
        box.classList.remove("hidden");
        box.textContent = "Showing " + resource.getAttribute("data-resource") + " for JSS 2A.";
      }
      var more = closest(event, "#generateQrModule");
      if (more) { newCode(); showView("pickup"); }
    });
    document.getElementById("moduleBody").addEventListener("click", function (event) {
      var button = closest(event, "[data-submit]");
      if (!button) return;
      var done = tasks[parseInt(button.getAttribute("data-submit"), 10)];
      done[3] = "Submitted";
      recordAction("Submitted assignment", done[0]);
      var detail = document.getElementById("moduleDetail");
      showView("assignments");
      detail.classList.remove("hidden");
      detail.textContent = done[0] + " has been submitted.";
    });
    var gen = document.getElementById("generateQr");
    if (gen) gen.addEventListener("click", function () { newCode(); showView("pickup"); });
    var how = document.getElementById("howQr");
    if (how) how.addEventListener("click", function () { document.getElementById("qrHelp").classList.toggle("hidden"); });
    var range = document.getElementById("perfRange");
    if (range) range.addEventListener("change", paintPerf);
    document.getElementById("schoolBtn").addEventListener("click", function (event) {
      event.preventDefault();
    });
    document.getElementById("settingsForm").addEventListener("submit", function (event) {
      event.preventDefault();
      var value = document.getElementById("setSession").value;
      var label = document.getElementById("sessionLabel");
      if (label) label.textContent = value;
      var note = document.getElementById("settingsNote");
      note.textContent = "Saved session " + value + ".";
      note.classList.remove("hidden");
      recordAction("Saved settings", value);
      recordAction("Saved settings", value);
    });
    var notices = [];
    var noticeRead = {};
    function paintNotices() {
      var left = notices.length - Object.keys(noticeRead).length;
      document.getElementById("noticeDot").classList.toggle("hidden", left === 0);
      document.getElementById("noticeList").innerHTML = notices.map(function (item, index) {
        return "<li><button class='flex w-full items-start gap-3 px-4 py-3 text-left hover:bg-[#f7f9fc]' type='button' data-notice='" + index + "'><span class='mt-1.5 h-2 w-2 shrink-0 rounded-full " + (noticeRead[index] ? "" : "bg-red-500") + "'></span><span><strong class='block text-sm'>" + item.title + "</strong><span class='block text-xs text-[#6b7f93]'>" + item.detail + "</span></span></button></li>";
      }).join("") || "<li class='px-4 py-3 text-sm text-[#6b7f93]'>No notifications.</li>";
    }
    document.getElementById("noticeBtn").addEventListener("click", function (event) {
      event.stopPropagation();
      document.getElementById("noticePanel").classList.toggle("hidden");
      document.getElementById("accountMenu").classList.add("hidden");
    });
    document.getElementById("noticeRead").addEventListener("click", function (event) {
      event.stopPropagation();
      notices.forEach(function (_, i) { noticeRead[i] = true; });
      paintNotices();
    });
    document.getElementById("noticeList").addEventListener("click", function (event) {
      var button = closest(event, "[data-notice]");
      if (!button) return;
      noticeRead[button.getAttribute("data-notice")] = true;
      paintNotices();
      document.getElementById("noticePanel").classList.add("hidden");
      showView(notices[parseInt(button.getAttribute("data-notice"), 10)].view);
    });
    document.getElementById("accountBtn").addEventListener("click", function (event) {
      event.stopPropagation();
      document.getElementById("accountMenu").classList.toggle("hidden");
      document.getElementById("noticePanel").classList.add("hidden");
    });
    document.addEventListener("click", function (event) {
      if (!document.getElementById("noticeWrap").contains(event.target)) document.getElementById("noticePanel").classList.add("hidden");
      if (!document.getElementById("accountWrap").contains(event.target)) document.getElementById("accountMenu").classList.add("hidden");
      if (!document.getElementById("schoolBtn").contains(event.target) && !document.getElementById("schoolMenu").contains(event.target)) document.getElementById("schoolMenu").classList.add("hidden");
      if (!closest(event, "label")) document.getElementById("searchResults").classList.add("hidden");
    });
    var catalog = [];
    Object.keys(modules).forEach(function (key) { modules[key].rows.forEach(function (row) { catalog.push({label: row.join(" · "), view: key}); }); });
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
    if (sample) {
      rememberCode();
      setInterval(function () { if (pickup.seconds > 0) pickup.seconds--; paintQr(); }, 1000);
    }
    document.body.addEventListener("click", function (event) {
      if (!closest(event, "#pickupReport")) return;
      oesUserCode.download("student-pickup-report.html", oesUserCode.file("Student pickup report", [studentName + " · " + className], issuedCodes));
    });
    var studentPhotoUrl = "";
    var defaultPhoto = sample ? "<%= ctx %>/images/oes/david.png" : "";
    var photoKey = "oes-student-photo:" + studentUser;
    function paintStudentPhoto() {
      var url = studentPhotoUrl || defaultPhoto;
      var photos = document.querySelectorAll("[data-student-photo]");
      var marks = document.querySelectorAll("[data-student-initials]");
      if (!url) {
        for (var i = 0; i < photos.length; i++) photos[i].classList.add("hidden");
        for (var j = 0; j < marks.length; j++) marks[j].classList.remove("hidden");
        return;
      }
      for (var i = 0; i < photos.length; i++) {
        photos[i].src = url;
        photos[i].classList.remove("hidden");
      }
      for (var k = 0; k < marks.length; k++) marks[k].classList.add("hidden");
    }
    var photoInput = document.getElementById("photoInput");
    if (photoInput) photoInput.addEventListener("change", function () {
      var file = photoInput.files && photoInput.files[0];
      var note = document.getElementById("photoNote");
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
          studentPhotoUrl = canvas.toDataURL("image/jpeg", 0.85);
          try { localStorage.setItem(photoKey, studentPhotoUrl); } catch (ignore) {}
          paintStudentPhoto();
          recordAction("Changed profile picture", "");
          if (note) { note.textContent = "Picture updated."; note.classList.remove("hidden"); }
        };
        image.src = reader.result;
      };
      reader.readAsDataURL(file);
    });
    try { studentPhotoUrl = localStorage.getItem(photoKey) || ""; } catch (ignore) {}
    paintStudentPhoto();
    document.body.addEventListener("click", function (event) {
      var period = closest(event, "[data-access-months]");
      if (period) { accessMonths = parseInt(period.getAttribute("data-access-months"), 10) || 12; paintAccess(); return; }
      var gateway = closest(event, "[data-access-gateway]");
      if (gateway) { accessGateway = gateway.getAttribute("data-access-gateway"); paintAccess(); }
    });
    var accessButton = document.getElementById("accessPayNow");
    if (accessButton) accessButton.addEventListener("click", function () {
      var note = document.getElementById("accessNote");
      var terms = document.getElementById("accessTerms");
      if (!terms || !terms.checked) {
        if (note) { note.textContent = "Agree to the payment terms before you pay."; note.classList.remove("hidden"); }
        return;
      }
      if (typeof oesStartNgPayment !== "function" || typeof oesPostPaymentSave !== "function") {
        if (note) { note.textContent = "Payment is not available on this page yet."; note.classList.remove("hidden"); }
        return;
      }
      if (note) note.classList.add("hidden");
      var amount = accessPrices[accessMonths] || accessPrices[12];
      var periodLabel = accessMonths === 12 ? "1 Year" : accessMonths === 1 ? "1 Month" : accessMonths + " Months";
      oesStartNgPayment({
        gateway: accessGateway,
        payMethod: "card",
        amount: amount,
        email: studentEmail,
        plan: "family",
        planLabel: "OES access",
        customerName: studentName,
        description: "OES access · " + periodLabel,
        onPaid: function (reference, gatewayName) {
          oesPostPaymentSave({
            plan: "family",
            months: accessMonths,
            reference: reference,
            email: studentEmail,
            module: "OES access",
            school: studentSchool,
            gateway: gatewayName,
            amountLabel: accessMoney(amount),
            method: (typeof oesGatewayLabel === "function" ? oesGatewayLabel(gatewayName) : gatewayName),
            role: "student"
          }, function (err, saved, pin) {
            if (err || !pin) {
              if (note) { note.textContent = "Payment was received, but the account was not activated."; note.classList.remove("hidden"); }
              return;
            }
            accessPaid = true;
            recordAction("Paid for OES access", periodLabel);
            var active = document.getElementById("accessActive");
            if (active) {
              active.textContent = "Your access to OES is active. Pay again when it expires.";
              active.classList.remove("hidden");
            }
            paintAccess();
            if (typeof showOesPaymentSuccess === "function") {
              showOesPaymentSuccess({
                school: studentSchool,
                module: "OES access",
                period: periodLabel,
                amount: (saved && saved.amount) || accessMoney(amount),
                method: (saved && saved.method) || gatewayName,
                reference: reference,
                when: (saved && saved.when) || "",
                pin: pin,
                role: "student",
                status: (saved && saved.status) || "Activated",
                home: "/new/studenthome.jsp",
                email: studentEmail,
                emailSent: saved && saved.emailSent,
                expiresMs: saved ? saved.expiresMs : 0,
                validUntil: saved && saved.expiresMs && typeof oesPayStamp === "function" ? oesPayStamp(new Date(saved.expiresMs)) : ""
              });
            }
          });
        }
      });
    });
    try {
      if (studentUser && !sessionStorage.getItem("oes-attend-visit:" + studentUser)) {
        sessionStorage.setItem("oes-attend-visit:" + studentUser, "1");
        recordAction("Signed in", className);
      }
    } catch (ignore) {}
    try {
      if (studentUser && !sessionStorage.getItem("oes-attend-visit:" + studentUser)) {
        sessionStorage.setItem("oes-attend-visit:" + studentUser, "1");
        recordAction("Signed in", className);
      }
    } catch (ignore) {}
    paintNotices();
    paintHome();
    showView((location.hash || "#dashboard").replace("#", "") || "dashboard");
  </script>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>
</html>
