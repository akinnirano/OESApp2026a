<%@ page language="java" contentType="text/html" pageEncoding="utf-8" %>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>About Us | Online Education System</title>
  <jsp:include page="includes/oes-tailwind.jsp"/>
</head>
<body class="m-0 flex min-h-screen flex-col bg-white font-sans text-oes-ink antialiased">
  <jsp:include page="includes/oes-header.jsp"><jsp:param name="page" value="about"/></jsp:include>
  <div class="flex-1">
  <section class="relative bg-cover bg-center px-5 pb-[90px] pt-[54px] text-center text-white" style="background-image: linear-gradient(100deg, rgba(6,32,22,.72), rgba(8,70,42,.45)), url('<%= ctx %>/images/oes/pricing.jpg'); background-position: center 30%;">
    <h1 class="mb-2 text-[40px] font-extrabold tracking-[-0.04em] lg:text-[64px]">About Us</h1>
    <div class="mx-auto mt-3 h-1 w-[70px] rounded bg-[#39d27a]"></div>
    <p class="m-0 text-xl">Smarter education for every school, teacher, student and parent.</p>
  </section>
  <main class="mx-auto w-[min(1180px,calc(100%-40px))] py-5 pb-[70px]">
    <div class="grid gap-4 lg:grid-cols-[1.1fr_0.9fr]">
      <article class="rounded-[20px] border border-[#e5edf5] bg-white p-[22px]">
        <h2 class="mb-2 text-4xl font-extrabold tracking-tight">Hremsoft OES</h2>
        <p class="leading-relaxed text-[#52667b]">Online Education System is built by Hremsoft OES Limited for schools across Nigeria. It brings teaching, assessment, student records, communication and daily school operations into one place.</p>
        <p class="leading-relaxed text-[#52667b]">Schools use OES to run classes from primary through university and professional training. Families stay close to learning with attendance, results and pickup updates.</p>
        <a class="inline-flex h-11 items-center rounded-xl bg-oes-green px-4 text-[14.5px] font-bold text-white hover:bg-oes-dark" href="<%= ctx %>/contact.do">Talk to us</a>
      </article>
      <article class="rounded-[20px] border border-[#e5edf5] bg-white p-[22px]">
        <h3 class="my-2 text-xl font-bold">What we stand for</h3>
        <p class="leading-relaxed text-[#52667b]"><strong>Better learning.</strong> Curriculum, lessons, assignments and examinations live with the people who use them.</p>
        <p class="leading-relaxed text-[#52667b]"><strong>Brighter futures.</strong> Progress is visible to teachers, school leaders and parents.</p>
        <p class="leading-relaxed text-[#52667b]"><strong>A safe environment.</strong> Sign-in, roles and school records stay with the school.</p>
      </article>
    </div>
  </main>
  </div>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</html>
