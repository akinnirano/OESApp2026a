<%@ page contentType="text/html" pageEncoding="utf-8" %>
<section id="myPinCard" class="mb-4 hidden rounded-2xl border border-[#d7f0e1] bg-white p-4 shadow-sm"></section>
<script>
  (function () {
    var card = document.getElementById("myPinCard");
    if (!card) return;
    function text(value) {
      return String(value || "").replace(/[&<>"]/g, function (ch) {
        return { "&": "&amp;", "<": "&lt;", ">": "&gt;", "\"": "&quot;" }[ch];
      });
    }
    function cell(label, value) {
      return "<div class='flex items-center justify-between gap-3 text-sm'><span class='text-[#6b7f93]'>" + label + "</span><b class='text-right'>" + text(value) + "</b></div>";
    }
    var request = new XMLHttpRequest();
    request.open("GET", "<%= request.getContextPath() %>/frameworklogin11a.do?signup=mypin");
    request.onload = function () {
      if (request.status !== 200 || !request.responseText) return;
      var p = request.responseText.replace(/\n$/, "").split("\t");
      if (p.length < 14 || !p[1]) return;
      var digits = "";
      for (var i = 0; i < p[1].length; i++) digits += "<span class='grid h-12 w-10 place-items-center rounded-xl bg-[#f3fbf6] text-xl font-extrabold text-[#0d7a38]'>" + p[1].charAt(i) + "</span>";
      card.className = "mb-4 rounded-2xl border border-[#d7f0e1] bg-white p-4 shadow-sm";
      card.innerHTML =
        "<div class='flex flex-wrap items-start justify-between gap-4'>" +
          "<div><p class='m-0 text-xs font-bold uppercase tracking-wide text-[#159447]'>Activated</p><h2 class='m-0 mt-1 text-lg font-extrabold'>Your login PIN</h2><p class='m-0 mt-1 text-sm text-[#6b7f93]'>Issued by PinAdmin for the " + p[6] + " module.</p><div class='mt-3 flex gap-2'>" + digits + "</div></div>" +
          "<div class='grid min-w-[240px] flex-1 gap-2'>" +
            cell("School", p[5]) + cell("Role", p[3]) + cell("Module", p[6]) + cell("Billing period", p[7]) +
            cell("Amount paid", p[8]) + cell("Payment method", p[9]) + cell("Reference", p[10]) + cell("Valid until", p[13]) +
          "</div></div>";
    };
    request.send();
  })();
</script>
