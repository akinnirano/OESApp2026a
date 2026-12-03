<%@ page language="java" contentType="text/html" pageEncoding="utf-8" %>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Pricing | Online Education System</title>
  <jsp:include page="includes/oes-tailwind.jsp"/>
</head>
<body class="m-0 flex min-h-screen flex-col bg-white font-sans text-oes-ink antialiased">
  <jsp:include page="includes/oes-header.jsp"><jsp:param name="page" value="pricing"/></jsp:include>
  <div class="flex-1">
  <section class="relative z-0 bg-cover bg-center px-5 pb-[90px] pt-[54px] text-center text-white" style="background-image: linear-gradient(100deg, rgba(6,32,22,.72), rgba(8,70,42,.45)), url('<%= ctx %>/images/oes/pricing.jpg'); background-position: center 30%;">
    <h1 class="mb-2 text-[40px] font-extrabold tracking-[-0.04em] lg:text-[64px]">PRICING</h1>
    <div class="mx-auto mt-3 h-1 w-[70px] rounded bg-[#39d27a]"></div>
    <p class="m-0 text-xl">The right Price for the Application</p>
    <div class="pointer-events-none absolute right-[7%] top-[78px] hidden rotate-[-8deg] font-scribble text-[28px] leading-tight text-[#d9ffe8] lg:block">Better<br>Learning<br>Brighter<br>Futures.</div>
  </section>
  <main id="plans" class="relative z-[2] mx-auto -mt-14 grid w-[min(1180px,calc(100%-40px))] items-start gap-[18px] pb-[70px] lg:grid-cols-[1fr_1.05fr_0.9fr]">
    <article class="rounded-[26px] border border-[#edf2f7] bg-white px-6 pb-[22px] pt-[26px] shadow-lift">
      <div class="flex items-center gap-2.5 font-extrabold tracking-wide text-oes-green">
        <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><circle cx="12" cy="8" r="3"/><path d="M5 19c1-3 3.2-4.5 7-4.5S18 16 19 19"/></svg>
        INDIVIDUAL - BASIC
      </div>
      <p class="mb-0 mt-3.5 text-[34px] font-extrabold tracking-tight">₦30,000 <span class="mt-1 block text-[15px] font-semibold text-[#607489]">/ Students and Lecturers</span></p>
      <p class="text-[#52667b]">Best for individual usage.</p>
      <ul class="my-4 mb-5 list-none p-0">
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> Licensed OES Access Card for 1 year</li>
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> WAEC/COMMON ENTRANCE past questions for 20 years</li>
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> OES Online Education Resource Management tools for 1 year</li>
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> EARN from uploaded lectures to OES OER</li>
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> Access to all OES resources on the OES website</li>
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> Additional OES Lenovo Surface Tablet with SIM slot at an affordable price</li>
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> OES video conferencing (unlimited communication session)</li>
      </ul>
      <a class="inline-flex h-11 w-full items-center justify-center rounded-xl bg-oes-green text-[14.5px] font-bold text-white hover:bg-oes-dark" href="<%= ctx %>/pinpurchase.do">Get Started &rarr;</a>
    </article>
    <article class="rounded-[26px] border-2 border-[#8fd9aa] bg-white px-6 pb-[22px] pt-[26px] shadow-lift">
      <div class="flex items-center gap-2.5 font-extrabold tracking-wide text-oes-green">
        <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M4 20V9l8-5 8 5v11"/><path d="M9 20v-6h6v6"/></svg>
        ENTERPRISE - SOLUTIONS
      </div>
      <p class="mb-0 mt-3.5 text-[34px] font-extrabold tracking-tight">₦500,000 <span class="mt-1 block text-[15px] font-semibold text-[#607489]">/ For Schools using OES brand</span></p>
      <p class="text-[#52667b]">Best for Corporate Schools.</p>
      <ul class="my-4 mb-5 list-none p-0">
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> Licensed OES Access Card for 1 year</li>
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> WAEC/COMMON ENTRANCE past questions for 20 years</li>
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> Complete School Management</li>
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> Complete School AI QR code on Attendance, Security &amp; School Wallet</li>
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> ID Card, HR, Enterprise Resource Planning and Annual School Census Application</li>
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> OES video conferencing (unlimited communication session)</li>
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> 1 custom email, 2-page website and a dashboard to update content</li>
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> Additional OES Lenovo Surface Tablet with SIM slot at an affordable price</li>
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> Virtual Reality / Mixed Reality / Augmented Reality integration</li>
        <li class="my-[9px] flex items-start gap-2 text-sm leading-snug text-[#3d5166]"><span class="font-extrabold text-oes-green">✓</span> School Wallet Integration</li>
      </ul>
      <a class="inline-flex h-11 w-full items-center justify-center rounded-xl bg-oes-green text-[14.5px] font-bold text-white hover:bg-oes-dark" href="<%= ctx %>/signup.jsp">Get Started &rarr;</a>
    </article>
    <article class="rounded-[26px] bg-gradient-to-b from-[#123f2c] to-[#0c2e20] p-[22px] text-white shadow-lift">
      <div class="flex items-center gap-2.5 font-extrabold tracking-wide text-[#d8ffe8]">
        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="5" y="11" width="14" height="9" rx="2"/><path d="M8 11V8a4 4 0 0 1 8 0v3"/></svg>
        Purchase Pin
      </div>
      <p class="mb-0 mt-3.5 text-[34px] font-extrabold tracking-tight text-white">₦30,000 <span class="mt-1 block text-[15px] font-semibold text-[#d5e7dc]">/ for 12 Months</span></p>
      <div class="my-3 rounded-2xl bg-gradient-to-br from-[#19a35a] to-[#0c6d38] p-4">
        <strong>OES</strong>
        <div>Access All Modules</div>
      </div>
      <div class="mb-3.5 rounded-2xl bg-[#f7fafc] px-3 py-2 text-oes-ink">
        <div class="border-t border-[#e8eef4] py-2 text-sm font-bold first:border-t-0">Valid for 12 Months</div>
        <div class="border-t border-[#e8eef4] py-2 text-sm font-bold">500 Login Limits</div>
        <div class="border-t border-[#e8eef4] py-2 text-sm font-bold">Full Access to all OES Modules</div>
      </div>
      <a class="inline-flex h-11 w-full items-center justify-center rounded-xl bg-oes-green text-[14.5px] font-bold text-white hover:bg-oes-dark" href="<%= ctx %>/pinpurchase.do">Purchase Pin &rarr;</a>
    </article>
  </main>
  </div>
  <jsp:include page="includes/oes-footer.jsp"/>
</body>
</html>
