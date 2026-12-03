<%@ page contentType="text/html" pageEncoding="utf-8" %>
<%
  String ctx = request.getContextPath();
  String role = request.getParameter("role");
  if (role == null) role = "Administrator";
  if (!("Super Admin".equals(role) || "Administrator".equals(role) || "Teacher".equals(role) || "Student".equals(role) || "Parent".equals(role))) {
    role = "Administrator";
  }
  String notice = request.getParameter("notice");
  String safeNotice = notice == null ? "" : notice.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;");
  String host = request.getServerName() == null ? "" : request.getServerName().toLowerCase();
  boolean private172 = false;
  if (host.startsWith("172.")) {
    String[] hostParts = host.split("\\.");
    if (hostParts.length > 1) {
      try {
        int second = Integer.parseInt(hostParts[1]);
        private172 = second >= 16 && second <= 31;
      } catch (NumberFormatException ignored) {}
    }
  }
  boolean localHost = host.length() == 0 || "localhost".equals(host) || host.endsWith(".local") || "127.0.0.1".equals(host) || "0.0.0.0".equals(host) || "::1".equals(host) || host.startsWith("10.") || host.startsWith("192.168.") || private172;
  String roleBase = "box-border w-[calc(50%-0.25rem)] max-w-[calc(50%-0.25rem)] flex-none whitespace-nowrap rounded-[14px] px-2 pb-[7px] pt-2 text-center text-[11px] font-bold leading-tight sm:w-[calc(33.333%-0.35rem)] sm:max-w-[calc(33.333%-0.35rem)] sm:text-xs";
  String roleOn = roleBase + " bg-[#e8f8ee] text-oes-dark shadow-[inset_0_0_0_1.5px_#b7e7c8]";
  String roleOff = roleBase + " bg-[#f4f7fa] text-[#5d7084]";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Sign in | Online Education System</title>
  <jsp:include page="oes-tailwind.jsp"/>
  <link rel="manifest" href="<%= ctx %>/common/manifest/manifest.webmanifest">
  <% if (!localHost) { %><script src="https://www.google.com/recaptcha/api.js" async defer></script><% } %>
