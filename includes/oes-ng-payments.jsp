<%@ page contentType="text/html" pageEncoding="utf-8" %>
<%@ page import="java.io.File,java.io.FileInputStream,java.util.Properties" %>
<%
  String oesPayCtx = request.getContextPath();
  Properties paymentProps = new Properties();
  try {
    String propsPath = application.getRealPath("/WEB-INF/oes-payment.properties");
    if (propsPath != null) {
      File propsFile = new File(propsPath);
      if (propsFile.isFile()) {
        FileInputStream in = new FileInputStream(propsFile);
        try {
          paymentProps.load(in);
        } finally {
          in.close();
        }
      }
    }
  } catch (Exception ignored) {}

  String oesPaystackPk = System.getenv("OES_PAYSTACK_PUBLIC_KEY");
  if (oesPaystackPk == null || oesPaystackPk.trim().isEmpty()) {
    oesPaystackPk = paymentProps.getProperty("paystack.public_key", "").trim();
  }
  if (oesPaystackPk.isEmpty()) {
    oesPaystackPk = paymentProps.getProperty("paystack.publicKey", "").trim();
  }

  String oesFlutterwavePk = System.getenv("OES_FLUTTERWAVE_PUBLIC_KEY");
  if (oesFlutterwavePk == null || oesFlutterwavePk.trim().isEmpty()) {
    oesFlutterwavePk = paymentProps.getProperty("flutterwave.public_key", "").trim();
  }
  if (oesFlutterwavePk.isEmpty()) {
    oesFlutterwavePk = "FLWPUBK_2103d280262a76770d67c1404849ab59-X";
  }

  boolean oesPaystackConfigured = oesPaystackPk.startsWith("pk_test_") || oesPaystackPk.startsWith("pk_live_");
