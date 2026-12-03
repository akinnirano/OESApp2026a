<%@ page language="java" contentType="text/html" pageEncoding="utf-8" %>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Contact Us | Online Education System</title>
  <jsp:include page="includes/oes-tailwind.jsp"/>
</head>
<body class="m-0 flex min-h-screen flex-col bg-white font-sans text-oes-ink antialiased">
  <jsp:include page="includes/oes-header.jsp"><jsp:param name="page" value="contact"/></jsp:include>
  <div class="flex-1">
  <section class="bg-cover bg-center px-5 pb-[90px] pt-[54px] text-center text-white" style="background-image: linear-gradient(100deg, rgba(6,32,22,.72), rgba(8,70,42,.45)), url('<%= ctx %>/images/oes/pricing.jpg'); background-position: center 30%;">
    <h1 class="mb-2 text-[40px] font-extrabold tracking-[-0.04em] lg:text-[64px]">Contact Us</h1>
    <div class="mx-auto mt-3 h-1 w-[70px] rounded bg-[#39d27a]"></div>
    <p class="m-0 text-xl">Help, support and school onboarding.</p>
  </section>
  <main class="mx-auto w-[min(1180px,calc(100%-40px))] py-5 pb-[70px]">
    <div class="grid gap-4 lg:grid-cols-[1.1fr_0.9fr]">
      <form class="rounded-[20px] border border-[#e5edf5] bg-white p-[22px]" id="contactForm">
        <h2 class="mb-2 text-4xl font-extrabold tracking-tight">Send a message</h2>
        <label class="mt-3 block text-[13px] font-bold">Name<input class="mt-1.5 w-full rounded-xl border border-[#d7e2ec] bg-white px-3.5 py-3" name="name" required></label>
        <label class="mt-3 block text-[13px] font-bold">Email<input class="mt-1.5 w-full rounded-xl border border-[#d7e2ec] bg-white px-3.5 py-3" name="email" type="email" required></label>
        <label class="mt-3 block text-[13px] font-bold">School<input class="mt-1.5 w-full rounded-xl border border-[#d7e2ec] bg-white px-3.5 py-3" name="school"></label>
        <label class="mt-3 block text-[13px] font-bold">Message<textarea class="mt-1.5 w-full rounded-xl border border-[#d7e2ec] bg-white px-3.5 py-3" name="message" rows="5" required></textarea></label>
        <p><button class="inline-flex h-11 cursor-pointer items-center rounded-xl border-0 bg-oes-green px-4 text-[14.5px] font-bold text-white hover:bg-oes-dark" type="submit">Send message</button></p>
        <p class="hidden rounded-xl bg-[#e9f8ef] px-3.5 py-3 text-[#0e6b34]" id="contactThanks">Your email app will open with this message addressed to info@hremsoft.com.</p>
      </form>
      <article class="rounded-[20px] border border-[#e5edf5] bg-white p-[22px]">
        <h3 class="my-2 text-xl font-bold">Hremsoft OES Limited</h3>
        <p class="leading-relaxed text-[#52667b]">Email <a class="font-bold text-oes-dark" href="mailto:info@hremsoft.com">info@hremsoft.com</a> or <a class="font-bold text-oes-dark" href="mailto:danielo@hremsoft.com">danielo@hremsoft.com</a> for support, enterprise pricing and training.</p>
        <p class="leading-relaxed text-[#52667b]">Students and parents can <a class="font-bold text-oes-dark" href="<%= ctx %>/pinpurchase.do">purchase a pin</a> and then <a class="font-bold text-oes-dark" href="<%= ctx %>/view.do">sign in</a>.</p>
      </article>
    </div>
  </main>
  </div>
  <jsp:include page="includes/oes-footer.jsp"/>
  <script>
    document.getElementById("contactForm").addEventListener("submit", function (event) {
      event.preventDefault();
      var data = new FormData(this);
      var body = "Name: " + data.get("name") + "\nEmail: " + data.get("email") + "\nSchool: " + data.get("school") + "\n\n" + data.get("message");
      document.getElementById("contactThanks").classList.remove("hidden");
      window.location.href = "mailto:info@hremsoft.com?subject=" + encodeURIComponent("OES enquiry") + "&body=" + encodeURIComponent(body);
    });
  </script>
</body>
</html>
