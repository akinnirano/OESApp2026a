<%@ page contentType="text/html" pageEncoding="utf-8" %>
<%
  String ctx = request.getContextPath();
  String oesPage = request.getParameter("page");
  if (oesPage == null) oesPage = "";
  boolean signedIn = session.getAttribute("pk") != null;
  String link = "text-[14.5px] font-semibold text-[#31445c] hover:text-oes-green";
  String active = "text-[14.5px] font-semibold text-oes-green shadow-[inset_0_-2px_0_#159447] pb-1.5";
%>
<header class="sticky top-0 z-20 border-b border-black/[0.06] bg-white/95 backdrop-blur">
  <div class="relative mx-auto flex h-[78px] w-[min(1180px,calc(100%-40px))] items-center gap-5">
    <a class="flex min-w-[210px] items-center gap-2.5" href="<%= ctx %>/Welcome.do">
      <img class="h-[46px] w-[46px] object-contain" src="<%= ctx %>/images/logo.png" alt="OES">
      <strong class="text-[15px] font-bold tracking-tight text-oes-ink">Online Education System</strong>
    </a>
    <button class="ml-auto grid h-10 w-10 place-items-center rounded-xl bg-[#f3f6f9] text-[#24384f] md:hidden" type="button" aria-label="Open menu" onclick="document.getElementById('oesLinks').classList.toggle('max-md:!hidden')">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 7h16M4 12h16M4 17h16"/></svg>
    </button>
    <nav id="oesLinks" class="max-md:!hidden absolute left-0 right-0 top-[78px] z-30 flex flex-col gap-4 border-b border-[#e5edf5] bg-white px-5 py-4 md:static md:ml-2 md:flex md:flex-1 md:flex-row md:items-center md:gap-[22px] md:border-0 md:bg-transparent md:p-0">
      <a class="<%= "home".equals(oesPage) ? active : link %>" href="<%= ctx %>/Welcome.do">Home</a>
      <a class="<%= "about".equals(oesPage) ? active : link %>" href="<%= ctx %>/about.do">About Us</a>
      <a class="<%= "features".equals(oesPage) ? active : link %>" href="<%= ctx %>/features.do">OES Features</a>
      <% if (!"home".equals(oesPage)) { %>
      <a class="<%= "pricing".equals(oesPage) ? active : link %>" href="<%= ctx %>/pricing.do">Pricing</a>
      <% } %>
      <a class="<%= "training".equals(oesPage) ? active : link %>" href="<%= ctx %>/training.do">Training</a>
      <a class="<%= "contact".equals(oesPage) ? active : link %>" href="<%= ctx %>/contact.do">Contact Us</a>
    </nav>
    <div class="hidden items-center gap-2.5 md:flex">
      <button class="grid h-10 w-10 place-items-center rounded-xl bg-[#f3f6f9] text-[#24384f]" type="button" aria-label="Search" onclick="document.getElementById('oesSearch').classList.toggle('!hidden')">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="7"/><path d="M20 20l-3.5-3.5"/></svg>
      </button>
      <% if (signedIn) { %>
        <a class="inline-flex h-11 items-center rounded-xl bg-oes-green px-4 text-[14.5px] font-bold text-white hover:bg-oes-dark" href="<%= ctx %>/dashboard.do">Dashboard</a>
      <% } else { %>
        <a class="inline-flex h-11 items-center rounded-xl border-[1.5px] border-[#d5e0ea] bg-white px-4 text-[14.5px] font-bold text-[#18324c]" href="<%= ctx %>/view.do">Sign In</a>
        <a class="inline-flex h-11 items-center rounded-xl bg-oes-green px-4 text-[14.5px] font-bold text-white hover:bg-oes-dark" href="<%= ctx %>/createschool.do">Teacher's School</a>
      <% } %>
    </div>
    <form id="oesSearch" class="!hidden absolute right-5 top-[70px] flex gap-2 rounded-[14px] border border-[#e5edf5] bg-white p-2.5 shadow-lift" action="<%= ctx %>/booksearch.do" method="get">
      <input class="h-10 w-60 rounded-[10px] border border-[#e5edf5] px-3" type="search" name="q" placeholder="Search OES resources" aria-label="Search">
      <button class="inline-flex h-10 items-center rounded-xl bg-oes-green px-4 text-sm font-bold text-white" type="submit">Search</button>
    </form>
  </div>
</header>
