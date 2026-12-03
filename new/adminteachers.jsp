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
  if ("1".equals(String.valueOf(session.getAttribute("oesLocalStudent")))) {
    response.sendRedirect(ctx + "/new/studenthome.jsp");
    return;
  }
  boolean teacherSuper = "1".equals(String.valueOf(session.getAttribute("oesSuper")));
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Teachers | Greenfield International School</title>
  <jsp:include page="../includes/oes-tailwind.jsp"/>
</head>
<body class="m-0 bg-[#f4f7fb] font-sans text-[#17324d] antialiased" data-signed="<%= "1".equals(String.valueOf(session.getAttribute("oesSignedUpAdmin"))) ? "1" : "0" %>" data-full="<%= userP.getFullName() == null ? "" : userP.getFullName().replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;") %>" data-user="<%= userP.getUsername() == null ? "" : userP.getUsername().replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;") %>" data-school="<%= userP.getParentName() == null ? "" : userP.getParentName().replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;") %>" data-super="<%= teacherSuper ? "1" : "0" %>" data-role="<%= teacherSuper ? "superadmin" : "administrator" %>">
  <div class="min-h-screen lg:grid lg:grid-cols-[248px_1fr]">
    <aside id="side" class="sticky top-0 hidden h-screen flex-col overflow-y-auto bg-[#0c3b2c] px-3 py-4 text-white lg:flex">
      <%
        String teacherSchool = userP.getParentName() == null || userP.getParentName().length() == 0 ? "Greenfield International School" : userP.getParentName();
        request.setAttribute("oesNavPage", "teachers");
        request.setAttribute("oesNavActive", "teachers");
        request.setAttribute("oesShowPay", "0");
        request.setAttribute("oesStudentUser", "0");
        request.setAttribute("oesSchool", teacherSchool);
        request.setAttribute("oesSuperNav", teacherSuper ? "1" : "0");
      %>
      <jsp:include page="../includes/oes-admin-nav.jsp"/>
    </aside>

    <div class="min-w-0">
      <header class="sticky top-0 z-20 flex items-center gap-3 border-b border-[#e6eef5] bg-white px-4 py-3 lg:px-6">
        <button class="grid h-10 w-10 place-items-center rounded-xl bg-[#f3f6f9] lg:hidden" type="button" aria-label="Open menu" onclick="document.getElementById('side').classList.toggle('hidden');document.getElementById('side').classList.toggle('flex')">☰</button>
        <label class="relative min-w-0 flex-1">
          <svg class="absolute left-3 top-2.5 text-[#8aa0b4]" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="11" cy="11" r="7"/><path d="M20 20l-3.5-3.5"/></svg>
          <input id="topSearch" class="h-11 w-full max-w-xl rounded-full border border-[#e6eef5] bg-[#f7f9fc] pl-10 pr-4 text-sm" type="search" placeholder="Search teachers, subjects, classes..." aria-label="Search teachers">
        </label>
        <div id="noticeWrap" class="relative">
          <button id="noticeBtn" class="relative grid h-10 w-10 place-items-center rounded-full border border-[#e6eef5] bg-white" type="button" aria-label="5 unread notifications" aria-expanded="false" aria-controls="noticePanel">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M6 16V10a6 6 0 1 1 12 0v6l1.5 2H4.5z"/><path d="M10 19a2 2 0 0 0 4 0"/></svg>
            <span id="noticeDot" class="absolute right-1.5 top-1.5 h-2.5 w-2.5 rounded-full bg-red-500"></span>
          </button>
          <div id="noticePanel" class="absolute right-0 top-12 z-30 hidden overflow-hidden rounded-2xl border border-[#e6eef5] bg-white shadow-sm" style="width:min(22rem,calc(100vw-2rem))" role="dialog" aria-label="Notifications">
            <div class="flex items-center justify-between gap-3 border-b border-[#eef2f6] px-4 py-3">
              <strong class="text-sm">Notifications</strong>
              <button id="noticeRead" class="text-xs font-bold text-[#159447]" type="button">Mark all read</button>
            </div>
            <ul id="noticeList" class="m-0 max-h-80 list-none overflow-auto p-0">
              <li><button class="flex w-full items-start gap-3 px-4 py-3 text-left hover:bg-[#f7f9fc]" type="button" data-notice="0" data-view="attendance"><span class="notice-mark mt-1.5 h-2 w-2 shrink-0 rounded-full bg-red-500"></span><span class="min-w-0"><strong class="block text-sm">88 students absent today</strong><span class="block text-xs leading-snug text-[#6b7f93]">Attendance is 94% across 42 classes.</span></span></button></li>
              <li><button class="flex w-full items-start gap-3 px-4 py-3 text-left hover:bg-[#f7f9fc]" type="button" data-notice="1" data-view="fees"><span class="notice-mark mt-1.5 h-2 w-2 shrink-0 rounded-full bg-red-500"></span><span class="min-w-0"><strong class="block text-sm">186 students still owe fees</strong><span class="block text-xs leading-snug text-[#6b7f93]">₦4.2m outstanding for third term.</span></span></button></li>
              <li><button class="flex w-full items-start gap-3 px-4 py-3 text-left hover:bg-[#f7f9fc]" type="button" data-notice="2" data-view="assignments"><span class="notice-mark mt-1.5 h-2 w-2 shrink-0 rounded-full bg-red-500"></span><span class="min-w-0"><strong class="block text-sm">4 assignments due this week</strong><span class="block text-xs leading-snug text-[#6b7f93]">Fractions worksheet is due 06 Oct.</span></span></button></li>
              <li><button class="flex w-full items-start gap-3 px-4 py-3 text-left hover:bg-[#f7f9fc]" type="button" data-notice="3" data-view="communication"><span class="notice-mark mt-1.5 h-2 w-2 shrink-0 rounded-full bg-red-500"></span><span class="min-w-0"><strong class="block text-sm">6 unread parent replies</strong><span class="block text-xs leading-snug text-[#6b7f93]">Pickup time change has new replies.</span></span></button></li>
              <li><button class="flex w-full items-start gap-3 px-4 py-3 text-left hover:bg-[#f7f9fc]" type="button" data-notice="4" data-view="calendar"><span class="notice-mark mt-1.5 h-2 w-2 shrink-0 rounded-full bg-red-500"></span><span class="min-w-0"><strong class="block text-sm">Staff meeting on 06 Oct</strong><span class="block text-xs leading-snug text-[#6b7f93]">Hall, all teachers.</span></span></button></li>
            </ul>
          </div>
        </div>
        <div id="accountWrap" class="relative">
          <button id="accountBtn" class="flex items-center gap-2" type="button" aria-haspopup="true" aria-expanded="false" aria-controls="accountMenu">
            <span id="accountInitials" class="grid h-10 w-10 place-items-center rounded-full bg-[#143d86] text-sm font-bold text-white">DO</span>
            <span class="hidden text-left text-sm leading-tight sm:block"><strong id="accountName" class="block">Mr. Daniel Okafor</strong><span class="text-xs font-semibold text-[#6b7f93]">School Administrator</span></span>
          </button>
          <div id="accountMenu" class="absolute right-0 top-12 z-30 hidden w-52 overflow-hidden rounded-2xl border border-[#e6eef5] bg-white py-1 shadow-sm" role="menu">
            <button id="openRoles" class="block w-full px-4 py-2.5 text-left text-sm font-semibold hover:bg-[#f7f9fc]" type="button" role="menuitem">Roles</button>
            <a class="block px-4 py-2.5 text-sm font-semibold text-[#e11d48] hover:bg-[#f7f9fc]" role="menuitem" href="<%= ctx %>/signout.jsp">Sign out</a>
          </div>
        </div>
      </header>

      <div id="view-teachers" class="grid items-start gap-4 p-4 lg:grid-cols-[minmax(0,1fr)_340px] lg:p-6">
        <section class="min-w-0">
          <div class="mb-3 flex flex-wrap items-center justify-between gap-3">
            <p class="m-0 text-sm text-[#6b7f93]">Dashboard <span class="px-1">›</span> <span class="font-semibold text-[#17324d]">Staff / Teachers</span></p>
            <button class="inline-flex h-10 items-center gap-2 rounded-xl border border-[#e6eef5] bg-white px-3 text-sm font-semibold" type="button">📅 2024/2025 ▾</button>
          </div>
          <h1 class="m-0 text-3xl font-extrabold tracking-tight">Teachers</h1>
          <p class="mb-4 mt-1 text-sm text-[#6b7f93]">Manage all teaching and non-teaching staff, assign subjects, classes and track performance.</p>

          <div class="mb-4 grid gap-3 sm:grid-cols-2 xl:grid-cols-5">
            <article class="min-w-0 break-words rounded-2xl border border-[#edf2f7] bg-white p-3.5 shadow-sm"><div class="mb-2 grid h-9 w-9 place-items-center rounded-full bg-[#e8f8ee] text-[#159447]">👥</div><b class="text-2xl">86</b><div class="text-xs font-semibold leading-snug text-[#6b7f93]">Total Teachers</div><div class="mt-1 text-xs font-bold leading-snug text-[#159447]">↑ +8 this term</div></article>
            <article class="min-w-0 break-words rounded-2xl border border-[#edf2f7] bg-white p-3.5 shadow-sm"><div class="mb-2 grid h-9 w-9 place-items-center rounded-full bg-[#e7f1ff] text-[#3b82f6]">👤</div><b class="text-2xl">78</b><div class="text-xs font-semibold leading-snug text-[#6b7f93]">Active Teachers</div><div class="mt-1 text-xs font-semibold leading-snug text-[#6b7f93]">90.7% of total</div></article>
            <article class="min-w-0 break-words rounded-2xl border border-[#edf2f7] bg-white p-3.5 shadow-sm"><div class="mb-2 grid h-9 w-9 place-items-center rounded-full bg-[#fff4e5] text-[#f59e0b]">✦</div><b class="text-2xl">6</b><div class="text-xs font-semibold leading-snug text-[#6b7f93]">New This Term</div><div class="mt-1 text-xs font-bold leading-snug text-[#159447]">↑ +6 onboarded</div></article>
            <article class="min-w-0 break-words rounded-2xl border border-[#edf2f7] bg-white p-3.5 shadow-sm"><div class="mb-2 grid h-9 w-9 place-items-center rounded-full bg-[#f3e8ff] text-[#8b5cf6]">▣</div><b class="text-2xl">12</b><div class="text-xs font-semibold leading-snug text-[#6b7f93]">Non-Teaching Staff</div><div class="mt-1 text-xs font-semibold leading-snug text-[#6b7f93]">Administrative staff</div></article>
            <article class="min-w-0 break-words rounded-2xl border border-[#edf2f7] bg-white p-3.5 shadow-sm"><div class="mb-2 grid h-9 w-9 place-items-center rounded-full bg-[#ffe8ee] text-[#e11d48]">🗓️</div><b class="text-2xl">98%</b><div class="text-xs font-semibold leading-snug text-[#6b7f93]">Staff Attendance</div><div class="mt-1 text-xs font-bold leading-snug text-[#159447]">↑ +2% from last term</div></article>
          </div>

          <div class="mb-4 rounded-2xl border border-[#edf2f7] bg-white p-3 shadow-sm">
            <div class="flex flex-wrap items-center gap-2">
              <label class="relative min-w-[220px] flex-1">
                <svg class="absolute left-3 top-2.5 text-[#8aa0b4]" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="11" cy="11" r="7"/><path d="M20 20l-3.5-3.5"/></svg>
                <input id="staffSearch" class="h-10 w-full rounded-xl border border-[#e6eef5] bg-[#f7f9fc] pl-9 pr-3 text-sm" type="search" placeholder="Search teachers by name, ID, subject...">
              </label>
              <select id="roleFilter" class="h-10 rounded-xl border border-[#e6eef5] bg-white px-3 text-sm" aria-label="Role"><option value="">Role: All Roles</option><option>Class Teacher</option><option>Subject Teacher</option></select>
              <select id="subjectFilter" class="h-10 rounded-xl border border-[#e6eef5] bg-white px-3 text-sm" aria-label="Subject"><option value="">Subject: All Subjects</option></select>
              <select id="statusFilter" class="h-10 rounded-xl border border-[#e6eef5] bg-white px-3 text-sm" aria-label="Status"><option value="">Status: All Status</option><option>Active</option><option>On Leave</option></select>
              <button id="searchBtn" class="h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="button">Search</button>
            </div>
            <div class="mt-3 flex flex-wrap gap-2">
              <button id="addTeacherBtn" class="inline-flex h-9 items-center rounded-lg border border-[#8fd9aa] px-3 text-sm font-bold text-[#159447]" type="button">+ Add Teacher</button>
              <button id="importBtn" class="h-9 rounded-lg border border-[#e6eef5] px-3 text-sm font-semibold" type="button">Import Teachers</button>
              <button id="exportBtn" class="h-9 rounded-lg border border-[#e6eef5] px-3 text-sm font-semibold" type="button">Export</button>
              <input id="importFile" class="hidden" type="file" accept=".csv,text/csv">
            </div>
          </div>

          <div class="overflow-hidden rounded-2xl border border-[#edf2f7] bg-white shadow-sm">
            <div class="overflow-x-auto">
              <table class="w-full border-collapse text-left text-sm">
                <thead class="bg-[#f8fafc] text-xs font-bold text-[#6b7f93]">
                  <tr>
                    <th class="px-3 py-3"><input type="checkbox" aria-label="Select all teachers"></th>
                    <th class="px-2 py-3">#</th>
                    <th class="px-2 py-3">Teacher</th>
                    <th class="px-2 py-3">Teacher ID</th>
                    <th class="px-2 py-3">Subject(s)</th>
                    <th class="px-2 py-3">Classes</th>
                    <th class="px-2 py-3">Role</th>
                    <th class="px-2 py-3">Status</th>
                    <th class="px-3 py-3">Action</th>
                  </tr>
                </thead>
                <tbody id="staffBody"></tbody>
              </table>
            </div>
            <div class="flex flex-wrap items-center justify-between gap-3 border-t border-[#eef2f6] px-4 py-3 text-sm text-[#6b7f93]">
              <span id="pageLabel">Showing 1 – 10 of 86 teachers</span>
              <div id="pager" class="flex items-center gap-1"></div>
            </div>
          </div>
        </section>

        <aside id="profile" class="min-w-0 overflow-hidden rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm lg:sticky lg:top-[76px]">
          <div class="mb-3 flex items-start justify-between gap-3">
            <div class="flex min-w-0 gap-3">
              <span id="profileAvatar" class="grid h-14 w-14 shrink-0 place-items-center rounded-full bg-[#143d86] text-lg font-bold text-white">JK</span>
              <div class="min-w-0">
                <h2 id="profileName" class="m-0 text-lg font-extrabold">Mr. James Kelvin</h2>
                <p id="profileMeta" class="m-0 break-words text-xs text-[#6b7f93]">Teacher ID: TCH001<br>Mathematics · 6 years experience</p>
                <span id="profileStatus" class="mt-1 inline-flex rounded-full bg-[#e8f8ee] px-2 py-0.5 text-xs font-bold text-[#159447]">Active</span>
              </div>
            </div>
            <button class="text-xl leading-none text-[#8aa0b4]" type="button" aria-label="Close profile" onclick="document.getElementById('profile').classList.add('hidden')">×</button>
          </div>
          <div id="profileTabs" class="mb-3 flex gap-3 overflow-x-auto border-b border-[#eef2f6] text-sm font-semibold text-[#6b7f93]">
            <button class="border-b-2 border-[#159447] pb-2 text-[#159447]" type="button" data-tab="overview">Overview</button>
            <button class="pb-2" type="button" data-tab="classes">Classes</button>
            <button class="pb-2" type="button" data-tab="schedule">Schedule</button>
            <button class="pb-2" type="button" data-tab="performance">Performance</button>
            <button class="pb-2" type="button" data-tab="more">More</button>
          </div>
          <div id="tab-overview">
            <div class="mb-3 flex items-center justify-between">
              <h3 class="m-0 text-sm font-extrabold">Information</h3>
              <button id="editBtn" class="text-xs font-bold text-[#159447]" type="button">Edit</button>
            </div>
            <dl id="profileFacts" class="grid grid-cols-[110px_minmax(0,1fr)] gap-y-2 text-xs"></dl>
            <div class="mt-4 flex items-center justify-between">
              <h3 class="m-0 text-sm font-extrabold">Current Classes</h3>
              <button id="viewAllBtn" class="text-xs font-bold text-[#159447]" type="button">View All</button>
            </div>
            <div id="profileClasses" class="mt-2 grid grid-cols-3 gap-2"></div>
            <div class="mt-4 flex flex-wrap items-center justify-between gap-2">
              <h3 class="m-0 text-sm font-extrabold">Weekly Schedule</h3>
              <button id="fullScheduleBtn" class="text-xs font-bold text-[#159447]" type="button">View Full Schedule</button>
            </div>
            <div id="weekSummary" class="mt-2 grid grid-cols-5 gap-1 text-center text-[11px]"></div>
            <h3 class="mb-2 mt-4 text-sm font-extrabold">Quick Actions</h3>
            <div class="grid grid-cols-2 gap-2 text-xs font-bold">
              <button id="viewPerfBtn" class="break-words rounded-xl border border-[#d5e0ea] px-2 py-2 leading-tight" type="button">View Performance</button>
              <button id="assignBtn" class="break-words rounded-xl border border-[#d5e0ea] px-2 py-2 leading-tight" type="button">Assign Classes</button>
              <button id="resetBtn" class="break-words rounded-xl border border-[#d5e0ea] px-2 py-2 leading-tight" type="button">Reset Password</button>
              <button id="deactivateBtn" class="break-words rounded-xl border border-red-300 px-2 py-2 leading-tight text-red-600" type="button">Deactivate Teacher</button>
            </div>
            <p id="actionNote" class="mt-3 hidden rounded-xl bg-[#e8f8ee] px-3 py-2 text-xs font-semibold text-[#0e6b34]"></p>
          </div>
          <div id="tab-classes" class="hidden">
            <div class="mb-2 flex items-center justify-between">
              <h3 class="m-0 text-sm font-extrabold">All classes</h3>
              <button class="text-xs font-bold text-[#159447]" type="button" data-tab="overview">Back</button>
            </div>
            <div id="allClasses" class="grid gap-2"></div>
            <form id="teachClassForm" class="mt-4">
              <h3 class="m-0 text-sm font-extrabold">Classes this teacher can teach</h3>
              <div id="teachChecks" class="mt-2 grid grid-cols-2 gap-2"></div>
              <button class="mt-3 h-9 rounded-lg bg-[#159447] px-3 text-xs font-bold text-white" type="submit">Save classes</button>
            </form>
            <form id="assignForm" class="mt-4 grid gap-2 text-xs">
              <h3 class="m-0 text-sm font-extrabold">Assign a class</h3>
              <select id="assignClass" class="h-10 rounded-xl border border-[#d7e2ec] bg-white px-2" required>
                <option value="">Select a class</option>
                <option>JSS 1A</option><option>JSS 1B</option>
                <option>JSS 2A</option><option>JSS 2B</option>
                <option>JSS 3A</option><option>JSS 3B</option>
                <option>SS 1A</option><option>SS 1B</option>
                <option>SS 2A</option><option>SS 2B</option>
                <option>SS 3A</option><option>SS 3B</option>
              </select>
              <select id="assignSubject" class="h-10 rounded-xl border border-[#d7e2ec] bg-white px-2" required>
                <option value="">Select a subject</option>
                <option>Mathematics</option><option>English Language</option>
                <option>Physics</option><option>Chemistry</option>
                <option>Biology</option><option>Literature</option>
                <option>Computer Science</option><option>Basic Science</option>
                <option>Civic Education</option><option>Economics</option>
                <option>History</option><option>Geography</option>
                <option>French</option><option>Agricultural Science</option>
                <option>Further Mathematics</option><option>Commerce</option>
                <option>Government</option><option>Basic Technology</option>
              </select>
              <button class="h-9 rounded-lg bg-[#159447] font-bold text-white" type="submit">Save class</button>
            </form>
          </div>
          <div id="tab-schedule" class="hidden">
            <div class="mb-2 flex items-center justify-between">
              <h3 class="m-0 text-sm font-extrabold">Full weekly schedule</h3>
              <button class="text-xs font-bold text-[#159447]" type="button" data-tab="overview">Back</button>
            </div>
            <div id="fullSchedule" class="grid gap-2 text-xs"></div>
          </div>
          <div id="tab-performance" class="hidden">
            <div class="mb-2 flex items-center justify-between">
              <h3 class="m-0 text-sm font-extrabold">Performance</h3>
              <button class="text-xs font-bold text-[#159447]" type="button" data-tab="overview">Back</button>
            </div>
            <div id="performanceBody" class="grid gap-2 text-xs"></div>
          </div>
          <div id="tab-more" class="hidden">
            <div class="mb-2 flex items-center justify-between">
              <h3 class="m-0 text-sm font-extrabold">Account</h3>
              <button class="text-xs font-bold text-[#159447]" type="button" data-tab="overview">Back</button>
            </div>
            <p id="moreBody" class="text-xs leading-relaxed text-[#52667b]"></p>
          </div>
        </aside>
      </div>
      <section id="view-roles" class="hidden p-4 lg:p-6">
        <p class="m-0 text-sm text-[#6b7f93]">Dashboard <span class="px-1">›</span> <span class="font-semibold text-[#17324d]">Roles</span></p>
        <h1 class="mb-1 mt-2 text-2xl font-extrabold">Roles</h1>
        <p class="m-0 text-sm text-[#6b7f93]">Create a role, then assign it to a person at Greenfield International School.</p>
        <div class="mt-4 grid gap-4 lg:grid-cols-2">
          <form id="createRoleForm" class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
            <h2 class="m-0 text-base font-extrabold">Create a role</h2>
            <label class="mt-3 block text-sm font-semibold">Role name<input id="roleName" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3" required placeholder="Librarian"></label>
            <label class="mt-3 block text-sm font-semibold">Organisation<input id="roleSchool" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3" value="Greenfield International School" required></label>
            <label class="mt-3 block text-sm font-semibold">Description<input id="roleDesc" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3" placeholder="What this role can do"></label>
            <button class="mt-4 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="submit">Create role</button>
            <p id="roleCreateNote" class="mt-3 hidden text-sm font-semibold text-[#159447]"></p>
          </form>
          <form id="assignRoleForm" class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
            <h2 class="m-0 text-base font-extrabold">Assign a role</h2>
            <label class="mt-3 block text-sm font-semibold">Person<select id="assignPerson" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] bg-white px-3" required></select></label>
            <label class="mt-3 block text-sm font-semibold">Role<select id="assignRole" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] bg-white px-3" required></select></label>
            <button class="mt-4 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="submit">Assign role</button>
            <p id="roleAssignNote" class="mt-3 hidden text-sm font-semibold text-[#159447]"></p>
          </form>
        </div>
        <article class="mt-4 overflow-x-auto rounded-2xl border border-[#edf2f7] bg-white shadow-sm">
          <h2 class="m-0 px-4 py-3 text-sm font-extrabold">School roles</h2>
          <table class="w-full min-w-[36rem] text-left text-sm">
            <thead class="bg-[#f7f9fc] text-xs uppercase text-[#6b7f93]"><tr><th class="px-3 py-3">Role</th><th class="px-3 py-3">Organisation</th><th class="px-3 py-3">Description</th><th class="px-3 py-3">Assigned to</th></tr></thead>
            <tbody id="roleBody"></tbody>
          </table>
        </article>
      </section>

      <section id="view-module" class="hidden p-4 lg:p-6">
        <p id="moduleCrumb" class="mb-3 text-sm text-[#6b7f93]"></p>
        <h1 id="moduleTitle" class="m-0 text-3xl font-extrabold tracking-tight"></h1>
        <p id="moduleLead" class="mb-4 mt-1 text-sm text-[#6b7f93]"></p>
        <div id="moduleStats" class="mb-4 grid gap-3 sm:grid-cols-2 xl:grid-cols-4"></div>
        <div id="studentPanel" class="mb-4 hidden rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
          <div class="flex flex-wrap items-start justify-between gap-3">
            <div>
              <h2 id="studentFormTitle" class="m-0 text-base font-extrabold">Add a student</h2>
              <p class="m-0 mt-1 text-xs text-[#6b7f93]">One profile at a time, or upload a CSV with Name, Class, Gender, Status, Email, Phone, Guardian.</p>
            </div>
            <button id="studentFormClose" class="h-9 rounded-lg border border-[#e6eef5] px-3 text-sm font-semibold" type="button">Close</button>
          </div>
          <form id="studentForm" class="mt-3 grid gap-3 sm:grid-cols-2 lg:grid-cols-4">
            <label class="text-sm font-semibold">Name<input id="pupilName" required class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3 text-sm font-medium"></label>
            <label class="text-sm font-semibold">Class<input id="pupilClass" required value="JSS 1A" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3 text-sm font-medium"></label>
            <label class="text-sm font-semibold">Gender<select id="pupilGender" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] bg-white px-3 text-sm font-medium"><option>Female</option><option>Male</option></select></label>
            <label class="text-sm font-semibold">Status<select id="pupilStatus" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] bg-white px-3 text-sm font-medium"><option>Active</option><option>On leave</option><option>Graduated</option></select></label>
            <label class="text-sm font-semibold">Email<input id="pupilEmail" type="email" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3 text-sm font-medium"></label>
            <label class="text-sm font-semibold">Phone<input id="pupilPhone" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3 text-sm font-medium"></label>
            <label class="text-sm font-semibold sm:col-span-2">Guardian<input id="pupilGuardian" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3 text-sm font-medium"></label>
            <div class="flex items-end gap-2 sm:col-span-2 lg:col-span-4">
              <button class="h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="submit">Save student</button>
              <button id="studentTemplate" class="h-10 rounded-xl border border-[#e6eef5] px-4 text-sm font-bold" type="button">Download CSV template</button>
            </div>
          </form>
        </div>
        <div id="classPanel" class="mb-4 hidden rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
          <div class="flex flex-wrap items-start justify-between gap-3">
            <div>
              <h2 class="m-0 text-base font-extrabold">Add a class</h2>
              <p class="m-0 mt-1 text-xs text-[#6b7f93]">The coloured cards update as soon as the class is saved.</p>
            </div>
            <button id="classFormClose" class="h-9 rounded-lg border border-[#e6eef5] px-3 text-sm font-semibold" type="button">Close</button>
          </div>
          <form id="classForm" class="mt-3 grid gap-3 sm:grid-cols-2 lg:grid-cols-4">
            <label class="text-sm font-semibold">Class<input id="armName" required placeholder="JSS 1C" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3 text-sm font-medium"></label>
            <label class="text-sm font-semibold">Class teacher<input id="armTeacher" required placeholder="Mr. James Kelvin" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3 text-sm font-medium"></label>
            <label class="text-sm font-semibold">Students<input id="armStudents" required type="number" min="0" value="0" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3 text-sm font-medium"></label>
            <label class="text-sm font-semibold">Room<input id="armRoom" required placeholder="Block A" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3 text-sm font-medium"></label>
            <div class="sm:col-span-2 lg:col-span-4">
              <button class="h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="submit">Save class</button>
            </div>
          </form>
        </div>
        <div id="moduleTableCard" class="overflow-hidden rounded-2xl border border-[#edf2f7] bg-white shadow-sm">
          <div class="flex flex-wrap items-center justify-between gap-3 border-b border-[#eef2f6] px-4 py-3">
            <h2 id="moduleTableTitle" class="m-0 text-base font-extrabold"></h2>
            <div class="flex flex-wrap items-center gap-2">
              <button id="addStudentBtn" class="hidden h-9 rounded-lg bg-[#159447] px-3 text-sm font-bold text-white" type="button">Add student</button>
              <button id="addClassBtn" class="hidden h-9 rounded-lg bg-[#159447] px-3 text-sm font-bold text-white" type="button">Add class</button>
              <button id="uploadStudentsBtn" class="hidden h-9 rounded-lg border border-[#e6eef5] px-3 text-sm font-semibold" type="button">Upload CSV</button>
              <input id="studentFile" class="hidden" type="file" accept=".csv,text/csv">
              <button id="moduleExport" class="h-9 rounded-lg border border-[#e6eef5] px-3 text-sm font-semibold" type="button">Export</button>
            </div>
          </div>
          <div id="classFilters" class="hidden flex flex-wrap gap-2 border-b border-[#eef2f6] px-4 py-3"></div>
          <div class="overflow-x-auto">
            <table class="w-full border-collapse text-left text-sm">
              <thead id="moduleHead" class="bg-[#f8fafc] text-xs font-bold text-[#6b7f93]"></thead>
              <tbody id="moduleBody"></tbody>
            </table>
          </div>
        </div>
        <div id="moduleDetail" class="mt-4 hidden rounded-2xl border border-[#edf2f7] bg-white p-4 text-sm shadow-sm"></div>
        <form id="settingsForm" class="mt-4 hidden max-w-xl rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
          <label class="mt-2 block text-xs font-bold">School name<input id="setSchool" class="mt-1 h-10 w-full rounded-xl border border-[#d7e2ec] px-3 text-sm font-medium" value="Greenfield International School"></label>
          <label class="mt-3 block text-xs font-bold">Session<select id="setSession" class="mt-1 h-10 w-full rounded-xl border border-[#d7e2ec] bg-white px-3 text-sm font-medium"><option>2024/2025</option><option>2025/2026</option></select></label>
          <label class="mt-3 block text-xs font-bold">Term<select id="setTerm" class="mt-1 h-10 w-full rounded-xl border border-[#d7e2ec] bg-white px-3 text-sm font-medium"><option>First term</option><option>Second term</option><option selected>Third term</option></select></label>
          <button class="mt-4 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="submit">Save settings</button>
          <p id="settingsNote" class="mt-3 hidden text-xs font-semibold text-[#0e6b34]"></p>
        </form>
      </section>
    </div>
  </div>
  <div id="addModal" class="fixed inset-0 z-40 hidden items-center justify-center bg-black/40 p-4">
    <form id="addForm" class="w-full max-w-md rounded-2xl bg-white p-5 shadow-lift">
      <div class="mb-3 flex items-center justify-between">
        <h2 class="m-0 text-lg font-extrabold">Add Teacher</h2>
        <button id="closeAdd" class="text-xl leading-none text-[#8aa0b4]" type="button" aria-label="Close">×</button>
      </div>
      <div class="grid gap-2 text-sm">
        <input id="newName" class="h-10 rounded-xl border border-[#d7e2ec] px-3" placeholder="Full name" required>
        <select id="newRole" class="h-10 rounded-xl border border-[#d7e2ec] bg-white px-3" required>
          <option value="">Select a role</option>
          <option>Class Teacher</option>
          <option>Subject Teacher</option>
        </select>
        <select id="newSubject" class="h-10 rounded-xl border border-[#d7e2ec] bg-white px-3" required>
          <option value="">Select a subject</option>
          <option>Mathematics</option><option>English Language</option>
          <option>Physics</option><option>Chemistry</option>
          <option>Biology</option><option>Literature</option>
          <option>Computer Science</option><option>Basic Science</option>
          <option>Civic Education</option><option>Economics</option>
          <option>History</option><option>Geography</option>
          <option>French</option><option>Agricultural Science</option>
        </select>
        <select id="newClass" class="h-10 rounded-xl border border-[#d7e2ec] bg-white px-3" required>
          <option value="">Select a class</option>
          <option>JSS 1A</option><option>JSS 1B</option>
          <option>JSS 2A</option><option>JSS 2B</option>
          <option>JSS 3A</option><option>JSS 3B</option>
          <option>SS 1A</option><option>SS 1B</option>
          <option>SS 2A</option><option>SS 2B</option>
          <option>SS 3A</option><option>SS 3B</option>
        </select>
        <select id="newStatus" class="h-10 rounded-xl border border-[#d7e2ec] bg-white px-3">
          <option>Active</option>
          <option>On Leave</option>
        </select>
        <input id="newEmail" class="h-10 rounded-xl border border-[#d7e2ec] px-3" type="email" placeholder="Email address">
        <input id="newPhone" class="h-10 rounded-xl border border-[#d7e2ec] px-3" placeholder="Phone number">
      </div>
      <button class="mt-4 h-11 w-full rounded-xl bg-[#159447] text-sm font-bold text-white" type="submit">Save teacher</button>
    </form>
  </div>
  <script src="<%= ctx %>/assets/js/qrcode.js"></script>
  <script src="<%= ctx %>/assets/js/oes-usercode.js"></script>
  <script>
    var staff = [
      {n:1, name:"Mr. James Kelvin", id:"TCH001", subject:"Mathematics", classes:"JSS 1, JSS 2", role:"Class Teacher", status:"Active", years:"6 years experience", email:"james.kelvin@greenfieldschool.edu.ng", phone:"+234 802 345 6789", qual:"B.Sc. Mathematics, B.Ed", joined:"12 Sep 2018", address:"Abuja, FCT - Nigeria", rooms:[["JSS 1A","Mathematics","32 students","#e7f1ff"],["JSS 1B","Mathematics","30 students","#e8f8ee"],["JSS 2A","Mathematics","28 students","#f3e8ff"]]},
      {n:2, name:"Mrs. Sarah Johnson", id:"TCH002", subject:"English Language", classes:"JSS 1, SSS 3", role:"Subject Teacher", status:"Active", years:"8 years experience", email:"sarah.johnson@greenfieldschool.edu.ng", phone:"+234 803 111 2201", qual:"B.A. English, PGDE", joined:"04 Jan 2016", address:"Abuja, FCT - Nigeria", rooms:[["JSS 1A","English","32 students","#e7f1ff"],["SSS 3A","English","26 students","#fff4e5"]]},
      {n:3, name:"Mr. Abdul Rahman", id:"TCH003", subject:"Physics", classes:"SS 1, SS 2", role:"Subject Teacher", status:"Active", years:"5 years experience", email:"abdul.rahman@greenfieldschool.edu.ng", phone:"+234 805 222 1188", qual:"B.Sc. Physics", joined:"18 Aug 2019", address:"Abuja, FCT - Nigeria", rooms:[["SS 1A","Physics","24 students","#e7f1ff"]]},
      {n:4, name:"Mrs. Grace Udom", id:"TCH004", subject:"Chemistry", classes:"SS 2, SS 3", role:"Subject Teacher", status:"Active", years:"7 years experience", email:"grace.udom@greenfieldschool.edu.ng", phone:"+234 806 333 4410", qual:"B.Sc. Chemistry, B.Ed", joined:"02 Feb 2017", address:"Abuja, FCT - Nigeria", rooms:[["SS 2A","Chemistry","22 students","#e8f8ee"]]},
      {n:5, name:"Mr. Peter Obi", id:"TCH005", subject:"Biology", classes:"JSS 2, SS 1", role:"Subject Teacher", status:"Active", years:"4 years experience", email:"peter.obi@greenfieldschool.edu.ng", phone:"+234 807 444 2290", qual:"B.Sc. Biology", joined:"11 Sep 2020", address:"Abuja, FCT - Nigeria", rooms:[["JSS 2B","Biology","30 students","#f3e8ff"]]},
      {n:6, name:"Mrs. Linda Eze", id:"TCH006", subject:"Literature", classes:"JSS 3, SS 1", role:"Subject Teacher", status:"Active", years:"9 years experience", email:"linda.eze@greenfieldschool.edu.ng", phone:"+234 808 555 7731", qual:"B.A. Literature", joined:"20 May 2015", address:"Abuja, FCT - Nigeria", rooms:[["JSS 3A","Literature","29 students","#fff4e5"]]},
      {n:7, name:"Mr. Samuel Adebayo", id:"TCH007", subject:"Computer Science", classes:"JSS 2, SS 1", role:"Subject Teacher", status:"Active", years:"3 years experience", email:"samuel.adebayo@greenfieldschool.edu.ng", phone:"+234 809 666 1022", qual:"B.Sc. Computer Science", joined:"07 Jan 2022", address:"Abuja, FCT - Nigeria", rooms:[["SS 1B","Computer Science","27 students","#e7f1ff"]]},
      {n:8, name:"Mrs. Fatima Bello", id:"TCH008", subject:"Basic Science", classes:"JSS 1, JSS 2", role:"Class Teacher", status:"Active", years:"6 years experience", email:"fatima.bello@greenfieldschool.edu.ng", phone:"+234 810 777 3344", qual:"B.Sc. Education", joined:"15 Sep 2018", address:"Abuja, FCT - Nigeria", rooms:[["JSS 1B","Basic Science","30 students","#e8f8ee"]]},
      {n:9, name:"Mr. Chinedu Okafor", id:"TCH009", subject:"Civic Education", classes:"JSS 3, SS 1", role:"Class Teacher", status:"Active", years:"5 years experience", email:"chinedu.okafor@greenfieldschool.edu.ng", phone:"+234 811 888 9090", qual:"B.Ed. Social Studies", joined:"03 Mar 2019", address:"Abuja, FCT - Nigeria", rooms:[["JSS 3B","Civic Education","28 students","#f3e8ff"]]},
      {n:10, name:"Mrs. Naomi Davis", id:"TCH010", subject:"Economics", classes:"SS 2, SS 3", role:"Subject Teacher", status:"On Leave", years:"10 years experience", email:"naomi.davis@greenfieldschool.edu.ng", phone:"+234 812 999 4412", qual:"B.Sc. Economics", joined:"09 Oct 2014", address:"Abuja, FCT - Nigeria", rooms:[["SS 2A","Economics","21 students","#fff4e5"]]}
    ];
    var extraSubjects = ["History","Geography","French","Yoruba","Agricultural Science","Further Mathematics","Commerce","Government","Basic Technology","Home Economics","Music","Fine Art","Physical Education","Computer Science","Civic Education"];
    var extraNames = ["Adaeze Nwosu","Tunde Bakare","Ngozi Okonkwo","Ibrahim Sule","Blessing Adeyemi","Emeka Nwankwo","Aisha Bello","David Okon","Chioma Eze","Yusuf Danladi","Hauwa Garba","Samuel Ojo","Maryam Abdullahi","Peter Adewale","Grace Obi","Chika Nnaji","Fatima Yusuf","John Adeleke","Ruth Okoro","Kelvin Musa"];
    var classBands = ["JSS 1","JSS 2","JSS 3","SS 1","SS 2","SS 3"];
    var roomColors = ["#e7f1ff","#e8f8ee","#f3e8ff","#fff4e5"];
    for (var i = staff.length; i < 86; i++) {
      var given = extraNames[i % extraNames.length];
      var title = i % 3 === 0 ? "Mrs. " : "Mr. ";
      var subject = extraSubjects[i % extraSubjects.length];
      var band = classBands[i % classBands.length];
      var band2 = classBands[(i + 2) % classBands.length];
      var id = "TCH" + (i + 1 < 10 ? "00" : i + 1 < 100 ? "0" : "") + (i + 1);
      var active = i % 11 !== 0;
      staff.push({
        n: i + 1,
        name: title + given,
        id: id,
        subject: subject,
        classes: band + ", " + band2,
        role: i % 4 === 0 ? "Class Teacher" : "Subject Teacher",
        status: active ? "Active" : "On Leave",
        years: ((i % 12) + 1) + " years experience",
        email: given.toLowerCase().replace(" ", ".") + "@greenfieldschool.edu.ng",
        phone: "+234 80" + (i % 10) + " " + (100 + i) + " " + (2000 + i),
        qual: "B.Ed. " + subject,
        joined: "0" + ((i % 9) + 1) + " Sep " + (2014 + (i % 10)),
        address: "Abuja, FCT - Nigeria",
        rooms: [[band + "A", subject, (20 + (i % 15)) + " students", roomColors[i % roomColors.length]]]
      });
    }
    function applyTeachMap() {
      var map = {};
      try { map = JSON.parse(localStorage.getItem("oes-teacher-classes-v1") || "{}") || {}; } catch (ignore) { return; }
      staff.forEach(function (person) {
        var list = map[person.name];
        if (!list || !list.length) return;
        person.classes = list.join(", ");
        var subject = person.subject || "Class";
        person.rooms = list.map(function (cls, index) {
          return [cls, subject, "Assigned", roomColors[index % roomColors.length]];
        });
      });
    }
    var signedUp = document.body.getAttribute("data-signed") === "1";
    if (signedUp) {
      staff = [];
      try {
        var savedStaff = JSON.parse(sessionStorage.getItem("oesSignedTeachers") || "[]");
        if (savedStaff && savedStaff.length) staff = savedStaff;
      } catch (ignore) {}
    }
    applyTeachMap();
    var subjects = {};
    for (var s = 0; s < staff.length; s++) subjects[staff[s].subject] = true;
    var subjectFilter = document.getElementById("subjectFilter");
    Object.keys(subjects).sort().forEach(function (subject) {
      var option = document.createElement("option");
      option.value = subject;
      option.textContent = subject;
      subjectFilter.appendChild(option);
    });
    var page = 1;
    var pageSize = 10;
    var selectedId = signedUp ? (staff[0] ? staff[0].id : "") : "TCH001";
    var visible = staff.slice();
    function initials(name) {
      var parts = name.replace("Mr. ", "").replace("Mrs. ", "").split(" ");
      return (parts[0].charAt(0) + parts[parts.length - 1].charAt(0)).toUpperCase();
    }
    function rolePill(role) {
      return role === "Class Teacher"
        ? "rounded-full bg-[#e8f8ee] px-2 py-0.5 text-xs font-bold text-[#159447]"
        : "rounded-full bg-[#f1f5f9] px-2 py-0.5 text-xs font-bold text-[#52667b]";
    }
    function statusPill(status) {
      return status === "Active"
        ? "rounded-full bg-[#e8f8ee] px-2 py-0.5 text-xs font-bold text-[#159447]"
        : "rounded-full bg-[#fff4e5] px-2 py-0.5 text-xs font-bold text-[#d97706]";
    }
    var currentPerson = null;
    var editing = false;
    var activeTab = "overview";
    function roomCard(room) {
      return "<div class='min-w-0 break-words rounded-xl p-2 text-[11px] leading-snug' style='background:" + room[3] + "'><b class='block break-words'>" + room[0] + "</b><div class='break-words'>" + room[1] + "</div><div class='break-words text-[#6b7f93]'>" + room[2] + "</div></div>";
    }
    function showTab(name) {
      activeTab = name;
      ["overview", "classes", "schedule", "performance", "more"].forEach(function (tab) {
        document.getElementById("tab-" + tab).classList.toggle("hidden", tab !== name);
      });
      var buttons = document.querySelectorAll("#profileTabs [data-tab]");
      for (var i = 0; i < buttons.length; i++) {
        var on = buttons[i].getAttribute("data-tab") === name;
        buttons[i].className = on ? "border-b-2 border-[#159447] pb-2 text-[#159447]" : "pb-2";
      }
    }
    function note(message) {
      var box = document.getElementById("actionNote");
      box.textContent = message;
      box.classList.remove("hidden");
    }
    function paint(person) {
      currentPerson = person;
      editing = false;
      document.getElementById("editBtn").textContent = "Edit";
      document.getElementById("profile").classList.remove("hidden");
      document.getElementById("profileAvatar").textContent = initials(person.name);
      document.getElementById("profileName").textContent = person.name;
      document.getElementById("profileMeta").innerHTML = "Teacher ID: " + person.id + "<br>" + person.subject + " · " + person.years + "<span style='display:block;margin-top:8px'>" + oesUserCode.svg(oesUserCode.payload(person.id, person.name, "Teacher"), 96) + "</span>";
      var badge = document.getElementById("profileStatus");
      badge.textContent = person.status;
      badge.className = "mt-1 inline-flex " + statusPill(person.status);
      document.getElementById("deactivateBtn").textContent = person.status === "Active" ? "Deactivate Teacher" : "Activate Teacher";
      var facts = [
        ["Full Name", person.name],
        ["Email Address", person.email.replace(/([.@])/g, "$1<wbr>")],
        ["Phone Number", person.phone],
        ["Role", person.role],
        ["Subjects", person.subject],
        ["Classes", person.classes],
        ["Qualification", person.qual],
        ["Date Joined", person.joined],
        ["Address", person.address]
      ];
      document.getElementById("profileFacts").innerHTML = facts.map(function (row) {
        return "<dt class='text-[#6b7f93]'>" + row[0] + "</dt><dd class='min-w-0 break-words'>" + row[1] + "</dd>";
      }).join("");
      document.getElementById("profileClasses").innerHTML = person.rooms.slice(0, 3).map(roomCard).join("");
      document.getElementById("allClasses").innerHTML = person.rooms.map(roomCard).join("");
      var teachHeld = {};
      person.rooms.forEach(function (room) { teachHeld[room[0]] = true; });
      var teachOptions = ["JSS 1A", "JSS 1B", "JSS 2A", "JSS 2B", "JSS 3A", "JSS 3B", "SS 1A", "SS 1B", "SS 2A", "SS 2B", "SS 3A", "SS 3B"];
      document.getElementById("teachChecks").innerHTML = teachOptions.map(function (cls) {
        return "<label class='flex items-center gap-2 rounded-lg border border-[#e6eef5] px-2 py-1 text-xs font-semibold'><input type='checkbox' value='" + cls + "'" + (teachHeld[cls] ? " checked" : "") + "> " + cls + "</label>";
      }).join("");
      var days = ["Mon", "Tue", "Wed", "Thu", "Fri"];
      document.getElementById("weekSummary").innerHTML = days.map(function (day, index) {
        var count = person.rooms.length + (index % 2);
        return "<div class='min-w-0 break-words rounded-lg bg-[#f4f7fb] px-0.5 py-2'><b>" + day + "</b><div class='break-words text-[#6b7f93]'>" + count + " classes</div></div>";
      }).join("");
      document.getElementById("fullSchedule").innerHTML = days.map(function (day, index) {
        var lines = person.rooms.map(function (room, roomIndex) {
          var period = 1 + ((index + roomIndex) % 6);
          return "<div class='flex justify-between gap-2 border-t border-[#eef2f6] py-1.5'><span>" + period + ":00</span><span class='font-semibold'>" + room[0] + " · " + room[1] + "</span></div>";
        }).join("");
        return "<article class='rounded-xl bg-[#f4f7fb] p-2'><b>" + day + "</b>" + lines + "</article>";
      }).join("");
      var attendance = 90 + (person.n % 9);
      document.getElementById("performanceBody").innerHTML =
        "<div class='rounded-xl bg-[#e8f8ee] p-3'><b class='text-lg'>" + attendance + "%</b><div>Staff attendance this term</div></div>" +
        "<div class='rounded-xl bg-[#e7f1ff] p-3'><b class='text-lg'>" + (70 + (person.n % 20)) + "%</b><div>Class test average</div></div>" +
        "<div class='rounded-xl bg-[#fff4e5] p-3'><b class='text-lg'>" + person.rooms.length + "</b><div>Classes assigned</div></div>";
      document.getElementById("moreBody").textContent = person.passwordNote
        ? person.passwordNote
        : "No password reset has been sent for " + person.name + ".";
      document.getElementById("actionNote").classList.add("hidden");
      showTab(activeTab);
    }
    function startEdit() {
      if (!currentPerson) return;
      if (!editing) {
        editing = true;
        document.getElementById("editBtn").textContent = "Save";
        var fields = [
          ["name", "Full Name", currentPerson.name],
          ["email", "Email Address", currentPerson.email],
          ["phone", "Phone Number", currentPerson.phone],
          ["subject", "Subjects", currentPerson.subject],
          ["classes", "Classes", currentPerson.classes],
          ["qual", "Qualification", currentPerson.qual],
          ["address", "Address", currentPerson.address]
        ];
        document.getElementById("profileFacts").innerHTML = fields.map(function (field) {
          return "<dt class='self-center text-[#6b7f93]'>" + field[1] + "</dt><dd><input data-field='" + field[0] + "' class='h-8 w-full rounded-lg border border-[#d7e2ec] px-2' value='" + field[2].replace(/'/g, "&#39;") + "'></dd>";
        }).join("");
        return;
      }
      var inputs = document.querySelectorAll("#profileFacts [data-field]");
      for (var i = 0; i < inputs.length; i++) currentPerson[inputs[i].getAttribute("data-field")] = inputs[i].value;
      editing = false;
      render();
      paint(currentPerson);
      note("Saved changes for " + currentPerson.name + ".");
    }
    function render() {
      var pages = Math.max(1, Math.ceil(visible.length / pageSize));
      if (page > pages) page = pages;
      var start = (page - 1) * pageSize;
      var rows = visible.slice(start, start + pageSize);
      var body = document.getElementById("staffBody");
      body.innerHTML = rows.map(function (person) {
        return "<tr class='cursor-pointer border-t border-[#eef2f6] " + (person.id === selectedId ? "bg-[#f3fbf6]" : "hover:bg-[#f8fbf9]") + "' data-id='" + person.id + "'>" +
          "<td class='px-3 py-3'><input type='checkbox' aria-label='Select " + person.name + "'></td>" +
          "<td class='px-2 py-3'>" + person.n + "</td>" +
          "<td class='whitespace-nowrap px-2 py-3 font-bold'><button class='font-bold text-[#17324d] hover:text-[#159447] hover:underline' type='button' data-id='" + person.id + "'><span class='mr-2 inline-grid h-8 w-8 place-items-center rounded-full bg-[#143d86] align-middle text-[11px] text-white'>" + initials(person.name) + "</span>" + person.name + "</button></td>" +
          "<td class='whitespace-nowrap px-2 py-3'>" + person.id + "</td>" +
          "<td class='px-2 py-3'>" + person.subject + "</td>" +
          "<td class='whitespace-nowrap px-2 py-3'>" + person.classes + "</td>" +
          "<td class='px-2 py-3'><span class='" + rolePill(person.role) + "'>" + person.role + "</span></td>" +
          "<td class='px-2 py-3'><span class='" + statusPill(person.status) + "'>" + person.status + "</span></td>" +
          "<td class='px-3 py-3'><button class='view rounded-lg border border-[#b7e7c8] px-3 py-1 text-xs font-bold text-[#159447] hover:bg-[#e8f8ee]' type='button' data-id='" + person.id + "'>View</button></td>" +
          "</tr>";
      }).join("");
      var from = visible.length === 0 ? 0 : start + 1;
      var to = Math.min(start + pageSize, visible.length);
      document.getElementById("pageLabel").textContent = "Showing " + from + " – " + to + " of " + visible.length + " teachers";
      var pager = document.getElementById("pager");
      var html = "<button class='grid h-8 w-8 place-items-center rounded-lg border border-[#e6eef5]' type='button' data-page='" + (page - 1) + "' aria-label='Previous page'>‹</button>";
      var numbers = [];
      for (var n = 1; n <= pages; n++) {
        if (n === 1 || n === pages || Math.abs(n - page) <= 2) numbers.push(n);
      }
      var last = 0;
      numbers.forEach(function (n) {
        if (n - last > 1) html += "<span class='px-1'>…</span>";
        html += "<button class='grid h-8 w-8 place-items-center rounded-lg " + (n === page ? "bg-[#159447] font-bold text-white" : "border border-[#e6eef5]") + "' type='button' data-page='" + n + "'>" + n + "</button>";
        last = n;
      });
      html += "<button class='grid h-8 w-8 place-items-center rounded-lg border border-[#e6eef5]' type='button' data-page='" + (page + 1) + "' aria-label='Next page'>›</button>";
      pager.innerHTML = html;
    }
    function findStaff(id) {
      for (var i = 0; i < staff.length; i++) if (staff[i].id === id) return staff[i];
      return staff[0];
    }
    function openTeacher(id) {
      selectedId = id;
      activeTab = "classes";
      paint(findStaff(id));
      render();
      var profile = document.getElementById("profile");
      if (profile.scrollIntoView) profile.scrollIntoView({block: "nearest"});
    }
    document.getElementById("staffBody").addEventListener("click", function (event) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      if (el && el.tagName === "INPUT") return;
      var hit = el && el.closest ? el.closest("[data-id]") : null;
      if (hit) openTeacher(hit.getAttribute("data-id"));
    });
    document.getElementById("pager").addEventListener("click", function (event) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      var hit = el && el.closest ? el.closest("[data-page]") : null;
      if (!hit) return;
      var next = parseInt(hit.getAttribute("data-page"), 10);
      var pages = Math.max(1, Math.ceil(visible.length / pageSize));
      if (next < 1 || next > pages || next === page) return;
      page = next;
      render();
    });
    function applySearch() {
      var query = (document.getElementById("staffSearch").value + " " + document.getElementById("topSearch").value).toLowerCase().replace(/^\s+|\s+$/g, "");
      var role = document.getElementById("roleFilter").value;
      var subject = document.getElementById("subjectFilter").value;
      var status = document.getElementById("statusFilter").value;
      visible = staff.filter(function (person) {
        var text = (person.name + " " + person.id + " " + person.subject + " " + person.classes).toLowerCase();
        if (query && text.indexOf(query) === -1) return false;
        if (role && person.role !== role) return false;
        if (subject && person.subject !== subject) return false;
        if (status && person.status !== status) return false;
        return true;
      });
      page = 1;
      render();
    }
    document.getElementById("staffSearch").addEventListener("input", applySearch);
    document.getElementById("topSearch").addEventListener("input", applySearch);
    document.getElementById("roleFilter").addEventListener("change", applySearch);
    document.getElementById("subjectFilter").addEventListener("change", applySearch);
    document.getElementById("statusFilter").addEventListener("change", applySearch);
    document.getElementById("searchBtn").addEventListener("click", applySearch);
    document.getElementById("profile").addEventListener("click", function (event) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      var tab = el && el.closest ? el.closest("[data-tab]") : null;
      if (tab) showTab(tab.getAttribute("data-tab"));
    });
    document.getElementById("editBtn").addEventListener("click", startEdit);
    document.getElementById("viewAllBtn").addEventListener("click", function () { showTab("classes"); });
    document.getElementById("fullScheduleBtn").addEventListener("click", function () { showTab("schedule"); });
    document.getElementById("viewPerfBtn").addEventListener("click", function () { showTab("performance"); });
    document.getElementById("assignBtn").addEventListener("click", function () {
      showTab("classes");
      document.getElementById("assignClass").focus();
    });
    document.getElementById("teachClassForm").addEventListener("submit", function (event) {
      event.preventDefault();
      if (!currentPerson) return;
      var chosen = [];
      var inputs = document.querySelectorAll("#teachChecks input");
      for (var i = 0; i < inputs.length; i++) if (inputs[i].checked) chosen.push(inputs[i].value);
      var subject = currentPerson.subject || "Class";
      currentPerson.rooms = chosen.map(function (cls, index) {
        return [cls, subject, "Assigned", roomColors[index % roomColors.length]];
      });
      currentPerson.classes = chosen.length ? chosen.join(", ") : "None";
      var map = {};
      try { map = JSON.parse(localStorage.getItem("oes-teacher-classes-v1") || "{}") || {}; } catch (ignore) {}
      map[currentPerson.name] = chosen;
      try { localStorage.setItem("oes-teacher-classes-v1", JSON.stringify(map)); } catch (ignore) {}
      activeTab = "classes";
      paint(currentPerson);
      render();
      note(currentPerson.name + " can teach " + (chosen.join(", ") || "no class yet") + ".");
    });
    document.getElementById("resetBtn").addEventListener("click", function () {
      if (!currentPerson) return;
      currentPerson.passwordNote = "A temporary password was set for " + currentPerson.name + ": OesStaff2026. Ask them to change it at the next sign-in.";
      document.getElementById("moreBody").textContent = currentPerson.passwordNote;
      showTab("more");
      note("Password reset for " + currentPerson.name + ".");
    });
    document.getElementById("deactivateBtn").addEventListener("click", function () {
      if (!currentPerson) return;
      currentPerson.status = currentPerson.status === "Active" ? "On Leave" : "Active";
      render();
      paint(currentPerson);
      note(currentPerson.name + " is now " + currentPerson.status.toLowerCase() + ".");
    });
    document.getElementById("assignForm").addEventListener("submit", function (event) {
      event.preventDefault();
      if (!currentPerson) return;
      var className = document.getElementById("assignClass").value;
      var subjectName = document.getElementById("assignSubject").value;
      currentPerson.rooms.push([className, subjectName, "New class", "#e8f8ee"]);
      if (currentPerson.classes.indexOf(className) === -1) {
        currentPerson.classes = currentPerson.classes ? currentPerson.classes + ", " + className : className;
      }
      document.getElementById("assignForm").reset();
      render();
      paint(currentPerson);
      showTab("classes");
      note(className + " assigned to " + currentPerson.name + ".");
    });
    function nextTeacherId() {
      var number = staff.length + 1;
      var text = String(number);
      while (text.length < 3) text = "0" + text;
      return "TCH" + text;
    }
    function addTeacher(record) {
      var className = record.className;
      var subjectName = record.subject;
      var person = {
        n: staff.length + 1,
        name: record.name,
        id: nextTeacherId(),
        subject: subjectName,
        classes: className,
        role: record.role || "Subject Teacher",
        status: record.status || "Active",
        years: "New this term",
        email: record.email || record.name.toLowerCase().replace(/[^a-z]+/g, ".") + "@greenfieldschool.edu.ng",
        phone: record.phone || "",
        qual: "B.Ed. " + subjectName,
        joined: "03 Oct 2026",
        address: "Abuja, FCT - Nigeria",
        rooms: [[className, subjectName, "New class", "#e8f8ee"]]
      };
      staff.push(person);
      if (signedUp) { try { sessionStorage.setItem("oesSignedTeachers", JSON.stringify(staff)); } catch (ignore) {} }
      if (!subjects[subjectName]) {
        subjects[subjectName] = true;
        var option = document.createElement("option");
        option.value = subjectName;
        option.textContent = subjectName;
        subjectFilter.appendChild(option);
      }
      selectedId = person.id;
      applySearch();
      var index = -1;
      for (var i = 0; i < visible.length; i++) if (visible[i].id === person.id) index = i;
      page = index === -1 ? 1 : Math.floor(index / pageSize) + 1;
      render();
      paint(person);
      showTab("overview");
      return person;
    }
    function openAdd() {
      document.getElementById("addModal").classList.remove("hidden");
      document.getElementById("addModal").classList.add("flex");
      document.getElementById("newName").focus();
    }
    function closeAdd() {
      document.getElementById("addModal").classList.add("hidden");
      document.getElementById("addModal").classList.remove("flex");
    }
    document.getElementById("addTeacherBtn").addEventListener("click", openAdd);
    document.getElementById("closeAdd").addEventListener("click", closeAdd);
    document.getElementById("addModal").addEventListener("click", function (event) {
      if (event.target.id === "addModal") closeAdd();
    });
    document.getElementById("addForm").addEventListener("submit", function (event) {
      event.preventDefault();
      var person = addTeacher({
        name: document.getElementById("newName").value,
        role: document.getElementById("newRole").value,
        subject: document.getElementById("newSubject").value,
        className: document.getElementById("newClass").value,
        status: document.getElementById("newStatus").value,
        email: document.getElementById("newEmail").value,
        phone: document.getElementById("newPhone").value
      });
      document.getElementById("addForm").reset();
      closeAdd();
      note(person.name + " was added as " + person.id + ". The QR code is attached to the staff report.");
    });
    document.getElementById("importBtn").addEventListener("click", function () {
      document.getElementById("importFile").click();
    });
    document.getElementById("importFile").addEventListener("change", function () {
      var file = this.files && this.files[0];
      if (!file) return;
      var reader = new FileReader();
      reader.onload = function () {
        var lines = String(reader.result).replace(/\r/g, "").split("\n");
        var added = 0;
        for (var i = 0; i < lines.length; i++) {
          if (!lines[i].replace(/\s/g, "")) continue;
          var cells = lines[i].split(",");
          if (i === 0 && /name/i.test(cells[0])) continue;
          var name = (cells[0] || "").replace(/^"|"$/g, "");
          if (!name) continue;
          addTeacher({
            name: name,
            subject: (cells[1] || "Mathematics").replace(/^"|"$/g, ""),
            className: (cells[2] || "JSS 1A").replace(/^"|"$/g, ""),
            role: (cells[3] || "Subject Teacher").replace(/^"|"$/g, ""),
            status: (cells[4] || "Active").replace(/^"|"$/g, ""),
            email: (cells[5] || "").replace(/^"|"$/g, ""),
            phone: (cells[6] || "").replace(/^"|"$/g, "")
          });
          added++;
        }
        note(added + " teacher" + (added === 1 ? "" : "s") + " imported.");
      };
      reader.readAsText(file);
      this.value = "";
    });
    document.getElementById("exportBtn").addEventListener("click", function () {
      function cell(value) {
        return '"' + String(value == null ? "" : value).replace(/"/g, '""') + '"';
      }
      var rows = ["Name,Subject,Class,Role,Status,Email,Phone,Teacher ID"];
      for (var i = 0; i < staff.length; i++) {
        var person = staff[i];
        rows.push([person.name, person.subject, person.classes, person.role, person.status, person.email, person.phone, person.id].map(cell).join(","));
      }
      var blob = new Blob([rows.join("\n")], {type: "text/csv"});
      var link = document.createElement("a");
      link.href = URL.createObjectURL(blob);
      link.download = "greenfield-teachers.csv";
      link.click();
      note("Exported " + staff.length + " teachers.");
    });
    var pupils = [
      {name:"Adaeze Nwosu", id:"STU0142", cls:"JSS 1A", status:"Active", gender:"Female", email:"adaeze.nwosu@greenfieldschool.edu.ng", phone:"08030001142", guardian:"Mrs. Nwosu"},
      {name:"Tunde Bakare", id:"STU0208", cls:"JSS 2B", status:"Active", gender:"Male", email:"tunde.bakare@greenfieldschool.edu.ng", phone:"08030001208", guardian:"Mr. Bakare"},
      {name:"Ngozi Okonkwo", id:"STU0311", cls:"SS 1A", status:"Active", gender:"Female", email:"ngozi.okonkwo@greenfieldschool.edu.ng", phone:"08030001311", guardian:"Mrs. Okonkwo"},
      {name:"Ibrahim Sule", id:"STU0440", cls:"SS 2A", status:"Active", gender:"Male", email:"ibrahim.sule@greenfieldschool.edu.ng", phone:"08030001440", guardian:"Mr. Sule"},
      {name:"Blessing Adeyemi", id:"STU0512", cls:"JSS 3A", status:"On leave", gender:"Female", email:"blessing.adeyemi@greenfieldschool.edu.ng", phone:"08030001512", guardian:"Mrs. Adeyemi"}
    ];
    try {
      var savedPupils = JSON.parse(localStorage.getItem("oes-student-register-v1") || "");
      if (savedPupils && savedPupils.length) pupils = savedPupils;
    } catch (ignore) {}
    var editingPupil = "";
    var pupilClassEdit = "";
    function savePupils() {
      try { localStorage.setItem("oes-student-register-v1", JSON.stringify(pupils)); } catch (ignore) {}
    }
    function pupilEsc(value) {
      return String(value == null ? "" : value).replace(/[&<>"]/g, function (ch) { return {"&":"&amp;","<":"&lt;",">":"&gt;","\"":"&quot;"}[ch]; });
    }
    function nextPupilId() {
      var max = 1000;
      pupils.forEach(function (pupil) {
        var n = parseInt(String(pupil.id).replace(/\D/g, ""), 10);
        if (n > max) max = n;
      });
      return "STU" + String(max + 1).padStart(4, "0");
    }
    var pupilClassFilter = "";
    function classRank(name) {
      var match = String(name || "").toUpperCase().match(/^(JSS|SS)\s*(\d+)\s*([A-Z])?/);
      if (!match) return 10000;
      return (match[1] === "JSS" ? 0 : 100) + (parseInt(match[2], 10) || 0) * 10 + (match[3] ? match[3].charCodeAt(0) : 0);
    }
    function pupilsInView() {
      var list = pupils.filter(function (pupil) { return !pupilClassFilter || pupil.cls === pupilClassFilter; });
      list.sort(function (a, b) {
        var rank = classRank(a.cls) - classRank(b.cls);
        if (rank) return rank;
        if (a.cls < b.cls) return -1;
        if (a.cls > b.cls) return 1;
        return a.name < b.name ? -1 : a.name > b.name ? 1 : 0;
      });
      return list;
    }
    function syncPupilRows() {
      modules.students.rows = pupilsInView().map(function (pupil) { return [pupil.name, pupil.id, pupil.cls, pupil.status]; });
    }
    function paintClassFilters() {
      var bar = document.getElementById("classFilters");
      var counts = {};
      pupils.forEach(function (pupil) { counts[pupil.cls] = (counts[pupil.cls] || 0) + 1; });
      var classes = Object.keys(counts).sort(function (a, b) {
        var rank = classRank(a) - classRank(b);
        return rank || (a < b ? -1 : 1);
      });
      var chips = [{label: "All classes", value: "", count: pupils.length}].concat(classes.map(function (cls) {
        return {label: cls, value: cls, count: counts[cls]};
      }));
      bar.innerHTML = chips.map(function (chip) {
        var on = pupilClassFilter === chip.value;
        return "<button type='button' data-class-filter='" + pupilEsc(chip.value) + "' class='h-8 rounded-full px-3 text-xs font-bold " + (on ? "bg-[#159447] text-white" : "border border-[#e6eef5] bg-[#f7f9fc] text-[#17324d]") + "'>" + pupilEsc(chip.label) + " · " + chip.count + "</button>";
      }).join("");
    }
    var attendanceMarks = {};
    try {
      var savedMarks = JSON.parse(localStorage.getItem("oes-attendance-today-v1") || "");
      if (savedMarks && typeof savedMarks === "object") attendanceMarks = savedMarks;
    } catch (ignore) {}
    var attendanceFilter = "";
    function saveMarks() {
      try { localStorage.setItem("oes-attendance-today-v1", JSON.stringify(attendanceMarks)); } catch (ignore) {}
    }
    function rollPupils() {
      return pupils.filter(function (pupil) { return pupil.status !== "On leave" && pupil.status !== "Graduated"; });
    }
    function attendanceSummary() {
      var classes = {};
      var present = 0, absent = 0, late = 0;
      rollPupils().forEach(function (pupil) {
        if (!classes[pupil.cls]) classes[pupil.cls] = {total: 0, marked: 0};
        classes[pupil.cls].total++;
        var mark = attendanceMarks[pupil.id];
        if (mark === "present") present++;
        else if (mark === "late") late++;
        else if (mark === "absent") absent++;
        if (mark) classes[pupil.cls].marked++;
      });
      var markedClasses = 0, classCount = 0;
      Object.keys(classes).forEach(function (cls) {
        classCount++;
        if (classes[cls].total && classes[cls].marked === classes[cls].total) markedClasses++;
      });
      var attended = present + late;
      var decided = attended + absent;
      return {present: attended, absent: absent, rate: decided ? Math.round(attended / decided * 100) : 0, markedClasses: markedClasses, classCount: classCount, classes: classes};
    }
    function attendanceList() {
      var summary = attendanceSummary();
      var list = pupils.filter(function (pupil) {
        var away = pupil.status === "On leave" || pupil.status === "Graduated";
        if (away) return attendanceFilter === "";
        var mark = attendanceMarks[pupil.id];
        if (attendanceFilter === "present") return mark === "present" || mark === "late";
        if (attendanceFilter === "absent") return mark === "absent";
        if (attendanceFilter === "marked") {
          var info = summary.classes[pupil.cls];
          return info && info.total && info.marked === info.total;
        }
        return true;
      });
      list.sort(function (a, b) {
        var rank = classRank(a.cls) - classRank(b.cls);
        if (rank) return rank;
        if (a.cls < b.cls) return -1;
        if (a.cls > b.cls) return 1;
        return a.name < b.name ? -1 : a.name > b.name ? 1 : 0;
      });
      return list;
    }
    var schoolClasses = [
      {name:"JSS 1A", teacher:"Mr. James Kelvin", students:32, room:"Block A", fresh:false},
      {name:"JSS 1B", teacher:"Mrs. Fatima Bello", students:30, room:"Block A", fresh:false},
      {name:"JSS 2A", teacher:"Mr. James Kelvin", students:28, room:"Block B", fresh:false},
      {name:"SS 1A", teacher:"Mr. Abdul Rahman", students:24, room:"Block C", fresh:false},
      {name:"SS 2A", teacher:"Mrs. Grace Udom", students:22, room:"Lab 1", fresh:false}
    ];
    try {
      var savedClasses = JSON.parse(localStorage.getItem("oes-class-arms-v1") || "");
      if (savedClasses && savedClasses.length) schoolClasses = savedClasses;
    } catch (ignore) {}
    var classCardFilter = "";
    function saveClasses() {
      try { localStorage.setItem("oes-class-arms-v1", JSON.stringify(schoolClasses)); } catch (ignore) {}
    }
    function classTotals() {
      var teachers = {};
      var students = 0;
      var fresh = 0;
      schoolClasses.forEach(function (arm) {
        if (arm.teacher) teachers[arm.teacher] = true;
        students += Number(arm.students) || 0;
        if (arm.fresh) fresh++;
      });
      return {
        classes: schoolClasses.length + 37,
        students: students + 1148,
        teachers: Object.keys(teachers).length + 32,
        arms: fresh + 6
      };
    }
    function classesInView() {
      var list = schoolClasses.filter(function (arm) { return classCardFilter !== "fresh" || arm.fresh; });
      list.sort(function (a, b) {
        var rank = classRank(a.name) - classRank(b.name);
        if (rank) return rank;
        return a.name < b.name ? -1 : a.name > b.name ? 1 : 0;
      });
      return list;
    }
    function markLabel(mark) {
      if (mark === "present") return "Present";
      if (mark === "late") return "Late";
      if (mark === "absent") return "Absent";
      return "Not marked";
    }
    function parseCsv(text) {
      var rows = [];
      var row = [];
      var cell = "";
      var quoted = false;
      var src = String(text).replace(/^\uFEFF/, "");
      for (var i = 0; i < src.length; i++) {
        var ch = src.charAt(i);
        if (quoted) {
          if (ch === '"') {
            if (src.charAt(i + 1) === '"') { cell += '"'; i++; }
            else quoted = false;
          } else cell += ch;
        } else if (ch === '"') quoted = true;
        else if (ch === ",") { row.push(cell.trim()); cell = ""; }
        else if (ch === "\n") { row.push(cell.trim()); rows.push(row); row = []; cell = ""; }
        else if (ch !== "\r") cell += ch;
      }
      if (cell.length || row.length) { row.push(cell.trim()); rows.push(row); }
      return rows.filter(function (line) { return line.join("").length; });
    }
    function addPupil(entry) {
      var name = (entry.name || "").trim();
      if (!name) return null;
      var pupil = {
        name: name,
        id: entry.id || nextPupilId(),
        cls: (entry.cls || "JSS 1A").trim(),
        status: (entry.status || "Active").trim(),
        gender: (entry.gender || "").trim(),
        email: (entry.email || "").trim(),
        phone: (entry.phone || "").trim(),
        guardian: (entry.guardian || "").trim()
      };
      pupils.unshift(pupil);
      return pupil;
    }
    function fillPupilForm(pupil) {
      document.getElementById("studentFormTitle").textContent = pupil ? "Edit " + pupil.name : "Add a student";
      document.getElementById("pupilName").value = pupil ? pupil.name : "";
      document.getElementById("pupilClass").value = pupil ? pupil.cls : "JSS 1A";
      document.getElementById("pupilGender").value = pupil && pupil.gender ? pupil.gender : "Female";
      document.getElementById("pupilStatus").value = pupil && pupil.status ? pupil.status : "Active";
      document.getElementById("pupilEmail").value = pupil ? pupil.email : "";
      document.getElementById("pupilPhone").value = pupil ? pupil.phone : "";
      document.getElementById("pupilGuardian").value = pupil ? pupil.guardian : "";
      editingPupil = pupil ? pupil.id : "";
      document.getElementById("studentPanel").classList.remove("hidden");
    }
    function showPupil(pupil) {
      var detail = document.getElementById("moduleDetail");
      detail.classList.remove("hidden");
      detail.innerHTML = "<div class='flex flex-wrap items-start justify-between gap-3'><div><p class='m-0 text-xs font-bold uppercase text-[#159447]'>" + pupilEsc(pupil.id) + "</p><h3 class='m-0 mt-1 text-lg font-extrabold'>" + pupilEsc(pupil.name) + "</h3><p class='m-0 text-sm text-[#6b7f93]'>" + pupilEsc(pupil.cls) + " · " + pupilEsc(pupil.status) + "</p></div><div class='flex gap-2'><button class='h-9 rounded-lg border border-[#e6eef5] px-3 text-xs font-bold' type='button' data-pupil-edit='" + pupilEsc(pupil.id) + "'>Edit</button><button class='h-9 rounded-lg border border-[#f3c1cb] px-3 text-xs font-bold text-[#e11d48]' type='button' data-pupil-delete='" + pupilEsc(pupil.id) + "'>Delete</button></div></div><dl class='mt-4 grid gap-3 sm:grid-cols-2'><div><dt class='text-xs font-bold text-[#6b7f93]'>Gender</dt><dd class='m-0 font-semibold'>" + pupilEsc(pupil.gender || "—") + "</dd></div><div><dt class='text-xs font-bold text-[#6b7f93]'>Guardian</dt><dd class='m-0 font-semibold'>" + pupilEsc(pupil.guardian || "—") + "</dd></div><div><dt class='text-xs font-bold text-[#6b7f93]'>Email</dt><dd class='m-0 font-semibold'>" + pupilEsc(pupil.email || "—") + "</dd></div><div><dt class='text-xs font-bold text-[#6b7f93]'>Phone</dt><dd class='m-0 font-semibold'>" + pupilEsc(pupil.phone || "—") + "</dd></div></dl>";
    }
    var modules = {
      dashboard: {title:"Dashboard", lead:"Today at Greenfield International School.", table:"Recent activity", columns:["Area","Detail","Status"], rows:[["Students","1,284 enrolled","Open"],["Staff","86 teachers","Open"],["Attendance","94% marked today","Ready"],["Fees","₦4.2m collected this term","Ready"]], stats:[["1,284","Students"],["86","Teachers"],["94%","Attendance"],["12","Reports"]]},
      students: {title:"Students", lead:"Class lists for the current session. Add one student, or upload a CSV of profiles.", table:"Student register", columns:["Student","ID","Class","Status"], rows:[], stats:[["1,284","Students"],["42","Classes"],["1,196","Present today"],["88","Absent"]]},
      classes: {title:"Classes", lead:"Arms, class teachers and size. Add a class and the cards follow.", table:"Class arms", columns:["Class","Teacher","Students","Room"], rows:[], stats:[]},
      attendance: {title:"Attendance", lead:"Mark who is here. The coloured cards follow this register.", table:"Today", columns:["Student","ID","Class","Mark"], rows:[], stats:[]},
      assignments: {title:"Assignments", lead:"Work set for the current week.", table:"Open assignments", columns:["Title","Class","Subject","Due"], rows:[["Fractions worksheet","JSS 1A","Mathematics","06 Oct"],["Essay: My school","JSS 1","English Language","07 Oct"],["Motion graphs","SS 1A","Physics","08 Oct"],["Periodic table","SS 2A","Chemistry","09 Oct"]], stats:[["18","Open"],["46","Submitted"],["12","Marked"],["4","Due this week"]]},
      exams: {title:"Tests & Exams", lead:"Tests and examinations on the calendar.", table:"Schedule", columns:["Paper","Class","Date","Status"], rows:[["Mathematics CA 2","JSS 1","10 Oct","Scheduled"],["English test","JSS 2","11 Oct","Scheduled"],["Physics practical","SS 1","14 Oct","Draft"],["Mid-term exams","All","21 Oct","Planned"]], stats:[["8","This month"],["3","Draft"],["5","Scheduled"],["1","In progress"]]},
      results: {title:"Results", lead:"Subject averages for third term.", table:"Class averages", columns:["Class","Subject","Average","Grade"], rows:[["JSS 1A","Mathematics","74%","B"],["JSS 1B","Basic Science","81%","A"],["SS 1A","Physics","68%","C"],["SS 2A","Chemistry","77%","B"],["JSS 3A","Civic Education","83%","A"]], stats:[["74%","School average"],["81%","Best class"],["6","Below 50%"],["42","Broadsheets"]]},
      communication: {title:"Communication", lead:"Messages to staff, students and parents.", table:"Recent messages", columns:["To","Subject","From","Sent"], rows:[["JSS 1 parents","Pickup time change","Admin","Today"],["All teachers","Staff meeting","Mr. Daniel Okafor","Yesterday"],["SS 2","Lab safety","Mrs. Grace Udom","02 Oct"],["Fee defaulters","Balance reminder","Bursar","01 Oct"]], stats:[["24","Sent this week"],["6","Unread replies"],["3","Scheduled"],["1","Draft"]]},
      pickup: {title:"Pickup / QR Code", lead:"Generate and check student pickup codes.", table:"Pickup board", columns:["Student","Class","Code","Status"], rows:[["Adaeze Nwosu","JSS 1A","PK-1421","Ready"],["Tunde Bakare","JSS 2B","PK-2084","Used today"],["Ngozi Okonkwo","SS 1A","PK-3110","Ready"],["Ibrahim Sule","SS 2A","PK-4402","Waiting"]], stats:[["86","Codes today"],["54","Used"],["32","Waiting"],["4","Not generated"]]},
      calendar: {title:"Calendar", lead:"School events for October 2026.", table:"Upcoming", columns:["Date","Event","Audience","Place"], rows:[["06 Oct","Staff meeting","Teachers","Hall"],["10 Oct","CA 2 begins","Students","Classrooms"],["18 Oct","Open day","Parents","Hall"],["21 Oct","Mid-term exams","All","School"]], stats:[["4","This month"],["1","Today"],["2","Exams"],["1","Parents"]]},
      fees: {title:"School Fees", lead:"Collections and outstanding balances.", table:"By class", columns:["Class","Billed","Collected","Outstanding"], rows:[["JSS 1A","₦1,280,000","₦1,120,000","₦160,000"],["JSS 1B","₦1,200,000","₦1,050,000","₦150,000"],["SS 1A","₦1,440,000","₦1,200,000","₦240,000"],["SS 2A","₦1,320,000","₦980,000","₦340,000"]], stats:[["₦12.4m","Billed"],["₦8.2m","Collected"],["₦4.2m","Outstanding"],["186","Students owing"]]},
      reports: {title:"Reports", lead:"Open a school report for 2024/2025, third term.", table:"Available reports", columns:["Report","Period","Owner","Status"], rows:[["Attendance summary","Third term","Admin","Ready"],["Result broadsheet","Third term","Exam office","Ready"],["Fee collection","Third term","Bursar","Ready"],["Staff attendance","This week","Admin","Ready"],["Student population","2024/2025","Admin","Ready"]], stats:[["12","Reports"],["5","Ready"],["94%","Attendance"],["₦8.2m","Fees collected"]]},
      settings: {title:"Settings", lead:"School profile for this session.", table:"", columns:[], rows:[], stats:[]},
      help: {title:"Help & Support", lead:"How to use the admin screens.", table:"Topics", columns:["Topic","Where","Action"], rows:[["Add a teacher","Staff / Teachers","Use Add Teacher"],["Import a CSV","Staff / Teachers","Name, Subject, Class, Role, Status, Email, Phone"],["Assign a class","Teacher profile","Assign Classes"],["Download a report","Reports","Open, then Export"],["Reset a password","Teacher profile","Reset Password"]], stats:[["info@oes.com.ng","Email"],["Admin","Signed in as"],["2024/2025","Session"],["Third term","Term"]]}
    };
    syncPupilRows();
    var schoolRoles = [
      {name:"Administrator", school:"Greenfield International School", description:"Runs the school admin"},
      {name:"Proprietor", school:"Greenfield International School", description:"School owner"},
      {name:"Teacher", school:"Greenfield International School", description:"Teaches assigned classes"},
      {name:"Parent", school:"Greenfield International School", description:"Follows a child's school activity"},
      {name:"Student", school:"Greenfield International School", description:"Attends classes"}
    ];
    var roleHolders = [
      {name:"Mr. Daniel Okafor", role:"Administrator"},
      {name:"Mrs. Mary Okafor", role:"Parent"},
      {name:"David Okafor", role:"Student"}
    ];
    function holders() {
      var list = roleHolders.slice();
      staff.forEach(function (person) {
        var known = false;
        for (var i = 0; i < list.length; i++) if (list[i].name === person.name) known = true;
        if (!known) list.push({name: person.name, role: person.systemRole || "Teacher"});
      });
      return list;
    }
    function paintRoles() {
      var people = holders();
      document.getElementById("assignPerson").innerHTML = people.map(function (person) {
        return "<option>" + person.name + "</option>";
      }).join("");
      document.getElementById("assignRole").innerHTML = schoolRoles.map(function (role) {
        return "<option>" + role.name + "</option>";
      }).join("");
      document.getElementById("roleBody").innerHTML = schoolRoles.map(function (role) {
        var names = people.filter(function (person) { return person.role === role.name; }).map(function (person) { return person.name; });
        return "<tr class='border-t border-[#eef2f6]'><td class='px-3 py-3 font-bold'>" + role.name + "</td><td class='px-3 py-3'>" + role.school + "</td><td class='break-words px-3 py-3'>" + role.description + "</td><td class='break-words px-3 py-3'>" + (names.length ? names.join(", ") : "Nobody yet") + "</td></tr>";
      }).join("");
    }
    document.getElementById("createRoleForm").addEventListener("submit", function (event) {
      event.preventDefault();
      var name = document.getElementById("roleName").value.trim();
      var noteBox = document.getElementById("roleCreateNote");
      var exists = false;
      for (var i = 0; i < schoolRoles.length; i++) if (schoolRoles[i].name.toLowerCase() === name.toLowerCase()) exists = true;
      if (!name || exists) {
        noteBox.textContent = exists ? name + " already exists." : "Enter a role name.";
        noteBox.classList.remove("hidden");
        return;
      }
      schoolRoles.push({name: name, school: document.getElementById("roleSchool").value.trim() || "Greenfield International School", description: document.getElementById("roleDesc").value.trim() || "Custom school role"});
      this.reset();
      document.getElementById("roleSchool").value = "Greenfield International School";
      noteBox.textContent = "Created " + name + ".";
      noteBox.classList.remove("hidden");
      paintRoles();
    });
    document.getElementById("assignRoleForm").addEventListener("submit", function (event) {
      event.preventDefault();
      var personName = document.getElementById("assignPerson").value;
      var roleName = document.getElementById("assignRole").value;
      var found = false;
      for (var i = 0; i < roleHolders.length; i++) {
        if (roleHolders[i].name === personName) { roleHolders[i].role = roleName; found = true; }
      }
      if (!found) roleHolders.push({name: personName, role: roleName});
      for (var j = 0; j < staff.length; j++) if (staff[j].name === personName) staff[j].systemRole = roleName;
      var noteBox = document.getElementById("roleAssignNote");
      noteBox.textContent = "Assigned " + roleName + " to " + personName + ".";
      noteBox.classList.remove("hidden");
      paintRoles();
    });
    function showView(name) {
      if (!modules[name] && name !== "teachers" && name !== "roles") name = "teachers";
      document.getElementById("view-teachers").classList.toggle("hidden", name !== "teachers");
      document.getElementById("view-roles").classList.toggle("hidden", name !== "roles");
      document.getElementById("view-module").classList.toggle("hidden", name === "teachers" || name === "roles");
      var links = document.querySelectorAll("#sideNav .nav-link");
      for (var i = 0; i < links.length; i++) {
        var on = links[i].getAttribute("data-view") === name;
        links[i].classList.toggle("bg-[#1f9d55]", on);
        links[i].classList.toggle("text-white", on);
        links[i].classList.toggle("hover:bg-white/10", !on);
      }
      if (location.hash !== "#" + name) history.replaceState(null, "", "#" + name);
      if (name === "roles") paintRoles();
      if (name === "teachers" || name === "roles") return;
      var module = modules[name];
      document.getElementById("moduleCrumb").innerHTML = "Dashboard <span class='px-1'>›</span> <span class='font-semibold text-[#17324d]'>" + module.title + "</span>";
      document.getElementById("moduleTitle").textContent = module.title;
      document.getElementById("moduleLead").textContent = module.lead;
      var attendanceNow = name === "attendance" ? attendanceSummary() : null;
      if (attendanceNow) {
        var tones = {
          present: ["border-[#b7e7c8] bg-[#e8f8ee]", "text-[#0e6b34]", "text-[#137a3a]"],
          absent: ["border-[#f3c1cb] bg-[#fdecef]", "text-[#e11d48]", "text-[#be123c]"],
          rate: ["border-[#c5d8fb] bg-[#e8f1ff]", "text-[#1d4ed8]", "text-[#1e40af]"],
          marked: ["border-[#f3ddb0] bg-[#fff6e5]", "text-[#b45309]", "text-[#92400e]"]
        };
        var cards = [
          ["present", attendanceNow.present.toLocaleString(), "Present"],
          ["absent", attendanceNow.absent.toLocaleString(), "Absent"],
          ["rate", attendanceNow.rate + "%", "School rate"],
          ["marked", String(attendanceNow.markedClasses), "Classes marked"]
        ];
        document.getElementById("moduleStats").innerHTML = cards.map(function (card) {
          var tone = tones[card[0]];
          var on = attendanceFilter === card[0] || (card[0] === "rate" && !attendanceFilter);
          return "<button type='button' data-attendance-filter='" + card[0] + "' class='min-w-0 rounded-2xl border p-3.5 text-left shadow-sm " + tone[0] + (on ? " ring-2 ring-[#17324d] ring-offset-2" : "") + "'><b class='block break-words text-2xl " + tone[1] + "'>" + card[1] + "</b><div class='text-xs font-semibold leading-snug " + tone[2] + "'>" + card[2] + "</div></button>";
        }).join("");
        var noticeStrong = document.querySelector("[data-notice='0'] strong");
        var noticeDetail = document.querySelector("[data-notice='0'] span.block");
        if (noticeStrong) noticeStrong.textContent = attendanceNow.absent + (attendanceNow.absent === 1 ? " student absent today" : " students absent today");
        if (noticeDetail) noticeDetail.textContent = "Attendance is " + attendanceNow.rate + "% across " + attendanceNow.classCount + (attendanceNow.classCount === 1 ? " class." : " classes.");
        modules.attendance.columns = ["Student", "ID", "Class", "Mark"];
        modules.attendance.rows = attendanceList().map(function (pupil) {
          var away = pupil.status === "On leave" || pupil.status === "Graduated";
          return [pupil.name, pupil.id, pupil.cls, away ? pupil.status : markLabel(attendanceMarks[pupil.id])];
        });
      } else if (name === "classes") {
        var totals = classTotals();
        var classTones = {
          classes: ["border-[#b7e7c8] bg-[#e8f8ee]", "text-[#0e6b34]", "text-[#137a3a]"],
          students: ["border-[#c5d8fb] bg-[#e8f1ff]", "text-[#1d4ed8]", "text-[#1e40af]"],
          teachers: ["border-[#f3ddb0] bg-[#fff6e5]", "text-[#b45309]", "text-[#92400e]"],
          arms: ["border-[#ddd6fe] bg-[#f5f3ff]", "text-[#6d28d9]", "text-[#5b21b6]"]
        };
        var classCards = [
          ["classes", totals.classes.toLocaleString(), "Classes"],
          ["students", totals.students.toLocaleString(), "Students"],
          ["teachers", String(totals.teachers), "Class teachers"],
          ["arms", String(totals.arms), "New arms"]
        ];
        document.getElementById("moduleStats").innerHTML = classCards.map(function (card) {
          var tone = classTones[card[0]];
          var on = classCardFilter === "fresh" ? card[0] === "arms" : card[0] === "classes";
          return "<button type='button' data-class-card='" + card[0] + "' class='min-w-0 rounded-2xl border p-3.5 text-left shadow-sm " + tone[0] + (on ? " ring-2 ring-[#17324d] ring-offset-2" : "") + "'><b class='block break-words text-2xl " + tone[1] + "'>" + card[1] + "</b><div class='text-xs font-semibold leading-snug " + tone[2] + "'>" + card[2] + "</div></button>";
        }).join("");
        modules.classes.rows = classesInView().map(function (arm) { return [arm.name, arm.teacher, String(arm.students), arm.room]; });
      } else document.getElementById("moduleStats").innerHTML = module.stats.map(function (stat) {
        return "<article class='min-w-0 break-words rounded-2xl border border-[#edf2f7] bg-white p-3.5 shadow-sm'><b class='block break-words text-2xl'>" + stat[0] + "</b><div class='text-xs font-semibold leading-snug text-[#6b7f93]'>" + stat[1] + "</div></article>";
      }).join("");
      var card = document.getElementById("moduleTableCard");
      card.classList.toggle("hidden", module.columns.length === 0);
      document.getElementById("settingsForm").classList.toggle("hidden", name !== "settings");
      document.getElementById("addStudentBtn").classList.toggle("hidden", name !== "students");
      document.getElementById("addClassBtn").classList.toggle("hidden", name !== "classes");
      document.getElementById("uploadStudentsBtn").classList.toggle("hidden", name !== "students");
      document.getElementById("classFilters").classList.toggle("hidden", name !== "students");
      if (name !== "students") document.getElementById("studentPanel").classList.add("hidden");
      if (name !== "classes") document.getElementById("classPanel").classList.add("hidden");
      var shownPupils = name === "students" ? pupilsInView() : [];
      var attendanceTitles = {present: "Present", absent: "Absent", marked: "Classes marked"};
      document.getElementById("moduleTableTitle").textContent = name === "students" ? module.table + (pupilClassFilter ? " · " + pupilClassFilter : "") + " · " + shownPupils.length.toLocaleString() + (shownPupils.length === 1 ? " profile" : " profiles") : name === "attendance" ? "Today · " + (attendanceTitles[attendanceFilter] || "All students") : name === "classes" ? (classCardFilter === "fresh" ? "New arms" : "Class arms") : module.table;
      document.getElementById("moduleHead").innerHTML = "<tr>" + module.columns.map(function (column) { return "<th class='px-3 py-3'>" + column + "</th>"; }).join("") + (name === "reports" || name === "students" || name === "attendance" || name === "classes" ? "<th class='px-3 py-3'>Action</th>" : "") + "</tr>";
      if (name === "students") {
        paintClassFilters();
        var studentHtml = "";
        var lastClass = "";
        if (!shownPupils.length) studentHtml = "<tr><td class='px-3 py-6 text-sm text-[#6b7f93]' colspan='5'>No students in this class.</td></tr>";
        shownPupils.forEach(function (pupil) {
          if (pupil.cls !== lastClass) {
            lastClass = pupil.cls;
            var inClass = 0;
            shownPupils.forEach(function (item) { if (item.cls === pupil.cls) inClass++; });
            studentHtml += "<tr class='bg-[#f3faf6]'><td class='px-3 py-2 text-xs font-extrabold uppercase tracking-wide text-[#0e6b34]' colspan='5'>" + pupilEsc(pupil.cls) + " · " + inClass + (inClass === 1 ? " student" : " students") + "</td></tr>";
          }
          studentHtml += "<tr class='border-t border-[#eef2f6]'><td class='break-words px-3 py-3'><button class='font-bold text-[#17324d] hover:text-[#159447] hover:underline' type='button' data-pupil-class='" + pupilEsc(pupil.id) + "'>" + pupilEsc(pupil.name) + "</button></td><td class='break-words px-3 py-3'>" + pupilEsc(pupil.id) + "</td><td class='break-words px-3 py-3'>" + pupilEsc(pupil.cls) + "</td><td class='break-words px-3 py-3'>" + pupilEsc(pupil.status) + "</td><td class='whitespace-nowrap px-3 py-3'><button class='mr-1 rounded-lg border border-[#b7e7c8] px-2 py-1 text-xs font-bold text-[#159447]' type='button' data-pupil-view='" + pupilEsc(pupil.id) + "'>View</button><button class='mr-1 rounded-lg border border-[#e6eef5] px-2 py-1 text-xs font-bold' type='button' data-pupil-edit='" + pupilEsc(pupil.id) + "'>Edit</button><button class='rounded-lg border border-[#f3c1cb] px-2 py-1 text-xs font-bold text-[#e11d48]' type='button' data-pupil-delete='" + pupilEsc(pupil.id) + "'>Delete</button></td></tr>";
        });
        document.getElementById("moduleBody").innerHTML = studentHtml;
      } else if (name === "attendance") {
        var markedNow = attendanceList();
        var rollHtml = "";
        var lastRoll = "";
        if (!markedNow.length) rollHtml = "<tr><td class='px-3 py-6 text-sm text-[#6b7f93]' colspan='5'>Nobody in this list yet. Mark a student, or choose another card.</td></tr>";
        markedNow.forEach(function (pupil) {
          if (pupil.cls !== lastRoll) {
            lastRoll = pupil.cls;
            var info = attendanceNow.classes[pupil.cls];
            rollHtml += "<tr class='bg-[#f8fafc]'><td class='px-3 py-2 text-xs font-extrabold uppercase tracking-wide text-[#17324d]' colspan='4'>" + pupilEsc(pupil.cls) + (info ? " · " + info.marked + " of " + info.total + " marked" : " · not on today's roll") + "</td><td class='px-3 py-2 text-right'>" + (info ? "<button class='rounded-lg bg-[#159447] px-2 py-1 text-xs font-bold text-white' type='button' data-attend-class='" + pupilEsc(pupil.cls) + "'>Mark class present</button>" : "") + "</td></tr>";
          }
          var away = pupil.status === "On leave" || pupil.status === "Graduated";
          var mark = attendanceMarks[pupil.id] || "";
          function attendButton(kind, label, onClass, offClass) {
            return "<button class='mr-1 rounded-lg px-2 py-1 text-xs font-bold " + (mark === kind ? onClass : offClass) + "' type='button' data-attend='" + kind + "' data-attend-id='" + pupilEsc(pupil.id) + "'>" + label + "</button>";
          }
          var actions = away ? "<span class='text-xs font-bold text-[#6b7f93]'>" + pupilEsc(pupil.status) + "</span>" : attendButton("present", "Present", "bg-[#159447] text-white", "border border-[#b7e7c8] text-[#159447]") + attendButton("late", "Late", "bg-[#b45309] text-white", "border border-[#f3ddb0] text-[#b45309]") + attendButton("absent", "Absent", "bg-[#e11d48] text-white", "border border-[#f3c1cb] text-[#e11d48]");
          var pill = away ? pupil.status : markLabel(mark);
          var pillClass = mark === "present" ? "text-[#0e6b34]" : mark === "late" ? "text-[#b45309]" : mark === "absent" ? "text-[#e11d48]" : "text-[#6b7f93]";
          rollHtml += "<tr class='border-t border-[#eef2f6]'><td class='break-words px-3 py-3'>" + pupilEsc(pupil.name) + "</td><td class='px-3 py-3'>" + pupilEsc(pupil.id) + "</td><td class='px-3 py-3'>" + pupilEsc(pupil.cls) + "</td><td class='px-3 py-3 font-bold " + pillClass + "'>" + pupilEsc(pill) + "</td><td class='whitespace-nowrap px-3 py-3'>" + actions + "</td></tr>";
        });
        document.getElementById("moduleBody").innerHTML = rollHtml;
      } else if (name === "classes") {
        var armsNow = classesInView();
        var armHtml = armsNow.length ? "" : "<tr><td class='px-3 py-6 text-sm text-[#6b7f93]' colspan='5'>No new arms yet. Use Add class.</td></tr>";
        armsNow.forEach(function (arm) {
          armHtml += "<tr class='border-t border-[#eef2f6]'><td class='px-3 py-3 font-bold'>" + pupilEsc(arm.name) + (arm.fresh ? " <span class='ml-1 rounded-full bg-[#f5f3ff] px-2 py-0.5 text-[10px] font-extrabold uppercase text-[#6d28d9]'>New</span>" : "") + "</td><td class='px-3 py-3'><button class='font-bold text-[#17324d] hover:text-[#159447] hover:underline' type='button' data-open-teacher='" + pupilEsc(arm.teacher) + "'>" + pupilEsc(arm.teacher) + "</button></td><td class='px-3 py-3'>" + pupilEsc(arm.students) + "</td><td class='px-3 py-3'>" + pupilEsc(arm.room) + "</td><td class='px-3 py-3'><button class='rounded-lg border border-[#f3c1cb] px-2 py-1 text-xs font-bold text-[#e11d48]' type='button' data-class-delete='" + pupilEsc(arm.name) + "'>Delete</button></td></tr>";
        });
        document.getElementById("moduleBody").innerHTML = armHtml;
      } else document.getElementById("moduleBody").innerHTML = module.rows.map(function (row, index) {
        return "<tr class='border-t border-[#eef2f6]'>" + row.map(function (cell) { return "<td class='break-words px-3 py-3'>" + cell + "</td>"; }).join("") + (name === "reports" ? "<td class='px-3 py-3'><button class='rounded-lg border border-[#b7e7c8] px-3 py-1 text-xs font-bold text-[#159447]' type='button' data-report='" + index + "'>Open</button></td>" : "") + "</tr>";
      }).join("");
      document.getElementById("moduleDetail").classList.add("hidden");
      if (name === "students" && pupilClassEdit) {
        var classPupil = null;
        for (var classIndex = 0; classIndex < pupils.length; classIndex++) if (pupils[classIndex].id === pupilClassEdit) classPupil = pupils[classIndex];
        if (classPupil) {
          var classDetail = document.getElementById("moduleDetail");
          var classList = ["JSS 1A", "JSS 1B", "JSS 2A", "JSS 2B", "JSS 3A", "JSS 3B", "SS 1A", "SS 1B", "SS 2A", "SS 2B", "SS 3A", "SS 3B"];
          var classChoices = classList.map(function (cls) {
            return "<option" + (cls === classPupil.cls ? " selected" : "") + ">" + pupilEsc(cls) + "</option>";
          }).join("");
          if (classPupil.cls && classList.indexOf(classPupil.cls) < 0) classChoices = "<option selected>" + pupilEsc(classPupil.cls) + "</option>" + classChoices;
          classDetail.classList.remove("hidden");
          classDetail.innerHTML = "<h3 class='m-0 font-extrabold'>Update " + pupilEsc(classPupil.name) + "</h3><p class='mt-1 text-sm text-[#6b7f93]'>Choose the class this student is in.</p><label class='mt-3 grid max-w-xs gap-1 text-xs font-bold text-[#6b7f93]'>Class<select id='pupilClassPick' class='h-10 rounded-xl border border-[#d7e2ec] bg-white px-2 text-sm font-semibold text-[#17324d]'>" + classChoices + "</select></label><button class='mt-3 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white' type='button' data-save-pupil-class='" + pupilEsc(classPupil.id) + "'>Save class</button>";
        }
      }
    }
    document.getElementById("moduleStats").addEventListener("click", function (event) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      var classCard = el && el.closest ? el.closest("[data-class-card]") : null;
      if (classCard) {
        var key = classCard.getAttribute("data-class-card");
        classCardFilter = key === "arms" ? (classCardFilter === "fresh" ? "" : "fresh") : "";
        showView("classes");
        return;
      }
      var card = el && el.closest ? el.closest("[data-attendance-filter]") : null;
      if (!card) return;
      var next = card.getAttribute("data-attendance-filter");
      attendanceFilter = next === "rate" ? "" : (attendanceFilter === next ? "" : next);
      showView("attendance");
    });
    function applyAttendance(event) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      var one = el && el.closest ? el.closest("[data-attend-id]") : null;
      var whole = !one && el && el.closest ? el.closest("[data-attend-class]") : null;
      if (!one && !whole) return false;
      if (whole) {
        var cls = whole.getAttribute("data-attend-class");
        rollPupils().forEach(function (pupil) { if (pupil.cls === cls) attendanceMarks[pupil.id] = "present"; });
        saveMarks();
        showView("attendance");
        note(cls + " marked present.");
        return true;
      }
      var id = one.getAttribute("data-attend-id");
      var kind = one.getAttribute("data-attend");
      if (attendanceMarks[id] === kind) delete attendanceMarks[id];
      else attendanceMarks[id] = kind;
      saveMarks();
      showView("attendance");
      return true;
    }
    document.getElementById("classFilters").addEventListener("click", function (event) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      var chip = el && el.closest ? el.closest("[data-class-filter]") : null;
      if (!chip) return;
      pupilClassFilter = chip.getAttribute("data-class-filter");
      syncPupilRows();
      showView("students");
    });
    document.getElementById("sideNav").addEventListener("click", function (event) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      var link = el && el.closest ? el.closest("[data-view]") : null;
      if (!link) return;
      event.preventDefault();
      showView(link.getAttribute("data-view"));
    });
    document.getElementById("addStudentBtn").addEventListener("click", function () { fillPupilForm(null); });
    document.getElementById("studentFormClose").addEventListener("click", function () {
      editingPupil = "";
      document.getElementById("studentPanel").classList.add("hidden");
    });
    document.getElementById("studentForm").addEventListener("submit", function (event) {
      event.preventDefault();
      var entry = {
        name: document.getElementById("pupilName").value,
        cls: document.getElementById("pupilClass").value,
        gender: document.getElementById("pupilGender").value,
        status: document.getElementById("pupilStatus").value,
        email: document.getElementById("pupilEmail").value,
        phone: document.getElementById("pupilPhone").value,
        guardian: document.getElementById("pupilGuardian").value
      };
      if (editingPupil) {
        for (var i = 0; i < pupils.length; i++) if (pupils[i].id === editingPupil) {
          entry.id = pupils[i].id;
          pupils[i] = entry;
        }
        note(entry.name + " was updated.");
      } else {
        var created = addPupil(entry);
        note(created.name + " was added as " + created.id + ".");
      }
      editingPupil = "";
      pupilClassFilter = entry.cls;
      savePupils();
      syncPupilRows();
      document.getElementById("studentPanel").classList.add("hidden");
      showView("students");
    });
    document.getElementById("uploadStudentsBtn").addEventListener("click", function () {
      document.getElementById("studentFile").click();
    });
    document.getElementById("studentFile").addEventListener("change", function () {
      var file = this.files && this.files[0];
      if (!file) return;
      var reader = new FileReader();
      reader.onload = function () {
        var lines = parseCsv(reader.result);
        var added = 0;
        var start = 0;
        var map = {name:0, cls:1, gender:2, status:3, email:4, phone:5, guardian:6};
        if (lines.length && /name|student/i.test(lines[0][0] || "")) {
          map = {};
          lines[0].forEach(function (label, index) {
            var key = String(label).toLowerCase();
            if (/name|student/.test(key) && map.name == null) map.name = index;
            else if (/class/.test(key)) map.cls = index;
            else if (/gender/.test(key)) map.gender = index;
            else if (/status/.test(key)) map.status = index;
            else if (/email/.test(key)) map.email = index;
            else if (/phone/.test(key)) map.phone = index;
            else if (/guardian|parent/.test(key)) map.guardian = index;
            else if (/\bid\b|student id/.test(key)) map.id = index;
          });
          start = 1;
        }
        function cell(row, key) { return map[key] == null ? "" : (row[map[key]] || ""); }
        for (var i = start; i < lines.length; i++) {
          var incoming = {name: cell(lines[i], "name"), id: cell(lines[i], "id"), cls: cell(lines[i], "cls"), gender: cell(lines[i], "gender"), status: cell(lines[i], "status"), email: cell(lines[i], "email"), phone: cell(lines[i], "phone"), guardian: cell(lines[i], "guardian")};
          if (!incoming.name.trim()) continue;
          var existing = null;
          if (incoming.id) for (var j = 0; j < pupils.length; j++) if (pupils[j].id === incoming.id) existing = pupils[j];
          if (existing) {
            existing.name = incoming.name;
            if (incoming.cls) existing.cls = incoming.cls;
            if (incoming.gender) existing.gender = incoming.gender;
            if (incoming.status) existing.status = incoming.status;
            if (incoming.email) existing.email = incoming.email;
            if (incoming.phone) existing.phone = incoming.phone;
            if (incoming.guardian) existing.guardian = incoming.guardian;
          } else addPupil(incoming);
          added++;
        }
        pupilClassFilter = "";
        savePupils();
        syncPupilRows();
        showView("students");
        note(added + " student profile" + (added === 1 ? "" : "s") + " uploaded.");
      };
      reader.readAsText(file);
      this.value = "";
    });
    document.getElementById("studentTemplate").addEventListener("click", function () {
      var csv = "Name,Class,Gender,Status,Email,Phone,Guardian\nAmaka Eze,JSS 1A,Female,Active,amaka.eze@greenfieldschool.edu.ng,08031234567,Mrs. Eze\n";
      var blob = new Blob([csv], {type: "text/csv"});
      var link = document.createElement("a");
      link.href = URL.createObjectURL(blob);
      link.download = "student-profiles-template.csv";
      link.click();
    });
    function onPupilClick(event) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      var classOpen = el && el.closest ? el.closest("[data-pupil-class]") : null;
      if (classOpen) {
        pupilClassEdit = classOpen.getAttribute("data-pupil-class");
        showView("students");
        return true;
      }
      var classSave = el && el.closest ? el.closest("[data-save-pupil-class]") : null;
      if (classSave) {
        var saveId = classSave.getAttribute("data-save-pupil-class");
        var pick = document.getElementById("pupilClassPick");
        var savedName = "";
        for (var p = 0; p < pupils.length; p++) {
          if (pupils[p].id !== saveId || !pick) continue;
          pupils[p].cls = pick.value;
          savedName = pupils[p].name;
        }
        savePupils();
        syncPupilRows();
        pupilClassEdit = "";
        showView("students");
        if (savedName) note(savedName + " is now in " + (pick ? pick.value : "the selected class") + ".");
        return true;
      }
      var pupilBtn = el && el.closest ? el.closest("[data-pupil-view],[data-pupil-edit],[data-pupil-delete]") : null;
      if (!pupilBtn) return false;
      var id = pupilBtn.getAttribute("data-pupil-view") || pupilBtn.getAttribute("data-pupil-edit") || pupilBtn.getAttribute("data-pupil-delete");
      var pupil = null;
      for (var p = 0; p < pupils.length; p++) if (pupils[p].id === id) pupil = pupils[p];
      if (!pupil) return true;
      if (pupilBtn.hasAttribute("data-pupil-delete")) {
        pupils = pupils.filter(function (item) { return item.id !== id; });
        savePupils();
        syncPupilRows();
        showView("students");
        note(pupil.name + " was removed from the register.");
        return true;
      }
      if (pupilBtn.hasAttribute("data-pupil-edit")) { fillPupilForm(pupil); return true; }
      showPupil(pupil);
      return true;
    }
    document.getElementById("addClassBtn").addEventListener("click", function () {
      document.getElementById("classForm").reset();
      document.getElementById("armStudents").value = "0";
      document.getElementById("classPanel").classList.remove("hidden");
      document.getElementById("armName").focus();
    });
    document.getElementById("classFormClose").addEventListener("click", function () {
      document.getElementById("classPanel").classList.add("hidden");
    });
    document.getElementById("classForm").addEventListener("submit", function (event) {
      event.preventDefault();
      var armName = document.getElementById("armName").value.trim();
      var taken = false;
      for (var i = 0; i < schoolClasses.length; i++) if (schoolClasses[i].name.toLowerCase() === armName.toLowerCase()) taken = true;
      if (!armName || taken) {
        note(taken ? armName + " already exists." : "Enter a class name.");
        return;
      }
      schoolClasses.push({
        name: armName,
        teacher: document.getElementById("armTeacher").value.trim(),
        students: parseInt(document.getElementById("armStudents").value, 10) || 0,
        room: document.getElementById("armRoom").value.trim(),
        fresh: true
      });
      saveClasses();
      classCardFilter = "";
      document.getElementById("classPanel").classList.add("hidden");
      showView("classes");
      note(armName + " was added.");
    });
    document.getElementById("moduleBody").addEventListener("click", function (event) {
      var classEl = event.target;
      if (classEl && classEl.nodeType !== 1) classEl = classEl.parentElement;
      var teacherOpen = classEl && classEl.closest ? classEl.closest("[data-open-teacher]") : null;
      if (teacherOpen) {
        var teacherName = teacherOpen.getAttribute("data-open-teacher");
        var teacher = null;
        for (var teacherIndex = 0; teacherIndex < staff.length; teacherIndex++) if (staff[teacherIndex].name === teacherName) teacher = staff[teacherIndex];
        if (!teacher) {
          note(teacherName + " is not on the teacher list.");
          return;
        }
        showView("teachers");
        openTeacher(teacher.id);
        return;
      }
      var classBtn = classEl && classEl.closest ? classEl.closest("[data-class-delete]") : null;
      if (classBtn) {
        var className = classBtn.getAttribute("data-class-delete");
        schoolClasses = schoolClasses.filter(function (arm) { return arm.name !== className; });
        saveClasses();
        showView("classes");
        note(className + " was removed.");
        return;
      }
      if (applyAttendance(event)) return;
      if (onPupilClick(event)) return;
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      var button = el && el.closest ? el.closest("[data-report]") : null;
      if (!button) return;
      var row = modules.reports.rows[parseInt(button.getAttribute("data-report"), 10)];
      document.getElementById("moduleDetail").classList.remove("hidden");
      var teacherCodes = staff.map(function (person) {
        return {code: person.id, name: person.name, kind: "Teacher", payload: oesUserCode.payload(person.id, person.name, "Teacher")};
      });
      document.getElementById("moduleDetail").innerHTML = "<h3 class='m-0 text-base font-extrabold'>" + row[0] + "</h3><p class='mt-1 text-[#6b7f93]'>" + row[1] + " · prepared by " + row[2] + " · " + row[3] + "</p><p class='mt-3'>Greenfield International School, 2024/2025. Every teacher user code is attached to this report.</p>" + oesUserCode.cards(teacherCodes);
    });
    document.getElementById("moduleDetail").addEventListener("click", onPupilClick);
    document.getElementById("moduleExport").addEventListener("click", function () {
      var name = (location.hash || "#teachers").replace("#", "");
      var module = modules[name];
      if (!module) return;
      if (name === "reports") {
        var teacherCodes = staff.map(function (person) {
          return {code: person.id, name: person.name, kind: "Teacher", payload: oesUserCode.payload(person.id, person.name, "Teacher")};
        });
        oesUserCode.download("greenfield-reports.html", oesUserCode.file(module.title, module.rows.map(function (row) { return row.join(" · "); }), teacherCodes));
        return;
      }
      if (name === "students") {
        var pupilLines = ["Name,ID,Class,Status,Gender,Email,Phone,Guardian"];
        pupilsInView().forEach(function (pupil) {
          pupilLines.push([pupil.name, pupil.id, pupil.cls, pupil.status, pupil.gender, pupil.email, pupil.phone, pupil.guardian].map(function (cell) {
            return '"' + String(cell == null ? "" : cell).replace(/"/g, '""') + '"';
          }).join(","));
        });
        var pupilBlob = new Blob([pupilLines.join("\n")], {type: "text/csv"});
        var pupilLink = document.createElement("a");
        pupilLink.href = URL.createObjectURL(pupilBlob);
        pupilLink.download = "greenfield-students" + (pupilClassFilter ? "-" + pupilClassFilter.replace(/\s+/g, "-").toLowerCase() : "") + ".csv";
        pupilLink.click();
        return;
      }
      var lines = [module.columns.join(",")];
      module.rows.forEach(function (row) { lines.push(row.map(function (cell) { return '"' + String(cell).replace(/"/g, '""') + '"'; }).join(",")); });
      var blob = new Blob([lines.join("\n")], {type: "text/csv"});
      var link = document.createElement("a");
      link.href = URL.createObjectURL(blob);
      link.download = "greenfield-" + name + ".csv";
      link.click();
    });
    document.getElementById("settingsForm").addEventListener("submit", function (event) {
      event.preventDefault();
      var noteBox = document.getElementById("settingsNote");
      noteBox.textContent = "Saved " + document.getElementById("setSchool").value + " for " + document.getElementById("setSession").value + ", " + document.getElementById("setTerm").value + ".";
      noteBox.classList.remove("hidden");
    });
    var noticeRead = {};
    function unreadCount() {
      return document.querySelectorAll("#noticeList [data-notice]").length - Object.keys(noticeRead).length;
    }
    function paintNotices() {
      var left = unreadCount();
      document.getElementById("noticeDot").classList.toggle("hidden", left === 0);
      document.getElementById("noticeBtn").setAttribute("aria-label", left ? left + " unread notifications" : "Notifications");
      var marks = document.querySelectorAll("#noticeList .notice-mark");
      for (var i = 0; i < marks.length; i++) {
        var id = marks[i].parentElement.getAttribute("data-notice");
        marks[i].classList.toggle("bg-red-500", !noticeRead[id]);
      }
    }
    document.getElementById("accountBtn").addEventListener("click", function (event) {
      event.stopPropagation();
      var menu = document.getElementById("accountMenu");
      var open = menu.classList.toggle("hidden") === false;
      this.setAttribute("aria-expanded", open ? "true" : "false");
      document.getElementById("noticePanel").classList.add("hidden");
    });
    document.getElementById("openRoles").addEventListener("click", function () {
      document.getElementById("accountMenu").classList.add("hidden");
      document.getElementById("accountBtn").setAttribute("aria-expanded", "false");
      showView("roles");
    });
    document.getElementById("noticeBtn").addEventListener("click", function (event) {
      event.stopPropagation();
      var panel = document.getElementById("noticePanel");
      var open = panel.classList.toggle("hidden") === false;
      this.setAttribute("aria-expanded", open ? "true" : "false");
      document.getElementById("accountMenu").classList.add("hidden");
      document.getElementById("accountBtn").setAttribute("aria-expanded", "false");
    });
    document.getElementById("noticeRead").addEventListener("click", function (event) {
      event.stopPropagation();
      var items = document.querySelectorAll("#noticeList [data-notice]");
      for (var i = 0; i < items.length; i++) noticeRead[items[i].getAttribute("data-notice")] = true;
      paintNotices();
    });
    document.getElementById("noticeList").addEventListener("click", function (event) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      var button = el && el.closest ? el.closest("[data-notice]") : null;
      if (!button) return;
      noticeRead[button.getAttribute("data-notice")] = true;
      paintNotices();
      document.getElementById("noticePanel").classList.add("hidden");
      document.getElementById("noticeBtn").setAttribute("aria-expanded", "false");
      showView(button.getAttribute("data-view"));
    });
    document.addEventListener("click", function (event) {
      if (!document.getElementById("noticeWrap").contains(event.target)) {
        document.getElementById("noticePanel").classList.add("hidden");
        document.getElementById("noticeBtn").setAttribute("aria-expanded", "false");
      }
      if (!document.getElementById("accountWrap").contains(event.target)) {
        document.getElementById("accountMenu").classList.add("hidden");
        document.getElementById("accountBtn").setAttribute("aria-expanded", "false");
      }
    });
    if (signedUp) {
      Object.keys(modules).forEach(function (key) {
        modules[key].rows = [];
        modules[key].lead = "Nothing has been added for " + (document.body.getAttribute("data-school") || "your school") + " yet.";
      });
      var schoolLabel = document.getElementById("schoolLabel");
      var schoolName = document.body.getAttribute("data-school");
      if (schoolLabel && schoolName) schoolLabel.textContent = schoolName;
      var full = document.body.getAttribute("data-full") || "School Admin";
      document.getElementById("accountName").textContent = full;
      var bits = full.split(" ");
      document.getElementById("accountInitials").textContent = ((bits[0] || "A").charAt(0) + (bits[bits.length - 1] || " ").charAt(0)).toUpperCase();
    }
    paintNotices();
    render();
    if (staff[0]) paint(staff[0]);
    else document.getElementById("profile").classList.add("hidden");
    var startView = (location.hash || "#teachers").replace("#", "") || "teachers";
    showView(startView === "add" ? "teachers" : startView);
    if (startView === "add") openAdd();
  </script>
  <script src="<%= ctx %>/assets/js/oes-institutions.js?v=7"></script>
  <script>if (window.oesInstitutions) oesInstitutions.fillMenu();</script>
  <jsp:include page="../includes/oes-footer.jsp"/>
</body>
</html>
