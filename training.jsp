<%@ page language="java" contentType="text/html" pageEncoding="utf-8" %>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Training | Online Education System</title>
  <jsp:include page="includes/oes-tailwind.jsp"/>
</head>
<body class="m-0 flex min-h-screen flex-col bg-white font-sans text-oes-ink antialiased">
  <jsp:include page="includes/oes-header.jsp"><jsp:param name="page" value="training"/></jsp:include>
  <div class="flex-1">
  <section class="bg-cover bg-center px-5 pb-[90px] pt-[54px] text-center text-white" style="background-image: linear-gradient(100deg, rgba(6,32,22,.72), rgba(8,70,42,.45)), url('<%= ctx %>/images/oes/pricing.jpg'); background-position: center 30%;">
    <h1 class="mb-2 text-[40px] font-extrabold tracking-[-0.04em] lg:text-[64px]">Training</h1>
    <div class="mx-auto mt-3 h-1 w-[70px] rounded bg-[#39d27a]"></div>
    <p class="m-0 text-xl">Get your school, teachers and families comfortable on OES.</p>
  </section>
  <main class="mx-auto w-[min(1180px,calc(100%-40px))] py-5 pb-[70px]">
    <div class="grid gap-4 md:grid-cols-2 lg:grid-cols-3">
      <article class="rounded-[20px] border border-[#e5edf5] bg-white p-[22px]"><h3 class="my-2 text-xl font-bold">School leaders</h3><p class="leading-relaxed text-[#52667b]">Set up the school, invite staff, and read the admin dashboard for attendance, results and pickup.</p></article>
      <article class="rounded-[20px] border border-[#e5edf5] bg-white p-[22px]"><h3 class="my-2 text-xl font-bold">Teachers</h3><p class="leading-relaxed text-[#52667b]">Build the scheme of work, publish notes, set assignments and mark tests and examinations.</p></article>
      <article class="rounded-[20px] border border-[#e5edf5] bg-white p-[22px]"><h3 class="my-2 text-xl font-bold">Students and parents</h3><p class="leading-relaxed text-[#52667b]">Sign in with a pin, open lessons, and follow attendance, results and pickup.</p></article>
    </div>
    <p class="mt-[22px]"><a class="inline-flex h-11 items-center rounded-xl bg-oes-green px-4 text-[14.5px] font-bold text-white hover:bg-oes-dark" href="<%= ctx %>/contact.do">Request training</a></p>
  </main>
  </div>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</html>
