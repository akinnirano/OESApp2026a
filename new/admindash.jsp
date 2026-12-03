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
  boolean signedUpAdmin = "1".equals(String.valueOf(session.getAttribute("oesSignedUpAdmin")));
  boolean superAdmin = "1".equals(String.valueOf(session.getAttribute("oesSuper")));
  boolean siteFree = com.hremsoft.oes.local.SiteAccess.isFree(application);
  boolean hasPaid = "1".equals(String.valueOf(session.getAttribute("oesPaid")));
  String roleName = userP.getRoleUserFk() == null || userP.getRoleUserFk().getName() == null ? "" : userP.getRoleUserFk().getName();
  boolean studentUser = "Student".equals(roleName) || "University-Student".equals(roleName) || "1".equals(String.valueOf(session.getAttribute("oesLocalStudent")));
  boolean demoStudent = userP.getUsername() != null && "student".equals(userP.getUsername());
  if (studentUser && (hasPaid || siteFree || demoStudent)) {
    response.sendRedirect(ctx + "/new/studenthome.jsp");
    return;
  }
  boolean showPay = !superAdmin && !hasPaid && !siteFree;
  String dashFirst = userP.getFirstName() == null || userP.getFirstName().length() == 0 ? "Account" : userP.getFirstName();
  String dashFull = userP.getFullName() == null || userP.getFullName().length() == 0 ? (dashFirst + " " + (userP.getLastName() == null ? "" : userP.getLastName())).trim() : userP.getFullName();
  String dashSchool = userP.getParentName() == null || userP.getParentName().length() == 0 ? "Your school" : userP.getParentName();
  String dashRole = superAdmin ? "Super Admin" : (roleName.length() == 0 ? "Administrator" : roleName);
  String dashInitials = ("" + dashFirst.charAt(0) + (userP.getLastName() == null || userP.getLastName().length() == 0 ? "" : userP.getLastName().substring(0, 1))).toUpperCase();
  int payNaira = 500000;
  String payPlan = "school";
  if (studentUser) {
    dashFirst = userP.getFirstName() == null || userP.getFirstName().length() == 0 ? "Student" : userP.getFirstName();
    dashFull = userP.getFullName() == null || userP.getFullName().length() == 0 ? (dashFirst + " " + userP.getLastName()).trim() : userP.getFullName();
    dashRole = "Student";
    if (userP.getParentName() != null && userP.getParentName().length() > 0) dashSchool = userP.getParentName();
    payNaira = 30000;
    payPlan = "family";
  }
  String payLabel = studentUser ? "₦30,000" : "₦500,000";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Dashboard | <%= dashSchool.replace("<","") %></title>
  <jsp:include page="../includes/oes-tailwind.jsp"/>
  <style>
    #side[data-locked="1"] a:not([data-view="finance"]):not([data-plans="1"]){opacity:.35;pointer-events:none}
    #payTermsRow.pay-terms-required{border-radius:999px;outline:2px solid #dc2626;outline-offset:3px;box-shadow:0 0 0 6px rgba(220,38,38,.18);background:#fff1f1}
  </style>