%>
<script src="https://js.paystack.co/v1/inline.js"></script>
<script src="https://checkout.flutterwave.com/v3.js"></script>
<script>
  window.oesNgPayments = {
    ctx: "<%= oesPayCtx %>",
    paystackKey: "<%= oesPaystackPk.replace("\\", "\\\\").replace("\"", "\\\"") %>",
    paystackConfigured: <%= oesPaystackConfigured ? "true" : "false" %>,
    flutterwaveKey: "<%= oesFlutterwavePk.replace("\\", "\\\\").replace("\"", "\\\"") %>",
    logoUrl: location.origin + "<%= oesPayCtx %>/images/logo.png"
  };

  function oesGatewayLabel(id) {
    if (id === "flutterwave") return "Flutterwave";
    if (id === "monnify") return "Monnify";
    return "Paystack";
  }

  function oesPayMethodLabel(method, gateway) {
    if (method === "bank") return "Bank Transfer";
    if (method === "ussd") return "USSD";
    if (method === "wallet") return "OES Wallet";
    return "Card Payment";
  }

  function oesResolvePayerEmail(email) {
    var value = (email || "").replace(/^\s+|\s+$/g, "");
    if (/^[^@]+@[^@]+\.[^@]+$/.test(value) && !/@oes\.local$/i.test(value)) return value;
    var suggested = value.replace(/@oes\.local$/i, "@gmail.com");
    if (!/^[^@]+@[^@]+\.[^@]+$/.test(suggested)) suggested = "";
    var entered = window.prompt(
      "Paystack requires a real email address for checkout and receipts.\nEnter your email:",
      suggested || ""
    );
    if (!entered) return "";
    entered = entered.replace(/^\s+|\s+$/g, "");
    if (!/^[^@]+@[^@]+\.[^@]+$/.test(entered) || /@oes\.local$/i.test(entered)) {
      alert("Enter a valid email (not @oes.local).");
      return "";
    }
    return entered;
  }

  function oesPaystackChannels(method) {
    if (method === "bank") return ["bank_transfer"];
    if (method === "ussd") return ["ussd"];
    return ["card"];
  }

  function oesFlutterwaveOptions(method) {
    if (method === "bank") return "banktransfer,ussd";
    if (method === "ussd") return "ussd";
    return "card,banktransfer,ussd,mobilemoneyng";
  }

  function oesPostPaymentSave(payload, done) {
    var p = payload;
    var body =
      "signup=paytoken&plan=" + encodeURIComponent(p.plan) +
      "&months=" + encodeURIComponent(String(p.months)) +
      "&reference=" + encodeURIComponent(p.reference) +
      "&email=" + encodeURIComponent(p.email) +
      "&module=" + encodeURIComponent(p.module || "") +
      "&school=" + encodeURIComponent(p.school || "") +
      "&gateway=" + encodeURIComponent(p.gateway || "paystack") +
      "&amount=" + encodeURIComponent(p.amountLabel || "") +
      "&method=" + encodeURIComponent(p.method || "") +
      "&role=" + encodeURIComponent(p.role || "") +
      "&firstName=" + encodeURIComponent(p.firstName || "") +
      "&lastName=" + encodeURIComponent(p.lastName || "");
    if (p.username) body += "&username=" + encodeURIComponent(p.username);
    if (p.password) body += "&password=" + encodeURIComponent(p.password);
    var request = new XMLHttpRequest();
    request.open("POST", oesNgPayments.ctx + "/frameworklogin11a.do");
    request.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
    request.onload = function () {
      if (request.status !== 200) {
        done(new Error("save_failed"), null, pin);
        return;
      }
      var parts = (request.responseText || "").split("\t");
      if (parts[0] !== "ok" || !parts[1]) {
        done(new Error("save_failed"), null, "");
        return;
      }
      done(null, {
        pin: parts[1],
        expiresMs: parts.length > 2 ? parseInt(parts[2], 10) : 0,
        emailSent: parts.length > 3 && parts[3] === "1",
        role: parts[4] || "",
        home: parts[5] || "",
        status: parts[6] || "Activated",
        amount: parts[7] || "",
        method: parts[8] || "",
        when: parts[9] || ""
      }, parts[1]);
    };
    request.onerror = function () { done(new Error("network"), null, ""); };
    request.send(body);
  }

  function oesStartNgPayment(spec) {
    var gateway = spec.gateway || "paystack";
    var amount = spec.amount;
    var email = oesResolvePayerEmail(spec.email);
    var method = spec.payMethod || "card";
    var onPaid = spec.onPaid;
    if (!email || amount <= 0) {
      alert("Enter a valid email and amount before paying.");
      return;
    }
    spec.email = email;
    if (gateway === "monnify") {
      alert("Monnify checkout is not configured on this server yet. Choose Paystack or Flutterwave, or contact OES support.");
      return;
    }
    if (gateway === "flutterwave") {
      if (typeof FlutterwaveCheckout === "undefined") {
        alert("Flutterwave could not load. Check your connection and try again.");
        return;
      }
      var txRef = "OES-FLW-" + Date.now() + "-" + Math.random().toString(36).slice(2, 9);
      FlutterwaveCheckout({
        public_key: oesNgPayments.flutterwaveKey,
        tx_ref: txRef,
        amount: amount,
        currency: "NGN",
        payment_options: oesFlutterwaveOptions(method),
        customer: {
          email: email,
          name: spec.customerName || "OES Customer",
          phone_number: spec.phone || ""
        },
        customizations: {
          title: "Online Education System",
          description: spec.description || "OES subscription payment",
          logo: oesNgPayments.logoUrl
        },
        meta: spec.meta || {},
        callback: function (response) {
          if (response.status === "successful") {
            var ref = "FLW_" + (response.transaction_id || response.tx_ref || txRef);
            if (onPaid) onPaid(ref, gateway);
          }
        },
        onclose: function () {}
      });
      return;
    }
    if (!oesNgPayments.paystackConfigured) {
      alert(
        "Paystack is not configured.\n\n" +
        "Add your public key to WEB-INF/oes-payment.properties:\n" +
        "  paystack.public_key=pk_test_…\n\n" +
        "Use a pk_test_ key from Paystack when testing on localhost."
      );
      return;
    }
    if (typeof PaystackPop === "undefined") {
      alert("Paystack could not load. Check your internet connection or firewall, then refresh the page.");
      return;
    }
    var kobo = Math.round(amount * 100);
    if (kobo < 100) {
      alert("Amount is below Paystack minimum (₦1).");
      return;
    }
    var handler = PaystackPop.setup({
      key: oesNgPayments.paystackKey,
      email: email,
      amount: kobo,
      currency: "NGN",
      channels: oesPaystackChannels(method),
      metadata: {
        custom_fields: [
          { display_name: "Plan", variable_name: "plan", value: spec.planLabel || spec.plan || "OES" }
        ]
      },
      callback: function (response) {
        if (!response || !response.reference) {
          alert("Paystack did not return a payment reference. If money was debited, contact support with your receipt.");
          return;
        }
        if (onPaid) onPaid(response.reference, "paystack");
      },
      onClose: function () {}
    });
    try {
      if (handler.openIframe) handler.openIframe();
      else if (handler.open) handler.open();
      else alert("Paystack checkout could not open. Update your browser or try Flutterwave.");
    } catch (err) {
      alert("Paystack checkout failed to open: " + (err.message || err));
    }
  }
</script>
