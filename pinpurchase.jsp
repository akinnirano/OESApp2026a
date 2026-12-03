<%@ page contentType="text/html" pageEncoding="utf-8" %>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Pay | Online Education System</title>
  <jsp:include page="includes/oes-tailwind.jsp"/>
  <jsp:include page="includes/oes-ng-payments.jsp"/>
</head>
<body class="m-0 flex min-h-screen flex-col bg-[#f4f7fb] font-sans text-oes-ink antialiased">
  <jsp:include page="includes/oes-header.jsp"><jsp:param name="page" value="pricing"/></jsp:include>
  <main class="mx-auto flex-1 w-[min(980px,calc(100%-32px))] py-10">
    <%
      com.hremsoft.oes.Users buyer = session == null ? null : (com.hremsoft.oes.Users) session.getAttribute("pk");
      if (buyer != null && buyer.getUsername() != null) {
        String buyerName = buyer.getFullName() == null || buyer.getFullName().length() == 0 ? ((buyer.getFirstName() == null ? "" : buyer.getFirstName()) + " " + (buyer.getLastName() == null ? "" : buyer.getLastName())).trim() : buyer.getFullName();
        String buyerRole = buyer.getRoleUserFk() == null || buyer.getRoleUserFk().getName() == null ? "Account" : buyer.getRoleUserFk().getName();
        request.setAttribute("profileName", buyerName);
        request.setAttribute("profileUser", buyer.getUsername());
        request.setAttribute("profileRole", buyerRole);
        request.setAttribute("profileEmail", buyer.getEmail() == null ? "" : buyer.getEmail());
        request.setAttribute("profileSchool", buyer.getParentName() == null ? "" : buyer.getParentName());
        request.setAttribute("profileExtraLabel", "");
        request.setAttribute("profileExtra", "");
    %>
    <jsp:include page="/includes/oes-own-profile.jsp"/>
    <% } %>
    <p class="m-0 text-sm font-bold text-oes-green">Pay in Nigeria (NGN)</p>
    <h1 class="mb-2 mt-1 text-3xl font-extrabold tracking-tight">Choose a plan and pay in naira</h1>
    <p class="m-0 max-w-2xl text-[#52667b]">Use Paystack or Flutterwave for cards, bank transfer, USSD, and mobile money. Your login PIN is emailed after payment.</p>

    <div class="mt-4 inline-flex flex-wrap gap-1 rounded-full border border-[#e6eef5] bg-white p-1 text-sm font-bold">
      <button type="button" id="pubGatewayPaystack" class="pub-gateway rounded-full bg-oes-green px-4 py-2 text-white" data-gateway="paystack">Paystack</button>
      <button type="button" id="pubGatewayFlutterwave" class="pub-gateway rounded-full px-4 py-2 text-[#6b7f93]" data-gateway="flutterwave">Flutterwave</button>
    </div>

    <form id="payer" class="mt-6 grid gap-3 rounded-[24px] border border-[#edf2f7] bg-white p-5 shadow-sm sm:grid-cols-2">
      <label class="text-sm font-semibold">First name<input id="firstName" class="mt-1 h-11 w-full rounded-xl border border-[#e6eef5] px-3" required></label>
      <label class="text-sm font-semibold">Last name<input id="lastName" class="mt-1 h-11 w-full rounded-xl border border-[#e6eef5] px-3" required></label>
      <label class="text-sm font-semibold">Email<input id="email" class="mt-1 h-11 w-full rounded-xl border border-[#e6eef5] px-3" type="email" required></label>
      <label class="text-sm font-semibold">Phone<input id="phone" class="mt-1 h-11 w-full rounded-xl border border-[#e6eef5] px-3" placeholder="+234" required></label>
      <label class="text-sm font-semibold">Role
        <select id="buyerRole" class="mt-1 h-11 w-full rounded-xl border border-[#e6eef5] px-3">
          <option value="student">Student</option>
          <option value="parent">Parent</option>
          <option value="teacher">Teacher</option>
          <option value="administrator">Administrator</option>
        </select>
      </label>
      <label class="text-sm font-semibold">Username<input id="username" class="mt-1 h-11 w-full rounded-xl border border-[#e6eef5] px-3" required></label>
      <label class="text-sm font-semibold">Password<input id="password" class="mt-1 h-11 w-full rounded-xl border border-[#e6eef5] px-3" type="password" required></label>
    </form>

    <div class="mt-4 grid gap-4 md:grid-cols-2">
      <article class="rounded-[24px] border border-[#edf2f7] bg-white p-5 shadow-sm">
        <h2 class="m-0 text-lg font-extrabold">Family</h2>
        <p class="mt-1 text-sm text-[#52667b]">Choose 1 month, 2 months, 6 months, or 1 year. The token is saved on this username.</p>
        <div class="mt-3 grid grid-cols-2 gap-2 sm:grid-cols-3">
          <button class="h-11 rounded-xl border border-[#e6eef5] text-sm font-bold" type="button" data-pay="3000" data-months="1" data-plan="family">1 month · ₦3,000</button>
          <button class="h-11 rounded-xl border border-[#e6eef5] text-sm font-bold" type="button" data-pay="9000" data-months="3" data-plan="family">3 months · ₦9,000</button>
          <button class="h-11 rounded-xl border border-[#e6eef5] text-sm font-bold" type="button" data-pay="15000" data-months="6" data-plan="family">6 months · ₦15,000</button>
          <button class="h-11 rounded-xl border border-[#e6eef5] text-sm font-bold" type="button" data-pay="6000" data-months="2" data-plan="family">2 months · ₦6,000</button>
          <button class="h-11 rounded-xl bg-oes-green text-sm font-bold text-white sm:col-span-2" type="button" data-pay="30000" data-months="12" data-plan="family">1 year · ₦30,000</button>
        </div>
      </article>
      <article class="rounded-[24px] border-2 border-[#8fd9aa] bg-white p-5 shadow-sm">
        <h2 class="m-0 text-lg font-extrabold">School</h2>
        <p class="mb-0 mt-2 text-3xl font-extrabold">₦500,000 <span class="text-sm font-semibold text-[#607489]">/ 1 year</span></p>
        <p class="mt-2 text-sm text-[#52667b]">A school token is always for one year and is checked the next time this account signs in.</p>
        <button class="mt-4 h-11 w-full rounded-xl bg-oes-green text-sm font-bold text-white" type="button" data-pay="500000" data-months="12" data-plan="school">Pay ₦500,000</button>
      </article>
    </div>

  </main>
  <jsp:include page="includes/oes-footer.jsp"/>
  <jsp:include page="includes/oes-paysuccess.jsp"/>
  <script>
    var pubGateway = "paystack";
    function value(id) { return document.getElementById(id).value.replace(/^\s+|\s+$/g, ""); }
    function periodLabel(months) {
      months = parseInt(months, 10);
      if (months === 12) return "1 Year";
      if (months === 1) return "1 Month";
      return months + " Months";
    }
    function paintPubGateway() {
      var pills = document.querySelectorAll(".pub-gateway");
      for (var i = 0; i < pills.length; i++) {
        var on = pills[i].getAttribute("data-gateway") === pubGateway;
        pills[i].className = "pub-gateway rounded-full px-4 py-2 " + (on ? "bg-oes-green text-white" : "text-[#6b7f93]");
      }
    }
    document.getElementById("pubGatewayPaystack").addEventListener("click", function () { pubGateway = "paystack"; paintPubGateway(); });
    document.getElementById("pubGatewayFlutterwave").addEventListener("click", function () { pubGateway = "flutterwave"; paintPubGateway(); });
    function pay(amountNaira, plan, months) {
      var email = value("email");
      var first = value("firstName");
      var last = value("lastName");
      var phone = value("phone");
      var username = value("username");
      var password = document.getElementById("password").value;
      if (!first || !last || !phone || !username || !password || !/^[^@]+@[^@]+\.[^@]+$/.test(email)) {
        alert("Enter your name, email, phone, username, and password before paying.");
        return;
      }
      var moduleName = plan === "school" ? "Lecture Management" : "Family Access";
      var schoolLabel = first + " " + last;
      var role = document.getElementById("buyerRole").value;
      if (plan === "school" && role === "student") role = "administrator";
      document.getElementById("buyerRole").value = role;
      oesStartNgPayment({
        gateway: pubGateway,
        payMethod: "card",
        amount: amountNaira,
        email: email,
        phone: phone,
        plan: plan,
        planLabel: moduleName,
        customerName: schoolLabel,
        description: moduleName + " · " + periodLabel(months),
        onPaid: function (reference, gateway) {
          oesPostPaymentSave({
            plan: plan,
            months: months,
            reference: reference,
            email: email,
            module: moduleName,
            school: schoolLabel,
            gateway: gateway,
            username: username,
            password: password,
            firstName: first,
            lastName: last,
            role: role,
            amountLabel: "₦" + Number(amountNaira).toLocaleString(),
            method: "Online payment · " + oesGatewayLabel(gateway)
          }, function (err, saved, pin) {
            if (err || !pin) { alert("Payment was received, but PinAdmin could not activate this account. Sign in and try again."); return; }
            showOesPaymentSuccess({
              school: schoolLabel,
              module: moduleName,
              period: periodLabel(months),
              amount: (saved && saved.amount) || ("₦" + Number(amountNaira).toLocaleString()),
              method: (saved && saved.method) || ("Online payment · " + oesGatewayLabel(gateway)),
              reference: reference,
              when: (saved && saved.when) || oesPayStamp(new Date()),
              pin: pin,
              role: saved && saved.role,
              status: saved && saved.status,
              home: saved && saved.home,
              email: email,
              emailSent: saved && saved.emailSent,
              expiresMs: saved ? saved.expiresMs : 0,
              validUntil: saved && saved.expiresMs ? oesPayStamp(new Date(saved.expiresMs)) : ""
            });
          });
        }
      });
    }
    var buttons = document.querySelectorAll("[data-pay]");
    for (var i = 0; i < buttons.length; i++) {
      buttons[i].addEventListener("click", function () {
        pay(parseInt(this.getAttribute("data-pay"), 10), this.getAttribute("data-plan"), this.getAttribute("data-months"));
      });
    }
    paintPubGateway();
  </script>
</body>
</html>