</head>
<body class="m-0 bg-[#f4f7fb] font-sans text-[#17324d] antialiased" data-signed="<%= "1".equals(String.valueOf(session.getAttribute("oesSignedUpAdmin"))) ? "1" : "0" %>" data-admin="<%= userP.getFirstName() == null ? "" : userP.getFirstName().replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;") %>" data-full="<%= userP.getFullName() == null ? "" : userP.getFullName().replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;") %>" data-school="<%= userP.getParentName() == null ? "" : userP.getParentName().replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;") %>" data-user="<%= userP.getUsername() == null ? "" : userP.getUsername().replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;") %>" data-email="<%= userP.getEmail() == null ? "" : userP.getEmail().replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;") %>" data-paid="<%= superAdmin || hasPaid || siteFree ? "1" : "0" %>" data-super="<%= superAdmin ? "1" : "0" %>" data-role="<%= studentUser ? "student" : "administrator" %>" data-pay-amount="<%= payNaira %>" data-pay-plan="<%= payPlan %>" data-token="<%= session.getAttribute("oesPayToken") == null ? "" : String.valueOf(session.getAttribute("oesPayToken")).replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;") %>">
  <div class="min-h-screen lg:grid lg:grid-cols-[248px_1fr]">
    <aside id="side" class="sticky top-0 hidden h-screen flex-col overflow-y-auto bg-[#0c3b2c] px-3 py-4 text-white lg:flex">
      <%
        request.setAttribute("oesNavPage", "dash");
        request.setAttribute("oesNavActive", showPay ? "finance" : "dashboard");
        request.setAttribute("oesShowPay", showPay ? "1" : "0");
        request.setAttribute("oesStudentUser", studentUser ? "1" : "0");
        request.setAttribute("oesSchool", dashSchool);
        request.setAttribute("oesSuperNav", superAdmin ? "1" : "0");
      %>
      <jsp:include page="../includes/oes-admin-nav.jsp"/>
    </aside>

    <div class="min-w-0">
      <header class="sticky top-0 z-20 flex items-center gap-3 border-b border-[#e6eef5] bg-white px-4 py-3 lg:px-6">
        <button class="grid h-10 w-10 place-items-center rounded-xl bg-[#f3f6f9] lg:hidden" type="button" aria-label="Open menu" onclick="document.getElementById('side').classList.toggle('hidden');document.getElementById('side').classList.toggle('flex')">☰</button>
        <label class="relative min-w-0 flex-1">
          <svg class="absolute left-3 top-2.5 text-[#8aa0b4]" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="11" cy="11" r="7"/><path d="M20 20l-3.5-3.5"/></svg>
          <input id="topSearch" class="h-11 w-full max-w-xl rounded-full border border-[#e6eef5] bg-[#f7f9fc] pl-10 pr-4 text-sm" type="search" placeholder="Search students, teachers, classes, modules..." aria-label="Search">
          <div id="searchResults" class="absolute left-0 top-12 z-30 hidden max-h-80 w-full max-w-xl overflow-auto rounded-2xl border border-[#e6eef5] bg-white shadow-sm"></div>
        </label>
        <a class="hidden text-sm font-semibold text-[#159447] hover:underline sm:inline" href="<%= ctx %>/contact.do">Need Help? Contact Support</a>
        <select id="sessionSelect" class="h-10 rounded-full border border-[#e6eef5] bg-white px-3 text-sm font-semibold" aria-label="Session">
          <option>2023/2024</option>
          <option selected>2024/2025</option>
          <option>2025/2026</option>
        </select>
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
            <span id="accountInitials" class="grid h-10 w-10 place-items-center rounded-full bg-[#143d86] text-sm font-bold text-white"><%= dashInitials %></span>
            <span class="hidden text-left text-sm leading-tight sm:block"><strong id="accountName" class="block"><%= dashFull.replace("<","") %></strong><span class="text-xs font-semibold text-[#6b7f93]"><%= dashRole %></span></span>
          </button>
          <div id="accountMenu" class="absolute right-0 top-12 z-30 hidden w-52 overflow-hidden rounded-2xl border border-[#e6eef5] bg-white py-1 shadow-sm">
            <a class="block px-4 py-2.5 text-sm font-semibold hover:bg-[#f7f9fc]" href="<%= ctx %>/new/adminteachers.jsp#roles">Roles</a>
            <a class="block px-4 py-2.5 text-sm font-semibold text-[#e11d48] hover:bg-[#f7f9fc]" href="<%= ctx %>/signout.jsp">Sign out</a>
          </div>
        </div>
      </header>

      <div id="view-home" class="<%= showPay ? "hidden " : "" %>p-4 lg:p-6">
        <%
          request.setAttribute("profileName", dashFull);
          request.setAttribute("profileUser", userP.getUsername() == null ? "" : userP.getUsername());
          request.setAttribute("profileRole", dashRole);
          request.setAttribute("profileEmail", userP.getEmail() == null ? "" : userP.getEmail());
          request.setAttribute("profileSchool", dashSchool);
          request.setAttribute("profileExtraLabel", "");
          request.setAttribute("profileExtra", "");
        %>
        <jsp:include page="/includes/oes-own-profile.jsp"/>
        <div class="mb-4 flex flex-wrap items-end justify-between gap-3">
          <div>
            <h1 class="m-0 text-2xl font-extrabold"><span id="helloWord">Good morning</span>, <span id="helloName"><%= dashFirst.replace("<","") %></span> 👋</h1>
            <p id="helloLead" class="m-0 mt-1 text-sm text-[#6b7f93]">Here's what's happening at <%= dashSchool.replace("<","") %> today.</p>
          </div>
          <p id="todayLabel" class="m-0 text-sm font-semibold text-[#6b7f93]"></p>
        </div>
        <% if (superAdmin) { %>
        <label class="mb-4 flex items-start gap-3 rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
          <input id="siteFreeToggle" class="mt-1 h-4 w-4" type="checkbox" <%= siteFree ? "checked" : "" %>>
          <span>
            <b class="block text-sm">Make the site free</b>
            <span id="siteFreeNote" class="mt-1 block text-xs text-[#6b7f93]"><%= siteFree ? "The site is free. Everyone can use the other links without paying." : "Payment is required. Tick this to open the site, and untick it later to require payment again." %></span>
          </span>
        </label>
        <% } %>
        <section id="pinUsage" class="mb-4 hidden rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
          <h2 class="m-0 text-base font-extrabold">PIN usage</h2>
          <p class="m-0 mt-1 text-sm text-[#6b7f93]">Every PIN issued by PinAdmin after a successful payment. The account is activated for the role shown.</p>
          <div id="pinUsageBody" class="mt-3 overflow-x-auto"></div>
        </section>
        <div class="grid gap-3 sm:grid-cols-2 xl:grid-cols-4">
          <button class="min-w-0 rounded-2xl border border-[#edf2f7] bg-white p-4 text-left shadow-sm" type="button" data-jump="students"><b id="statStudents" class="block text-2xl"><%= signedUpAdmin ? "0" : "1,284" %></b><span class="text-xs font-semibold text-[#6b7f93]">Students</span><span class="stat-delta mt-1 block text-xs font-bold text-[#159447]">↑ +12 this term</span></button>
          <a class="min-w-0 rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm" href="<%= ctx %>/new/adminteachers.jsp"><b id="statTeachers" class="block text-2xl"><%= signedUpAdmin ? "0" : "86" %></b><span class="text-xs font-semibold text-[#6b7f93]">Teachers</span><span class="stat-delta mt-1 block text-xs font-bold text-[#159447]">↑ +3 this term</span></a>
          <button class="min-w-0 rounded-2xl border border-[#edf2f7] bg-white p-4 text-left shadow-sm" type="button" data-jump="classes"><b id="statClasses" class="block text-2xl"><%= signedUpAdmin ? "0" : "42" %></b><span class="text-xs font-semibold text-[#6b7f93]">Classes</span><span class="stat-delta mt-1 block text-xs font-bold text-[#159447]">↑ +2 this term</span></button>
          <button class="min-w-0 rounded-2xl border border-[#edf2f7] bg-white p-4 text-left shadow-sm" type="button" data-jump="attendance"><b id="statAttend" class="block text-2xl"><%= signedUpAdmin ? "0%" : "94%" %></b><span class="text-xs font-semibold text-[#6b7f93]">Attendance Rate</span><span class="stat-delta mt-1 block text-xs font-bold text-[#159447]">↑ +2 this term</span></button>
        </div>

        <div class="mt-4 grid items-start gap-4 xl:grid-cols-[minmax(0,1.4fr)_340px]">
          <div class="grid gap-4">
            <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
              <div class="mb-3 flex items-center justify-between"><h2 class="m-0 text-sm font-extrabold">Quick Actions</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="actions">View All</button></div>
              <div class="grid gap-2 sm:grid-cols-2 lg:grid-cols-4">
                <button class="h-11 rounded-xl bg-[#159447] text-sm font-bold text-white" type="button" data-form="student">+ Add Student</button>
                <a class="grid h-11 place-items-center rounded-xl bg-[#159447] text-sm font-bold text-white" href="<%= ctx %>/new/adminteachers.jsp#add">+ Add Teacher</a>
                <button class="h-11 rounded-xl bg-[#159447] text-sm font-bold text-white" type="button" data-form="class">+ Create Class</button>
                <button class="h-11 rounded-xl bg-[#159447] text-sm font-bold text-white" type="button" data-form="exam">+ Create Exam</button>
                <button class="h-11 rounded-xl border border-[#e6eef5] text-sm font-bold" type="button" data-jump="attendance">Take Attendance</button>
                <button class="h-11 rounded-xl border border-[#e6eef5] text-sm font-bold" type="button" data-form="assignment">Create Assignment</button>
                <button class="h-11 rounded-xl bg-[#f3e8ff] text-sm font-bold text-[#7c3aed]" type="button" data-jump="pickup">Generate Pickup QR</button>
                <button class="h-11 rounded-xl border border-[#e6eef5] text-sm font-bold" type="button" data-jump="reports">View Reports</button>
              </div>
            </article>
            <div class="grid gap-4 lg:grid-cols-2">
              <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
                <div class="mb-3 flex items-center justify-between"><h2 class="m-0 text-sm font-extrabold">Today's Schedule</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="calendar">View All</button></div>
                <ul id="scheduleList" class="m-0 list-none space-y-2 p-0 text-sm"></ul>
              </article>
              <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
                <div class="mb-3 flex items-center justify-between"><h2 class="m-0 text-sm font-extrabold">Recent Activities</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="activity">View All</button></div>
                <ul id="activityList" class="m-0 list-none space-y-2 p-0 text-sm"></ul>
              </article>
            </div>
            <div class="grid gap-4 lg:grid-cols-2">
              <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
                <div class="mb-2 flex items-center justify-between"><h2 class="m-0 text-sm font-extrabold">Attendance Overview</h2>
                  <select id="attendRange" class="h-8 rounded-full border border-[#e6eef5] px-2 text-xs font-semibold" aria-label="Attendance range"><option>This Week</option><option>This Term</option></select>
                </div>
                <div class="flex items-center gap-4">
                  <svg width="120" height="120" viewBox="0 0 120 120" aria-label="Attendance rate">
                    <circle cx="60" cy="60" r="40" fill="none" stroke="#e8eef5" stroke-width="12"></circle>
                    <circle id="attendRing" cx="60" cy="60" r="40" fill="none" stroke="#159447" stroke-width="12" stroke-linecap="round" transform="rotate(-90 60 60)"></circle>
                    <text id="attendRingText" x="60" y="64" text-anchor="middle" font-size="16" font-weight="700" fill="#17324d">94%</text>
                  </svg>
                  <ul id="attendKey" class="m-0 list-none space-y-1 p-0 text-sm"></ul>
                </div>
              </article>
              <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
                <div class="mb-2 flex items-center justify-between"><h2 class="m-0 text-sm font-extrabold">Class Performance</h2>
                  <select id="classRange" class="h-8 rounded-full border border-[#e6eef5] px-2 text-xs font-semibold" aria-label="Class performance range"><option>This Term</option><option>Last Term</option></select>
                </div>
                <div id="classBars" class="flex h-32 items-end gap-3"></div>
              </article>
            </div>
          </div>
          <div class="grid gap-4">
            <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
              <div class="mb-2 flex items-center justify-between"><h2 class="m-0 text-sm font-extrabold">School Performance</h2>
                <select id="perfRange" class="h-8 rounded-full border border-[#e6eef5] px-2 text-xs font-semibold" aria-label="Performance range"><option>This Term</option><option>Last Term</option></select>
              </div>
              <svg id="perfChart" class="h-36 w-full" viewBox="0 0 320 140"></svg>
              <p class="m-0 mt-1 text-xs text-[#6b7f93]">Attendance · Test average · Assignment completion</p>
            </article>
            <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
              <div class="mb-3 flex items-center justify-between"><h2 class="m-0 text-sm font-extrabold">Pickup Management</h2><button class="text-xs font-bold text-[#159447]" type="button" data-jump="pickup">View All</button></div>
              <div class="grid grid-cols-3 gap-2 text-center text-xs">
                <div class="rounded-xl bg-[#fff4e5] p-2"><b id="pickPending" class="block text-lg">12</b>Pending</div>
                <div class="rounded-xl bg-[#e8f8ee] p-2"><b id="pickDone" class="block text-lg">28</b>Completed</div>
                <div class="rounded-xl bg-[#ffe8ee] p-2"><b id="pickMissed" class="block text-lg">2</b>Missed</div>
              </div>
              <button id="homeQr" class="mt-3 h-11 w-full rounded-xl bg-[#159447] text-sm font-bold text-white" type="button">Generate Pickup QR</button>
              <div id="homeQrBox" class="mt-3 hidden text-center"></div>
              <h3 class="mb-2 mt-4 text-sm font-extrabold">Recent Pickups</h3>
              <table class="w-full text-left text-xs">
                <thead class="text-[#6b7f93]"><tr><th class="py-1">Time</th><th class="py-1">Student</th><th class="py-1">Picked Up By</th><th class="py-1">Status</th></tr></thead>
                <tbody id="pickupBody"></tbody>
              </table>
            </article>
          </div>
        </div>
      </div>

      <section id="view-finance" class="<%= showPay ? "" : "hidden " %>p-4 lg:p-6">
        <jsp:include page="/includes/oes-own-profile.jsp"/>
        <section id="pinUsageFinance" class="mb-4 hidden rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
          <h2 class="m-0 text-base font-extrabold">PIN usage</h2>
          <p class="m-0 mt-1 text-sm text-[#6b7f93]">Every PIN issued by PinAdmin after a successful payment. The account is activated for the role shown.</p>
          <div id="pinUsageFinanceBody" class="mt-3 overflow-x-auto"></div>
        </section>
        <h1 class="m-0 text-[26px] font-extrabold tracking-tight lg:text-[30px]">Choose Your Usage Level</h1>
        <p class="m-0 mt-1 text-sm text-[#6b7f93]">Select the plan that fits <span id="paySchool"><%= dashSchool.replace("<","") %></span>. Pay in naira via Paystack, Flutterwave, or other supported Nigerian channels (card, bank transfer, USSD).</p>

        <div class="<%= studentUser ? "hidden " : "" %>mt-5 grid gap-3 sm:grid-cols-2 xl:grid-cols-4">
          <button type="button" data-usage-report="students" class="rounded-2xl border border-[#edf2f7] bg-white p-4 text-left shadow-sm hover:border-[#159447]"><p class="m-0 text-xs font-semibold text-[#6b7f93]">Students</p><p class="m-0 mt-1 text-2xl font-extrabold" id="payStatStudents">320</p><p class="m-0 text-xs text-[#159447]">Active · view report</p></button>
          <button type="button" data-usage-report="teachers" class="rounded-2xl border border-[#edf2f7] bg-white p-4 text-left shadow-sm hover:border-[#159447]"><p class="m-0 text-xs font-semibold text-[#6b7f93]">Teachers</p><p class="m-0 mt-1 text-2xl font-extrabold" id="payStatTeachers">28</p><p class="m-0 text-xs text-[#159447]">Active · view report</p></button>
          <button type="button" data-usage-report="modules" class="rounded-2xl border border-[#edf2f7] bg-white p-4 text-left shadow-sm hover:border-[#159447]"><p class="m-0 text-xs font-semibold text-[#6b7f93]">Modules</p><p class="m-0 mt-1 text-2xl font-extrabold" id="payStatModules">6</p><p class="m-0 text-xs text-[#6b7f93]">of <span id="payStatModulesTotal">12</span> available · view report</p></button>
          <div class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm"><p class="m-0 text-xs font-semibold text-[#6b7f93]">Usage Level</p><p class="m-0 mt-1 text-2xl font-extrabold" id="payStatTier">Standard</p><p class="m-0 text-xs text-[#6b7f93]">Current selection</p></div>
        </div>

        <div class="mt-6 grid items-start gap-5 xl:grid-cols-[minmax(0,1fr)_340px]">
          <div>
            <div class="flex flex-wrap items-center justify-between gap-3">
              <div class="inline-flex max-w-full flex-wrap gap-1 rounded-full border border-[#e6eef5] bg-white p-1 text-sm font-bold" role="group" aria-label="Billing period">
                <button type="button" class="bill-period rounded-full px-3 py-2 text-[#6b7f93] sm:px-4" data-months="1">Monthly</button>
                <button type="button" class="bill-period rounded-full px-3 py-2 text-[#6b7f93] sm:px-4" data-months="3">3 Months</button>
                <button type="button" class="bill-period rounded-full px-3 py-2 text-[#6b7f93] sm:px-4" data-months="6">6 Months</button>
                <button type="button" class="bill-period rounded-full bg-[#159447] px-3 py-2 text-white sm:px-4" data-months="12">Yearly <span class="text-xs font-semibold opacity-90">Save 20%</span></button>
              </div>
            </div>

            <div id="schoolPlans" class="<%= studentUser ? "hidden " : "" %>mt-4 grid gap-4 lg:grid-cols-3">
              <button type="button" data-tier="basic" class="plan-card relative rounded-2xl border border-[#edf2f7] bg-white p-5 text-left shadow-sm">
                <span class="plan-selected absolute right-3 top-10 hidden rounded-full bg-[#e8f8ee] px-2 py-0.5 text-[10px] font-bold text-[#159447]">Selected</span>
                <p class="m-0 text-sm font-bold text-[#159447]">Basic</p>
                <p class="m-0 mt-2 text-3xl font-extrabold"><span class="plan-price">₦30,000</span><span class="plan-period text-base font-semibold text-[#6b7f93]"> /year</span></p>
                <p class="mt-2 text-sm text-[#52667b]">For small schools getting started on OES.</p>
                <ul class="mt-4 space-y-2 text-sm text-[#52667b]"><li>Up to 200 students</li><li>20 teachers</li><li>Essential modules</li></ul>
              </button>
              <button type="button" data-tier="standard" class="plan-card relative rounded-2xl border-2 border-[#159447] bg-white p-5 text-left shadow-sm">
                <span class="absolute right-3 top-3 rounded-full bg-[#159447] px-2 py-0.5 text-[10px] font-bold uppercase text-white">Most Popular</span>
                <span class="plan-selected absolute right-3 top-10 rounded-full bg-[#e8f8ee] px-2 py-0.5 text-[10px] font-bold text-[#159447]">Selected</span>
                <p class="m-0 text-sm font-bold text-[#159447]">Standard</p>
                <p class="m-0 mt-2 text-3xl font-extrabold"><span class="plan-price">₦50,000</span><span class="plan-period text-base font-semibold text-[#6b7f93]"> /year</span></p>
                <p class="mt-2 text-sm text-[#52667b]">For growing schools that need every core module.</p>
                <ul class="mt-4 space-y-2 text-sm text-[#52667b]"><li>Up to 500 students</li><li>50 teachers</li><li>All core modules</li><li>Priority support</li></ul>
              </button>
              <button type="button" data-tier="enterprise" class="plan-card relative rounded-2xl border border-[#edf2f7] bg-white p-5 text-left shadow-sm">
                <span class="plan-selected absolute right-3 top-10 hidden rounded-full bg-[#e8f8ee] px-2 py-0.5 text-[10px] font-bold text-[#159447]">Selected</span>
                <p class="m-0 text-sm font-bold text-[#159447]">Enterprise</p>
                <p class="m-0 mt-2 text-3xl font-extrabold"><span class="plan-price">₦100,000+</span><span class="plan-period text-base font-semibold text-[#6b7f93]"> /year</span></p>
                <p class="mt-2 text-sm text-[#52667b]">For large institutions and multi-branch schools.</p>
                <ul class="mt-4 space-y-2 text-sm text-[#52667b]"><li>Custom student limits</li><li>Unlimited teachers</li><li>All modules + integrations</li></ul>
                <span data-contact-sales="1" class="mt-4 inline-flex h-10 cursor-pointer items-center rounded-xl border border-[#d5e0ea] px-3 text-sm font-bold text-[#17324d]">Contact Sales</span>
              </button>
            </div>

            <div id="studentPlan" class="<%= studentUser ? "" : "hidden " %>mt-4 max-w-md rounded-2xl border-2 border-[#159447] bg-white p-5 shadow-sm">
              <p class="m-0 text-sm font-bold text-[#159447]">Family Access</p>
              <p class="m-0 mt-2 text-3xl font-extrabold"><span id="studentPlanPrice">₦30,000</span><span id="studentPlanPeriod" class="text-base font-semibold text-[#6b7f93]"> /year</span></p>
              <p class="mt-2 text-sm text-[#52667b]">One login PIN for lecture access on this account.</p>
            </div>

            <div class="<%= studentUser ? "hidden " : "" %>mt-6 rounded-2xl border border-[#edf2f7] bg-white p-5 shadow-sm">
              <div class="flex flex-wrap items-center justify-between gap-2">
                <label class="text-sm font-bold" for="studentSlider">Number of Students</label>
                <output id="studentSliderOut" class="text-sm font-extrabold text-[#159447]" for="studentSlider">320 Students</output>
              </div>
              <input id="studentSlider" class="mt-3 h-2 w-full cursor-pointer accent-[#159447]" type="range" min="50" max="500" step="10" value="320">
              <p class="m-0 mt-2 text-xs text-[#6b7f93]">Adjust to match your school size. Your plan tier sets the maximum allowed.</p>
            </div>

            <div class="mt-6">
              <p class="m-0 text-sm font-bold">Payment provider</p>
              <div class="mt-2 inline-flex flex-wrap gap-1 rounded-full border border-[#e6eef5] bg-white p-1 text-sm font-bold" role="group" aria-label="Payment provider">
                <button type="button" id="gatewayPaystack" class="gateway-pill rounded-full bg-[#159447] px-4 py-2 text-white" data-gateway="paystack">Paystack</button>
                <button type="button" id="gatewayFlutterwave" class="gateway-pill rounded-full px-4 py-2 text-[#6b7f93]" data-gateway="flutterwave">Flutterwave</button>
                <button type="button" id="gatewayMonnify" class="gateway-pill rounded-full px-4 py-2 text-[#6b7f93]" data-gateway="monnify" title="Configure Monnify keys with OES support">Monnify</button>
              </div>
              <p id="gatewayHint" class="m-0 mt-2 text-xs text-[#6b7f93]">Cards, bank transfer, and USSD on Paystack.</p>
            </div>

            <div class="mt-6 grid gap-3 sm:grid-cols-2 lg:grid-cols-4">
              <button id="methodCard" class="relative rounded-xl border-2 border-[#159447] bg-white p-4 text-left" type="button" data-method="card"><span class="method-dot absolute right-3 top-3 grid h-4 w-4 place-items-center rounded-full border-2 border-[#159447]"><span class="h-2 w-2 rounded-full bg-[#159447]"></span></span><b class="mt-4 block">Card Payment</b><span class="text-xs text-[#6b7f93]">Visa, Mastercard, Verve</span></button>
              <button id="methodBank" class="relative rounded-xl border border-[#e6eef5] bg-white p-4 text-left" type="button" data-method="bank"><span class="method-dot absolute right-3 top-3 h-4 w-4 rounded-full border-2 border-[#c5d2de]"></span><b class="mt-4 block">Bank Transfer</b><span class="text-xs text-[#6b7f93]">Pay from your bank</span></button>
              <button id="methodUssd" class="relative rounded-xl border border-[#e6eef5] bg-white p-4 text-left" type="button" data-method="ussd"><span class="method-dot absolute right-3 top-3 h-4 w-4 rounded-full border-2 border-[#c5d2de]"></span><b class="mt-4 block">USSD</b><span class="text-xs text-[#6b7f93]">Dial code on your phone</span></button>
              <button id="methodWallet" class="relative rounded-xl border border-[#e6eef5] bg-white p-4 text-left" type="button" data-method="wallet"><span class="method-dot absolute right-3 top-3 h-4 w-4 rounded-full border-2 border-[#c5d2de]"></span><b class="mt-4 block">OES Wallet</b><span class="text-xs text-[#6b7f93]">Use wallet balance</span></button>
            </div>
            <p id="bankNote" class="mt-3 hidden rounded-xl bg-[#f7f9fc] p-3 text-sm text-[#52667b]">Your provider will show Nigerian bank details to complete the transfer.</p>
            <p id="ussdNote" class="mt-3 hidden rounded-xl bg-[#f7f9fc] p-3 text-sm text-[#52667b]">You will receive a USSD code on the checkout screen — complete the prompt on your mobile network.</p>
            <p id="walletNote" class="mt-3 hidden rounded-xl bg-[#fff4e5] p-3 text-sm text-[#92400e]">OES Wallet balance is ₦0 on this account.</p>
            <label id="payTermsRow" class="mt-4 inline-flex items-center gap-2 px-3 py-2 text-sm"><input id="payTerms" type="checkbox"> I agree to the <a class="font-bold text-[#159447]" href="<%= ctx %>/terms.do">payment terms and conditions</a>.</label>
          </div>

          <aside class="xl:sticky xl:top-24">
            <article class="rounded-2xl border border-[#edf2f7] bg-white p-5 shadow-sm">
              <h2 class="m-0 text-lg font-extrabold">Order Summary</h2>
              <p class="m-0 mt-1 text-sm text-[#6b7f93]" id="summaryPlanLine">Standard Plan · 1 Year Plan</p>
              <dl class="mt-4 space-y-2 text-sm">
                <div class="flex justify-between gap-3"><dt class="text-[#6b7f93]">Number of Students</dt><dd class="m-0 font-semibold" id="sumStudents">320</dd></div>
                <div class="flex justify-between gap-3"><dt class="text-[#6b7f93]">Teachers (included)</dt><dd class="m-0 font-semibold" id="sumTeachers">50</dd></div>
                <div class="flex justify-between gap-3"><dt class="text-[#6b7f93]">Modules</dt><dd class="m-0 font-semibold" id="sumModules">All core modules</dd></div>
                <div class="flex justify-between gap-3 border-t border-[#eef2f6] pt-3"><dt class="text-[#6b7f93]">Subtotal</dt><dd class="m-0 font-semibold" id="sumSubtotal">₦50,000</dd></div>
                <div class="flex justify-between gap-3"><dt class="font-extrabold">Total Due</dt><dd class="m-0 text-xl font-extrabold text-[#159447]" id="sumTotal">₦50,000</dd></div>
              </dl>
              <button id="payNow" class="mt-5 flex h-12 w-full items-center justify-center gap-2 rounded-xl bg-[#159447] text-sm font-bold text-white" type="button">Proceed to Payment →</button>
              <p id="payProviderFoot" class="mb-0 mt-3 flex items-center gap-2 text-xs text-[#6b7f93]"><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="5" y="11" width="14" height="9" rx="2"/><path d="M8 11V8a4 4 0 0 1 8 0v3"/></svg><span id="payProviderFootText">Secure Nigerian payments · Paystack</span></p>
            </article>
          </aside>
        </div>

        <div class="mt-10 rounded-2xl border border-[#edf2f7] bg-white p-5 shadow-sm">
          <h2 class="m-0 text-base font-extrabold">What's Included?</h2>
          <div class="mt-4 grid gap-4 sm:grid-cols-2 lg:grid-cols-5">
            <div><p class="m-0 text-sm font-bold">Academic Management</p><p class="m-0 mt-1 text-xs text-[#6b7f93]">Classes, curriculum, schedules</p></div>
            <div><p class="m-0 text-sm font-bold">User Management</p><p class="m-0 mt-1 text-xs text-[#6b7f93]">Students, teachers, roles</p></div>
            <div><p class="m-0 text-sm font-bold">Examinations</p><p class="m-0 mt-1 text-xs text-[#6b7f93]">Tests, exams, results</p></div>
            <div><p class="m-0 text-sm font-bold">Reports &amp; Analytics</p><p class="m-0 mt-1 text-xs text-[#6b7f93]">Attendance and performance</p></div>
            <div><p class="m-0 text-sm font-bold">Support</p><p class="m-0 mt-1 text-xs text-[#6b7f93]">Help centre and onboarding</p></div>
          </div>
        </div>
      </section>

      <section id="view-module" class="hidden p-4 lg:p-6">
        <p id="moduleCrumb" class="m-0 text-sm text-[#6b7f93]"></p>
        <div class="mt-2 flex flex-wrap items-center justify-between gap-3">
          <div><h1 id="moduleTitle" class="m-0 text-2xl font-extrabold"></h1><p id="moduleLead" class="m-0 mt-1 text-sm text-[#6b7f93]"></p></div>
          <div id="promotionTools" class="hidden flex-wrap items-center gap-2">
            <label class="flex h-10 items-center gap-2 rounded-xl border border-[#e6eef5] bg-white px-3 text-sm font-semibold text-[#17324d]">
              <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#159447" stroke-width="1.8" aria-hidden="true"><rect x="4" y="5" width="16" height="15" rx="2"/><path d="M8 3v4M16 3v4M4 10h16"/></svg>
              <span class="text-xs font-bold text-[#6b7f93]">Academic Session</span>
              <select id="promotionSession" class="bg-transparent text-sm font-bold text-[#17324d]" aria-label="Academic session">
                <option>2023/2024</option>
                <option>2024/2025</option>
                <option selected>2025/2026</option>
              </select>
            </label>
            <button id="promotionGenerate" class="inline-flex h-10 items-center gap-2 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="button">
              <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><path d="M12 3v12"/><path d="M7 10l5 5 5-5"/><path d="M5 21h14"/></svg>
              Generate Promotion List
            </button>
          </div>
          <button id="moduleAction" class="hidden h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="button"></button>
        </div>
        <div id="academicsStudio" class="mt-4 hidden"></div>
        <div id="libraryTools" class="mt-4 hidden">
          <article class="rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
            <div class="flex flex-wrap items-center justify-between gap-2">
              <h2 class="m-0 text-sm font-extrabold">Add a book list</h2>
              <div class="flex gap-2">
                <button id="libSourceGoogle" class="h-9 rounded-xl bg-[#159447] px-3 text-xs font-bold text-white" type="button" data-lib-source="google">Google Books</button>
                <button id="libSourceScribd" class="h-9 rounded-xl border border-[#e6eef5] px-3 text-xs font-bold" type="button" data-lib-source="scribd">Scribd</button>
              </div>
            </div>
            <form id="googleBookForm" class="mt-3 flex flex-wrap items-center gap-2">
              <input id="googleBookQuery" class="h-10 min-w-[14rem] flex-1 rounded-xl border border-[#e6eef5] px-3 text-sm" placeholder="Search Google Books, for example algebra" aria-label="Search Google Books">
              <select id="libraryClass" class="h-10 rounded-xl border border-[#e6eef5] bg-white px-3 text-sm" aria-label="Class for the new books">
                <option>All classes</option><option>JSS 1</option><option>JSS 2</option><option>JSS 3</option><option>SS 1</option><option>SS 2</option><option>SS 3</option>
              </select>
              <button class="h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="submit">Search</button>
            </form>
            <form id="scribdBookForm" class="mt-3 hidden">
              <label class="block text-sm font-semibold">Scribd links<textarea id="scribdUrls" class="mt-1 h-24 w-full rounded-xl border border-[#e6eef5] px-3 py-2 text-sm" placeholder="Paste one Scribd link per line"></textarea></label>
              <button class="mt-2 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="submit">Add Scribd list</button>
            </form>
            <p id="bookSearchNote" class="m-0 mt-3 text-sm text-[#6b7f93]"></p>
            <div id="bookSearchResults" class="mt-3 hidden"></div>
          </article>
          <article class="mt-4 rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
            <h2 class="m-0 text-sm font-extrabold">Book feeds</h2>
            <div id="bookFeedRow" class="mt-3"><p class="m-0 text-sm text-[#6b7f93]">Loading book feeds…</p></div>
          </article>
        </div>
        <div id="resultTools" class="mt-4 hidden">
          <form id="resultForm" class="hidden rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
            <div class="flex flex-wrap items-start justify-between gap-3">
              <div>
                <h2 class="m-0 text-base font-extrabold">Add a result</h2>
                <p class="m-0 mt-1 text-xs text-[#6b7f93]">Record a test or an exam for one student. The grade follows the score.</p>
              </div>
              <button id="resultFormClose" class="h-9 rounded-lg border border-[#e6eef5] px-3 text-sm font-semibold" type="button">Close</button>
            </div>
            <div class="mt-3 grid gap-3 sm:grid-cols-2 lg:grid-cols-4">
              <label class="text-sm font-semibold">Student<input id="resultStudent" required class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3 text-sm font-medium" placeholder="David Okafor"></label>
              <label class="text-sm font-semibold">Class<input id="resultClass" required value="JSS 2A" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3 text-sm font-medium"></label>
              <label class="text-sm font-semibold">Subject<input id="resultSubject" required class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3 text-sm font-medium" placeholder="Mathematics"></label>
              <label class="text-sm font-semibold">Score<input id="resultScore" required type="number" min="0" max="100" value="75" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3 text-sm font-medium"></label>
              <label class="text-sm font-semibold">Type<select id="resultType" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] bg-white px-3 text-sm font-medium"><option>Test</option><option>Exam</option></select></label>
              <label class="text-sm font-semibold">Session<input id="resultSession" required value="2024/2025" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3 text-sm font-medium"></label>
              <label class="text-sm font-semibold">Term<select id="resultTerm" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] bg-white px-3 text-sm font-medium"><option>First term</option><option>Second term</option><option selected>Third term</option></select></label>
              <label class="text-sm font-semibold">Date<input id="resultDate" required type="date" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3 text-sm font-medium"></label>
            </div>
            <button class="mt-4 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="submit">Save result</button>
          </form>
          <div id="resultFilters" class="mt-3 flex flex-wrap gap-2"></div>
        </div>
        <div id="reportTools" class="mt-4 hidden">
          <div id="reportFilters" class="flex flex-wrap gap-2"></div>
        </div>
        <div id="schoolCalendar" class="mt-4 hidden"></div>
        <div id="institutionBoard" class="mt-4 hidden"></div>
        <div id="userBoard" class="mt-4 hidden"></div>
        <div id="promotionBoard" class="mt-4 hidden"></div>
        <div id="studentCourses" class="mt-4 hidden"></div>
        <div id="liveBoard" class="mt-4 hidden"></div>
        <article id="moduleTableCard" class="mt-4 overflow-x-auto rounded-2xl border border-[#edf2f7] bg-white shadow-sm">
          <table class="w-full min-w-[36rem] text-left text-sm"><thead id="moduleHead" class="bg-[#f7f9fc] text-xs uppercase text-[#6b7f93]"></thead><tbody id="moduleBody"></tbody></table>
        </article>
        <article id="moduleDetail" class="mt-4 hidden rounded-2xl border border-[#edf2f7] bg-white p-4 text-sm shadow-sm"></article>
        <form id="settingsForm" class="mt-4 hidden max-w-lg rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
          <label class="block text-sm font-semibold">School name<input id="setSchool" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3" value="<%= dashSchool.replace("\"","") %>"></label>
          <label class="mt-3 block text-sm font-semibold">Session<input id="setSession" class="mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3" value="2024/2025"></label>
          <button class="mt-4 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="submit">Save</button>
          <p id="settingsNote" class="mt-3 hidden text-sm font-semibold text-[#159447]"></p>
        </form>
      </section>
    </div>
  </div>

  <div id="pdfReader" class="fixed inset-0 z-50 hidden flex-col bg-[#0c3b2c]/80 p-3 sm:p-6">
    <div class="mb-2 flex items-center justify-between gap-3 text-white">
      <b id="pdfTitle" class="min-w-0 truncate text-sm"></b>
      <button id="pdfClose" class="h-9 shrink-0 rounded-xl bg-white px-3 text-sm font-bold text-[#17324d]" type="button">Close</button>
    </div>
    <iframe id="pdfFrame" class="min-h-0 w-full flex-1 rounded-xl bg-white" title="Book PDF"></iframe>
  </div>
  <div id="editor" class="fixed inset-0 z-40 hidden items-center justify-center bg-black/40 p-4">
    <form id="editorForm" class="w-full max-w-md rounded-2xl bg-white p-5 shadow-sm">
      <h2 id="editorTitle" class="m-0 text-lg font-extrabold"></h2>
      <div id="editorFields" class="mt-3 grid gap-3"></div>
      <div class="mt-4 flex justify-end gap-2">
        <button id="editorClose" class="h-10 rounded-xl border border-[#e6eef5] px-4 text-sm font-bold" type="button">Cancel</button>
        <button class="h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" type="submit">Save</button>
      </div>
    </form>
  </div>
  <span class="mt-1 hidden h-2.5 w-2.5 rounded-lg border border-[#b7e7c8] border-[#f3d7a1] border-[#f3c1cb] bg-[#e7f1ff] bg-[#f1f5f9] px-2 py-1 text-xs font-bold text-[#159447] text-[#d97706] text-[#e11d48] text-[#2563eb] text-[#52667b]" aria-hidden="true"></span>

  <script src="<%= ctx %>/assets/js/qrcode.js"></script>
  <script src="<%= ctx %>/assets/js/oes-promotion.js?v=board1"></script>
  <script src="<%= ctx %>/assets/js/oes-academics.js?v=attend1"></script>
  <jsp:include page="../includes/oes-ng-payments.jsp"/>
  <script src="<%= ctx %>/assets/js/oes-usercode.js"></script>
  <script src="<%= ctx %>/assets/js/oes-school-calendar.js?v=4"></script>
  <script src="<%= ctx %>/assets/js/oes-institutions.js?v=7"></script>
  <script>
    var ctx = "<%= ctx %>";
    var counts = {students: 1284, classes: 42, present: 1206, late: 48, absent: 30, missed: 0, pending: 12, done: 28, missedPick: 2};
    var students = [
      ["Sarah James", "STU1001", "JSS 1B", "Active"],
      ["David Okafor", "STU1002", "JSS 2A", "Active"],
      ["Emmanuel John", "STU1003", "SS 1A", "Active"],
      ["Grace Paul", "STU1004", "JSS 3A", "Active"]
    ];
    var classes = [
      ["JSS 1B", "Mrs. Fatima Bello", "30", "Block A"],
      ["JSS 2A", "Mr. James Kelvin", "28", "Block B"],
      ["JSS 3A", "Mr. Chinedu Okafor", "29", "Block B"],
      ["SS 1A", "Mr. Abdul Rahman", "24", "Block C"]
    ];
    var marks = [
      ["Sarah James", "JSS 1B", "Present"],
      ["David Okafor", "JSS 2A", "Present"],
      ["Emmanuel John", "SS 1A", "Late"],
      ["Grace Paul", "JSS 3A", "Absent"]
    ];
    var assignments = [
      ["Fractions worksheet", "JSS 2A", "Mathematics", "Today"],
      ["English essay", "JSS 1B", "English", "12 Jun"]
    ];
    var exams = [
      ["Mathematics CA", "JSS 2A", "10 Jun", "Marked"],
      ["English test", "SS 1A", "21 Jun", "Scheduled"]
    ];
    var schedule = [
      ["08:00", "Mathematics", "JSS 2A", "Ongoing"],
      ["10:00", "English", "JSS 1B", "Upcoming"],
      ["12:00", "Basic Science", "JSS 2A", "Upcoming"],
      ["14:00", "Civic Education", "SS 1A", "Upcoming"]
    ];
    var activities = [
      ["New student registered", "Sarah James · JSS 1B", "10 min ago", "students"],
      ["Assignment submitted", "David Okafor · JSS 2A Mathematics", "25 mins ago", "assignments"],
      ["Attendance taken", "JSS 3A · Mathematics", "1 hour ago", "attendance"],
      ["Exam created", "English · SS 1A", "3 hours ago", "exams"],
      ["New teacher added", "Mr. James Kelvin", "5 hours ago", "teachers"]
    ];
    var pickups = [
      ["2:15 PM", "David Okafor (JSS 2A)", "Mrs. Okafor (Mother)", "Completed"],
      ["1:45 PM", "Sarah James (JSS 1B)", "Mr. James (Father)", "Completed"],
      ["12:50 PM", "Emmanuel John (SS 1A)", "Auntie Nike", "Pending"],
      ["12:10 PM", "Grace Paul (JSS 3A)", "Mr. Paul (Father)", "Completed"]
    ];
    var pickupCode = "PK-4821";
    var issuedCodes = [];
    var schoolStoreKey = "oes-school-v1-" + (document.body.getAttribute("data-user") || "admin");
    function saveSchoolData() {
      try {
        localStorage.setItem(schoolStoreKey, JSON.stringify({
          counts: counts, students: students, classes: classes, marks: marks,
          assignments: assignments, exams: exams, schedule: schedule,
          activities: activities, pickups: pickups, pickupCode: pickupCode, issuedCodes: issuedCodes
        }));
      } catch (ignore) {}
    }
    function restoreSchoolData() {
      var raw = null;
      try { raw = localStorage.getItem(schoolStoreKey); } catch (ignore) { return; }
      if (!raw) return;
      var saved = null;
      try { saved = JSON.parse(raw); } catch (ignore) { return; }
      if (!saved || !saved.students) return;
      counts = saved.counts || counts;
      students = saved.students;
      classes = saved.classes || classes;
      marks = saved.marks || marks;
      assignments = saved.assignments || assignments;
      exams = saved.exams || exams;
      schedule = saved.schedule || schedule;
      activities = saved.activities || activities;
      pickups = saved.pickups || pickups;
      pickupCode = saved.pickupCode || pickupCode;
      issuedCodes = saved.issuedCodes || [];
      modules.students.rows = students;
      modules.classes.rows = classes;
      modules.attendance.rows = marks;
      modules.assignments.rows = assignments;
      modules.exams.rows = exams;
      modules.live.rows = schedule;
      modules.lectures.rows = schedule;
      modules.calendar.rows = schedule;
      modules.pickup.rows = pickups;
    }
    students.forEach(function (row) { oesUserCode.remember(issuedCodes, row[1], row[0], "Student"); });
    oesUserCode.remember(issuedCodes, pickupCode, "David Okafor", "Pickup");
    var editorKind = "";
    function esc(value) {
      return String(value).replace(/[&<>"]/g, function (ch) { return {"&":"&amp;","<":"&lt;",">":"&gt;","\"":"&quot;"}[ch]; });
    }
    var libraryBooks = [
      {title:"New General Mathematics", subject:"Mathematics", cls:"JSS 2", status:"Available", source:"School", pdf:"", link:""},
      {title:"English Essays", subject:"English", cls:"JSS 1", status:"Available", source:"School", pdf:"", link:""},
      {title:"Basic Science Notes", subject:"Basic Science", cls:"JSS 2", status:"Available", source:"School", pdf:"", link:""}
    ];
    try {
      var savedLibrary = JSON.parse(localStorage.getItem("oes-library-v1") || "");
      if (savedLibrary && savedLibrary.length) libraryBooks = savedLibrary;
    } catch (ignore) {}
    var bookFeeds = [];
    var googleHits = [];
    var feedsLoaded = false;
    function saveLibrary() {
      try { localStorage.setItem("oes-library-v1", JSON.stringify(libraryBooks)); } catch (ignore) {}
    }
    if (!localStorage.getItem("oes-library-v1")) saveLibrary();
    function addLibraryBook(book) {
      var title = (book.title || "").trim();
      if (!title) return false;
      for (var i = 0; i < libraryBooks.length; i++) if (libraryBooks[i].title === title && libraryBooks[i].source === book.source) return false;
      libraryBooks.unshift({
        title: title,
        subject: book.subject || book.author || "General",
        cls: (document.getElementById("libraryClass") || {}).value || "All classes",
        status: "Available",
        source: book.source || "School",
        pdf: book.pdf || "",
        link: book.link || ""
      });
      saveLibrary();
      return true;
    }
    function showPdf(title, url) {
      var reader = document.getElementById("pdfReader");
      document.getElementById("pdfTitle").textContent = title;
      document.getElementById("pdfFrame").src = ctx + "/book-feed?pdf=" + encodeURIComponent(url);
      reader.classList.remove("hidden");
      reader.classList.add("flex");
    }
    function closePdf() {
      var reader = document.getElementById("pdfReader");
      reader.classList.add("hidden");
      reader.classList.remove("flex");
      document.getElementById("pdfFrame").src = "about:blank";
    }
    function openLibraryBook(book) {
      if (!book) return;
      if (book.pdf) { showPdf(book.title, book.pdf); return; }
      if (book.source === "Scribd" && book.link) { window.open(book.link, "_blank", "noopener"); return; }
      var note = document.getElementById("bookSearchNote");
      if (note) note.textContent = "Looking for a PDF of " + book.title + "…";
      var req = new XMLHttpRequest();
      req.open("GET", ctx + "/book-feed?find=" + encodeURIComponent(book.title));
      req.onload = function () {
        var data = {};
        try { data = JSON.parse(req.responseText || "{}"); } catch (ignore) {}
        if (data.pdf) {
          book.pdf = data.pdf;
          saveLibrary();
          if (note) note.textContent = "";
          showPdf(book.title, data.pdf);
          return;
        }
        if (note) note.textContent = "No PDF for this title" + (book.link ? ". Opened the reading page instead." : ".");
        if (book.link) window.open(book.link, "_blank", "noopener");
      };
      req.onerror = function () { if (note) note.textContent = "The PDF lookup did not respond."; };
      req.send();
    }
    function paintFeeds() {
      var row = document.getElementById("bookFeedRow");
      if (!bookFeeds.length) { row.innerHTML = "<p class='m-0 text-sm text-[#6b7f93]'>No book feeds returned.</p>"; return; }
      row.innerHTML = bookFeeds.map(function (feed, feedIndex) {
        var cards = (feed.items || []).map(function (item, itemIndex) {
          return "<article class='w-56 shrink-0 rounded-2xl border border-[#e6eef5] bg-[#f7f9fc] p-3'><p class='m-0 text-[10px] font-bold uppercase text-[#159447]'>" + esc(item.source || feed.source) + "</p><h3 class='m-0 mt-1 text-sm font-extrabold'>" + esc(item.title) + "</h3><div class='mt-3 flex gap-2'><button class='h-8 rounded-lg bg-[#159447] px-2 text-xs font-bold text-white' type='button' data-feed-add='" + feedIndex + ":" + itemIndex + "'>Add</button><button class='h-8 rounded-lg border border-[#b7e7c8] px-2 text-xs font-bold text-[#159447]' type='button' data-feed-open='" + feedIndex + ":" + itemIndex + "'>" + (item.source === "NYT Books" ? "Read" : "Open PDF") + "</button></div></article>";
        }).join("");
        return "<section class='mt-3 first:mt-0'><h3 class='m-0 text-xs font-bold uppercase text-[#6b7f93]'>" + esc(feed.name) + "</h3><div class='mt-2 flex gap-3 overflow-x-auto pb-1'>" + (cards || "<p class='text-sm text-[#6b7f93]'>Nothing in this feed.</p>") + "</div></section>";
      }).join("");
    }
    function loadBookFeeds() {
      if (feedsLoaded) { paintFeeds(); return; }
      var req = new XMLHttpRequest();
      req.open("GET", ctx + "/book-feed?rss=1");
      req.onload = function () {
        feedsLoaded = true;
        try { bookFeeds = JSON.parse(req.responseText || "{}").feeds || []; } catch (ignore) { bookFeeds = []; }
        paintFeeds();
      };
      req.onerror = function () {
        document.getElementById("bookFeedRow").innerHTML = "<p class='m-0 text-sm text-[#6b7f93]'>Book feeds are not available right now.</p>";
      };
      req.send();
    }
    function paintGoogleHits() {
      var box = document.getElementById("bookSearchResults");
      if (!googleHits.length) { box.classList.add("hidden"); box.innerHTML = ""; return; }
      box.classList.remove("hidden");
      box.innerHTML = "<button id='addAllGoogle' class='mb-2 h-9 rounded-xl bg-[#0c3b2c] px-3 text-xs font-bold text-white' type='button'>Add this list</button>" + googleHits.map(function (book, index) {
        return "<div class='flex items-center justify-between gap-3 border-t border-[#eef2f6] py-2'><span class='min-w-0'><b class='block truncate text-sm'>" + esc(book.title) + "</b><span class='text-xs text-[#6b7f93]'>" + esc(book.author || book.subject || "") + "</span></span><button class='h-8 shrink-0 rounded-lg border border-[#b7e7c8] px-2 text-xs font-bold text-[#159447]' type='button' data-add-hit='" + index + "'>Add</button></div>";
      }).join("");
    }
    function paintHome() {
      document.getElementById("statStudents").textContent = counts.students.toLocaleString();
      document.getElementById("statClasses").textContent = String(counts.classes);
      var total = counts.present + counts.late + counts.absent + counts.missed;
      var rate = total ? Math.round(counts.present / total * 100) : 0;
      document.getElementById("statAttend").textContent = rate + "%";
      document.getElementById("attendRingText").textContent = rate + "%";
      var ring = document.getElementById("attendRing");
      var circ = 2 * Math.PI * 40;
      ring.setAttribute("stroke-dasharray", circ.toFixed(1));
      ring.setAttribute("stroke-dashoffset", (circ * (1 - rate / 100)).toFixed(1));
      document.getElementById("attendKey").innerHTML = [
        ["#159447", "Present", counts.present],
        ["#f59e0b", "Late", counts.late],
        ["#e11d48", "Absent", counts.absent],
        ["#94a3b8", "Not Marked", counts.missed]
      ].map(function (row) {
        return "<li class='flex items-center gap-2'><span class='h-2.5 w-2.5 rounded-full' style='background:" + row[0] + "'></span>" + row[1] + " <b>" + row[2].toLocaleString() + "</b></li>";
      }).join("");
      document.getElementById("pickPending").textContent = counts.pending;
      document.getElementById("pickDone").textContent = counts.done;
      document.getElementById("pickMissed").textContent = counts.missedPick;
      document.getElementById("scheduleList").innerHTML = (schedule.length ? schedule : []).map(function (row, index) {
        var tone = row[3] === "Ongoing" ? "bg-[#e7f1ff] text-[#2563eb]" : "bg-[#f1f5f9] text-[#52667b]";
        return "<li><button class='flex w-full items-center justify-between gap-2 text-left' type='button' data-schedule='" + index + "'><span><b>" + row[0] + "</b> " + esc(row[1]) + " <span class='text-[#6b7f93]'>" + esc(row[2]) + "</span></span><span class='rounded-full px-2 py-0.5 text-xs font-bold " + tone + "'>" + row[3] + "</span></button></li>";
      }).join("") || "<li class='text-[#6b7f93]'>No classes yet. Create a class and it will appear here.</li>";
      document.getElementById("activityList").innerHTML = activities.slice(0, 5).map(function (row, index) {
        return "<li><button class='block w-full text-left' type='button' data-activity='" + index + "'><b>" + esc(row[0]) + "</b><span class='block text-xs text-[#6b7f93]'>" + esc(row[1]) + " · " + esc(row[2]) + "</span></button></li>";
      }).join("") || "<li class='text-[#6b7f93]'>Nothing yet. Students, teachers, classes and exams you add show up here.</li>";
      document.getElementById("pickupBody").innerHTML = pickups.slice(0, 4).map(function (row) {
        var tone = row[3] === "Completed" ? "text-[#159447]" : row[3] === "Pending" ? "text-[#d97706]" : "text-[#e11d48]";
        return "<tr class='border-t border-[#eef2f6]'><td class='py-2'>" + esc(row[0]) + "</td><td>" + esc(row[1]) + "</td><td>" + esc(row[2]) + "</td><td class='font-bold " + tone + "'>" + esc(row[3]) + "</td></tr>";
      }).join("") || "<tr><td class='py-2 text-[#6b7f93]' colspan='4'>No pickups yet. Generate a pickup QR when a parent arrives.</td></tr>";
      var teacherCount = 86;
      if (signedUp) {
        try { teacherCount = JSON.parse(sessionStorage.getItem("oesSignedTeachers") || "[]").length; } catch (ignore) { teacherCount = 0; }
      }
      var teacherStat = document.getElementById("statTeachers");
      if (teacherStat) teacherStat.textContent = signedUp ? String(teacherCount) : teacherCount.toLocaleString();
      paintPerf();
      paintBars();
      saveSchool();
    }
    var signedUp = document.body.getAttribute("data-signed") === "1";
    var adminFirst = document.body.getAttribute("data-admin") || "";
    var adminFull = document.body.getAttribute("data-full") || adminFirst;
    var schoolName = document.body.getAttribute("data-school") || "";
    var adminUser = document.body.getAttribute("data-user") || "admin";
    function replaceList(list, next) {
      list.length = 0;
      (next || []).forEach(function (row) { list.push(row); });
    }
    function saveSchool() {
      if (!signedUp) return;
      try {
        sessionStorage.setItem("oesSignedSchool", JSON.stringify({
          user: adminUser, students: students, classes: classes, marks: marks, assignments: assignments,
          exams: exams, schedule: schedule, activities: activities, pickups: pickups, counts: counts,
          pickupCode: pickupCode, issuedCodes: issuedCodes
        }));
      } catch (ignore) {}
    }
    function loadSchool() {
      if (!signedUp) return;
      replaceList(students, []);
      replaceList(classes, []);
      replaceList(marks, []);
      replaceList(assignments, []);
      replaceList(exams, []);
      replaceList(schedule, []);
      replaceList(activities, []);
      replaceList(pickups, []);
      replaceList(issuedCodes, []);
      counts.students = 0; counts.classes = 0; counts.present = 0; counts.late = 0; counts.absent = 0; counts.missed = 0;
      counts.pending = 0; counts.done = 0; counts.missedPick = 0;
      pickupCode = "";
      try {
        var saved = JSON.parse(sessionStorage.getItem("oesSignedSchool") || "null");
        if (saved && saved.user === adminUser) {
          replaceList(students, saved.students);
          replaceList(classes, saved.classes);
          replaceList(marks, saved.marks);
          replaceList(assignments, saved.assignments);
          replaceList(exams, saved.exams);
          replaceList(schedule, saved.schedule);
          replaceList(activities, saved.activities);
          replaceList(pickups, saved.pickups);
          replaceList(issuedCodes, saved.issuedCodes);
          if (saved.counts) counts = saved.counts;
          pickupCode = saved.pickupCode || "";
        }
      } catch (ignore) {}
      document.getElementById("helloName").textContent = adminFirst;
      document.getElementById("accountName").textContent = adminFull;
      document.getElementById("schoolLabel").textContent = schoolName;
      document.getElementById("helloLead").textContent = "Here's what's happening at " + schoolName + " today.";
      var initials = ((adminFirst.charAt(0) || "A") + ((document.body.getAttribute("data-full") || "").split(" ").pop() || " ").charAt(0)).toUpperCase();
      document.getElementById("accountInitials").textContent = initials;
      var deltas = document.querySelectorAll(".stat-delta");
      for (var i = 0; i < deltas.length; i++) deltas[i].textContent = "Your school";
      var settingsSchool = document.getElementById("setSchool");
      if (settingsSchool) settingsSchool.value = schoolName;
    }
    function series(which) {
      if (which === "Last Term") return {a:[40,48,55,62,70,74], t:[30,36,42,50,58,63], c:[22,28,35,40,48,55]};
      return {a:[52,58,61,70,78,84], t:[38,42,48,55,62,70], c:[28,34,40,46,52,60]};
    }
    function paintPerf() {
      var data = series(document.getElementById("perfRange").value);
      function line(values, color) {
        var pts = values.map(function (value, index) { return (20 + index * 56) + "," + (120 - value); }).join(" ");
        return "<polyline fill='none' stroke='" + color + "' stroke-width='2.5' points='" + pts + "'/>";
      }
      var months = ["Jan","Feb","Mar","Apr","May","Jun"].map(function (month, index) {
        return "<text x='" + (20 + index * 56) + "' y='136' font-size='10' fill='#6b7f93'>" + month + "</text>";
      }).join("");
      document.getElementById("perfChart").innerHTML = line(data.a, "#159447") + line(data.t, "#7c3aed") + line(data.c, "#f59e0b") + months;
    }
    function paintBars() {
      var last = document.getElementById("classRange").value === "Last Term";
      var rows = [["JSS 1", last ? 62 : 74], ["JSS 2", last ? 66 : 78], ["JSS 3", last ? 70 : 81], ["SS 1", last ? 64 : 76], ["SS 2", last ? 68 : 80], ["SS 3", last ? 72 : 83]];
      document.getElementById("classBars").innerHTML = rows.map(function (row) {
        return "<div class='flex flex-1 flex-col items-center gap-1'><div class='w-full rounded-t bg-[#159447]' style='height:" + row[1] + "%'></div><span class='text-[10px] text-[#6b7f93]'>" + row[0] + "</span></div>";
      }).join("");
    }
    function resultClassRank(name) {
      var match = String(name || "").toUpperCase().match(/^(JSS|SS)\s*(\d+)\s*([A-Z])?/);
      if (!match) return 10000;
      return (match[1] === "JSS" ? 0 : 100) + (parseInt(match[2], 10) || 0) * 10 + (match[3] ? match[3].charCodeAt(0) : 0);
    }
    function resultGrade(score) {
      var n = Number(score) || 0;
      if (n >= 80) return "A";
      if (n >= 70) return "B";
      if (n >= 60) return "C";
      if (n >= 50) return "D";
      return "F";
    }
    function resultDateLabel(value) {
      var parts = String(value || "").split("-");
      if (parts.length !== 3) return value || "";
      var months = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"];
      var month = months[parseInt(parts[1], 10) - 1] || parts[1];
      return parseInt(parts[2], 10) + " " + month + " " + parts[0];
    }
    var resultBook = [
      {id:"r1", student:"David Okafor", cls:"JSS 2A", subject:"Mathematics", score:78, type:"Exam", session:"2024/2025", term:"Third term", date:"2025-06-14"},
      {id:"r2", student:"Adaeze Nwosu", cls:"JSS 2A", subject:"Mathematics", score:84, type:"Test", session:"2024/2025", term:"Third term", date:"2025-06-10"},
      {id:"r3", student:"Sarah James", cls:"JSS 1B", subject:"English", score:81, type:"Exam", session:"2024/2025", term:"Third term", date:"2025-06-14"},
      {id:"r4", student:"Emmanuel John", cls:"SS 1A", subject:"English", score:74, type:"Test", session:"2024/2025", term:"Third term", date:"2025-06-11"},
      {id:"r5", student:"Grace Paul", cls:"JSS 3A", subject:"Civic Education", score:83, type:"Exam", session:"2024/2025", term:"Third term", date:"2025-06-16"}
    ];
    try {
      var savedResults = JSON.parse(localStorage.getItem("oes-results-v1") || "");
      if (savedResults && savedResults.length) resultBook = savedResults;
    } catch (ignore) {}
    var resultClassFilter = "";
    var resultTypeFilter = "";
    function saveResults() {
      try { localStorage.setItem("oes-results-v1", JSON.stringify(resultBook)); } catch (ignore) {}
    }
    if (!localStorage.getItem("oes-results-v1")) saveResults();
    function resultsInView() {
      var session = document.getElementById("sessionSelect") ? document.getElementById("sessionSelect").value : "";
      var list = resultBook.filter(function (row) {
        if (session && row.session !== session) return false;
        if (resultClassFilter && row.cls !== resultClassFilter) return false;
        if (resultTypeFilter && row.type !== resultTypeFilter) return false;
        return true;
      });
      list.sort(function (a, b) {
        var rank = resultClassRank(a.cls) - resultClassRank(b.cls);
        if (rank) return rank;
        if (a.cls < b.cls) return -1;
        if (a.cls > b.cls) return 1;
        if (a.student < b.student) return -1;
        if (a.student > b.student) return 1;
        return a.subject < b.subject ? -1 : 1;
      });
      return list;
    }
    function paintResults() {
      var session = document.getElementById("sessionSelect").value;
      var counts = {};
      resultBook.forEach(function (row) {
        if (row.session === session && (!resultTypeFilter || row.type === resultTypeFilter)) counts[row.cls] = (counts[row.cls] || 0) + 1;
      });
      var classes = Object.keys(counts).sort(function (a, b) {
        var rank = resultClassRank(a) - resultClassRank(b);
        return rank || (a < b ? -1 : 1);
      });
      var chips = [{label:"All classes", value:"", count: classes.reduce(function (sum, cls) { return sum + counts[cls]; }, 0)}].concat(classes.map(function (cls) {
        return {label: cls, value: cls, count: counts[cls]};
      }));
      document.getElementById("resultFilters").innerHTML = chips.map(function (chip) {
        var on = resultClassFilter === chip.value;
        return "<button type='button' data-result-class='" + esc(chip.value) + "' class='h-8 rounded-full px-3 text-xs font-bold " + (on ? "bg-[#159447] text-white" : "border border-[#e6eef5] bg-white text-[#17324d]") + "'>" + esc(chip.label) + " · " + chip.count + "</button>";
      }).join("") + ["", "Test", "Exam"].map(function (type) {
        var on = resultTypeFilter === type;
        var label = type || "All types";
        return "<button type='button' data-result-type='" + type + "' class='h-8 rounded-full px-3 text-xs font-bold " + (on ? "bg-[#1d4ed8] text-white" : "border border-[#c5d8fb] bg-[#e8f1ff] text-[#1e40af]") + "'>" + label + "</button>";
      }).join("");
      document.getElementById("moduleHead").innerHTML = "<tr><th class='px-3 py-3'>Student</th><th class='px-3 py-3'>Subject</th><th class='px-3 py-3'>Grade</th><th class='px-3 py-3'>Type</th><th class='px-3 py-3'>Session</th><th class='px-3 py-3'>Term</th><th class='px-3 py-3'>Date</th><th class='px-3 py-3'>Action</th></tr>";
      var shown = resultsInView();
      var html = "";
      var last = "";
      if (!shown.length) html = "<tr><td class='px-3 py-6 text-sm text-[#6b7f93]' colspan='8'>No results for this session yet.</td></tr>";
      shown.forEach(function (row) {
        if (row.cls !== last) {
          last = row.cls;
          var inClass = 0;
          shown.forEach(function (item) { if (item.cls === row.cls) inClass++; });
          html += "<tr class='bg-[#f3faf6]'><td class='px-3 py-2 text-xs font-extrabold uppercase tracking-wide text-[#0e6b34]' colspan='8'>" + esc(row.cls) + " · " + inClass + (inClass === 1 ? " result" : " results") + "</td></tr>";
        }
        var grade = resultGrade(row.score);
        var gradeTone = grade === "A" ? "text-[#0e6b34]" : grade === "B" ? "text-[#1d4ed8]" : grade === "C" ? "text-[#b45309]" : "text-[#e11d48]";
        var typeTone = row.type === "Exam" ? "bg-[#f5f3ff] text-[#6d28d9]" : "bg-[#e8f1ff] text-[#1d4ed8]";
        html += "<tr class='border-t border-[#eef2f6]'><td class='px-3 py-3 font-semibold'>" + esc(row.student) + "</td><td class='px-3 py-3'>" + esc(row.subject) + "</td><td class='px-3 py-3 font-extrabold " + gradeTone + "'>" + grade + " · " + esc(row.score) + "%</td><td class='px-3 py-3'><span class='rounded-full px-2 py-1 text-xs font-bold " + typeTone + "'>" + esc(row.type) + "</span></td><td class='px-3 py-3'>" + esc(row.session) + "</td><td class='px-3 py-3'>" + esc(row.term) + "</td><td class='px-3 py-3'>" + esc(resultDateLabel(row.date)) + "</td><td class='px-3 py-3'>" + (document.body.getAttribute("data-role") === "student" ? "" : "<button class='rounded-lg border border-[#f3c1cb] px-2 py-1 text-xs font-bold text-[#e11d48]' type='button' data-result-delete='" + esc(row.id) + "'>Delete</button>") + "</td></tr>";
      });
      document.getElementById("moduleBody").innerHTML = html;
    }
    var reportClassFilter = "";
    var reportTerm = "Third term";
    var reportStudent = "";
    function allSchoolPupils() {
      var byKey = {};
      function put(person) {
        var name = String(person.name || "").trim();
        if (!name) return;
        var key = name.toLowerCase();
        var prev = byKey[key];
        if (!prev) byKey[key] = {name: name, id: person.id || "", cls: person.cls || "", status: person.status || "Active"};
        else {
          if (person.id) prev.id = person.id;
          if (person.cls) prev.cls = person.cls;
          if (person.status) prev.status = person.status;
        }
      }
      students.forEach(function (row) { put({name: row[0], id: row[1], cls: row[2], status: row[3]}); });
      try {
        JSON.parse(localStorage.getItem("oes-student-register-v1") || "[]").forEach(function (pupil) {
          put({name: pupil.name, id: pupil.id, cls: pupil.cls, status: pupil.status});
        });
      } catch (ignore) {}
      var list = Object.keys(byKey).map(function (key) { return byKey[key]; });
      list.sort(function (a, b) {
        var rank = resultClassRank(a.cls) - resultClassRank(b.cls);
        if (rank) return rank;
        return a.name < b.name ? -1 : a.name > b.name ? 1 : 0;
      });
      return list;
    }
    function visiblePupils() {
      var list = allSchoolPupils();
      if (document.body.getAttribute("data-role") === "student") {
        var mine = (document.body.getAttribute("data-full") || "").trim().toLowerCase();
        var own = list.filter(function (person) { return person.name.toLowerCase() === mine; });
        if (own.length) list = own;
      }
      if (reportClassFilter) list = list.filter(function (person) { return person.cls === reportClassFilter; });
      return list;
    }
    function classTeacherName(cls) {
      var teacher = "";
      classes.forEach(function (row) { if (row[0] === cls) teacher = row[1]; });
      try {
        JSON.parse(localStorage.getItem("oes-class-arms-v1") || "[]").forEach(function (arm) {
          if (arm.name === cls && arm.teacher) teacher = arm.teacher;
        });
      } catch (ignore) {}
      return teacher || "Class teacher";
    }
    function mean(values) {
      if (!values.length) return null;
      return Math.round(values.reduce(function (sum, value) { return sum + value; }, 0) / values.length);
    }
    function subjectLines(name, session, term) {
      var key = String(name || "").toLowerCase();
      var grouped = {};
      resultBook.forEach(function (row) {
        if (String(row.student || "").toLowerCase() !== key || row.session !== session || row.term !== term) return;
        var subject = row.subject || "Subject";
        if (!grouped[subject]) grouped[subject] = {test: [], exam: []};
        (row.type === "Exam" ? grouped[subject].exam : grouped[subject].test).push(Number(row.score) || 0);
      });
      return Object.keys(grouped).sort().map(function (subject) {
        var test = mean(grouped[subject].test);
        var exam = mean(grouped[subject].exam);
        var parts = [];
        if (test != null) parts.push(test);
        if (exam != null) parts.push(exam);
        var total = mean(parts);
        return {subject: subject, test: test, exam: exam, total: total, grade: total == null ? "" : resultGrade(total)};
      });
    }
    function pupilAverage(name, session, term) {
      var totals = subjectLines(name, session, term).map(function (line) { return line.total; }).filter(function (value) { return value != null; });
      return mean(totals);
    }
    function classPosition(person, session, term) {
      var mates = allSchoolPupils().filter(function (pupil) { return pupil.cls === person.cls; });
      var ranked = mates.map(function (pupil) {
        return {name: pupil.name, average: pupilAverage(pupil.name, session, term)};
      }).filter(function (pupil) { return pupil.average != null; });
      ranked.sort(function (a, b) { return b.average - a.average || (a.name < b.name ? -1 : 1); });
      for (var i = 0; i < ranked.length; i++) if (ranked[i].name === person.name) return {place: i + 1, of: mates.length};
      return {place: 0, of: mates.length};
    }
    function ordinal(number) {
      var mod = number % 100;
      if (mod >= 11 && mod <= 13) return number + "th";
      var last = number % 10;
      return number + (last === 1 ? "st" : last === 2 ? "nd" : last === 3 ? "rd" : "th");
    }
    function scoreCell(value) {
      return value == null ? "—" : value;
    }
    function gradeRemark(grade) {
      return {A: "Excellent", B: "Very good", C: "Good", D: "Fair", F: "Needs support"}[grade] || "—";
    }
    function attendanceLabel(name) {
      var mark = "";
      marks.forEach(function (row) { if (row[0] === name) mark = row[2]; });
      try {
        oesAcademics.list("attendance").forEach(function (item) { if (item.student === name && item.status) mark = item.status; });
      } catch (ignore) {}
      return mark || "Not marked";
    }
    function paintReports() {
      var everyone = allSchoolPupils();
      var counts = {};
      everyone.forEach(function (person) {
        if (document.body.getAttribute("data-role") === "student") {
          var mine = (document.body.getAttribute("data-full") || "").trim().toLowerCase();
          if (mine && person.name.toLowerCase() !== mine) return;
        }
        counts[person.cls || "Unassigned"] = (counts[person.cls || "Unassigned"] || 0) + 1;
      });
      var classNames = Object.keys(counts).sort(function (a, b) {
        return resultClassRank(a) - resultClassRank(b) || (a < b ? -1 : 1);
      });
      var total = classNames.reduce(function (sum, cls) { return sum + counts[cls]; }, 0);
      var chips = [{label: "All classes", value: "", count: total}].concat(classNames.map(function (cls) {
        return {label: cls, value: cls, count: counts[cls]};
      }));
      document.getElementById("reportFilters").innerHTML = chips.map(function (chip) {
        var on = reportClassFilter === chip.value;
        return "<button type='button' data-report-class='" + esc(chip.value) + "' class='h-8 rounded-full px-3 text-xs font-bold " + (on ? "bg-[#159447] text-white" : "border border-[#e6eef5] bg-white") + "'>" + esc(chip.label) + " · " + chip.count + "</button>";
      }).join("") + ["First term", "Second term", "Third term"].map(function (term) {
        var on = reportTerm === term;
        return "<button type='button' data-report-term='" + esc(term) + "' class='h-8 rounded-full px-3 text-xs font-bold " + (on ? "bg-[#1d4ed8] text-white" : "border border-[#c5d8fb] bg-[#e8f1ff] text-[#1e40af]") + "'>" + esc(term) + "</button>";
      }).join("");
      document.getElementById("moduleHead").innerHTML = "<tr><th class='px-3 py-3'>Student</th><th class='px-3 py-3'>ID</th><th class='px-3 py-3'>Class</th><th class='px-3 py-3'>Action</th></tr>";
      var shown = visiblePupils();
      var html = "";
      var last = "";
      if (!shown.length) html = "<tr><td class='px-3 py-6 text-sm text-[#6b7f93]' colspan='4'>No students on the school list yet.</td></tr>";
      shown.forEach(function (person) {
        var cls = person.cls || "Unassigned";
        if (cls !== last) {
          last = cls;
          var inClass = 0;
          shown.forEach(function (item) { if ((item.cls || "Unassigned") === cls) inClass++; });
          html += "<tr class='bg-[#f3faf6]'><td class='px-3 py-2 text-xs font-extrabold uppercase tracking-wide text-[#0e6b34]' colspan='4'>" + esc(cls) + " · " + inClass + (inClass === 1 ? " student" : " students") + "</td></tr>";
        }
        html += "<tr class='cursor-pointer border-t border-[#eef2f6] hover:bg-[#f7fbf8]' data-sheet='" + esc(person.name) + "'><td class='px-3 py-3 font-semibold'>" + esc(person.name) + "</td><td class='px-3 py-3'>" + esc(person.id || "—") + "</td><td class='px-3 py-3'>" + esc(cls) + "</td><td class='px-3 py-3'><span class='rounded-lg border border-[#b7e7c8] px-2 py-1 text-xs font-bold text-[#159447]'>Report sheet</span></td></tr>";
      });
      document.getElementById("moduleBody").innerHTML = html;
    }
    function reportSheetHtml(person) {
      var session = document.getElementById("sessionSelect").value;
      var school = (document.getElementById("schoolLabel") && document.getElementById("schoolLabel").textContent) || "School";
      var lines = subjectLines(person.name, session, reportTerm);
      var average = pupilAverage(person.name, session, reportTerm);
      var position = classPosition(person, session, reportTerm);
      var teacher = classTeacherName(person.cls);
      var rows = lines.map(function (line) {
        var tone = line.grade === "A" ? "color:#0e6b34" : line.grade === "B" ? "color:#1d4ed8" : line.grade === "C" ? "color:#b45309" : "color:#e11d48";
        return "<tr><td style='padding:8px;border-bottom:1px solid #e6eef5'>" + esc(line.subject) + "</td><td style='padding:8px;border-bottom:1px solid #e6eef5'>" + scoreCell(line.test) + "</td><td style='padding:8px;border-bottom:1px solid #e6eef5'>" + scoreCell(line.exam) + "</td><td style='padding:8px;border-bottom:1px solid #e6eef5;font-weight:700'>" + scoreCell(line.total) + "</td><td style='padding:8px;border-bottom:1px solid #e6eef5;font-weight:800;" + tone + "'>" + esc(line.grade || "—") + "</td><td style='padding:8px;border-bottom:1px solid #e6eef5'>" + esc(gradeRemark(line.grade)) + "</td></tr>";
      }).join("");
      if (!rows) rows = "<tr><td colspan='6' style='padding:12px;color:#6b7f93'>No test or exam has been recorded for this term.</td></tr>";
      var summary = average == null ? "No average yet." : "Average " + average + "% · " + resultGrade(average);
      var place = position.place ? ordinal(position.place) + " of " + position.of : "Not ranked yet";
      var comment = average == null ? "Scores for this term have not been entered." : average >= 80 ? "An excellent term. Keep up this standard." : average >= 70 ? "A very good term. There is room to reach excellence." : average >= 60 ? "A good term. Steady work will raise the grade." : average >= 50 ? "A fair term. More practice is needed." : "This term needs closer support at home and in class.";
      return "<div style='text-align:center'><p style='margin:0;font-size:11px;letter-spacing:.16em;text-transform:uppercase;color:#159447;font-weight:700'>Student report sheet</p><h3 style='margin:6px 0 0;font-size:22px'>" + esc(school) + "</h3><p style='margin:4px 0 0;color:#6b7f93'>" + esc(session) + " · " + esc(reportTerm) + "</p></div><div style='display:grid;grid-template-columns:1fr 1fr;gap:8px;margin-top:16px'><p style='margin:0'><b>Student</b><br>" + esc(person.name) + "</p><p style='margin:0'><b>Admission no.</b><br>" + esc(person.id || "—") + "</p><p style='margin:0'><b>Class</b><br>" + esc(person.cls || "—") + "</p><p style='margin:0'><b>Class teacher</b><br>" + esc(teacher) + "</p></div><table style='width:100%;border-collapse:collapse;margin-top:16px;text-align:left'><thead><tr style='background:#f7f9fc;font-size:12px;text-transform:uppercase;color:#6b7f93'><th style='padding:8px'>Subject</th><th style='padding:8px'>Test</th><th style='padding:8px'>Exam</th><th style='padding:8px'>Total</th><th style='padding:8px'>Grade</th><th style='padding:8px'>Remark</th></tr></thead><tbody>" + rows + "</tbody></table><div style='display:flex;flex-wrap:wrap;gap:16px;margin-top:14px'><p style='margin:0'><b>Summary</b><br>" + esc(summary) + "</p><p style='margin:0'><b>Position in class</b><br>" + esc(place) + "</p><p style='margin:0'><b>Attendance</b><br>" + esc(attendanceLabel(person.name)) + "</p></div><p style='margin:14px 0 0'><b>Class teacher's remark</b><br>" + esc(comment) + "</p>";
    }
    function renderReportSheet(name) {
      var person = null;
      allSchoolPupils().forEach(function (pupil) { if (pupil.name === name) person = pupil; });
      var detail = document.getElementById("moduleDetail");
      if (!person) {
        reportStudent = "";
        detail.classList.add("hidden");
        return;
      }
      reportStudent = person.name;
      var body = reportSheetHtml(person);
      detail.classList.remove("hidden");
      detail.innerHTML = "<div class='flex flex-wrap items-start justify-between gap-3'><div><h3 class='m-0 text-lg font-extrabold'>School report sheet</h3><p class='m-0 mt-1 text-[#6b7f93]'>Generated for " + esc(person.name) + ".</p></div><button id='printReportSheet' class='h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white' type='button'>Print</button></div><div id='reportSheetPaper' class='mt-4 rounded-2xl border border-[#d7e3ee] bg-[#fbfcfe] p-4 sm:p-6'>" + body + "</div>";
      document.getElementById("printReportSheet").onclick = function () {
        var win = window.open("", "oes-report-sheet");
        if (!win) return;
        win.document.write("<!DOCTYPE html><html><head><title>" + esc(person.name) + " report sheet</title><meta charset='utf-8'><style>body{font-family:Georgia,serif;color:#17324d;margin:32px}</style></head><body>" + body + "</body></html>");
        win.document.close();
        win.focus();
        win.print();
      };
      if (detail.scrollIntoView) detail.scrollIntoView({behavior: "smooth", block: "start"});
    }
    var modules = {
      students: {title:"Students", lead:"Register for the selected session.", columns:["Student","ID","Class","Status"], rows: students, action:"Add Student", form:"student"},
      classes: {title:"Classes", lead:"Class arms and class teachers.", columns:["Class","Teacher","Students","Room"], rows: classes, action:"Create Class", form:"class"},
      attendance: {title:"Attendance", lead:"Mark who is present. The dashboard rate updates from these changes.", columns:["Student","Class","Status",""], rows: marks, action:"Take Attendance"},
      curriculum: {title:"Curriculum", lead:"Scheme of work for this session.", columns:["Subject","Class","Topic","Week"], rows:[["Mathematics","JSS 2A","Fractions","Week 6"],["English","JSS 1B","Essay writing","Week 6"],["Basic Science","JSS 2A","Living things","Week 6"],["Civic Education","SS 1A","Citizenship","Week 6"]]},
      assignments: {title:"Assignments", lead:"Work set for classes.", columns:["Title","Class","Subject","Due"], rows: assignments, action:"Create Assignment", form:"assignment"},
      exams: {title:"Tests & Exams", lead:"Papers on the calendar.", columns:["Paper","Class","Date","Status"], rows: exams, action:"Create Exam", form:"exam"},
      results: {title:"Results", lead:"Student results by class. Each row is one test or exam.", columns:["Student","Subject","Grade","Type","Session","Term","Date"], rows:[], action:"Add result", form:"result"},
      library: {title:"E-Library", lead:"Add books from Google Books or Scribd. Feeds sit in a row, and a book with a PDF can be opened here.", columns:["Title","Subject","Class","Status",""], rows:[]},
      live: {title:"Live Classes", lead:"Join a class, or scan the sales code to buy it.", columns:[], rows:[]},
      communication: {title:"Communication", lead:"Messages sent by the school.", columns:["To","Subject","When"], rows:[["JSS 1 parents","Pickup time change","Today"],["All teachers","Staff meeting","Yesterday"],["SS 1","Exam timetable","3 hours ago"]]},
      pickup: {title:"Pickup Management", lead:"Generate a code, then hand it to the parent at the gate.", columns:["Time","Student","Picked Up By","Status"], rows: pickups, action:"Generate Pickup QR"},
      health: {title:"Health Management", lead:"Clinic notes for today.", columns:["Student","Class","Note","Status"], rows:[["Grace Paul","JSS 3A","Headache, resting","Open"],["Samuel Ade","JSS 2B","Returned to class","Closed"]]},
      reports: {title:"Reports", lead:"Click a student to generate the school report sheet.", columns:["Student","ID","Class"], rows:[]},
      calendar: {title:"Calendar", lead:"Lessons, exams, birthdays and the rest of the school year.", columns:[], rows:[]},
      activity: {title:"Recent Activities", lead:"Latest changes in the school.", columns:["Activity","Detail","When"], rows: activities.map(function (row) { return [row[0], row[1], row[2]]; })},
      actions: {title:"Quick Actions", lead:"Everything you can start from the dashboard.", columns:["Action","Opens"], rows:[["Add Student","Student form"],["Add Teacher","Staff / Teachers"],["Create Class","Class form"],["Create Exam","Exam form"],["Take Attendance","Attendance"],["Create Assignment","Assignment form"],["Generate Pickup QR","Pickup"],["View Reports","Reports"]]},
      promotion: {title:"Promotion Management", lead:"Manage student promotion, class allocation and academic progression.", columns:[], rows:[]},
      lectures: {title:"Lectures", lead:"Lecture notes, assignments and class activities.", columns:["Time","Subject","Class","Status"], rows: schedule},
      settings: {title:"Settings", lead:"School profile for this administrator.", columns:[], rows:[]},
      schools: {title:"Schools", lead:"Add a school and attach every person through the school code. The super admin sets each role.", columns:[], rows:[]},
      users: {title:"Users", lead:"Create a user or edit a user, and attach the school code.", columns:[], rows:[]},
      help: {title:"Help & Support", lead:"How to use this dashboard.", columns:["Topic","What to do"], rows:[["Add a student","Quick Actions, Add Student"],["Add a teacher","Quick Actions, Add Teacher"],["Take attendance","Attendance, then mark each row"],["Pickup code","Generate Pickup QR"],["Sign out","Your name, then Sign out"]]}
    };
    restoreSchoolData();
    function accountPaid() {
      return document.body.getAttribute("data-super") === "1" || document.body.getAttribute("data-paid") === "1";
    }
    function lockMenus() {
      var side = document.getElementById("side");
      if (side) side.removeAttribute("data-locked");
      var items = document.querySelectorAll("#side a, #side button");
      for (var i = 0; i < items.length; i++) {
        items[i].style.opacity = "";
        items[i].style.pointerEvents = "";
        items[i].setAttribute("aria-disabled", "false");
      }
    }
    var liveFilter = "all";
    var liveQuery = "";
    var liveLayout = "grid";
    var liveOpen = "";
    var classSale = null;
    function liveOffers() {
      var prices = {Mathematics: 5000, English: 5000, "Basic Science": 4500, "Civic Education": 4000};
      return schedule.map(function (row, index) {
        return {id: "LC" + (index + 1), time: row[0], subject: row[1], cls: row[2], status: row[3], price: prices[row[1]] || 5000};
      });
    }
    function saleLink(id) {
      return location.origin + ctx + "/new/admindash.jsp?sale=" + encodeURIComponent(id) + "#live";
    }
    function paintLive() {
      var root = document.getElementById("liveBoard");
      if (!root || !window.oesUserCode) return;
      var covers = {Mathematics: ctx + "/images/oes/live/math.jpg", English: ctx + "/images/oes/live/english.jpg", "Basic Science": ctx + "/images/oes/live/science.jpg", "Civic Education": ctx + "/images/oes/live/civic.jpg"};
      var needle = liveQuery.trim().toLowerCase();
      var offers = liveOffers().filter(function (item) {
        if (needle && (item.subject + " " + item.cls + " " + item.time).toLowerCase().indexOf(needle) < 0) return false;
        if (liveFilter === "progress") return item.status === "Ongoing";
        if (liveFilter === "future") return item.status === "Upcoming";
        if (liveFilter === "past") return item.status !== "Ongoing" && item.status !== "Upcoming";
        return true;
      });
      var tabs = [["all", "All"], ["progress", "In progress"], ["future", "Future"], ["past", "Past"]];
      var wrap = liveLayout === "list" ? "grid gap-3" : "grid gap-4 sm:grid-cols-2 xl:grid-cols-4";
      var cards = offers.map(function (item) {
        var percent = item.status === "Ongoing" ? 66 : 0;
        var photo = covers[item.subject];
        var cover = photo ? "background-image:url(\"" + photo + "\");background-size:cover;background-position:center" : "background:linear-gradient(145deg,#17324d,#6b7f93)";
        var qr = oesUserCode.svg(saleLink(item.id), 84);
        var body = "<p class='m-0 text-xs text-[#6b7f93]'>" + esc(item.time) + " · " + esc(item.status) + "</p><div class='mt-2 h-1.5 overflow-hidden rounded-full bg-[#e6eef5]'><div class='h-full rounded-full bg-[#188038]' style='width:" + percent + "%'></div></div><p class='m-0 mt-2 text-sm font-extrabold'>" + percent + "% " + (item.status === "Ongoing" ? "Class in progress" : "Not started") + "</p><button class='mx-auto mt-4 block h-9 rounded-lg border border-[#d7dde5] px-4 text-sm font-semibold' type='button' data-live-open='" + esc(item.id) + "'>View class</button><div class='mt-4 flex items-center gap-3 rounded-xl border border-[#e6eef5] bg-[#f7f9fc] p-2'><div class='shrink-0 rounded-lg bg-white p-1'>" + qr + "</div><div class='min-w-0'><p class='m-0 text-[11px] font-bold uppercase text-[#159447]'>Sales QR</p><p class='m-0 text-sm font-extrabold'>" + naira(item.price) + "</p><button class='mt-1 text-xs font-bold text-[#1a73e8]' type='button' data-live-sale='" + esc(item.id) + "'>Open sale</button></div></div>";
        if (liveLayout === "list") return "<article class='overflow-hidden rounded-2xl border border-[#edf2f7] bg-white shadow-sm sm:flex'><div class='relative h-28 sm:h-auto sm:w-40' style='" + cover + "'><span class='absolute bottom-3 left-3 rounded bg-white/95 px-2 py-0.5 text-[11px] font-semibold'>" + esc(item.cls) + " Live class</span></div><div class='min-w-0 flex-1 p-4'><h3 class='m-0 text-base font-bold'>" + esc(item.subject) + "</h3>" + body + "</div></article>";
        return "<article class='overflow-hidden rounded-2xl border border-[#edf2f7] bg-white shadow-sm'><div class='relative h-36' style='" + cover + "'><span class='absolute bottom-3 left-3 rounded bg-white/95 px-2 py-0.5 text-[11px] font-semibold text-[#3c4043]'>" + esc(item.cls) + " Live class</span></div><div class='p-4'><h3 class='m-0 text-base font-bold'>" + esc(item.subject) + "</h3><div class='mt-3'>" + body + "</div></div></article>";
      }).join("");
      var open = null;
      liveOffers().forEach(function (item) { if (item.id === liveOpen) open = item; });
      var sheet = "";
      if (open) {
        sheet = "<article class='mt-4 rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm sm:flex sm:items-center sm:gap-5'><div class='shrink-0 rounded-xl border border-[#e6eef5] bg-white p-2'>" + oesUserCode.svg(saleLink(open.id), 168) + "</div><div><p class='m-0 text-xs font-bold uppercase text-[#159447]'>Sales code " + esc(open.id) + "</p><h3 class='m-0 mt-1 text-xl font-extrabold'>" + esc(open.subject) + " · " + esc(open.cls) + "</h3><p class='m-0 mt-1 text-sm text-[#6b7f93]'>" + esc(open.time) + " · " + esc(open.status) + ". Scan this code to buy the class.</p><p class='m-0 mt-2 text-lg font-extrabold'>" + naira(open.price) + "</p><button class='mt-3 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white' type='button' data-live-pay='" + esc(open.id) + "'>Pay for this class</button></div></article>";
      }
      var typing = document.activeElement && document.activeElement.id === "liveSearch";
      root.innerHTML = "<div class='rounded-2xl bg-white p-4 shadow-sm sm:p-5'><p class='m-0 text-sm text-[#6b7f93]'>Live classes</p><h2 class='m-0 mt-1 text-xl font-extrabold'>Class overview</h2><div class='mt-4 flex gap-4 overflow-x-auto border-b border-[#e6eef5] text-sm'>" + tabs.map(function (tab) {
        var on = liveFilter === tab[0];
        return "<button class='-mb-px shrink-0 border-b-2 px-1 pb-2 font-semibold " + (on ? "border-[#1a73e8] text-[#1a73e8]" : "border-transparent text-[#3c4043]") + "' type='button' data-live-filter='" + tab[0] + "'>" + tab[1] + "</button>";
      }).join("") + "</div><div class='mt-4 flex flex-wrap items-center gap-2'><label class='flex h-10 min-w-[12rem] flex-1 items-center gap-2 rounded-lg border border-[#e6eef5] px-3 text-sm text-[#6b7f93]'><span aria-hidden='true'>⌕</span><input id='liveSearch' value='" + esc(liveQuery) + "' class='w-full bg-transparent text-[#17324d] outline-none' placeholder='Search'></label><button class='grid h-10 w-10 place-items-center rounded-lg border " + (liveLayout === "grid" ? "border-[#1a73e8] text-[#1a73e8]" : "border-[#e6eef5]") + "' type='button' data-live-layout='grid' aria-label='Grid'>▦</button><button class='grid h-10 w-10 place-items-center rounded-lg border " + (liveLayout === "list" ? "border-[#1a73e8] text-[#1a73e8]" : "border-[#e6eef5]") + "' type='button' data-live-layout='list' aria-label='List'>☰</button></div><div class='mt-4 " + wrap + "'>" + (cards || "<p class='m-0 text-sm text-[#6b7f93]'>No classes in this view.</p>") + "</div>" + sheet + "</div>";
      var search = root.querySelector("#liveSearch");
      if (typing && search) search.focus();
    }
    function showView(name) {
      if (document.body.getAttribute("data-role") === "student") name = "finance";
      if (name === "schools" && document.body.getAttribute("data-super") !== "1") name = "dashboard";
      if (name === "users" && document.body.getAttribute("data-role") === "student") name = "dashboard";
      if (name === "users" && document.body.getAttribute("data-super") !== "1" && document.body.getAttribute("data-role") !== "administrator") name = "dashboard";
      if (name !== "dashboard" && name !== "finance" && !modules[name]) name = "dashboard";
      document.getElementById("view-home").classList.toggle("hidden", name !== "dashboard");
      document.getElementById("view-finance").classList.toggle("hidden", name !== "finance");
      document.getElementById("view-module").classList.toggle("hidden", name === "dashboard" || name === "finance");
      var libraryTools = document.getElementById("libraryTools");
      if (libraryTools) libraryTools.classList.toggle("hidden", name !== "library");
      lockMenus();
      var links = document.querySelectorAll("#sideNav .nav-link");
      for (var i = 0; i < links.length; i++) {
        var on = links[i].getAttribute("data-view") === name;
        links[i].classList.toggle("bg-[#1f9d55]", on);
        links[i].classList.toggle("text-white", on);
        links[i].classList.toggle("hover:bg-white/10", !on);
      }
      var academicOpen = {curriculum:1, assignments:1, live:1, pickup:1, health:1, reports:1, calendar:1, help:1};
      var academicMenu = document.getElementById("academicsMenu");
      if (academicMenu && academicOpen[name]) {
        academicMenu.classList.remove("hidden");
        document.getElementById("academicsBtn").setAttribute("aria-expanded", "true");
      }
      if (location.hash !== "#" + name) history.replaceState(null, "", "#" + name);
      var institutionBoard = document.getElementById("institutionBoard");
      if (institutionBoard) {
        institutionBoard.classList.toggle("hidden", name !== "schools");
        if (name === "schools" && window.oesInstitutions) oesInstitutions.mount(institutionBoard);
      }
      var userBoard = document.getElementById("userBoard");
      if (userBoard) {
        userBoard.classList.toggle("hidden", name !== "users");
        if (name === "users" && window.oesInstitutions) oesInstitutions.mountUsers(userBoard);
      }
      var promotionTools = document.getElementById("promotionTools");
      if (promotionTools) {
        promotionTools.classList.toggle("hidden", name !== "promotion");
        promotionTools.classList.toggle("flex", name === "promotion");
      }
      var promotionBoard = document.getElementById("promotionBoard");
      if (promotionBoard) promotionBoard.classList.toggle("hidden", name !== "promotion");
      if (name === "finance" || name === "dashboard") {
        if (name === "dashboard") paintHome();
        return;
      }
      var module = modules[name];
      if (name === "activity") module.rows = activities.map(function (row) { return [row[0], row[1], row[2]]; });
      if (name === "promotion") {
        module.rows = oesPromotion.load().map(function (item) {
          return [item.student, item.from, item.to, item.status, item.id, item.note || "", item.startedBy || "Teacher"];
        });
      }
      if (name === "library") {
        module.rows = libraryBooks.map(function (book, index) {
          return [book.title, book.subject, book.cls, book.status, String(index)];
        });
        loadBookFeeds();
      }
      var academic = oesAcademics.spec(name);
      var academicRole = document.body.getAttribute("data-role") === "student" ? "student" : "administrator";
      var studio = document.getElementById("academicsStudio");
      if (studio) studio.classList.toggle("hidden", !academic || academicRole === "student");
      if (academic) {
        module.columns = academic.columns;
        module.lead = academic.lead;
        if (name === "attendance") {
          var taken = oesAcademics.rows("attendance").map(function (row) {
            var copy = row.slice(0, 3);
            copy.shared = true;
            return copy;
          });
          module.rows = marks.slice().concat(taken);
        } else module.rows = oesAcademics.rows(name);
        if (academicRole !== "student") {
          window.oesAcademicsRefresh = function () { showView(name); };
          oesAcademics.mount(studio, academicRole, name, adminFull);
        }
      }
      document.getElementById("moduleCrumb").innerHTML = "Dashboard <span class='px-1'>›</span> <span class='font-semibold text-[#17324d]'>" + module.title + "</span>";
      document.getElementById("moduleTitle").textContent = module.title;
      document.getElementById("moduleLead").textContent = module.lead + " Session " + document.getElementById("sessionSelect").value + ".";
      var action = document.getElementById("moduleAction");
      action.classList.toggle("hidden", !module.action);
      action.textContent = module.action || "";
      action.setAttribute("data-go", module.form || name);
      if (name === "results" && document.body.getAttribute("data-role") === "student") action.classList.add("hidden");
      document.getElementById("moduleTableCard").classList.toggle("hidden", name === "calendar" || name === "live" || name === "schools" || name === "users" || name === "promotion" || module.columns.length === 0);
      if (name === "schools") document.getElementById("moduleLead").textContent = "Add a school, college, or university. Attach the administrator, teachers, students, and every other person through the school code. The super admin sets each role.";
      if (name === "users") document.getElementById("moduleLead").textContent = "Create a user or edit a user, then attach the school code. An administrator does this for the school they are registered with.";
      if (name === "promotion") {
        document.getElementById("moduleCrumb").innerHTML = "Academics <span class='px-1'>›</span> <span class='font-semibold text-[#17324d]'>Promotion</span>";
        document.getElementById("moduleLead").textContent = module.lead;
        action.classList.add("hidden");
        if (promotionBoard && window.oesPromotion) oesPromotion.render(promotionBoard, promotionApi());
      }
      var schoolCalendar = document.getElementById("schoolCalendar");
      if (schoolCalendar) schoolCalendar.classList.toggle("hidden", name !== "calendar");
      var liveBoard = document.getElementById("liveBoard");
      if (liveBoard) {
        liveBoard.classList.toggle("hidden", name !== "live");
        if (name === "live") {
          document.getElementById("moduleLead").textContent = "Each class has a sales QR code. Scan it to buy that class.";
          paintLive();
        }
      }
      var studentCourses = document.getElementById("studentCourses");
      var studentLectures = name === "lectures" && document.body.getAttribute("data-role") === "student";
      if (studentCourses) {
        studentCourses.classList.toggle("hidden", !studentLectures);
        if (studentLectures) {
          document.getElementById("moduleTableCard").classList.add("hidden");
          var lectureClass = "JSS 2A";
          var lectureStudent = document.body.getAttribute("data-full") || "Student";
          students.forEach(function (row) { if (row[0] === lectureStudent) lectureClass = row[2]; });
          document.getElementById("moduleLead").textContent = "Your class lectures, with progress on each one.";
          oesAcademics.renderCourses(studentCourses, lectureClass, lectureStudent);
        }
      }
      document.getElementById("resultTools").classList.toggle("hidden", name !== "results");
      if (name !== "results") document.getElementById("resultForm").classList.add("hidden");
      document.getElementById("reportTools").classList.toggle("hidden", name !== "reports");
      document.getElementById("settingsForm").classList.toggle("hidden", name !== "settings");
      document.getElementById("moduleHead").innerHTML = "<tr>" + module.columns.map(function (column) { return "<th class='px-3 py-3'>" + column + "</th>"; }).join("") + "</tr>";
      document.getElementById("moduleBody").innerHTML = module.rows.map(function (row, index) {
        var cells = "";
        if (name === "promotion") {
          var tone = row[3] === "Promoted" || row[3] === "Ready" ? "font-bold text-[#159447]" : row[3] === "Review" ? "font-bold text-[#d97706]" : row[3] === "Returned" ? "font-bold text-[#e11d48]" : "font-bold";
          var studentCell = document.body.getAttribute("data-role") === "student" ? esc(row[0]) : "<button class='font-bold text-[#17324d] hover:text-[#159447] hover:underline' type='button' data-set-student='" + esc(row[0]) + "'>" + esc(row[0]) + "</button>";
          cells = "<td class='px-3 py-3'>" + studentCell + "</td><td class='px-3 py-3'>" + esc(row[1]) + "</td><td class='px-3 py-3'>" + esc(row[2]) + "</td><td class='px-3 py-3 " + tone + "' title='Started by " + esc(row[6]) + "'>" + esc(row[3]) + "</td>";
          if ((row[3] === "Ready" || row[3] === "Review") && document.body.getAttribute("data-role") !== "student") cells += "<td class='px-3 py-3'><button class='mr-1 rounded-lg bg-[#159447] px-2 py-1 text-xs font-bold text-white' type='button' data-promote='" + esc(row[4]) + "' data-promote-action='complete'>Complete</button><button class='rounded-lg border border-[#f3c1cb] px-2 py-1 text-xs font-bold text-[#e11d48]' type='button' data-promote='" + esc(row[4]) + "' data-promote-action='return'>Return</button></td>";
          else if (row[3] === "Ready" || row[3] === "Review") cells += "<td class='px-3 py-3 text-xs text-[#6b7f93]'>Waiting on the school administrator</td>";
          else cells += "<td class='px-3 py-3 text-xs text-[#6b7f93]'>" + (row[3] === "Promoted" ? "Class updated" : "Waiting on the teacher") + "</td>";
        } else if (name === "library") {
          cells = "<td class='px-3 py-3 font-semibold'>" + esc(row[0]) + "</td><td class='px-3 py-3'>" + esc(row[1]) + "</td><td class='px-3 py-3'>" + esc(row[2]) + "</td><td class='px-3 py-3 text-[#159447]'>" + esc(row[3]) + "</td><td class='px-3 py-3'><button class='rounded-lg bg-[#159447] px-2 py-1 text-xs font-bold text-white' type='button' data-open-book='" + esc(row[4]) + "'>Open PDF</button></td>";
        } else if (oesAcademics.spec(name) && name !== "attendance") {
          var last = row.length - 1;
          cells = row.slice(0, last).map(function (cell, cellIndex) {
            var body = cellIndex === last - 1 ? oesAcademics.statusCell(cell) : esc(cell);
            return "<td class='break-words px-3 py-3'>" + body + "</td>";
          }).join("") + oesAcademics.actionCell(document.body.getAttribute("data-role") === "student" ? "student" : "administrator", name, row[last]);
        } else cells = row.slice(0, module.columns.length).map(function (cell) { return "<td class='break-words px-3 py-3'>" + esc(cell) + "</td>"; }).join("");
        if (name === "attendance" && !row.shared) cells += "<td class='px-3 py-3'><button class='mr-1 rounded-lg border border-[#b7e7c8] px-2 py-1 text-xs font-bold text-[#159447]' type='button' data-mark='" + index + "' data-status='Present'>Present</button><button class='mr-1 rounded-lg border border-[#f3d7a1] px-2 py-1 text-xs font-bold text-[#d97706]' type='button' data-mark='" + index + "' data-status='Late'>Late</button><button class='rounded-lg border border-[#f3c1cb] px-2 py-1 text-xs font-bold text-[#e11d48]' type='button' data-mark='" + index + "' data-status='Absent'>Absent</button></td>";
        if (name === "reports") cells += "<td class='px-3 py-3'><button class='rounded-lg border border-[#b7e7c8] px-2 py-1 text-xs font-bold text-[#159447]' type='button' data-report='" + index + "'>Open</button></td>";
        return "<tr class='border-t border-[#eef2f6]' data-row='" + index + "'>" + cells + "</tr>";
      }).join("") || "<tr><td class='px-3 py-4 text-[#6b7f93]'>Nothing here yet.</td></tr>";
      if (name === "results") paintResults();
      if (name === "reports") paintReports();
      var detail = document.getElementById("moduleDetail");
      detail.classList.add("hidden");
      if (name === "promotion") detail.classList.add("hidden");
      if (name === "pickup" && pickupCode) {
        var current = issuedCodes.filter(function (item) { return item.code === pickupCode; });
        detail.classList.remove("hidden");
        detail.innerHTML = "<h3 class='m-0 font-extrabold'>Pickup code</h3><p class='mt-1 text-[#6b7f93]'>This QR code is attached to the pickup report.</p>" + oesUserCode.cards(current);
      }
      if (name === "reports" && reportStudent) renderReportSheet(reportStudent);
      if (name === "calendar" && window.oesSchoolCalendar) oesSchoolCalendar.mount(document.getElementById("schoolCalendar"));
    }
    function codesForReport(title) {
      var kind = title === "Pickup log" ? "Pickup" : "Student";
      return issuedCodes.filter(function (item) { return item.kind === kind; });
    }
    function reportTable(headers, rows) {
      return "<div class='mt-3 overflow-x-auto'><table class='w-full text-left text-sm'><thead class='text-xs uppercase text-[#6b7f93]'><tr>" + headers.map(function (header) { return "<th class='px-3 py-2'>" + esc(header) + "</th>"; }).join("") + "</tr></thead><tbody>" + rows + "</tbody></table></div>";
    }
    function openUsageReport(kind) {
      showView("reports");
      var detail = document.getElementById("moduleDetail");
      var plan = planCatalog[checkout.tier] || {};
      var title = "Report";
      var lead = "";
      var table = "";
      if (kind === "students") {
        title = "Student report";
        lead = checkout.students + " students are covered on this plan. " + students.length + " are on the register.";
        table = reportTable(["Student", "ID", "Class", "Status"], students.map(function (row) {
          return "<tr class='border-t border-[#eef2f6]'><td class='px-3 py-2 font-semibold'>" + esc(row[0]) + "</td><td class='px-3 py-2'>" + esc(row[1]) + "</td><td class='px-3 py-2'>" + esc(row[2]) + "</td><td class='px-3 py-2'>" + esc(row[3]) + "</td></tr>";
        }).join(""));
      } else if (kind === "teachers") {
        title = "Teacher report";
        lead = String(plan.teachers || "0") + " teachers are included on the " + (plan.name || "current") + " plan.";
        var seen = {};
        var teacherRows = [];
        classes.forEach(function (row) {
          if (seen[row[1]]) return;
          seen[row[1]] = true;
          teacherRows.push("<tr class='border-t border-[#eef2f6]'><td class='px-3 py-2 font-semibold'>" + esc(row[1]) + "</td><td class='px-3 py-2'>" + esc(row[0]) + "</td><td class='px-3 py-2'>" + esc(row[2]) + " students</td></tr>");
        });
        table = reportTable(["Teacher", "Class", "Size"], teacherRows.join("")) + "<a class='mt-3 inline-flex h-9 items-center rounded-xl bg-[#159447] px-3 text-xs font-bold text-white' href='" + ctx + "/new/adminteachers.jsp'>Open full teacher list</a>";
      } else {
        title = "Module report";
        var catalog = ["Students", "Teachers", "Classes", "Attendance", "Lectures", "Examinations", "Results", "Communication", "Library", "Pickup", "Health", "Reports"];
        var included = typeof plan.modules === "number" ? plan.modules : catalog.length;
        lead = included + " of " + catalog.length + " modules are included on the " + (plan.name || "current") + " plan.";
        table = reportTable(["Module", "Access"], catalog.map(function (name, index) {
          var on = index < included;
          return "<tr class='border-t border-[#eef2f6]'><td class='px-3 py-2 font-semibold'>" + esc(name) + "</td><td class='px-3 py-2 " + (on ? "text-[#159447]" : "text-[#6b7f93]") + "'>" + (on ? "Included" : "Not in this plan") + "</td></tr>";
        }).join(""));
      }
      detail.classList.remove("hidden");
      detail.innerHTML = "<h3 class='m-0 text-lg font-extrabold'>" + esc(title) + "</h3><p class='m-0 mt-1 text-[#6b7f93]'>" + esc(lead) + "</p>" + table;
      if (detail.scrollIntoView) detail.scrollIntoView({ behavior: "smooth", block: "start" });
    }
    function closest(event, selector) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      return el && el.closest ? el.closest(selector) : null;
    }
    function openEditor(kind) {
      editorKind = kind;
      var fields = {
        student: [["Name","name","Sarah Ade"],["Class","cls","JSS 1A"],["Gender","gender","Female"]],
        class: [["Class name","name","JSS 1C"],["Teacher","teacher","Mrs. Fatima Bello"],["Room","room","Block A"]],
        exam: [["Paper","name","Basic Science CA"],["Class","cls","JSS 2A"],["Subject","subject","Basic Science"],["Date","date","18 Jun"]],
        assignment: [["Title","name","Science homework"],["Class","cls","JSS 2A"],["Subject","subject","Basic Science"],["Due","due","11 Jun"]]
      }[kind];
      var titles = {student:"Add Student", class:"Create Class", exam:"Create Exam", assignment:"Create Assignment"};
      document.getElementById("editorTitle").textContent = titles[kind];
      document.getElementById("editorFields").innerHTML = fields.map(function (field) {
        return "<label class='block text-sm font-semibold'>" + field[0] + "<input name='" + field[1] + "' class='mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3' value='" + field[2] + "' required></label>";
      }).join("") + (kind === "exam" ? "<label class='block text-sm font-semibold'>Questions<textarea name='questions' class='mt-1 h-28 w-full rounded-xl border border-[#e6eef5] px-3 py-2 text-sm' placeholder='Question | first choice | second choice | correct choice'></textarea><span class='mt-1 block text-xs font-normal text-[#6b7f93]'>One question on each line. The last item is the correct choice.</span></label>" : "");
      var box = document.getElementById("editor");
      box.classList.remove("hidden");
      box.classList.add("flex");
    }
    function closeEditor() {
      var box = document.getElementById("editor");
      box.classList.add("hidden");
      box.classList.remove("flex");
    }
    var CLASS_OPTIONS = ["JSS 1A", "JSS 1B", "JSS 2A", "JSS 2B", "JSS 3A", "JSS 3B", "SS 1A", "SS 1B", "SS 2A", "SS 2B", "SS 3A", "SS 3B"];
    var classEditStudent = "";
    var classEditTeacher = "";
    function classOptions(selected) {
      var list = CLASS_OPTIONS.slice();
      if (selected && list.indexOf(selected) < 0) list.unshift(selected);
      return list.map(function (cls) {
        return "<option" + (cls === selected ? " selected" : "") + ">" + esc(cls) + "</option>";
      }).join("");
    }
    function teachMap() {
      var base = {"Mr. James Kelvin": ["JSS 1A", "JSS 1B", "JSS 2A"]};
      try {
        var raw = localStorage.getItem("oes-teacher-classes-v1");
        if (raw) {
          var parsed = JSON.parse(raw);
          if (parsed && typeof parsed === "object") {
            Object.keys(parsed).forEach(function (key) { base[key] = parsed[key]; });
          }
        }
      } catch (ignore) {}
      return base;
    }
    function promotionApi() {
      return {
        role: document.body.getAttribute("data-role"),
        photo: ctx + "/images/oes/david.png",
        onApprove: function (person) {
          var rows = oesPromotion.load();
          var existing = null;
          rows.forEach(function (row) {
            if (row.student === person.name && row.status !== "Promoted") existing = row;
          });
          if (existing) {
            existing.from = person.cls;
            existing.to = person.next;
            existing.status = existing.status === "Review" ? "Review" : "Ready";
            try { localStorage.setItem(oesPromotion.key, JSON.stringify(rows)); } catch (ignore) {}
            var done = oesPromotion.complete(existing.id, adminFull);
            if (done) applyPromotion(done);
            return;
          }
          var started = oesPromotion.start({student: person.name, from: person.cls, to: person.next, note: "Approved from the promotion list.", startedBy: adminFull, session: document.getElementById("promotionSession").value});
          if (started && started.row) {
            var created = oesPromotion.complete(started.row.id, adminFull);
            if (created) applyPromotion(created);
          }
        },
        onKeep: function (person) {
          oesPromotion.load().forEach(function (row) {
            if (row.student === person.name && row.status !== "Promoted") oesPromotion.sendBack(row.id);
          });
          logActivity("Kept in class", person.name + " stays in " + person.cls, "promotion");
        }
      };
    }
    function promotionStudentEditor(name) {
      var row = null;
      oesPromotion.load().forEach(function (item) { if (item.student === name) row = item; });
      var current = "";
      students.forEach(function (item) { if (item[0] === name && item[2]) current = item[2]; });
      if (row) current = row.status === "Promoted" ? row.to : row.from;
      var moving = row ? row.to : current;
      var html = "<form class='mt-3 grid max-w-sm gap-2 rounded-xl border border-[#e6eef5] bg-[#f8fafc] p-3 text-sm'><h3 class='m-0 font-extrabold'>Update " + esc(name) + "</h3>";
      html += "<label class='grid gap-1 text-xs font-bold text-[#6b7f93]'>Class now<select id='studentClassNow' class='h-10 rounded-xl border border-[#d7e2ec] bg-white px-2 text-sm font-semibold text-[#17324d]'>" + classOptions(current) + "</select></label>";
      if (row && row.status !== "Promoted") html += "<label class='grid gap-1 text-xs font-bold text-[#6b7f93]'>Moving to<select id='studentClassNext' class='h-10 rounded-xl border border-[#d7e2ec] bg-white px-2 text-sm font-semibold text-[#17324d]'>" + classOptions(moving) + "</select></label>";
      html += "<button class='h-10 w-fit rounded-xl bg-[#159447] px-4 text-sm font-bold text-white' type='button' data-save-student-class='" + esc(name) + "'>Save class</button></form>";
      return html;
    }
    function promotionTeacherEditor(name) {
      var held = {};
      (teachMap()[name] || []).forEach(function (cls) { held[cls] = true; });
      var boxes = CLASS_OPTIONS.map(function (cls) {
        return "<label class='flex items-center gap-2 rounded-lg border border-[#e6eef5] bg-white px-2 py-1 text-xs font-semibold'><input type='checkbox' name='teachClass' value='" + esc(cls) + "'" + (held[cls] ? " checked" : "") + ">" + esc(cls) + "</label>";
      }).join("");
      return "<form class='mt-3 rounded-xl border border-[#e6eef5] bg-[#f8fafc] p-3'><h3 class='m-0 font-extrabold'>Classes " + esc(name) + " can teach</h3><div class='mt-2 grid grid-cols-2 gap-2 sm:grid-cols-4'>" + boxes + "</div><button class='mt-3 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white' type='button' data-save-teacher-class='" + esc(name) + "'>Save classes</button></form>";
    }
    function saveStudentClass(name, cls, next) {
      var found = false;
      students.forEach(function (row) {
        if (row[0] !== name) return;
        found = true;
        row[2] = cls;
      });
      marks.forEach(function (row) { if (row[0] === name) row[1] = cls; });
      if (!found) students.push([name, "STU" + String(1000 + students.length + 1), cls, "Active"]);
      modules.students.rows = students;
      try {
        var saved = JSON.parse(localStorage.getItem("oes-student-register-v1") || "[]");
        if (Array.isArray(saved)) {
          saved.forEach(function (pupil) { if (pupil && pupil.name === name) pupil.cls = cls; });
          localStorage.setItem("oes-student-register-v1", JSON.stringify(saved));
        }
      } catch (ignore) {}
      var rows = oesPromotion.load();
      rows.forEach(function (row) {
        if (row.student !== name) return;
        if (row.status === "Promoted") row.to = cls;
        else if (row.status !== "Returned") {
          row.from = cls;
          if (next) row.to = next;
        }
      });
      try { localStorage.setItem(oesPromotion.key, JSON.stringify(rows)); } catch (ignore) {}
      saveSchoolData();
      logActivity("Class updated", name + " is now in " + cls, "promotion");
    }
    function applyPromotion(done) {
      var found = false;
      students.forEach(function (row) {
        if (row[0] !== done.student) return;
        found = true;
        if (done.to === "Graduated") row[3] = "Graduated";
        else row[2] = done.to;
      });
      marks.forEach(function (row) {
        if (row[0] === done.student && done.to !== "Graduated") row[1] = done.to;
      });
      if (!found && done.to !== "Graduated") students.push([done.student, "STU" + String(1000 + students.length + 1), done.to, "Active"]);
      logActivity("Student promoted", done.student + " · " + done.from + " to " + done.to, "promotion");
      modules.students.rows = students;
      saveSchoolData();
    }
    function logActivity(title, detail, view) {
      activities.unshift([title, detail, "Just now", view]);
    }
    function newPickup() {
      pickupCode = "PK-" + Math.floor(1000 + Math.random() * 9000);
      counts.pending += 1;
      var pupil = students[0] ? students[0][0] + " (" + students[0][2] + ")" : "Student";
      var pupilName = students[0] ? students[0][0] : "Student";
      pickups.unshift(["Now", pupil, pickupCode, "Pending"]);
      var created = oesUserCode.remember(issuedCodes, pickupCode, pupilName, "Pickup");
      var box = document.getElementById("homeQrBox");
      box.classList.remove("hidden");
      box.innerHTML = oesUserCode.cards([created]) + "<p class='m-0 mt-2 text-xs text-[#6b7f93]'>Valid for this pickup only. This QR code is attached to the pickup report.</p>";
      logActivity("Pickup code generated", pickupCode + " for " + pupilName, "pickup");
      saveSchoolData();
      paintHome();
    }
    document.getElementById("promotionGenerate").addEventListener("click", function () {
      oesPromotion.generate(document.getElementById("promotionSession").value);
      showView("promotion");
    });
    document.getElementById("promotionSession").addEventListener("change", function () {
      oesPromotion.setSession(this.value);
    });
    document.getElementById("sideNav").addEventListener("click", function (event) {
      var link = closest(event, "[data-view]");
      if (!link) return;
      event.preventDefault();
      showView(link.getAttribute("data-view"));
    });
    document.body.addEventListener("click", function (event) {
      var academicView = (location.hash || "#dashboard").replace("#", "");
      if (oesAcademics.spec(academicView) && oesAcademics.handle(event, document.body.getAttribute("data-role") === "student" ? "student" : "administrator", academicView)) return;
      var libSource = closest(event, "[data-lib-source]");
      if (libSource) {
        var scribd = libSource.getAttribute("data-lib-source") === "scribd";
        document.getElementById("googleBookForm").classList.toggle("hidden", scribd);
        document.getElementById("scribdBookForm").classList.toggle("hidden", !scribd);
        document.getElementById("libSourceGoogle").className = scribd ? "h-9 rounded-xl border border-[#e6eef5] px-3 text-xs font-bold" : "h-9 rounded-xl bg-[#159447] px-3 text-xs font-bold text-white";
        document.getElementById("libSourceScribd").className = scribd ? "h-9 rounded-xl bg-[#159447] px-3 text-xs font-bold text-white" : "h-9 rounded-xl border border-[#e6eef5] px-3 text-xs font-bold";
        return;
      }
      if (event.target && event.target.id === "pdfClose") { closePdf(); return; }
      var openBook = closest(event, "[data-open-book]");
      if (openBook) { openLibraryBook(libraryBooks[parseInt(openBook.getAttribute("data-open-book"), 10)]); return; }
      var addHit = closest(event, "[data-add-hit]");
      if (addHit) {
        addLibraryBook(googleHits[parseInt(addHit.getAttribute("data-add-hit"), 10)]);
        showView("library");
        return;
      }
      if (event.target && event.target.id === "addAllGoogle") {
        googleHits.forEach(addLibraryBook);
        showView("library");
        return;
      }
      var feedAdd = closest(event, "[data-feed-add]");
      var feedOpen = closest(event, "[data-feed-open]");
      var feedBtn = feedAdd || feedOpen;
      if (feedBtn) {
        var parts = (feedBtn.getAttribute(feedAdd ? "data-feed-add" : "data-feed-open") || "").split(":");
        var item = bookFeeds[parseInt(parts[0], 10)] && bookFeeds[parseInt(parts[0], 10)].items[parseInt(parts[1], 10)];
        if (!item) return;
        if (item.source === "NYT Books" && feedOpen) { window.open(item.link, "_blank", "noopener"); return; }
        if (feedAdd) {
          addLibraryBook({title: item.title, subject: item.source, source: item.source, pdf: item.source === "Project Gutenberg" ? "" : item.pdf, link: item.link});
          showView("library");
        } else openLibraryBook({title: item.title, source: item.source, pdf: item.source === "Project Gutenberg" ? "" : (item.pdf || ""), link: item.link});
        return;
      }
      var setStudent = closest(event, "[data-set-student]");
      if (setStudent) {
        if (document.body.getAttribute("data-role") === "student") return;
        classEditStudent = setStudent.getAttribute("data-set-student");
        classEditTeacher = "";
        showView("promotion");
        return;
      }
      var setTeacher = closest(event, "[data-set-teacher]");
      if (setTeacher) {
        if (document.body.getAttribute("data-role") === "student") return;
        classEditTeacher = setTeacher.getAttribute("data-set-teacher");
        classEditStudent = "";
        showView("promotion");
        return;
      }
      var saveStudentBtn = closest(event, "[data-save-student-class]");
      if (saveStudentBtn) {
        var nowPick = document.getElementById("studentClassNow");
        var nextPick = document.getElementById("studentClassNext");
        if (nowPick) saveStudentClass(saveStudentBtn.getAttribute("data-save-student-class"), nowPick.value, nextPick ? nextPick.value : "");
        classEditStudent = "";
        showView("promotion");
        return;
      }
      var saveTeacherBtn = closest(event, "[data-save-teacher-class]");
      if (saveTeacherBtn) {
        var chosen = [];
        var boxes = document.querySelectorAll("#moduleDetail input[name='teachClass']");
        for (var box = 0; box < boxes.length; box++) if (boxes[box].checked) chosen.push(boxes[box].value);
        var map = teachMap();
        map[saveTeacherBtn.getAttribute("data-save-teacher-class")] = chosen;
        try { localStorage.setItem("oes-teacher-classes-v1", JSON.stringify(map)); } catch (ignore) {}
        classEditTeacher = "";
        logActivity("Teacher classes updated", saveTeacherBtn.getAttribute("data-save-teacher-class") + " · " + (chosen.join(", ") || "none"), "promotion");
        showView("promotion");
        return;
      }
      var promote = closest(event, "[data-promote]");
      if (promote) {
        if (document.body.getAttribute("data-role") === "student") return;
        var id = promote.getAttribute("data-promote");
        if (promote.getAttribute("data-promote-action") === "complete") {
          var done = oesPromotion.complete(id, adminFull);
          if (done) applyPromotion(done);
        } else oesPromotion.sendBack(id);
        showView("promotion");
        return;
      }
      var usage = closest(event, "[data-usage-report]");
      if (usage) { openUsageReport(usage.getAttribute("data-usage-report")); return; }
      var jump = closest(event, "[data-jump]");
      if (jump) { showView(jump.getAttribute("data-jump")); return; }
      var form = closest(event, "[data-form]");
      if (form) openEditor(form.getAttribute("data-form"));
      var scheduleBtn = closest(event, "[data-schedule]");
      if (scheduleBtn) {
        var row = schedule[parseInt(scheduleBtn.getAttribute("data-schedule"), 10)];
        showView("calendar");
        var detail = document.getElementById("moduleDetail");
        detail.classList.remove("hidden");
        detail.textContent = row[0] + " " + row[1] + " for " + row[2] + " is " + row[3] + ".";
      }
      var activityBtn = closest(event, "[data-activity]");
      if (activityBtn) {
        var item = activities[parseInt(activityBtn.getAttribute("data-activity"), 10)];
        if (item[3] === "teachers") { location.href = ctx + "/new/adminteachers.jsp"; return; }
        showView(item[3]);
      }
    });
    document.getElementById("resultForm").addEventListener("submit", function (event) {
      event.preventDefault();
      var score = Math.max(0, Math.min(100, Number(document.getElementById("resultScore").value) || 0));
      var session = document.getElementById("resultSession").value.trim();
      resultBook.unshift({
        id: "r" + Date.now(),
        student: document.getElementById("resultStudent").value.trim(),
        cls: document.getElementById("resultClass").value.trim(),
        subject: document.getElementById("resultSubject").value.trim(),
        score: score,
        type: document.getElementById("resultType").value,
        session: session,
        term: document.getElementById("resultTerm").value,
        date: document.getElementById("resultDate").value
      });
      saveResults();
      resultClassFilter = document.getElementById("resultClass").value.trim();
      resultTypeFilter = "";
      var sessionSelect = document.getElementById("sessionSelect");
      var known = false;
      for (var i = 0; i < sessionSelect.options.length; i++) if (sessionSelect.options[i].value === session) known = true;
      if (!known) sessionSelect.add(new Option(session, session));
      sessionSelect.value = session;
      document.getElementById("resultForm").reset();
      document.getElementById("resultForm").classList.add("hidden");
      showView("results");
    });
    document.getElementById("resultFormClose").addEventListener("click", function () {
      document.getElementById("resultForm").classList.add("hidden");
    });
    document.getElementById("reportFilters").addEventListener("click", function (event) {
      var cls = closest(event, "[data-report-class]");
      var term = closest(event, "[data-report-term]");
      if (cls) reportClassFilter = cls.getAttribute("data-report-class") || "";
      if (term) reportTerm = term.getAttribute("data-report-term") || reportTerm;
      if (cls || term) showView("reports");
    });
    document.getElementById("resultFilters").addEventListener("click", function (event) {
      var cls = closest(event, "[data-result-class]");
      var type = closest(event, "[data-result-type]");
      if (cls) resultClassFilter = cls.getAttribute("data-result-class") || "";
      if (type) resultTypeFilter = type.getAttribute("data-result-type") || "";
      if (cls || type) showView("results");
    });
    document.getElementById("moduleAction").addEventListener("click", function () {
      var go = this.getAttribute("data-go");
      if (go === "result") {
        document.getElementById("resultSession").value = document.getElementById("sessionSelect").value;
        if (!document.getElementById("resultDate").value) document.getElementById("resultDate").value = new Date().toISOString().slice(0, 10);
        document.getElementById("resultForm").classList.remove("hidden");
        document.getElementById("resultStudent").focus();
        return;
      }
      if (go === "pickup") { newPickup(); showView("pickup"); return; }
      if (go === "attendance") return;
      openEditor(go);
    });
    document.getElementById("moduleBody").addEventListener("click", function (event) {
      var sheetRow = closest(event, "[data-sheet]");
      if (sheetRow) {
        renderReportSheet(sheetRow.getAttribute("data-sheet") || "");
        return;
      }
      var removeResult = closest(event, "[data-result-delete]");
      if (removeResult) {
        var gone = removeResult.getAttribute("data-result-delete");
        resultBook = resultBook.filter(function (row) { return row.id !== gone; });
        saveResults();
        showView("results");
        return;
      }
      var mark = closest(event, "[data-mark]");
      if (mark) {
        var index = parseInt(mark.getAttribute("data-mark"), 10);
        var next = mark.getAttribute("data-status");
        var prev = marks[index][2];
        if (prev !== next) {
          var key = {Present:"present", Late:"late", Absent:"absent"};
          if (prev === "Not Marked") counts.missed = Math.max(0, counts.missed - 1);
          else if (key[prev]) counts[key[prev]] -= 1;
          counts[key[next]] += 1;
          marks[index][2] = next;
          oesAcademics.recordAttendance({student: marks[index][0], cls: marks[index][1], status: next, by: adminFull});
          logActivity("Attendance updated", marks[index][0] + " marked " + next, "attendance");
        }
        showView("attendance");
        saveSchoolData();
        paintHome();
        return;
      }
      var report = closest(event, "[data-report]");
      if (report) {
        var row = modules.reports.rows[parseInt(report.getAttribute("data-report"), 10)];
        var detail = document.getElementById("moduleDetail");
        detail.classList.remove("hidden");
        var codes = codesForReport(row[0]);
        detail.innerHTML = "<h3 class='m-0 font-extrabold'>" + esc(row[0]) + "</h3><p class='mt-1 text-[#6b7f93]'>" + esc(row[1]) + " · " + esc(row[2]) + ". Every user code on this report has a QR code attached.</p>" + oesUserCode.cards(codes) + "<button id='exportReport' class='mt-3 h-9 rounded-xl border border-[#b7e7c8] px-3 text-xs font-bold text-[#159447]' type='button'>Export</button>";
        document.getElementById("exportReport").onclick = function () {
          oesUserCode.download("greenfield-report.html", oesUserCode.file(row[0], [row[1], row[2], "Greenfield International School"], codes));
        };
        return;
      }
      var rowEl = closest(event, "[data-row]");
      if (!rowEl) return;
      var name = (location.hash || "").replace("#", "");
      if (name === "students") {
        var student = students[parseInt(rowEl.getAttribute("data-row"), 10)];
        if (student) {
          var match = issuedCodes.filter(function (item) { return item.code === student[1]; });
          var studentCard = document.getElementById("moduleDetail");
          studentCard.classList.remove("hidden");
          studentCard.innerHTML = "<h3 class='m-0 font-extrabold'>" + esc(student[0]) + "</h3><p class='mt-1 text-[#6b7f93]'>User code " + esc(student[1]) + " is attached to the school reports.</p>" + oesUserCode.cards(match);
        }
        return;
      }
      if (name === "actions") {
        var label = modules.actions.rows[parseInt(rowEl.getAttribute("data-row"), 10)][0];
        if (label === "Add Teacher") { location.href = ctx + "/new/adminteachers.jsp#add"; return; }
        if (label === "Add Student") openEditor("student");
        if (label === "Create Class") openEditor("class");
        if (label === "Create Exam") openEditor("exam");
        if (label === "Create Assignment") openEditor("assignment");
        if (label === "Take Attendance") showView("attendance");
        if (label === "Generate Pickup QR") { newPickup(); showView("pickup"); }
        if (label === "View Reports") showView("reports");
      }
    });
    document.getElementById("editorForm").addEventListener("submit", function (event) {
      event.preventDefault();
      var data = new FormData(this);
      if (editorKind === "student") {
        var id = "STU" + (1000 + students.length + 1);
        students.unshift([data.get("name"), id, data.get("cls"), "Active"]);
        marks.unshift([data.get("name"), data.get("cls"), "Not Marked"]);
        counts.missed += 1;
        var createdStudent = oesUserCode.remember(issuedCodes, id, data.get("name"), "Student");
        counts.students += 1;
        logActivity("New student registered", data.get("name") + " · " + data.get("cls") + " · " + id, "students");
        closeEditor();
        showView("students");
        var studentDetail = document.getElementById("moduleDetail");
        studentDetail.classList.remove("hidden");
        studentDetail.innerHTML = "<h3 class='m-0 font-extrabold'>User code created</h3><p class='mt-1 text-[#6b7f93]'>" + esc(id) + " is attached to the school reports.</p>" + oesUserCode.cards([createdStudent]);
      } else if (editorKind === "class") {
        classes.unshift([data.get("name"), data.get("teacher"), "0", data.get("room")]);
        schedule.unshift(["08:00", "Class", data.get("name"), "Upcoming"]);
        counts.classes += 1;
        logActivity("Class created", data.get("name"), "classes");
        closeEditor();
        showView("classes");
      } else if (editorKind === "exam") {
        exams.unshift([data.get("name"), data.get("cls"), data.get("date"), "Scheduled"]);
        if (window.oesAcademics) oesAcademics.publishExam({title: data.get("name"), cls: data.get("cls"), subject: data.get("subject"), when: data.get("date"), questions: data.get("questions"), by: adminFull || "School Administrator"});
        logActivity("Exam created", data.get("name") + " · " + data.get("cls"), "exams");
        closeEditor();
        showView("exams");
      } else if (editorKind === "assignment") {
        assignments.unshift([data.get("name"), data.get("cls"), data.get("subject"), data.get("due")]);
        logActivity("Assignment created", data.get("name"), "assignments");
        closeEditor();
        showView("assignments");
      }
      saveSchoolData();
      paintHome();
    });
    document.getElementById("editorClose").addEventListener("click", closeEditor);
    document.getElementById("editor").addEventListener("click", function (event) { if (event.target.id === "editor") closeEditor(); });
    document.getElementById("homeQr").addEventListener("click", function () { newPickup(); showView("pickup"); });
    document.getElementById("attendRange").addEventListener("change", function () {
      if (this.value === "This Term") { counts.present = 18420; counts.late = 640; counts.absent = 510; counts.missed = 40; }
      else { counts.present = 1206; counts.late = 48; counts.absent = 30; counts.missed = 0; }
      paintHome();
    });
    document.getElementById("perfRange").addEventListener("change", paintPerf);
    document.getElementById("classRange").addEventListener("change", paintBars);
    document.getElementById("sessionSelect").addEventListener("change", function () {
      document.getElementById("helloLead").textContent = "Here's what's happening at " + document.getElementById("schoolLabel").textContent + " for " + this.value + ".";
      if (!document.getElementById("view-module").classList.contains("hidden")) showView((location.hash || "#dashboard").replace("#", ""));
    });
    document.getElementById("schoolBtn").addEventListener("click", function (event) {
      event.stopPropagation();
      var open = document.getElementById("schoolMenu").classList.toggle("hidden") === false;
      this.setAttribute("aria-expanded", open ? "true" : "false");
    });
    document.getElementById("schoolMenu").addEventListener("click", function (event) {
      var button = closest(event, "[data-school]");
      if (!button) return;
      document.getElementById("schoolLabel").textContent = button.getAttribute("data-school");
      document.getElementById("schoolMenu").classList.add("hidden");
      document.getElementById("helloLead").textContent = "Here's what's happening at " + button.getAttribute("data-school") + " today.";
    });
    document.getElementById("settingsForm").addEventListener("submit", function (event) {
      event.preventDefault();
      document.getElementById("schoolLabel").textContent = document.getElementById("setSchool").value;
      document.getElementById("sessionSelect").value = document.getElementById("setSession").value;
      var note = document.getElementById("settingsNote");
      note.textContent = "Saved " + document.getElementById("setSchool").value + ".";
      note.classList.remove("hidden");
      saveSchoolData();
    });
    var notices = [
      {title:"12 pickups are still pending", detail:"Generate or complete them before close of school.", view:"pickup"},
      {title:"Attendance is 94% today", detail:"30 students are absent.", view:"attendance"},
      {title:"English exam was created", detail:"SS 1A, scheduled.", view:"exams"}
    ];
    var noticeRead = {};
    function paintNotices() {
      var left = notices.length - Object.keys(noticeRead).length;
      document.getElementById("noticeDot").classList.toggle("hidden", left === 0);
      document.getElementById("noticeList").innerHTML = notices.map(function (item, index) {
        return "<li><button class='flex w-full gap-3 px-4 py-3 text-left hover:bg-[#f7f9fc]' type='button' data-notice='" + index + "'><span class='mt-1.5 h-2 w-2 shrink-0 rounded-full " + (noticeRead[index] ? "" : "bg-red-500") + "'></span><span><strong class='block text-sm'>" + item.title + "</strong><span class='block text-xs text-[#6b7f93]'>" + item.detail + "</span></span></button></li>";
      }).join("");
    }
    document.getElementById("noticeBtn").addEventListener("click", function (event) {
      event.stopPropagation();
      var open = document.getElementById("noticePanel").classList.toggle("hidden") === false;
      this.setAttribute("aria-expanded", open ? "true" : "false");
      document.getElementById("accountMenu").classList.add("hidden");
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
    document.getElementById("accountBtn").addEventListener("click", function (event) {
      event.stopPropagation();
      var open = document.getElementById("accountMenu").classList.toggle("hidden") === false;
      this.setAttribute("aria-expanded", open ? "true" : "false");
      document.getElementById("noticePanel").classList.add("hidden");
    });
    document.addEventListener("click", function (event) {
      if (!document.getElementById("noticeWrap").contains(event.target)) document.getElementById("noticePanel").classList.add("hidden");
      if (!document.getElementById("accountWrap").contains(event.target)) document.getElementById("accountMenu").classList.add("hidden");
      if (!document.getElementById("schoolBtn").contains(event.target) && !document.getElementById("schoolMenu").contains(event.target)) document.getElementById("schoolMenu").classList.add("hidden");
      if (!closest(event, "label")) document.getElementById("searchResults").classList.add("hidden");
    });
    document.getElementById("topSearch").addEventListener("input", function () {
      var q = this.value.trim().toLowerCase();
      var box = document.getElementById("searchResults");
      if (!q) { box.classList.add("hidden"); return; }
      var hits = [];
      Object.keys(modules).forEach(function (key) {
        modules[key].rows.forEach(function (row) {
          var label = row.join(" · ");
          if (label.toLowerCase().indexOf(q) >= 0) hits.push({label: label, view: key});
        });
      });
      hits = hits.slice(0, 6);
      box.innerHTML = hits.map(function (item) {
        return "<button class='block w-full px-4 py-2 text-left text-sm hover:bg-[#f7f9fc]' type='button' data-view='" + item.view + "'>" + esc(item.label) + "</button>";
      }).join("") || "<div class='px-4 py-3 text-sm text-[#6b7f93]'>No matches.</div>";
      box.classList.remove("hidden");
    });
    document.getElementById("searchResults").addEventListener("click", function (event) {
      var button = closest(event, "[data-view]");
      if (!button) return;
      this.classList.add("hidden");
      showView(button.getAttribute("data-view"));
    });
    var hour = new Date().getHours();
    document.getElementById("helloWord").textContent = hour < 12 ? "Good morning" : hour < 17 ? "Good afternoon" : "Good evening";
    document.getElementById("todayLabel").textContent = new Date().toLocaleDateString("en-GB", {weekday:"long", day:"numeric", month:"short", year:"numeric"});
    var payMethod = "card";
    var payGateway = "paystack";
    var isStudentUser = <%= studentUser ? "true" : "false" %>;
    var checkout = { billingMonths: 12, tier: isStudentUser ? "family" : "standard", students: 320 };
    var planCatalog = {
      basic: { name: "Basic", yearly: 30000, monthly: 3000, threeMonth: 9000, sixMonth: 18000, teachers: 20, modules: 4, modulesTotal: 12, modulesLabel: "Essential modules", maxStudents: 200 },
      standard: { name: "Standard", yearly: 50000, monthly: 5000, threeMonth: 15000, sixMonth: 30000, teachers: 50, modules: 6, modulesTotal: 12, modulesLabel: "All core modules", maxStudents: 500 },
      enterprise: { name: "Enterprise", yearly: 100000, monthly: 10000, threeMonth: 30000, sixMonth: 60000, teachers: "99+", modules: 12, modulesTotal: 12, modulesLabel: "All modules + integrations", maxStudents: 500 },
      family: { name: "Family Access", yearly: 30000, monthly: 3000, threeMonth: 9000, sixMonth: 15000, teachers: "—", modules: 6, modulesTotal: 12, modulesLabel: "Lecture access", maxStudents: 1 }
    };
    function naira(amount) { return "₦" + amount.toLocaleString(); }
    function priceForMonths(plan, months) {
      if (!plan) return 0;
      if (months === 12) return plan.yearly;
      if (months === 6) return plan.sixMonth;
      if (months === 3) return plan.threeMonth;
      return plan.monthly;
    }
    function checkoutAmount() {
      if (classSale && classSale.price) return classSale.price;
      return priceForMonths(planCatalog[checkout.tier], checkout.billingMonths);
    }
    function checkoutMonths() { return checkout.billingMonths; }
    function checkoutPeriodLabel(months) {
      if (months === 12) return "1 Year Plan";
      if (months === 1) return "1 Month Plan";
      return months + " Months Plan";
    }
    function checkoutPeriodShort(months) {
      if (months === 12) return "/year";
      if (months === 1) return "/month";
      return "/" + months + " months";
    }
    function paintCheckout() {
      var plan = planCatalog[checkout.tier];
      if (!plan) return;
      var amount = checkoutAmount();
      document.body.setAttribute("data-pay-amount", String(amount));
      document.body.setAttribute("data-pay-plan", isStudentUser ? "family" : "school");
      var months = checkout.billingMonths;
      var periodLabel = checkoutPeriodLabel(months);
      var periodShort = checkoutPeriodShort(months);
      document.getElementById("summaryPlanLine").textContent = plan.name + " · " + periodLabel;
      document.getElementById("sumSubtotal").textContent = naira(amount);
      document.getElementById("sumTotal").textContent = naira(amount);
      document.getElementById("payStatTier").textContent = plan.name;
      document.getElementById("payStatModules").textContent = String(plan.modules);
      document.getElementById("payStatModulesTotal").textContent = String(plan.modulesTotal);
      document.getElementById("payStatTeachers").textContent = String(plan.teachers);
      document.getElementById("sumTeachers").textContent = String(plan.teachers);
      document.getElementById("sumModules").textContent = plan.modulesLabel;
      if (!isStudentUser) {
        document.getElementById("payStatStudents").textContent = String(checkout.students);
        document.getElementById("sumStudents").textContent = String(checkout.students);
        var cards = document.querySelectorAll(".plan-card");
        for (var i = 0; i < cards.length; i++) {
          var tier = cards[i].getAttribute("data-tier");
          var selected = tier === checkout.tier;
          cards[i].className = "plan-card relative rounded-2xl bg-white p-5 text-left shadow-sm " + (selected ? "border-2 border-[#159447]" : "border border-[#edf2f7]");
          var badge = cards[i].querySelector(".plan-selected");
          if (badge) badge.classList.toggle("hidden", !selected);
          var priceEl = cards[i].querySelector(".plan-price");
          var periodEl = cards[i].querySelector(".plan-period");
          if (priceEl && planCatalog[tier]) {
            var p = planCatalog[tier];
            var tierMonths = checkout.billingMonths;
            var tierAmount = priceForMonths(p, tierMonths);
            priceEl.textContent = tier === "enterprise" && tierMonths === 12 ? "₦100,000+" : naira(tierAmount);
          }
          if (periodEl) periodEl.textContent = " " + periodShort;
        }
      } else {
        document.getElementById("studentPlanPrice").textContent = naira(priceForMonths(plan, months));
        document.getElementById("studentPlanPeriod").textContent = " " + periodShort;
        document.getElementById("payStatStudents").textContent = "1";
        document.getElementById("sumStudents").textContent = "1";
      }
      if (classSale && classSale.price) {
        document.getElementById("summaryPlanLine").textContent = classSale.subject + " · " + classSale.cls + " · Live class";
        document.getElementById("sumSubtotal").textContent = naira(classSale.price);
        document.getElementById("sumTotal").textContent = naira(classSale.price);
        document.body.setAttribute("data-pay-amount", String(classSale.price));
        document.body.setAttribute("data-pay-plan", "live-class");
      }
      var billButtons = document.querySelectorAll(".bill-period");
      for (var b = 0; b < billButtons.length; b++) {
        var m = parseInt(billButtons[b].getAttribute("data-months"), 10);
        var active = m === checkout.billingMonths;
        billButtons[b].className = "bill-period rounded-full px-3 py-2 sm:px-4 " + (active ? "bg-[#159447] text-white" : "text-[#6b7f93]");
      }
    }
    function markMethod(id, on) {
      var el = document.getElementById(id);
      el.className = on ? "relative rounded-xl border-2 border-[#159447] bg-white p-4 text-left" : "relative rounded-xl border border-[#e6eef5] bg-white p-4 text-left";
      var dot = el.querySelector(".method-dot");
      if (!dot) return;
      if (on) {
        dot.className = "method-dot absolute right-3 top-3 grid h-4 w-4 place-items-center rounded-full border-2 border-[#159447]";
        dot.innerHTML = "<span class=\"h-2 w-2 rounded-full bg-[#159447]\"></span>";
      } else {
        dot.className = "method-dot absolute right-3 top-3 h-4 w-4 rounded-full border-2 border-[#c5d2de]";
        dot.innerHTML = "";
      }
    }
    document.getElementById("academicsBtn").addEventListener("click", function () {
      var menu = document.getElementById("academicsMenu");
      menu.classList.toggle("hidden");
      this.setAttribute("aria-expanded", menu.classList.contains("hidden") ? "false" : "true");
    });
    function paintGatewayUi() {
      var pills = document.querySelectorAll(".gateway-pill");
      for (var g = 0; g < pills.length; g++) {
        var on = pills[g].getAttribute("data-gateway") === payGateway;
        pills[g].className = "gateway-pill rounded-full px-4 py-2 " + (on ? "bg-[#159447] text-white" : "text-[#6b7f93]");
      }
      var hint = document.getElementById("gatewayHint");
      var foot = document.getElementById("payProviderFootText");
      if (payGateway === "flutterwave") {
        hint.textContent = "Cards, bank transfer, USSD, and mobile money on Flutterwave.";
        if (foot) foot.textContent = "Secure Nigerian payments · Flutterwave";
      } else if (payGateway === "monnify") {
        hint.textContent = "Monnify requires merchant setup — use Paystack or Flutterwave for instant checkout.";
        if (foot) foot.textContent = "Secure Nigerian payments · Monnify (setup required)";
      } else {
        hint.textContent = "Cards, bank transfer, and USSD on Paystack.";
        if (foot) foot.textContent = "Secure Nigerian payments · Paystack";
      }
    }
    function setGateway(name) {
      payGateway = name;
      paintGatewayUi();
    }
    function setPayMethod(name) {
      payMethod = name;
      markMethod("methodCard", name === "card");
      markMethod("methodBank", name === "bank");
      markMethod("methodUssd", name === "ussd");
      markMethod("methodWallet", name === "wallet");
      document.getElementById("bankNote").classList.toggle("hidden", name !== "bank");
      document.getElementById("ussdNote").classList.toggle("hidden", name !== "ussd");
      document.getElementById("walletNote").classList.toggle("hidden", name !== "wallet");
    }
    var billPeriodButtons = document.querySelectorAll(".bill-period");
    for (var bp = 0; bp < billPeriodButtons.length; bp++) {
      billPeriodButtons[bp].addEventListener("click", function () {
        checkout.billingMonths = parseInt(this.getAttribute("data-months"), 10) || 12;
        paintCheckout();
      });
    }
    var slider = document.getElementById("studentSlider");
    if (slider) {
      slider.addEventListener("input", function () {
        checkout.students = parseInt(this.value, 10) || 320;
        document.getElementById("studentSliderOut").textContent = checkout.students + " Students";
        if (checkout.students <= 200) checkout.tier = "basic";
        else if (checkout.students <= 500) checkout.tier = "standard";
        else checkout.tier = "enterprise";
        paintCheckout();
      });
    }
    var planCards = document.querySelectorAll(".plan-card");
    for (var p = 0; p < planCards.length; p++) {
      planCards[p].addEventListener("click", function (e) {
        if (e.target.closest("[data-contact-sales]")) {
          window.location.href = ctx + "/contact.do";
          return;
        }
        checkout.tier = this.getAttribute("data-tier");
        classSale = null;
        paintCheckout();
      });
    }
    document.getElementById("methodCard").addEventListener("click", function () { setPayMethod("card"); });
    document.getElementById("methodBank").addEventListener("click", function () { setPayMethod("bank"); });
    document.getElementById("methodUssd").addEventListener("click", function () { setPayMethod("ussd"); });
    document.getElementById("methodWallet").addEventListener("click", function () { setPayMethod("wallet"); });
    document.getElementById("gatewayPaystack").addEventListener("click", function () { setGateway("paystack"); });
    document.getElementById("gatewayFlutterwave").addEventListener("click", function () { setGateway("flutterwave"); });
    document.getElementById("gatewayMonnify").addEventListener("click", function () { setGateway("monnify"); });
    document.getElementById("payTerms").addEventListener("change", function () {
      if (this.checked) document.getElementById("payTermsRow").className = document.getElementById("payTermsRow").className.replace(" pay-terms-required", "");
    });
    document.getElementById("payNow").addEventListener("click", function () {
      var terms = document.getElementById("payTerms");
      var termsRow = document.getElementById("payTermsRow");
      if (!terms.checked) {
        if (termsRow.className.indexOf("pay-terms-required") < 0) termsRow.className += " pay-terms-required";
        if (termsRow.scrollIntoView) termsRow.scrollIntoView({ behavior: "smooth", block: "center" });
        terms.focus();
        return;
      }
      termsRow.className = termsRow.className.replace(" pay-terms-required", "");
      if (payMethod === "wallet") { alert("This account has no wallet balance, so it is not associated with a wallet payment."); return; }
      var email = document.body.getAttribute("data-email") || (adminUser + "@oes.local");
      var payAmount = checkoutAmount();
      var payPlan = classSale ? "live-class" : (document.body.getAttribute("data-pay-plan") || "school");
      var planName = classSale ? (classSale.subject + " · " + classSale.cls) : ((planCatalog[checkout.tier] || {}).name || "OES Plan");
      var months = checkoutMonths();
      var school = document.getElementById("paySchool").textContent || "Your school";
      var periodLabel = classSale ? "Live class" : (months === 12 ? "1 Year" : (months === 1 ? "1 Month" : months + " Months"));
      var methodLabel = typeof oesPayMethodLabel === "function" ? oesPayMethodLabel(payMethod, payGateway) : payMethod;
      oesStartNgPayment({
        gateway: payGateway,
        payMethod: payMethod,
        amount: payAmount,
        email: email,
        plan: payPlan,
        planLabel: planName,
        customerName: document.body.getAttribute("data-full") || adminUser,
        description: planName + " · " + periodLabel,
        onPaid: function (reference, gateway) {
          oesPostPaymentSave({
            plan: payPlan,
            months: months,
            reference: reference,
            email: email,
            module: planName,
            school: school,
            gateway: gateway,
            amountLabel: naira(payAmount),
            method: methodLabel + " · " + oesGatewayLabel(gateway)
          }, function (err, saved, pin) {
            if (err || !pin) { alert("Payment was received, but PinAdmin could not activate this account."); return; }
            classSale = null;
            document.body.setAttribute("data-paid", "1");
            showOesPaymentSuccess({
              school: school,
              module: planName,
              period: periodLabel,
              amount: (saved && saved.amount) || naira(payAmount),
              method: (saved && saved.method) || (methodLabel + " · " + oesGatewayLabel(gateway)),
              reference: reference,
              when: (saved && saved.when) || oesPayStamp(new Date()),
              pin: pin,
              role: saved && saved.role,
              status: saved && saved.status,
              home: saved && saved.home,
              email: email,
              emailSent: saved && saved.emailSent,
              expiresMs: saved ? saved.expiresMs : 0,
              validUntil: saved && saved.expiresMs ? oesPayStamp(new Date(saved.expiresMs)) : ""
            });
            if (typeof loadPinUsage === "function") loadPinUsage();
          });
        }
      });
    });
    var siteFreeBox = document.getElementById("siteFreeToggle");
    if (siteFreeBox) {
      siteFreeBox.addEventListener("change", function () {
        var on = siteFreeBox.checked;
        var note = document.getElementById("siteFreeNote");
        var request = new XMLHttpRequest();
        request.open("POST", ctx + "/frameworklogin11a.do");
        request.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
        request.onload = function () {
          if (request.status !== 200 || (request.responseText || "").indexOf("ok") !== 0) {
            siteFreeBox.checked = !on;
            if (note) note.textContent = "Could not save that change. Stay signed in as super admin and try again.";
            return;
          }
          if (note) note.textContent = on
            ? "The site is free. Everyone can use the other links without paying."
            : "Payment is required again. People who already paid stay unlocked.";
        };
        request.onerror = function () {
          siteFreeBox.checked = !on;
          if (note) note.textContent = "Could not save that change. Check your connection and try again.";
        };
        request.send("signup=siteaccess&free=" + (on ? "1" : "0"));
      });
    }
    function pinUsageTable(rows) {
      if (!rows.length) return "<p class='m-0 text-sm text-[#6b7f93]'>No PIN has been issued yet.</p>";
      var html = "<table class='w-full min-w-[860px] text-left text-xs'><thead class='text-[#6b7f93]'><tr><th class='py-2 pr-3'>School</th><th class='py-2 pr-3'>User</th><th class='py-2 pr-3'>Role</th><th class='py-2 pr-3'>Module</th><th class='py-2 pr-3'>Period</th><th class='py-2 pr-3'>Amount</th><th class='py-2 pr-3'>Method</th><th class='py-2 pr-3'>Reference</th><th class='py-2 pr-3'>PIN</th><th class='py-2 pr-3'>Valid until</th><th class='py-2'>Status</th></tr></thead><tbody>";
      for (var i = 0; i < rows.length; i++) {
        var r = rows[i];
        html += "<tr class='border-t border-[#eef2f6]'><td class='py-2 pr-3 font-semibold'>" + esc(r.school) + "</td><td class='py-2 pr-3'>" + esc(r.username) + "</td><td class='py-2 pr-3'>" + esc(r.role) + "</td><td class='py-2 pr-3'>" + esc(r.module) + "</td><td class='py-2 pr-3'>" + esc(r.period) + "</td><td class='py-2 pr-3'>" + esc(r.amount) + "</td><td class='py-2 pr-3'>" + esc(r.method) + "</td><td class='py-2 pr-3'>" + esc(r.reference) + "</td><td class='py-2 pr-3 font-extrabold tracking-[0.2em] text-[#0d7a38]'>" + esc(r.pin) + "</td><td class='py-2 pr-3'>" + esc(r.expires) + "</td><td class='py-2 font-bold text-[#159447]'>" + esc(r.status) + "</td></tr>";
      }
      return html + "</tbody></table>";
    }
    function loadPinUsage() {
      var role = document.body.getAttribute("data-role");
      var allowed = document.body.getAttribute("data-super") === "1" || role === "administrator";
      var home = document.getElementById("pinUsage");
      var finance = document.getElementById("pinUsageFinance");
      if (!allowed) return;
      var request = new XMLHttpRequest();
      request.open("GET", ctx + "/frameworklogin11a.do?signup=pinlist");
      request.onload = function () {
        if (request.status !== 200) return;
        var rows = [];
        var lines = (request.responseText || "").split("\n");
        for (var i = 0; i < lines.length; i++) {
          if (!lines[i]) continue;
          var p = lines[i].split("\t");
          if (p.length < 14) continue;
          rows.push({ pin: p[1], username: p[2], role: p[3], status: p[4], school: p[5], module: p[6], period: p[7], amount: p[8], method: p[9], reference: p[10], expires: p[13] });
        }
        var markup = pinUsageTable(rows);
        if (home) { home.classList.remove("hidden"); document.getElementById("pinUsageBody").innerHTML = markup; }
        if (finance) { finance.classList.remove("hidden"); document.getElementById("pinUsageFinanceBody").innerHTML = markup; }
      };
      request.send();
    }
    loadPinUsage();
    document.getElementById("googleBookForm").addEventListener("submit", function (event) {
      event.preventDefault();
      var query = document.getElementById("googleBookQuery").value.trim();
      var note = document.getElementById("bookSearchNote");
      if (!query) { note.textContent = "Enter a title or subject."; return; }
      note.textContent = "Searching Google Books…";
      var req = new XMLHttpRequest();
      req.open("GET", ctx + "/book-feed?q=" + encodeURIComponent(query));
      req.onload = function () {
        var data = {};
        try { data = JSON.parse(req.responseText || "{}"); } catch (ignore) {}
        googleHits = data.books || [];
        note.textContent = data.error ? data.error : (googleHits.length ? googleHits.length + " books from Google Books." : "No books matched.");
        paintGoogleHits();
      };
      req.onerror = function () { note.textContent = "Google Books did not respond."; };
      req.send();
    });
    document.getElementById("scribdBookForm").addEventListener("submit", function (event) {
      event.preventDefault();
      var note = document.getElementById("bookSearchNote");
      note.textContent = "Adding the Scribd list…";
      var req = new XMLHttpRequest();
      req.open("POST", ctx + "/book-feed");
      req.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
      req.onload = function () {
        var data = {};
        try { data = JSON.parse(req.responseText || "{}"); } catch (ignore) {}
        var added = 0;
        (data.books || []).forEach(function (book) { if (addLibraryBook(book)) added++; });
        note.textContent = added ? added + " Scribd books added." : "Paste full https://www.scribd.com links, one per line.";
        if (added) showView("library");
      };
      req.onerror = function () { note.textContent = "Scribd links could not be added."; };
      req.send("urls=" + encodeURIComponent(document.getElementById("scribdUrls").value));
    });
    paintGatewayUi();
    paintCheckout();
    loadSchool();
    paintNotices();
    paintHome();
    var liveBoard = document.getElementById("liveBoard");
    if (liveBoard) {
      liveBoard.addEventListener("click", function (event) {
        var el = event.target && event.target.closest ? event.target : null;
        if (!el) return;
        var filter = el.closest("[data-live-filter]");
        var layout = el.closest("[data-live-layout]");
        var open = el.closest("[data-live-open]");
        var sale = el.closest("[data-live-sale]");
        var pay = el.closest("[data-live-pay]");
        if (filter) { liveFilter = filter.getAttribute("data-live-filter"); paintLive(); return; }
        if (layout) { liveLayout = layout.getAttribute("data-live-layout"); paintLive(); return; }
        if (open || sale) { liveOpen = (open || sale).getAttribute(open ? "data-live-open" : "data-live-sale"); paintLive(); return; }
        if (pay) {
          liveOffers().forEach(function (item) { if (item.id === pay.getAttribute("data-live-pay")) classSale = item; });
          showView("finance");
          paintCheckout();
        }
      });
      liveBoard.addEventListener("input", function (event) {
        if (event.target.id !== "liveSearch") return;
        liveQuery = event.target.value;
        paintLive();
      });
    }
    try {
      var saleCode = new URLSearchParams(location.search).get("sale");
      if (saleCode) liveOpen = saleCode;
    } catch (ignore) {}
    if (window.oesInstitutions) oesInstitutions.fillMenu();
    var startHash = (location.hash || "").replace("#", "");
    showView(liveOpen ? "live" : (startHash || "dashboard"));
    window.addEventListener("hashchange", function () {
      showView((location.hash || "#dashboard").replace("#", ""));
    });
    window.addEventListener("storage", function (event) {
      if (event.key === oesPromotion.key && (location.hash || "") === "#promotion") showView("promotion");
    });
  </script>
  <jsp:include page="../includes/oes-footer.jsp"/>
  <jsp:include page="../includes/oes-paysuccess.jsp"/>
</body>
</html>
