<%@ page contentType="text/html" pageEncoding="utf-8" %>
<%
  String ctx = request.getContextPath();
  String gapParam = request.getParameter("gap");
  int footerGapPx = 3;
  if (gapParam != null && gapParam.matches("\\d{1,3}")) {
    footerGapPx = Integer.parseInt(gapParam);
  }
%>
<link rel="stylesheet" href="<%= ctx %>/assets/css/oes-footer.css?v=20260412c">
<!-- oes-site-footer-v3 -->
<div style="height:<%= footerGapPx %>px;background:#fff"></div>
<footer class="oes-site-footer" id="oesSiteFooter">
  <svg class="oes-site-footer__wave oes-site-footer__wave--left" viewBox="0 0 520 140" preserveAspectRatio="none" aria-hidden="true">
    <path d="M0 90 C80 40 160 110 280 70 C380 40 450 95 520 55 L520 140 L0 140 Z" fill="url(#oesFootWaveL)"/>
    <defs><linearGradient id="oesFootWaveL" x1="0" y1="0" x2="520" y2="0"><stop stop-color="#159447" stop-opacity="0.45"/><stop offset="1" stop-color="#3dde7f" stop-opacity="0.05"/></linearGradient></defs>
  </svg>
  <svg class="oes-site-footer__wave oes-site-footer__wave--right" viewBox="0 0 380 120" preserveAspectRatio="none" aria-hidden="true">
    <path d="M0 70 C90 30 200 95 380 40 L380 120 L0 120 Z" fill="url(#oesFootWaveR)"/>
    <defs><linearGradient id="oesFootWaveR" x1="0" y1="0" x2="380" y2="0"><stop stop-color="#3dde7f" stop-opacity="0.2"/><stop offset="1" stop-color="#159447" stop-opacity="0.35"/></linearGradient></defs>
  </svg>
  <div class="oes-site-footer__glow-a" aria-hidden="true"></div>
  <div class="oes-site-footer__glow-b" aria-hidden="true"></div>
  <div class="oes-site-footer__inner">
    <div class="oes-site-footer__grid">
      <div class="oes-site-footer__col oes-site-footer__col--brand">
        <a class="oes-site-footer__brand-logo" href="<%= ctx %>/Welcome.do">
          <img class="oes-site-footer__brand-img" src="<%= ctx %>/images/oes/oes-wordmark.png" width="120" height="48" alt="OES">
        </a>
        <p class="oes-site-footer__tagline">Online Education System</p>
        <p class="oes-site-footer__desc">A complete school management solution for primary, secondary and tertiary institutions.</p>
        <div class="oes-site-footer__socials">
          <a href="#" aria-label="Facebook"><svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor"><path d="M14 8h3V5h-3c-2.8 0-5 2.2-5 5v2H6v3h3v7h3v-7h2.8l.5-3H12V10c0-.6.4-1 1-1z"/></svg></a>
          <a href="#" aria-label="Instagram"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="4" y="4" width="16" height="16" rx="4"/><circle cx="12" cy="12" r="3.5"/><circle cx="17" cy="7" r="1" fill="currentColor" stroke="none"/></svg></a>
          <a href="#" aria-label="X"><svg width="15" height="15" viewBox="0 0 24 24" fill="currentColor"><path d="M17.5 4h3.2l-7 8 8.2 10.5h-6.4l-5-6.5-5.7 6.5H1.5l7.5-8.6L1 4h6.5l4.5 5.9L17.5 4zm-1.1 16h1.8L7.1 5.9H5.2L16.4 20z"/></svg></a>
          <a href="#" aria-label="LinkedIn"><svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor"><path d="M6.5 8.5h3V20h-3V8.5zM8 5.5a1.75 1.75 0 1 1 0 3.5 1.75 1.75 0 0 1 0-3.5zM11 8.5h2.9v1.6h.04c.4-.75 1.4-1.55 2.9-1.55 3.1 0 3.7 2 3.7 4.6V20h-3v-5.2c0-1.2 0-2.8-1.7-2.8s-2 1.3-2 2.7V20h-3V8.5z"/></svg></a>
          <a href="#" aria-label="YouTube"><svg width="17" height="17" viewBox="0 0 24 24" fill="currentColor"><path d="M21.6 7.2a2.5 2.5 0 0 0-1.8-1.8C17.8 5 12 5 12 5s-5.8 0-7.8.4a2.5 2.5 0 0 0-1.8 1.8C2 9.2 2 12 2 12s0 2.8.4 4.8a2.5 2.5 0 0 0 1.8 1.8c2 .4 7.8.4 7.8.4s5.8 0 7.8-.4a2.5 2.5 0 0 0 1.8-1.8c.4-2 .4-4.8.4-4.8s0-2.8-.4-4.8zM10 15.5V8.5l6 3.5-6 3.5z"/></svg></a>
        </div>
      </div>

      <div class="oes-site-footer__col oes-site-footer__col--divider">
        <h3>Quick Links</h3>
        <span class="oes-site-footer__rule"></span>
        <ul class="oes-site-footer__links">
          <li><a href="<%= ctx %>/Welcome.do">Home</a></li>
          <li><a href="<%= ctx %>/about.do">About Us</a></li>
          <li><a href="<%= ctx %>/features.do">Features</a></li>
          <li><a href="<%= ctx %>/pricing.do">Pricing</a></li>
          <li><a href="<%= ctx %>/training.do">Training</a></li>
          <li><a href="<%= ctx %>/contact.do">Contact Us</a></li>
        </ul>
      </div>

      <div class="oes-site-footer__col oes-site-footer__col--divider">
        <h3>Our Solutions</h3>
        <span class="oes-site-footer__rule"></span>
        <ul class="oes-site-footer__links">
          <li><a href="<%= ctx %>/features.do#primary">Primary Schools</a></li>
          <li><a href="<%= ctx %>/features.do#secondary">Secondary Schools</a></li>
          <li><a href="<%= ctx %>/features.do#tertiary">Tertiary Institutions</a></li>
          <li><a href="<%= ctx %>/features.do">School Administration</a></li>
          <li><a href="<%= ctx %>/features.do">Examinations</a></li>
          <li><a href="<%= ctx %>/features.do">Student Management</a></li>
        </ul>
      </div>

      <div class="oes-site-footer__col oes-site-footer__col--divider">
        <h3>Support</h3>
        <span class="oes-site-footer__rule"></span>
        <ul class="oes-site-footer__links">
          <li><a href="<%= ctx %>/contact.do">Help Centre</a></li>
          <li><a href="<%= ctx %>/training.do">User Guides</a></li>
          <li><a href="<%= ctx %>/training.do">Video Tutorials</a></li>
          <li><a href="<%= ctx %>/contact.do">FAQs</a></li>
          <li><a href="<%= ctx %>/features.do">System Requirements</a></li>
          <li><a href="<%= ctx %>/contact.do">Report an Issue</a></li>
        </ul>
      </div>

      <div class="oes-site-footer__col oes-site-footer__col--touch">
        <h3>Get in Touch</h3>
        <span class="oes-site-footer__rule"></span>
        <ul class="oes-site-footer__links oes-site-footer__contact">
          <li>
            <span class="oes-site-footer__icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M5 4h4l2 5-2.5 1.5a11 11 0 0 0 5 5L15 13l5 2v4a2 2 0 0 1-2 2A16 16 0 0 1 3 6a2 2 0 0 1 2-2z"/></svg></span>
            <a href="tel:+2349024067811">+234 902 406 7811</a>
          </li>
          <li>
            <span class="oes-site-footer__icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="3" y="5" width="18" height="14" rx="2"/><path d="m3 7 9 6 9-6"/></svg></span>
            <span style="display:flex;flex-direction:column;gap:6px"><a href="mailto:info@hremsoft.com">info@hremsoft.com</a><a href="mailto:danielo@hremsoft.com">danielo@hremsoft.com</a></span>
          </li>
          <li>
            <span class="oes-site-footer__icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M12 21s7-4.5 7-11a7 7 0 1 0-14 0c0 6.5 7 11 7 11z"/><circle cx="12" cy="10" r="2.5"/></svg></span>
            <span>Abuja, Nigeria</span>
          </li>
        </ul>
        <div class="oes-site-footer__news">
          <h4>Stay Updated</h4>
          <p>Get the latest news and updates.</p>
          <form id="oesNewsletterForm" action="<%= ctx %>/campaign-interest" method="post" onsubmit="return oesNewsletterSubmit(event);">
            <input type="hidden" name="campaign" value="Stay Updated">
            <input type="email" name="email" placeholder="Enter your email address" required aria-label="Email for newsletter">
            <button type="submit" aria-label="Subscribe">
              <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="m22 2-11 10"/><path d="M22 2 15 22l-4-9-9-4 20-7z"/></svg>
            </button>
          </form>
          <p class="oes-site-footer__thanks" id="oesNewsletterThanks">Thanks — you're on the list.</p>
        </div>
      </div>
    </div>

    <div class="oes-site-footer__bar">
      <p style="margin:0">© 2026 OES. All rights reserved.</p>
      <nav>
        <a href="<%= ctx %>/privacy.do">Privacy Policy</a>
        <span class="sep" aria-hidden="true">|</span>
        <a href="<%= ctx %>/terms.do">Terms and Conditions</a>
        <span class="sep" aria-hidden="true">|</span>
        <a href="<%= ctx %>/privacy.do">Cookie Policy</a>
      </nav>
    </div>
  </div>
