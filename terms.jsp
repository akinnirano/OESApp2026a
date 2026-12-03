<%@ page language="java" contentType="text/html" pageEncoding="utf-8" %>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Terms of Service | Online Education System</title>
  <jsp:include page="includes/oes-tailwind.jsp"/>
</head>
<body class="m-0 flex min-h-screen flex-col bg-white font-sans text-oes-ink antialiased">
  <jsp:include page="includes/oes-header.jsp"/>
  <main class="mx-auto flex-1 w-[min(1180px,calc(100%-40px))] py-8 pb-[70px]">
    <h1 class="mb-2 text-4xl font-extrabold tracking-tight">Terms of Service</h1>
    <p class="leading-relaxed text-[#52667b]">Online Education System is provided by Hremsoft OES Limited for schools, teachers, students and parents who have an authorised account or pin.</p>
    <p class="leading-relaxed text-[#52667b]">Access cards and pins are licensed for the period shown at purchase. Enterprise school management is licensed to the school named on the account.</p>
    <p class="leading-relaxed text-[#52667b]">Keep your password private. School leaders are responsible for the records they add about students and staff.</p>
  </main>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</html>
