<%@ page language="java" contentType="text/html" pageEncoding="utf-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Online Education System</title>
  <jsp:include page="includes/oes-tailwind.jsp"/>
</head>
<body class="m-0 flex min-h-screen flex-col bg-white font-sans text-oes-ink antialiased">
  <jsp:include page="includes/oes-header.jsp">
    <jsp:param name="page" value="home"/>
  </jsp:include>
  <main class="flex-1">
    <section class="grid w-full items-start gap-2.5 pt-7 lg:grid-cols-[minmax(0,0.92fr)_minmax(0,1.08fr)]">
      <div class="relative z-10 px-5 lg:pl-[max(20px,calc((100%-1180px)/2))] lg:pr-4">
        <div class="inline-flex items-center gap-2 rounded-full bg-[#e8f8ee] px-3 py-1.5 text-[13px] font-bold text-[#128a42]">
          <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M3 10l9-6 9 6-9 5-9-5z"/><path d="M7 12.5V17c0 1.4 2.2 3 5 3s5-1.6 5-3v-4.5"/></svg>
          A Smarter Way to Manage Education
        </div>
        <h1 class="my-[18px] mb-3.5 max-w-[560px] text-[40px] font-extrabold leading-[0.96] tracking-[-0.045em] text-[#0f2744] lg:text-[58px]">Smarter Schools,<br><em class="not-italic text-[#16a34a]">Brighter Futures.</em></h1>
        <p class="m-0 max-w-[500px] text-[17px] leading-relaxed text-[#4d6176]">Manage teaching, learning, assessment, students, communication and school operations — all in one powerful and easy-to-use platform.</p>
        <div class="my-[22px] mb-[26px] flex flex-wrap gap-3">
          <a class="inline-flex h-11 items-center gap-2 rounded-xl bg-oes-green px-4 text-[14.5px] font-bold text-white hover:bg-oes-dark" href="<%= request.getContextPath() %>/pricing.do">Get Started &rarr;</a>
          <a class="inline-flex h-11 items-center gap-2 rounded-xl border-[1.5px] border-[#d5e0ea] bg-white px-4 text-[14.5px] font-bold text-[#18324c]" href="#demo">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="12" cy="12" r="9"/><path d="M10 8.5v7l6-3.5-6-3.5z" fill="currentColor" stroke="none"/></svg>
            Watch Demo
          </a>
        </div>
        <div class="grid max-w-[640px] grid-cols-1 gap-3 sm:grid-cols-3 sm:gap-2">
          <div class="flex items-center gap-2 text-[12.5px] font-bold text-[#3e5268]">
            <span class="grid h-9 w-9 shrink-0 place-items-center rounded-full bg-[#e7f6ee] text-oes-green"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="9" cy="8" r="2.2"/><circle cx="16" cy="9" r="1.7"/><path d="M4.5 18c.4-2.2 2.1-3.3 4.5-3.3s4.1 1.1 4.5 3.3"/><path d="M13 15.2c1.2-.4 2.6-.2 3.6.8"/></svg></span>
            <div><strong class="block text-[13px] text-oes-ink">Trusted by Schools</strong><span class="block text-xs font-semibold text-[#7b8b9c]">Across Nigeria</span></div>
          </div>
          <div class="flex items-center gap-2 text-[12.5px] font-bold text-[#3e5268]">
            <span class="grid h-9 w-9 shrink-0 place-items-center rounded-full bg-[#e7f6ee] text-oes-green"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M12 3l7 3v6c0 4.2-2.8 7-7 8.5C7.8 19 5 16.2 5 12V6l7-3z"/><path d="M9 12l2 2 4-4"/></svg></span>
            <div><strong class="block text-[13px] text-oes-ink">Secure &amp; Reliable</strong><span class="block text-xs font-semibold text-[#7b8b9c]">Your data is safe</span></div>
          </div>
          <div class="flex items-center gap-2 text-[12.5px] font-bold text-[#3e5268]">
            <span class="grid h-9 w-9 shrink-0 place-items-center rounded-full bg-[#e7f6ee] text-oes-green"><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 19V5M4 19h16"/><path d="M8 16v-4M12 16V8M16 16v-6"/></svg></span>
            <div><strong class="block text-[13px] text-oes-ink">All-in-One Platform</strong><span class="block text-xs font-semibold text-[#7b8b9c]">Simplify school management</span></div>
          </div>
        </div>
      </div>
      <div class="relative z-[1] -mb-9 min-w-0">
        <img class="h-auto w-full max-w-none object-contain object-right [mask-image:linear-gradient(90deg,transparent_0%,#000_22%,#000_96%,transparent_100%),linear-gradient(#000_0%,#000_72%,transparent_100%)] [-webkit-mask-image:linear-gradient(90deg,transparent_0%,#000_22%,#000_96%,transparent_100%),linear-gradient(#000_0%,#000_72%,transparent_100%)] [mask-composite:intersect] [-webkit-mask-composite:source-in]" alt="Student learning with OES" src="<%= request.getContextPath() %>/images/oes/hero.png">
      </div>
    </section>
    <section class="relative z-[2] mx-auto mb-9 mt-[18px] grid w-[min(1180px,calc(100%-40px))] gap-4 md:grid-cols-2 xl:grid-cols-4">
      <a class="overflow-hidden rounded-[22px] border border-[#eef2f6] bg-white shadow-card" href="<%= request.getContextPath() %>/features.do#primary">
        <img class="h-[132px] w-full object-cover object-[center_30%]" alt="" src="<%= request.getContextPath() %>/images/oes/primary.jpg">
        <div class="relative px-4 pb-[18px] pt-3.5">
          <span class="grid h-[34px] w-[34px] place-items-center rounded-full bg-[#e7f8ee] text-[#159447]"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 20V9l8-5 8 5v11"/><path d="M9 20v-6h6v6"/></svg></span>
          <span class="absolute bottom-4 right-3.5 text-[#9aa8b8]">→</span>
          <h3 class="mb-1 mt-2 text-base font-bold">Primary Schools</h3>
          <p class="m-0 pr-4 text-[13.5px] leading-snug text-oes-muted">A simple and effective system for early learning.</p>
        </div>
      </a>
      <a class="overflow-hidden rounded-[22px] border border-[#eef2f6] bg-white shadow-card" href="<%= request.getContextPath() %>/features.do#secondary">
        <img class="h-[132px] w-full object-cover object-[center_30%]" alt="" src="<%= request.getContextPath() %>/images/oes/secondary.jpg">
        <div class="relative px-4 pb-[18px] pt-3.5">
          <span class="grid h-[34px] w-[34px] place-items-center rounded-full bg-[#e7f1ff] text-[#3b82f6]"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M3 9l9-4 9 4-9 5-9-5z"/><path d="M7 12v4c0 1.4 2.2 3 5 3s5-1.6 5-3v-4"/></svg></span>
          <span class="absolute bottom-4 right-3.5 text-[#9aa8b8]">→</span>
          <h3 class="mb-1 mt-2 text-base font-bold">Secondary Schools</h3>
          <p class="m-0 pr-4 text-[13.5px] leading-snug text-oes-muted">Comprehensive tools for academic growth.</p>
        </div>
      </a>
      <a class="overflow-hidden rounded-[22px] border border-[#eef2f6] bg-white shadow-card" href="<%= request.getContextPath() %>/features.do#tertiary">
        <img class="h-[132px] w-full object-cover object-[center_30%]" alt="" src="<%= request.getContextPath() %>/images/oes/university.jpg">
        <div class="relative px-4 pb-[18px] pt-3.5">
          <span class="grid h-[34px] w-[34px] place-items-center rounded-full bg-[#f3e8ff] text-[#8b5cf6]"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M4 20h4V10H4v10zM10 20h4V6h-4v14zM16 20h4v-7h-4v7z"/><path d="M3 20h18"/></svg></span>
          <span class="absolute bottom-4 right-3.5 text-[#9aa8b8]">→</span>
          <h3 class="mb-1 mt-2 text-base font-bold">Universities &amp; Colleges</h3>
          <p class="m-0 pr-4 text-[13.5px] leading-snug text-oes-muted">Powerful features for higher education institutions.</p>
        </div>
      </a>
      <a class="overflow-hidden rounded-[22px] border border-[#eef2f6] bg-white shadow-card" href="<%= request.getContextPath() %>/training.do">
        <img class="h-[132px] w-full object-cover object-[center_30%]" alt="" src="<%= request.getContextPath() %>/images/oes/training.jpg">
        <div class="relative px-4 pb-[18px] pt-3.5">
          <span class="grid h-[34px] w-[34px] place-items-center rounded-full bg-[#fff4e5] text-[#f59e0b]"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="9" cy="8" r="2"/><circle cx="16" cy="9" r="1.6"/><path d="M4.5 18c.5-2 2-3 4.5-3s4 1 4.5 3"/><path d="M13.2 15.2c1-.4 2.2-.2 3.2.9"/></svg></span>
          <span class="absolute bottom-4 right-3.5 text-[#9aa8b8]">→</span>
          <h3 class="mb-1 mt-2 text-base font-bold">Training &amp; Professional Education</h3>
          <p class="m-0 pr-4 text-[13.5px] leading-snug text-oes-muted">Ideal for skill acquisition centres and professional training.</p>
        </div>
      </a>
    </section>
    <section id="demo"></section>
  </main>
  <%@ include file="includes/oes-footer.jsp" %>
</body>
</html>
