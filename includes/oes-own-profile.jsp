<%@ page contentType="text/html" pageEncoding="utf-8" %>
<%
  String profileName = request.getAttribute("profileName") == null ? "" : String.valueOf(request.getAttribute("profileName"));
  String profileUser = request.getAttribute("profileUser") == null ? "" : String.valueOf(request.getAttribute("profileUser"));
  String profileRole = request.getAttribute("profileRole") == null ? "" : String.valueOf(request.getAttribute("profileRole"));
  String profileEmail = request.getAttribute("profileEmail") == null ? "" : String.valueOf(request.getAttribute("profileEmail"));
  String profileSchool = request.getAttribute("profileSchool") == null ? "" : String.valueOf(request.getAttribute("profileSchool"));
  String profileExtraLabel = request.getAttribute("profileExtraLabel") == null ? "" : String.valueOf(request.getAttribute("profileExtraLabel"));
  String profileExtra = request.getAttribute("profileExtra") == null ? "" : String.valueOf(request.getAttribute("profileExtra"));
%>
<article class="mb-4 rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm">
  <p class="m-0 text-xs font-bold uppercase tracking-wide text-[#159447]">Signed in</p>
  <h2 class="m-0 mt-1 text-lg font-extrabold"><%= profileName.replace("&","&amp;").replace("<","&lt;") %></h2>
  <p class="m-0 mt-1 text-sm text-[#6b7f93]">This account shows only the details it signed in with.</p>
  <div class="mt-3 grid gap-2 text-sm sm:grid-cols-2">
    <div class="flex items-center justify-between gap-3 rounded-xl bg-[#f7f9fc] px-3 py-2"><span class="text-[#6b7f93]">Username</span><b><%= profileUser.replace("&","&amp;").replace("<","&lt;") %></b></div>
    <div class="flex items-center justify-between gap-3 rounded-xl bg-[#f7f9fc] px-3 py-2"><span class="text-[#6b7f93]">Role</span><b><%= profileRole.replace("&","&amp;").replace("<","&lt;") %></b></div>
    <div class="flex items-center justify-between gap-3 rounded-xl bg-[#f7f9fc] px-3 py-2"><span class="text-[#6b7f93]">Email</span><b class="text-right"><%= profileEmail.replace("&","&amp;").replace("<","&lt;") %></b></div>
    <div class="flex items-center justify-between gap-3 rounded-xl bg-[#f7f9fc] px-3 py-2"><span class="text-[#6b7f93]">School</span><b class="text-right"><%= profileSchool.replace("&","&amp;").replace("<","&lt;") %></b></div>
    <% if (profileExtraLabel.length() > 0) { %>
    <div class="flex items-center justify-between gap-3 rounded-xl bg-[#f7f9fc] px-3 py-2 sm:col-span-2"><span class="text-[#6b7f93]"><%= profileExtraLabel.replace("&","&amp;").replace("<","&lt;") %></span><b><%= profileExtra.replace("&","&amp;").replace("<","&lt;") %></b></div>
    <% } %>
  </div>
</article>
