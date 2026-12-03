<%@ page language="java" contentType="text/html" pageEncoding="utf-8" %>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>OES Features | Online Education System</title>
  <jsp:include page="includes/oes-tailwind.jsp"/>
</head>
<body class="m-0 flex min-h-screen flex-col bg-white font-sans text-oes-ink antialiased">
  <jsp:include page="includes/oes-header.jsp"><jsp:param name="page" value="features"/></jsp:include>
  <div class="flex-1">
  <section class="bg-cover bg-center px-5 pb-[90px] pt-[54px] text-center text-white" style="background-image: linear-gradient(100deg, rgba(6,32,22,.72), rgba(8,70,42,.45)), url('<%= ctx %>/images/oes/pricing.jpg'); background-position: center 30%;">
    <h1 class="mb-2 text-[40px] font-extrabold tracking-[-0.04em] lg:text-[64px]">OES Features</h1>
    <div class="mx-auto mt-3 h-1 w-[70px] rounded bg-[#39d27a]"></div>
    <p class="m-0 text-xl">One platform for teaching, learning and school operations.</p>
  </section>
  <main class="mx-auto w-[min(1180px,calc(100%-40px))] py-5 pb-[70px]">
    <div class="grid gap-4 md:grid-cols-2 lg:grid-cols-3">
      <article class="rounded-[20px] border border-[#e5edf5] bg-white p-[22px]" id="primary"><h3 class="my-2 text-xl font-bold">Primary Schools</h3><p class="leading-relaxed text-[#52667b]">A simple setup for early learning, class lists, attendance and classroom work.</p></article>
      <article class="rounded-[20px] border border-[#e5edf5] bg-white p-[22px]" id="secondary"><h3 class="my-2 text-xl font-bold">Secondary Schools</h3><p class="leading-relaxed text-[#52667b]">Curriculum, assignments, tests, examinations and report-ready results for JSS and SSS.</p></article>
      <article class="rounded-[20px] border border-[#e5edf5] bg-white p-[22px]" id="tertiary"><h3 class="my-2 text-xl font-bold">Universities &amp; Colleges</h3><p class="leading-relaxed text-[#52667b]">Programmes, lectures, assessments and a dashboard for higher-education administrators.</p></article>
      <article class="rounded-[20px] border border-[#e5edf5] bg-white p-[22px]"><h3 class="my-2 text-xl font-bold">Learning &amp; Teaching</h3><p class="leading-relaxed text-[#52667b]">Lessons, scheme of work, e-library and live classes for teachers and students.</p></article>
      <article class="rounded-[20px] border border-[#e5edf5] bg-white p-[22px]"><h3 class="my-2 text-xl font-bold">Performance Tracking</h3><p class="leading-relaxed text-[#52667b]">Attendance, test averages, assignment completion and class performance in one view.</p></article>
      <article class="rounded-[20px] border border-[#e5edf5] bg-white p-[22px]"><h3 class="my-2 text-xl font-bold">School Operations</h3><p class="leading-relaxed text-[#52667b]">Pickup QR codes, health records, communication, calendar and school settings.</p></article>
    </div>
  </main>
  </div>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</html>
