<%@ page contentType="text/html" pageEncoding="utf-8" %>
<%
  String navCtx = request.getContextPath();
  String navPage = request.getAttribute("oesNavPage") == null ? "dash" : String.valueOf(request.getAttribute("oesNavPage"));
  String navActive = request.getAttribute("oesNavActive") == null ? "" : String.valueOf(request.getAttribute("oesNavActive"));
  boolean navOnDash = "dash".equals(navPage);
  boolean navOnTeachers = "teachers".equals(navPage);
  boolean navShowPay = "1".equals(String.valueOf(request.getAttribute("oesShowPay")));
  boolean navStudent = "1".equals(String.valueOf(request.getAttribute("oesStudentUser")));
  boolean navSuper = "1".equals(String.valueOf(request.getAttribute("oesSuperNav")));
  String navSchool = request.getAttribute("oesSchool") == null ? "Greenfield International School" : String.valueOf(request.getAttribute("oesSchool"));
  String navSchoolSafe = navSchool.replace("&", "&amp;").replace("<", "&lt;").replace("\"", "&quot;");
  String navDash = navCtx + "/new/admindash.jsp";
  String navTeachers = navCtx + "/new/adminteachers.jsp";
  String navOn = "bg-[#1f9d55] text-white";
  String navOff = "hover:bg-white/10";
  String navDashHref = navOnDash ? "#dashboard" : navDash + "#dashboard";
  String navStudentsHref = navOnTeachers ? "#students" : navTeachers + "#students";
  String navTeachersHref = navOnTeachers ? "#teachers" : navTeachers + "#teachers";
  String navClassesHref = navOnTeachers ? "#classes" : navTeachers + "#classes";
  String navAttendanceHref = navOnTeachers ? "#attendance" : navTeachers + "#attendance";
%>
<a class="mb-4 flex items-center gap-2.5 px-2" href="<%= navDashHref %>">
  <img class="h-11 w-11 rounded-full bg-white object-contain" src="<%= navCtx %>/images/logo.png" alt="OES">
  <span class="text-sm font-bold leading-tight">Online Education System</span>
</a>
<div class="relative mb-4">
  <button id="schoolBtn" class="flex w-full items-center gap-2 rounded-xl bg-white/10 px-3 py-2.5 text-left" type="button" aria-expanded="false">
    <span class="grid h-8 w-8 place-items-center rounded-lg bg-white/10">
      <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 20V9l8-5 8 5v11"/><path d="M9 20v-6h6v6"/></svg>
    </span>
    <span id="schoolLabel" class="min-w-0 flex-1 text-[13px] font-semibold leading-tight"><%= navSchoolSafe %></span>
    <span>▾</span>
  </button>
  <div id="schoolMenu" class="absolute left-0 right-0 top-14 z-30 hidden rounded-xl bg-[#145c40] p-1 text-sm shadow-sm">
    <button class="block w-full rounded-lg px-3 py-2 text-left font-semibold hover:bg-white/10" type="button" data-school="<%= navSchoolSafe %>"><%= navSchoolSafe %></button>
  </div>