</head>
<body class="m-0 flex min-h-screen flex-col bg-[#eef3f8] font-sans text-oes-ink antialiased">
  <main class="grid flex-1 lg:grid-cols-[1.05fr_0.95fr]">
    <section class="relative overflow-hidden px-6 py-7 text-white lg:px-12 lg:py-8" style="background: linear-gradient(105deg, rgba(4,28,18,.78), rgba(8,50,30,.35)), url('<%= ctx %>/images/oes/login.jpg') center 20% / cover no-repeat;">
      <a class="flex items-center gap-2.5 text-white" href="<%= ctx %>/Welcome.do">
        <img class="h-[46px] w-[46px] object-contain" src="<%= ctx %>/images/logo.png" alt="OES">
        <div>
          <strong class="block text-[15px] font-bold">OES</strong>
          <span class="text-[#d7efe3]">Online Education System</span>
        </div>
      </a>
      <h1 class="mb-4 mt-[54px] max-w-[520px] text-[40px] font-extrabold leading-[0.95] tracking-[-0.045em] lg:text-[64px]">Smarter Education for <em class="not-italic text-[#3dde7f]">Everyone.</em></h1>
      <p class="m-0 max-w-[500px] text-[17px] leading-relaxed text-[#e5f6ec]">One platform for schools, teachers, students and parents. Manage learning, track progress and stay connected anywhere, anytime.</p>
      <div class="mt-9 grid max-w-[560px] grid-cols-2 gap-3.5 sm:grid-cols-4">
        <div class="text-[13px] font-bold leading-snug"><div class="mb-2 grid h-[54px] w-[54px] place-items-center rounded-2xl bg-white/10">
          <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="#b6f3d0" stroke-width="1.8"><path d="M3 9l9-6 9 6-9 6-9-6z"/><path d="M7 12v5l5 3 5-3v-5"/></svg>
        </div>Learning &amp; Teaching</div>
        <div class="text-[13px] font-bold leading-snug"><div class="mb-2 grid h-[54px] w-[54px] place-items-center rounded-2xl bg-white/10">
          <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="#b6f3d0" stroke-width="1.8"><path d="M4 19V5M4 19h16"/><path d="M8 16v-5M12 16V8M16 16v-3"/></svg>
        </div>Performance Tracking</div>
        <div class="text-[13px] font-bold leading-snug"><div class="mb-2 grid h-[54px] w-[54px] place-items-center rounded-2xl bg-white/10">
          <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="#b6f3d0" stroke-width="1.8"><path d="M5 16a4 4 0 0 1 0-8 5 5 0 0 1 9.6-1.5A3.5 3.5 0 0 1 18 16H5z"/></svg>
        </div>Communication Made Easy</div>
        <div class="text-[13px] font-bold leading-snug"><div class="mb-2 grid h-[54px] w-[54px] place-items-center rounded-2xl bg-white/10">
          <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="#b6f3d0" stroke-width="1.8"><path d="M12 3l7 3v6c0 4.5-3 7.5-7 9-4-1.5-7-4.5-7-9V6l7-3z"/></svg>
        </div>Safe &amp; Secure Environment</div>
      </div>
      <p class="mt-9 text-xl font-semibold before:mb-2.5 before:block before:h-[3px] before:w-[42px] before:bg-[#3dde7f] before:content-['']">Better Learning.<br>Brighter Futures.</p>
    </section>
    <section class="flex flex-col px-4 py-4 lg:px-7 lg:py-7">
      <form id="oesLoginForm" class="m-auto w-full max-w-[460px] rounded-[28px] bg-white px-[26px] pb-[22px] pt-7 shadow-[0_20px_60px_rgba(18,42,68,0.08)]" method="post" action="<%= ctx %>/frameworklogin11a.do" onsubmit="return validateFormOnSubmit(event);">
        <h2 class="mb-1 text-[32px] font-extrabold tracking-tight">Welcome to OES</h2>
        <p class="mb-4 mt-0 text-oes-muted">Sign in to your account to continue</p>
        <% if (safeNotice.length() > 0) { %><div id="loginNotice" class="mb-3 rounded-xl bg-[#e8f8ee] px-3 py-2.5 text-sm text-[#0d7a38]">This account signs in as <%= role %>. Use that username and password.</div><% } %>
        <input type="hidden" name="loginRole" id="loginRole" value="<%= role %>">
        <div class="mb-4 flex flex-wrap gap-2" role="tablist" aria-label="Account type">
          <%
            String[] roleNames = {"Super Admin", "Administrator", "Teacher", "Student", "Parent"};
            String[] glyphs = {
              "<path d='M12 3l7 3v6c0 4.2-2.8 7-7 8.5C7.8 19 5 16.2 5 12V6l7-3z'/>",
              "<path d='M4 20V9l8-5 8 5v11'/><path d='M9 20v-6h6v6'/>",
              "<path d='M4 5h11v9H4z'/><path d='M15 8h5v11H8'/><path d='M6.5 8h6M6.5 11h6'/>",
              "<circle cx='9' cy='8' r='2.2'/><circle cx='15.5' cy='9' r='1.8'/><path d='M4.5 18c.4-2.2 2.2-3.4 4.5-3.4s4.1 1.2 4.5 3.4'/><path d='M13 14.8c1.6-.3 3.3.2 4.2 1.7'/>",
              "<circle cx='12' cy='8' r='2.3'/><path d='M6 19c.6-3 2.8-4.5 6-4.5S17.4 16 18 19'/>"
            };
            for (int i = 0; i < roleNames.length; i++) {
              String name = roleNames[i];
          %>
          <button type="button" class="<%= name.equals(role) ? roleOn : roleOff %>" data-role="<%= name %>" data-on="<%= roleOn %>" data-off="<%= roleOff %>" onclick="selectRole(this)">
            <svg class="mx-auto mb-1 block" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><%= glyphs[i] %></svg>
            <%= name %>
          </button>
          <% } %>
        </div>
        <h3 class="mb-0.5 mt-1 text-xl font-bold" id="roleTitle">Administrator Login</h3>
        <p class="mb-3.5 mt-0 text-sm text-oes-muted" id="roleLead">Access your school's dashboard. Payment opens the other menus.</p>
        <label class="relative mb-3 block">
          <svg class="absolute left-3.5 top-[15px] text-[#8aa0b5]" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 20V8l8-4 8 4v12"/><path d="M9 20v-5h6v5"/></svg>
          <input class="h-12 w-full rounded-xl border border-[#d9e3ec] px-11 text-[14.5px]" id="username" name="username" type="text" autocomplete="username" placeholder="Enter school username" required>
        </label>
        <label class="relative mb-3 block">
          <svg class="absolute left-3.5 top-[15px] text-[#8aa0b5]" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="5" y="11" width="14" height="9" rx="2"/><path d="M8 11V8a4 4 0 0 1 8 0v3"/></svg>
          <input class="h-12 w-full rounded-xl border border-[#d9e3ec] px-11 text-[14.5px]" id="password" name="password" type="password" autocomplete="current-password" placeholder="Enter password" required>
          <button class="absolute right-1.5 top-1.5 grid h-9 w-9 place-items-center text-[#6d8296]" type="button" id="togglePassword" aria-label="Show password">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M2 12s4-6 10-6 10 6 10 6-4 6-10 6S2 12 2 12z"/><circle cx="12" cy="12" r="2.5"/></svg>
          </button>
        </label>
        <% if (localHost) { %>
        <div class="my-2 mb-3.5 rounded-xl border border-[#e6eef5] bg-[#f7f9fc] px-3 py-3 text-sm text-[#8aa0b5]" aria-disabled="true">Captcha is muted on this computer. The live site still asks for it.</div>
        <% } else { %>
        <div class="my-2 mb-3.5">
          <div class="g-recaptcha" data-sitekey="6Ld5GwcUAAAAAAZL8kRk8vo95RuX27HJ3deJaeFF"></div>
        </div>
        <% } %>
        <button class="h-12 w-full cursor-pointer rounded-xl border-0 bg-oes-green text-base font-extrabold text-white hover:bg-oes-dark" type="submit">Sign In &rarr;</button>
        <div class="my-3 flex items-center justify-between text-sm">
          <label><input type="checkbox" id="rememberView"> Remember me</label>
          <a class="font-bold text-oes-dark" href="<%= ctx %>/querypass.do">Forgot Password?</a>
        </div>
        <div class="my-1 mb-3 text-center text-xs font-extrabold tracking-widest text-[#8ea0b2]">OR</div>
        <a class="flex h-[46px] items-center justify-center gap-2 rounded-xl border-[1.5px] border-[#8eb6f5] font-extrabold text-[#2463eb]" href="<%= ctx %>/pinpurchase.do">
          <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="3" y="6" width="18" height="12" rx="2"/><path d="M3 10h18"/></svg>
          Purchase Pin (for Students/Parents)
        </a>
        <a class="mt-3 flex h-[46px] items-center justify-center rounded-xl bg-oes-green font-extrabold text-white" href="<%= ctx %>/signup.jsp">Sign up your school</a>
      </form>
    </section>
  </main>
  <jsp:include page="oes-footer.jsp"><jsp:param name="gap" value="3"/></jsp:include>
  <script>
    var copy = {
      "Super Admin": ["Super Admin Login", "This sign-in stays a super admin. It cannot switch to another role.", "Enter super admin username"],
      Administrator: ["Administrator Login", "This sign-in stays an administrator. It cannot switch to another role.", "Enter administrator username"],
      Teacher: ["Teacher Login", "This sign-in stays a teacher. It cannot switch to another role.", "Enter teacher username"],
      Student: ["Student Login", "This sign-in stays a student. It cannot switch to another role.", "Enter student username"],
      Parent: ["Parent Login", "This sign-in stays a parent. It cannot switch to another role.", "Enter parent username"]
    };
    function selectRole(button, keepNotice) {
      var buttons = document.querySelectorAll("[data-role]");
      for (var i = 0; i < buttons.length; i++) buttons[i].className = buttons[i].getAttribute("data-off");
      button.className = button.getAttribute("data-on");
      var chosen = button.getAttribute("data-role");
      var text = copy[chosen];
      document.getElementById("loginRole").value = chosen;
      document.getElementById("roleTitle").textContent = text[0];
      document.getElementById("roleLead").textContent = text[1];
      document.getElementById("username").placeholder = text[2];
      if (!keepNotice) {
        var notice = document.getElementById("loginNotice");
        if (notice) notice.parentNode.removeChild(notice);
      }
    }
    selectRole(document.querySelector('[data-role="<%= role %>"]'), true);
    document.getElementById("togglePassword").addEventListener("click", function () {
      var password = document.getElementById("password");
      password.type = password.type === "password" ? "text" : "password";
    });
    function validateFormOnSubmit(event) {
      if (event && event.preventDefault) event.preventDefault();
      var username = document.getElementById("username");
      var password = document.getElementById("password");
      if (!username.value.replace(/^\s+|\s+$/g, "")) { alert("Please enter your username."); return false; }
      if (!password.value) { alert("Please enter your password."); return false; }
      var form = document.getElementById("oesLoginForm");
      form.action = "<%= ctx %>/frameworklogin11a.do?method=execute";
      form.submit();
      return true;
    }
  </script>
<%
  session.invalidate();
%>
</body>
</html>
