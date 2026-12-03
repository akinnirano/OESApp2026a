<%@ page contentType="text/html" pageEncoding="utf-8" %>
<%@ page import="com.hremsoft.oes.Users,com.hremsoft.oes.local.CampaignInterestServlet,java.io.File,java.util.List" %>
<%
  String ctx = request.getContextPath();
  Users userP = (Users) session.getAttribute("pk");
  boolean superAdmin = "1".equals(String.valueOf(session.getAttribute("oesSuper")));
  boolean localAdmin = "1".equals(String.valueOf(session.getAttribute("oesLocalAdmin")));
  if (userP == null || (!superAdmin && !localAdmin)) {
    response.sendRedirect(ctx + "/view.do");
    return;
  }
  String path = application.getRealPath("/WEB-INF/campaign-interest.tsv");
  List rows = path == null ? java.util.Collections.emptyList() : CampaignInterestServlet.read(new File(path));
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Campaign interest | Online Education System</title>
  <jsp:include page="../includes/oes-tailwind.jsp"/>
</head>
<body class="m-0 bg-[#f4f7fb] font-sans text-[#17324d] antialiased">
  <div class="min-h-screen lg:grid lg:grid-cols-[248px_1fr]">
    <aside id="side" class="sticky top-0 hidden h-screen flex-col overflow-y-auto bg-[#0c3b2c] px-3 py-4 text-white lg:flex">
      <%
        String campaignSchool = userP.getParentName() == null || userP.getParentName().length() == 0 ? "Greenfield International School" : userP.getParentName();
        request.setAttribute("oesNavPage", "campaigns");
        request.setAttribute("oesNavActive", "campaigns");
        request.setAttribute("oesShowPay", "0");
        request.setAttribute("oesStudentUser", "0");
        request.setAttribute("oesSchool", campaignSchool);
      %>
      <jsp:include page="../includes/oes-admin-nav.jsp"/>
    </aside>
    <div class="min-w-0">
      <header class="sticky top-0 z-20 flex items-center gap-3 border-b border-[#e6eef5] bg-white px-4 py-3 lg:px-6">
        <button class="grid h-10 w-10 place-items-center rounded-xl bg-[#f3f6f9] lg:hidden" type="button" aria-label="Open menu" onclick="document.getElementById('side').classList.toggle('hidden');document.getElementById('side').classList.toggle('flex')">☰</button>
        <h1 class="m-0 text-lg font-extrabold">Campaigns</h1>
        <a class="ml-auto inline-flex h-10 items-center rounded-xl bg-[#159447] px-4 text-sm font-bold text-white" href="<%= ctx %>/campaign-interest?format=csv">Download CSV</a>
      </header>
  <main class="mx-auto w-[min(1100px,calc(100%-32px))] py-8">
    <div class="mb-5 flex flex-wrap items-end justify-between gap-3">
      <div>
        <p class="m-0 text-sm font-bold text-[#159447]">Campaigns</p>
        <h1 class="mb-1 mt-1 text-3xl font-extrabold tracking-tight">Interested customers</h1>
        <p class="m-0 max-w-2xl text-[#52667b]">Emails from Stay Updated, kept by campaign so you can export a list.</p>
      </div>
    </div>
    <div class="overflow-hidden rounded-[24px] border border-[#edf2f7] bg-white shadow-sm">
      <% if (rows.isEmpty()) { %>
      <p class="m-0 px-5 py-8 text-[#52667b]">No interested customers yet. Addresses entered in Stay Updated will show up here.</p>
      <% } else { %>
      <div class="overflow-x-auto">
        <table class="w-full min-w-[720px] border-collapse text-left text-sm">
          <thead class="bg-[#f7fafc] text-xs uppercase tracking-wide text-[#607489]">
            <tr>
              <th class="px-4 py-3 font-bold">Email</th>
              <th class="px-4 py-3 font-bold">Campaign</th>
              <th class="px-4 py-3 font-bold">First seen</th>
              <th class="px-4 py-3 font-bold">Last seen</th>
              <th class="px-4 py-3 font-bold">Signups</th>
              <th class="px-4 py-3 font-bold">Page</th>
            </tr>
          </thead>
          <tbody>
            <%
              for (int i = 0; i < rows.size(); i++) {
                String[] row = (String[]) rows.get(i);
            %>
            <tr class="border-t border-[#edf2f7]">
              <td class="px-4 py-3 font-semibold"><%= cell(row, 0) %></td>
              <td class="px-4 py-3"><%= cell(row, 1) %></td>
              <td class="px-4 py-3"><%= cell(row, 2) %></td>
              <td class="px-4 py-3"><%= cell(row, 3) %></td>
              <td class="px-4 py-3"><%= cell(row, 4) %></td>
              <td class="px-4 py-3 text-[#52667b]"><%= cell(row, 5) %></td>
            </tr>
            <% } %>
          </tbody>
        </table>
      </div>
      <% } %>
    </div>
  </main>
    </div>
  </div>
</body>
</html>
<%!
  private String cell(String[] row, int index) {
    String value = row != null && index < row.length && row[index] != null ? row[index] : "";
    return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;");
  }
%>