</div>
<nav id="sideNav" class="flex flex-1 flex-col gap-0.5 text-[14px] font-semibold">
  <a class="<%= navOnDash ? "nav-link " : "" %>flex items-center gap-2.5 rounded-xl px-3 py-2.5 <%= navOnDash && !navShowPay ? navOn : navOff %>" <%= navOnDash ? "data-view=\"dashboard\" " : "" %>href="<%= navDashHref %>"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 10.5 12 4l8 6.5V20H4z"/><path d="M9 20v-6h6v6"/></svg>Dashboard</a>
  <% if (navSuper) { %>
  <a class="<%= navOnDash ? "nav-link " : "" %>flex items-center gap-2.5 rounded-xl px-3 py-2.5 <%= "schools".equals(navActive) ? navOn : navOff %>" <%= navOnDash ? "data-view=\"schools\" " : "" %>href="<%= navOnDash ? "#schools" : navDash + "#schools" %>"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M3 20h18"/><path d="M5 20V9l7-4 7 4v11"/><path d="M9 20v-5h6v5"/></svg>Schools</a>
  <% } %>
  <% if (!navStudent) { %>
  <a class="<%= navOnDash ? "nav-link " : "" %>flex items-center gap-2.5 rounded-xl px-3 py-2.5 <%= "users".equals(navActive) ? navOn : navOff %>" <%= navOnDash ? "data-view=\"users\" " : "" %>href="<%= navOnDash ? "#users" : navDash + "#users" %>"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="8" r="3"/><path d="M5 19c.6-2.6 2.8-4 7-4s6.4 1.4 7 4"/></svg>Users</a>
  <% } %>
  <% if (!navStudent) { %>
  <a class="flex items-center gap-2.5 rounded-xl px-3 py-2.5 <%= "campaigns".equals(navActive) ? navOn : navOff %>" data-plans="1" href="<%= navCtx %>/new/campaigns.jsp"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 6h16M4 12h10M4 18h16"/><path d="m15 10 4 2-4 2"/></svg>Campaigns</a>
  <% } %>
  <a class="<%= navOnTeachers ? "nav-link " : "" %>flex items-center gap-2.5 rounded-xl px-3 py-2.5 <%= "students".equals(navActive) ? navOn : navOff %>" <%= navOnTeachers ? "data-view=\"students\" " : "" %>href="<%= navStudentsHref %>"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="9" cy="8" r="2.2"/><circle cx="16" cy="9" r="1.7"/><path d="M4.5 18c.4-2.2 2.1-3.3 4.5-3.3s4.1 1.1 4.5 3.3"/></svg>Students</a>
  <a class="<%= navOnTeachers ? "nav-link " : "" %>flex items-center gap-2.5 rounded-xl px-3 py-2.5 <%= "teachers".equals(navActive) ? navOn : navOff %>" <%= navOnTeachers ? "data-view=\"teachers\" " : "" %>href="<%= navTeachersHref %>"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="8" r="2.4"/><path d="M6 19c.7-2.6 2.8-4 6-4s5.3 1.4 6 4"/></svg>Teachers</a>
  <a class="<%= navOnTeachers ? "nav-link " : "" %>flex items-center gap-2.5 rounded-xl px-3 py-2.5 <%= "classes".equals(navActive) ? navOn : navOff %>" <%= navOnTeachers ? "data-view=\"classes\" " : "" %>href="<%= navClassesHref %>"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 6h16M4 12h16M4 18h10"/></svg>Classes</a>
  <button id="academicsBtn" class="flex w-full items-center gap-2.5 rounded-xl px-3 py-2.5 text-left hover:bg-white/10" type="button" aria-expanded="false"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M3 9l9-4 9 4-9 5-9-5z"/><path d="M7 12v4c0 1.5 2.2 3 5 3s5-1.5 5-3v-4"/></svg>Academics <span class="ml-auto text-xs">▾</span></button>
  <div id="academicsMenu" class="hidden">
    <%
      String[][] navAcademic = {
        {"curriculum", "Curriculum"},
        {"assignments", "Assignments"},
        {"live", "Live Classes"},
        {"pickup", "Pickup"},
        {"health", "Health"},
        {"reports", "Reports"},
        {"calendar", "Calendar"},
        {"help", "Help"}
      };
      for (int navI = 0; navI < navAcademic.length; navI++) {
        String navKey = navAcademic[navI][0];
        String navHref = navOnDash ? "#" + navKey : navDash + "#" + navKey;
    %>
    <a class="<%= navOnDash ? "nav-link " : "" %>flex items-center gap-2.5 rounded-xl px-3 py-2 pl-9 text-[13px] <%= navKey.equals(navActive) ? navOn : navOff %>" <%= navOnDash ? "data-view=\"" + navKey + "\" " : "" %>href="<%= navHref %>"><%= navAcademic[navI][1] %></a>
    <% } %>
  </div>
  <a class="<%= navOnTeachers ? "nav-link " : "" %>flex items-center gap-2.5 rounded-xl px-3 py-2.5 <%= "attendance".equals(navActive) ? navOn : navOff %>" <%= navOnTeachers ? "data-view=\"attendance\" " : "" %>href="<%= navAttendanceHref %>"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M8 3v3M16 3v3M4 8h16"/><rect x="4" y="5" width="16" height="15" rx="2"/></svg>Attendance</a>
  <%
    String[][] navDashItems = {
      {"promotion", "Promotion", "<svg width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.8\"><path d=\"M12 19V5M6 11l6-6 6 6\"/></svg>"},
      {"lectures", "Lectures", "<svg width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.8\"><path d=\"M5 5h9a3 3 0 0 1 3 3v12H8a3 3 0 0 0-3 3z\"/></svg>"},
      {"exams", "Examinations", "<svg width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.8\"><path d=\"M8 4h8v16l-4-2-4 2z\"/></svg>"},
      {"results", "Results", "<svg width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.8\"><path d=\"M4 19V5M4 19h16\"/><path d=\"M8 16v-4M12 16V8M16 16v-6\"/></svg>"},
      {"communication", "Communication", "<svg width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.8\"><path d=\"M5 16a4 4 0 0 1 0-8 5 5 0 0 1 9.6-1.5A3.5 3.5 0 0 1 18 16H5z\"/></svg>"},
      {"library", "Library", "<svg width=\"18\" height=\"18\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.8\"><path d=\"M6 4h3v16H6zM11 4h3v16h-3zM16 4h3v16h-3z\"/></svg>"}
    };
    for (int navJ = 0; navJ < navDashItems.length; navJ++) {
      String navKey = navDashItems[navJ][0];
      String navHref = navOnDash ? "#" + navKey : navDash + "#" + navKey;
      String navExtra = "finance".equals(navKey) ? "" : "";
  %>
  <a class="<%= navOnDash ? "nav-link " : "" %>flex items-center gap-2.5 rounded-xl px-3 py-2.5 <%= navKey.equals(navActive) ? navOn : navOff %>" <%= navOnDash ? "data-view=\"" + navKey + "\" " : "" %>href="<%= navHref %>"><%= navDashItems[navJ][2] %><%= navDashItems[navJ][1] %></a>
  <% } %>
  <a class="<%= navOnDash ? "nav-link " : "" %>mt-auto flex items-center gap-2.5 rounded-xl px-3 py-2.5 <%= navOnDash && navShowPay ? navOn : ("finance".equals(navActive) ? navOn : navOff) %>" <%= navOnDash ? "data-view=\"finance\" " : "" %>href="<%= navOnDash ? "#finance" : navDash + "#finance" %>"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="12" r="8"/><path d="M12 8v8M9.5 10.5c.4-1 1.4-1.5 2.5-1.5 1.4 0 2.5.8 2.5 2s-1.1 2-2.5 2-2.5.8-2.5 2 1.1 2 2.5 2c1.1 0 2.1-.5 2.5-1.5"/></svg>Finance</a>
  <a class="<%= navOnDash ? "nav-link " : "" %>flex items-center gap-2.5 rounded-xl px-3 py-2.5 <%= "settings".equals(navActive) ? navOn : navOff %>" <%= navOnDash ? "data-view=\"settings\" " : "" %>href="<%= navOnDash ? "#settings" : navDash + "#settings" %>"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="12" r="3"/><path d="M12 3v2M12 19v2M3 12h2M19 12h2"/></svg>Settings</a>
