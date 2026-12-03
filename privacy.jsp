<%@ page language="java" contentType="text/html" pageEncoding="utf-8" %>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Privacy Policy | Online Education System</title>
  <jsp:include page="includes/oes-tailwind.jsp"/>
</head>
<body class="m-0 flex min-h-screen flex-col bg-white font-sans text-oes-ink antialiased">
  <jsp:include page="includes/oes-header.jsp"/>
  <main class="mx-auto flex-1 w-[min(1180px,calc(100%-40px))] py-8 pb-[70px]">
    <h1 class="mb-2 text-4xl font-extrabold tracking-tight">Privacy Policy</h1>
    <p class="leading-relaxed text-[#52667b]">Hremsoft OES Limited uses account details, school records and learning activity to run Online Education System for the school that created the account.</p>
    <p class="leading-relaxed text-[#52667b]">School administrators control student, teacher and parent records for their school. Sign-in protects those records with a username, password and role.</p>
    <p class="leading-relaxed text-[#52667b]">Questions about privacy can be sent to <a class="font-bold text-oes-dark" href="mailto:info@hremsoft.com">info@hremsoft.com</a> or <a class="font-bold text-oes-dark" href="mailto:danielo@hremsoft.com">danielo@hremsoft.com</a>.</p>
  </main>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</html>