</footer>
<script>
  if (typeof window.oesNewsletterSubmit !== "function") {
    window.oesNewsletterSubmit = function (event) {
      if (event && event.preventDefault) event.preventDefault();
      var form = document.getElementById("oesNewsletterForm");
      var thanks = document.getElementById("oesNewsletterThanks");
      if (!form || !thanks) return false;
      var email = (form.email.value || "").replace(/^\s+|\s+$/g, "");
      thanks.className = "oes-site-footer__thanks";
      var body = "email=" + encodeURIComponent(email)
        + "&campaign=" + encodeURIComponent(form.campaign.value || "Stay Updated")
        + "&page=" + encodeURIComponent(location.pathname + location.search);
      var request = new XMLHttpRequest();
      request.open("POST", form.getAttribute("action"));
      request.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
      request.onload = function () {
        if (request.status !== 200) {
          thanks.textContent = "Could not save that email. Try again.";
          thanks.className = "oes-site-footer__thanks is-visible is-error";
          return;
        }
        form.email.value = "";
        thanks.textContent = request.responseText.indexOf("already") === 0
          ? "You're already on this campaign list."
          : "Thanks — you're on the list.";
        thanks.className = "oes-site-footer__thanks is-visible";
      };
      request.onerror = function () {
        thanks.textContent = "Could not save that email. Try again.";
        thanks.className = "oes-site-footer__thanks is-visible is-error";
      };
      request.send(body);
      return false;
    };
  }
</script>
