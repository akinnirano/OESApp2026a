<%@ page contentType="text/html" pageEncoding="utf-8" %>
<% String ctx = request.getContextPath(); %>
<div id="paySuccess" class="fixed inset-0 z-[80] hidden overflow-auto bg-[#f4fbf7] px-4 py-6 text-[#17324d]">
  <div class="pointer-events-none absolute -left-16 top-0 h-56 w-56 rounded-full bg-[#d9f5e4]"></div>
  <div class="pointer-events-none absolute right-0 top-24 h-40 w-40 rounded-full bg-[#e7f8ee]"></div>
  <div class="relative mx-auto w-[min(1080px,100%)]">
    <div class="flex items-start justify-between gap-4">
      <div class="flex items-center gap-3">
        <img class="h-16 w-16 object-contain" src="<%= ctx %>/images/logo.png" alt="OES">
        <div>
          <strong class="block text-lg font-extrabold leading-none">OES</strong>
          <span id="successBrand" class="text-sm text-[#5e7084]">Example School</span>
        </div>
      </div>
      <p class="m-0 flex items-center gap-2 text-sm font-bold text-[#159447]">
        <span class="grid h-5 w-5 place-items-center rounded-full bg-[#159447] text-[11px] text-white">✓</span>
        Payment Successful
      </p>
    </div>

    <div class="mt-4 grid items-start gap-4 xl:grid-cols-[minmax(0,1.35fr)_380px]">
      <div>
        <div class="relative px-2 pb-2 pt-6 text-center">
          <span class="absolute left-[18%] top-8 h-2 w-3 rotate-12 bg-[#159447]"></span>
          <span class="absolute left-[28%] top-2 h-2 w-2 rotate-45 bg-[#3b82f6]"></span>
          <span class="absolute left-[38%] top-6 h-2 w-3 -rotate-12 bg-[#f5b942]"></span>
          <span class="absolute right-[30%] top-1 h-2 w-2 rotate-12 bg-[#22c55e]"></span>
          <span class="absolute right-[22%] top-8 h-2 w-3 -rotate-45 bg-[#f59e0b]"></span>
          <span class="absolute right-[16%] top-3 h-2 w-2 bg-[#60a5fa]"></span>
          <span class="mx-auto grid h-20 w-20 place-items-center rounded-full bg-gradient-to-b from-[#3dde7f] to-[#0d7a38] text-4xl text-white shadow-[0_12px_30px_rgba(13,122,56,0.28)]">✓</span>
          <h1 class="mb-2 mt-4 text-3xl font-extrabold tracking-tight">Payment Successful!</h1>
          <p id="successLead" class="mx-auto m-0 max-w-md text-sm text-[#5e7084]">Your payment has been confirmed and your login PIN has been generated. Use the PIN below to access the Lecture Management module.</p>
        </div>

        <article class="mt-4 rounded-2xl border border-[#d7f0e1] bg-[#f7fdf9] p-4">
          <div class="flex items-start gap-3">
            <span class="grid h-10 w-10 shrink-0 place-items-center rounded-xl bg-[#e8f8ee] text-[#159447]">
              <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><circle cx="8" cy="15" r="3"/><path d="M10.5 13.5 20 4l-2 5 2 1-7 6"/></svg>
            </span>
            <div>
              <h2 class="m-0 text-base font-extrabold">Your Login PIN</h2>
              <p class="m-0 text-sm text-[#5e7084]">Use this 6-digit PIN to log in to the Lecture Management module.</p>
            </div>
          </div>
          <div class="mt-4 flex flex-wrap items-center gap-3">
            <div id="pinDigits" class="flex gap-2">
              <span class="grid h-14 w-11 place-items-center rounded-xl border border-[#d7eee0] bg-white text-2xl font-extrabold text-[#0d7a38]">7</span>
              <span class="grid h-14 w-11 place-items-center rounded-xl border border-[#d7eee0] bg-white text-2xl font-extrabold text-[#0d7a38]">8</span>
              <span class="grid h-14 w-11 place-items-center rounded-xl border border-[#d7eee0] bg-white text-2xl font-extrabold text-[#0d7a38]">4</span>
              <span class="grid h-14 w-11 place-items-center rounded-xl border border-[#d7eee0] bg-white text-2xl font-extrabold text-[#0d7a38]">2</span>
              <span class="grid h-14 w-11 place-items-center rounded-xl border border-[#d7eee0] bg-white text-2xl font-extrabold text-[#0d7a38]">9</span>
              <span class="grid h-14 w-11 place-items-center rounded-xl border border-[#d7eee0] bg-white text-2xl font-extrabold text-[#0d7a38]">1</span>
            </div>
            <button id="successCopy" class="inline-flex h-11 items-center gap-2 rounded-xl border border-[#d7eee0] bg-white px-3 text-sm font-bold text-[#17324d]" type="button">
              <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="8" y="8" width="12" height="12" rx="2"/><path d="M4 16V4h12"/></svg>
              <span id="successCopyLabel">Copy PIN</span>
            </button>
          </div>
          <p id="successEmailNote" class="mt-4 flex gap-2 rounded-xl bg-[#eef5ff] px-3 py-3 text-sm text-[#2457b2]">
            <span class="grid h-5 w-5 shrink-0 place-items-center rounded-full bg-[#2457b2] text-[11px] text-white">i</span>
            <span id="successEmailNoteText"><b>This PIN has also been sent to your registered email address.</b><br>Keep it safe and do not share it with unauthorized persons.</span>
          </p>
        </article>

        <div class="mt-4 grid gap-3 sm:grid-cols-2">
          <button id="successDownload" class="inline-flex h-12 items-center justify-center gap-2 rounded-xl border border-[#d9e3ec] bg-white text-sm font-bold" type="button">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M12 4v10"/><path d="m8 10 4 4 4-4"/><path d="M5 19h14"/></svg>
            Download Receipt
          </button>
          <a id="successContinue" class="inline-flex h-12 items-center justify-center gap-2 rounded-xl bg-[#0d7a38] text-sm font-bold text-white" href="<%= ctx %>/view.do">Go to Login Page →</a>
        </div>
      </div>

      <aside class="rounded-2xl border border-[#e6eef5] bg-white p-4 shadow-sm">
        <div class="flex items-center justify-between">
          <h2 class="m-0 text-base font-extrabold">Payment Details</h2>
          <span class="text-sm font-bold text-[#159447]">Completed</span>
        </div>
        <div class="mt-4 grid gap-3 text-sm">
          <div class="flex items-center justify-between gap-4"><span class="text-[#6b7f93]">School Name</span><b id="successSchool" class="whitespace-nowrap text-right">Example School</b></div>
          <div class="flex items-center justify-between gap-4"><span class="text-[#6b7f93]">Role</span><b id="successRole" class="whitespace-nowrap text-right">Student</b></div>
          <div class="flex items-center justify-between gap-4"><span class="text-[#6b7f93]">Account</span><b id="successStatus" class="whitespace-nowrap text-right text-[#159447]">Activated</b></div>
          <div class="flex items-center justify-between gap-4"><span class="text-[#6b7f93]">Module Purchased</span><b id="successModule" class="whitespace-nowrap text-right">Lecture Management</b></div>
          <div class="flex items-center justify-between gap-4"><span class="text-[#6b7f93]">Billing Period</span><b id="successPeriod" class="whitespace-nowrap text-right">1 Year</b></div>
          <div class="flex items-center justify-between gap-4"><span class="text-[#6b7f93]">PIN Valid Until</span><b id="successValidUntil" class="whitespace-nowrap text-right">—</b></div>
          <div class="flex items-center justify-between gap-4"><span class="text-[#6b7f93]">Amount Paid</span><b id="successAmount" class="whitespace-nowrap text-right">₦500,000</b></div>
          <div class="flex items-center justify-between gap-4"><span class="text-[#6b7f93]">Payment Method</span><b id="successMethod" class="whitespace-nowrap text-right">Card Payment</b></div>
          <div class="flex items-center justify-between gap-4"><span class="shrink-0 text-[#6b7f93]">Payment Reference</span><b id="successReference" class="break-all text-right">PSK_9F3D2A1B7E</b></div>
          <div class="flex items-center justify-between gap-4"><span class="text-[#6b7f93]">Date &amp; Time</span><b id="successWhen" class="whitespace-nowrap text-right">15 Sep 2026, 10:24 AM</b></div>
        </div>
        <button id="successDownloadSide" class="mt-4 inline-flex h-11 w-full items-center justify-center gap-2 rounded-xl border border-[#d9e3ec] text-sm font-bold" type="button">
          <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M12 4v10"/><path d="m8 10 4 4 4-4"/><path d="M5 19h14"/></svg>
          Download Receipt
        </button>
      </aside>
    </div>

    <article class="mt-4 rounded-2xl border border-[#e6eef5] bg-white p-4 shadow-sm">
      <h2 class="m-0 text-base font-extrabold">Next Steps</h2>
      <p class="mt-1 text-sm text-[#6b7f93]">Follow these simple steps to start using your module.</p>
      <div class="mt-3 grid items-stretch gap-3 lg:grid-cols-[1fr_auto_1fr_auto_1fr]">
        <div class="rounded-xl border border-[#edf2f7] p-4">
          <span class="grid h-7 w-7 place-items-center rounded-full bg-[#159447] text-xs font-bold text-white">1</span>
          <h3 id="successStep1" class="mb-1 mt-3 text-sm font-extrabold">Go to Login Page</h3>
          <p id="successStep1Text" class="m-0 text-sm text-[#6b7f93]">Click the button above or visit the OES login page.</p>
        </div>
        <span class="hidden place-self-center text-[#94a3b8] lg:block">→</span>
        <div class="rounded-xl border border-[#edf2f7] p-4">
          <span class="grid h-7 w-7 place-items-center rounded-full bg-[#159447] text-xs font-bold text-white">2</span>
          <h3 class="mb-1 mt-3 text-sm font-extrabold">Enter Your PIN</h3>
          <p class="m-0 text-sm text-[#6b7f93]">Use the 6-digit PIN provided to log in to the Lecture Management module.</p>
        </div>
        <span class="hidden place-self-center text-[#94a3b8] lg:block">→</span>
        <div class="rounded-xl border border-[#edf2f7] p-4">
          <span class="grid h-7 w-7 place-items-center rounded-full bg-[#159447] text-xs font-bold text-white">3</span>
          <h3 class="mb-1 mt-3 text-sm font-extrabold">Start Using the Module</h3>
          <p id="successStep" class="m-0 text-sm text-[#6b7f93]">Once logged in, you can access all features of the Lecture Management module.</p>
        </div>
      </div>
    </article>
  </div>