</nav>
<div class="mt-3 rounded-2xl bg-[#145c40] p-3">
  <div class="mb-2 grid h-8 w-8 place-items-center rounded-full bg-[#f5b942] text-sm">★</div>
  <b class="text-sm">Upgrade Your School</b>
  <p class="mt-1 text-xs leading-relaxed text-white/80">Get access to more features and tools for a better school experience.</p>
  <a class="mt-3 flex h-10 items-center justify-center rounded-xl border border-white/40 text-sm font-bold" data-plans="1" href="<%= navCtx %>/pricing.do#plans">View Plans</a>
</div>
<% if (!navOnDash) { %>
<script>
(function () {
  var academicsBtn = document.getElementById("academicsBtn");
  var academicsMenu = document.getElementById("academicsMenu");
  if (academicsBtn && academicsMenu) {
    academicsBtn.addEventListener("click", function () {
      academicsMenu.classList.toggle("hidden");
      academicsBtn.setAttribute("aria-expanded", academicsMenu.classList.contains("hidden") ? "false" : "true");
    });
  }
  var schoolBtn = document.getElementById("schoolBtn");
  var schoolMenu = document.getElementById("schoolMenu");
  if (schoolBtn && schoolMenu) {
    schoolBtn.addEventListener("click", function (event) {
      event.stopPropagation();
      var open = schoolMenu.classList.toggle("hidden") === false;
      schoolBtn.setAttribute("aria-expanded", open ? "true" : "false");
    });
    document.addEventListener("click", function (event) {
      if (!schoolBtn.contains(event.target) && !schoolMenu.contains(event.target)) schoolMenu.classList.add("hidden");
    });
  }
})();
</script>
<% } %>
