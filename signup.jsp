<%@ page contentType="text/html" pageEncoding="utf-8" %>
<%
  String ctx = request.getContextPath();
  String error = request.getParameter("error");
  String message = "";
  if ("taken".equals(error)) message = "That username is already in use. Choose another one.";
  if ("missing".equals(error)) message = "Enter your name, school, a username of at least 3 characters, and a password of at least 6 characters.";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Sign up your school | Online Education System</title>
  <jsp:include page="includes/oes-tailwind.jsp"/>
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
      <h1 class="mb-4 mt-[54px] max-w-[520px] text-[40px] font-extrabold leading-[0.95] tracking-[-0.045em] lg:text-[64px]">Run your school from <em class="not-italic text-[#3dde7f]">one dashboard.</em></h1>
      <p class="m-0 max-w-[500px] text-[17px] leading-relaxed text-[#e5f6ec]">Add students and teachers, create classes and exams, take attendance, generate pickup codes, and open reports.</p>
    </section>
    <section class="flex flex-col px-4 py-4 lg:px-7 lg:py-7">
      <form class="m-auto w-full max-w-[460px] rounded-[28px] bg-white px-[26px] pb-[22px] pt-7 shadow-[0_20px_60px_rgba(18,42,68,0.08)]" method="post" action="<%= ctx %>/frameworklogin11a.do">
        <h2 class="mb-1 text-[32px] font-extrabold tracking-tight">Sign up your school</h2>
        <p class="mb-4 mt-0 text-oes-muted">Create the school administrator account. You can do everything on the school dashboard.</p>
        <% if (message.length() > 0) { %><div class="mb-3 rounded-xl bg-[#fff4f4] px-3 py-2.5 text-sm text-[#9f1239]"><%= message %></div><% } %>
        <input type="hidden" name="signup" value="school">
        <div class="grid gap-3 sm:grid-cols-2">
          <label class="text-sm font-semibold">First name<input class="mt-1 h-11 w-full rounded-xl border border-[#e6eef5] px-3" name="firstName" required></label>
          <label class="text-sm font-semibold">Last name<input class="mt-1 h-11 w-full rounded-xl border border-[#e6eef5] px-3" name="lastName" required></label>
        </div>
        <label class="mt-3 block text-sm font-semibold">School name<input class="mt-1 h-11 w-full rounded-xl border border-[#e6eef5] px-3" name="school" required></label>
        <label class="mt-3 block text-sm font-semibold">Email<input class="mt-1 h-11 w-full rounded-xl border border-[#e6eef5] px-3" type="email" name="email"></label>
        <label class="mt-3 block text-sm font-semibold">Username<input class="mt-1 h-11 w-full rounded-xl border border-[#e6eef5] px-3" name="username" required minlength="3"></label>
        <label class="mt-3 block text-sm font-semibold">Password<input class="mt-1 h-11 w-full rounded-xl border border-[#e6eef5] px-3" type="password" name="password" required minlength="6"></label>
        <button class="mt-4 h-12 w-full rounded-xl bg-oes-green text-[15px] font-bold text-white" type="submit">Create school admin</button>
        <p class="mb-0 mt-4 text-center text-sm text-oes-muted">Already have an account? <a class="font-bold text-oes-dark" href="<%= ctx %>/view.do">Sign in</a></p>
      </form>
    </section>
  </main>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</html>