</div>
<script>
  function oesLoginPin(reference) {
    var hash = 2166136261;
    var source = "OES|" + reference;
    var i, n, pin = "";
    for (i = 0; i < source.length; i++) hash = Math.imul(hash ^ source.charCodeAt(i), 16777619);
    n = hash >>> 0;
    for (i = 0; i < 6; i++) {
      pin += String(n % 10);
      n = (Math.imul(n, 1664525) + 1013904223) >>> 0;
    }
    return pin;
  }
  function oesPayStamp(date) {
    var months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    var h = date.getHours();
    var m = date.getMinutes();
    var ap = h >= 12 ? "PM" : "AM";
    h = h % 12;
    if (h === 0) h = 12;
    return date.getDate() + " " + months[date.getMonth()] + " " + date.getFullYear() + ", " + h + ":" + (m < 10 ? "0" : "") + m + " " + ap;
  }
  var oesReceipt = null;
  function oesDownloadReceipt() {
    if (!oesReceipt) return;
    var safe = function (value) { return String(value == null ? "" : value).replace(/[&<>"]/g, function (ch) { return {"&": "&amp;", "<": "&lt;", ">": "&gt;", "\"": "&quot;"}[ch]; }); };
    var row = function (label, value) { return "<tr><td style='padding:8px 0;color:#5e7084'>" + label + "</td><td style='padding:8px 0;text-align:right;font-weight:700'>" + safe(value) + "</td></tr>"; };
    var html = "<!DOCTYPE html><html><head><meta charset='utf-8'><title>OES receipt</title></head><body style='font-family:sans-serif;color:#17324d;padding:32px'><img src='" + location.origin + "<%= ctx %>/images/logo.png' alt='OES' width='72' height='72'><h1>Payment Successful</h1><p>Login PIN: <b style='letter-spacing:.3em'>" + oesReceipt.pin + "</b></p><table style='width:100%;max-width:460px;border-collapse:collapse'>" + row("School Name", oesReceipt.school) + row("Module Purchased", oesReceipt.module) + row("Billing Period", oesReceipt.period) + row("PIN Valid Until", oesReceipt.validUntil || oesFormatExpiry(oesReceipt.expiresMs)) + row("Amount Paid", oesReceipt.amount) + row("Payment Method", oesReceipt.method) + row("Payment Reference", oesReceipt.reference) + row("Date & Time", oesReceipt.when) + "</table></body></html>";
    var blob = new Blob([html], {type: "text/html"});
    var link = document.createElement("a");
    link.href = URL.createObjectURL(blob);
    link.download = "oes-receipt.html";
    link.click();
  }
  function oesFormatExpiry(ms) {
    if (!ms) return "—";
    return oesPayStamp(new Date(ms));
  }
  function showOesPaymentSuccess(info) {
    oesReceipt = info;
    document.getElementById("successBrand").textContent = info.school;
    document.getElementById("successSchool").textContent = info.school;
    document.getElementById("successRole").textContent = info.role || "—";
    document.getElementById("successStatus").textContent = info.status || "Activated";
    document.getElementById("successModule").textContent = info.module;
    document.getElementById("successPeriod").textContent = info.period;
    document.getElementById("successValidUntil").textContent = info.validUntil || oesFormatExpiry(info.expiresMs);
    document.getElementById("successAmount").textContent = info.amount;
    document.getElementById("successMethod").textContent = info.method;
    document.getElementById("successReference").textContent = info.reference;
    document.getElementById("successWhen").textContent = info.when;
    var note = document.getElementById("successEmailNoteText");
    if (info.emailSent === false) {
      note.innerHTML = "<b>We could not deliver email to " + (info.email || "your address") + ".</b><br>Save the PIN below — it is valid for your paid billing period only.";
    } else if (info.email) {
      note.innerHTML = "<b>This PIN has been sent to " + info.email + ".</b><br>It remains valid for the billing period you paid for. Do not share it with unauthorized persons.";
    } else {
      note.innerHTML = "<b>This PIN has also been sent to your registered email address.</b><br>Keep it safe and do not share it with unauthorized persons.";
    }
    var roleLabel = info.role ? info.role.charAt(0).toUpperCase() + info.role.slice(1) : "";
    document.getElementById("successLead").textContent = "Your payment has been confirmed, your account is activated" + (roleLabel ? " as " + roleLabel : "") + ", and your login PIN was issued by PinAdmin. Use the PIN below to access the " + info.module + " module.";
    var step1 = document.getElementById("successStep1");
    var step1Text = document.getElementById("successStep1Text");
    var continueLink = document.getElementById("successContinue");
    if (info.home) {
      if (step1) step1.textContent = "Open your dashboard";
      if (step1Text) step1Text.textContent = "Your " + (roleLabel || "account") + " dashboard is ready. The PIN stays on this receipt.";
      if (continueLink) {
        continueLink.textContent = "Open your dashboard →";
        continueLink.setAttribute("href", info.home);
      }
    }
    document.getElementById("successStep").textContent = "Once logged in, you can access all features of the " + info.module + " module.";
    var boxes = document.querySelectorAll("#pinDigits span");
    for (var i = 0; i < boxes.length; i++) boxes[i].textContent = info.pin.charAt(i) || "";
    document.getElementById("paySuccess").classList.remove("hidden");
    window.scrollTo(0, 0);
  }
  document.getElementById("successCopy").addEventListener("click", function () {
    if (!oesReceipt) return;
    var button = this;
    if (navigator.clipboard && navigator.clipboard.writeText) navigator.clipboard.writeText(oesReceipt.pin);
    document.getElementById("successCopyLabel").textContent = "Copied";
  });
  document.getElementById("successDownload").addEventListener("click", oesDownloadReceipt);
  document.getElementById("successDownloadSide").addEventListener("click", oesDownloadReceipt);
</script>
