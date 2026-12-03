package com.hremsoft.oes.local;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.Properties;
import javax.mail.Message;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

/** Sends the post-payment login PIN to the payer's email for the paid subscription period. */
public final class OesPaymentPinEmail {
  private OesPaymentPinEmail() {}

  public static boolean send(
      File logFile,
      String to,
      String pin,
      int months,
      long expiresMillis,
      String reference,
      String plan,
      String moduleLabel,
      String schoolName) {
    if (to == null || to.length() == 0 || !to.contains("@")) return false;
    String period = billingPeriodLabel(months);
    String validUntil = formatExpiry(expiresMillis);
    String module = moduleLabel == null || moduleLabel.length() == 0 ? "OES module access" : moduleLabel;
    String school = schoolName == null || schoolName.length() == 0 ? "Your school" : schoolName;
    String subject = "Your OES login PIN — valid for " + period;
    String body =
        "Hello,\r\n\r\n"
            + "Your OES payment was successful.\r\n\r\n"
            + "School / account: "
            + school
            + "\r\n"
            + "Module: "
            + module
            + "\r\n"
            + "Billing period paid: "
            + period
            + "\r\n"
            + "PIN valid until: "
            + validUntil
            + "\r\n"
            + "Payment reference: "
            + reference
            + "\r\n\r\n"
            + "Your 6-digit login PIN:\r\n\r\n"
            + pin
            + "\r\n\r\n"
            + "Use this PIN on the OES login page for the duration above. "
            + "Do not share it with unauthorized persons.\r\n\r\n"
            + "— Online Education System (OES)\r\n";

    String host = env("OES_SMTP_HOST", "");
    if (host.length() == 0) {
      appendLog(logFile, to, subject, body);
      return true;
    }
    try {
      Properties props = new Properties();
      props.put("mail.smtp.host", host);
      String port = env("OES_SMTP_PORT", "587");
      props.put("mail.smtp.port", port);
      props.put("mail.smtp.auth", env("OES_SMTP_AUTH", "true"));
      if ("true".equalsIgnoreCase(env("OES_SMTP_TLS", "true"))) {
        props.put("mail.smtp.starttls.enable", "true");
      }
      String user = env("OES_SMTP_USER", "");
      String pass = env("OES_SMTP_PASSWORD", "");
      Session session =
          user.length() > 0
              ? Session.getInstance(
                  props,
                  new javax.mail.Authenticator() {
                    protected javax.mail.PasswordAuthentication getPasswordAuthentication() {
                      return new javax.mail.PasswordAuthentication(user, pass);
                    }
                  })
              : Session.getInstance(props);
      MimeMessage message = new MimeMessage(session);
      message.setFrom(new InternetAddress(env("OES_SMTP_FROM", "noreply@oes.local")));
      message.addRecipient(Message.RecipientType.TO, new InternetAddress(to));
      message.setSubject(subject, "UTF-8");
      message.setText(body, "UTF-8");
      Transport.send(message);
      return true;
    } catch (Exception failed) {
      appendLog(logFile, to, subject, body + "\r\n[SMTP failed: " + failed.getMessage() + "]\r\n");
      return false;
    }
  }

  static String billingPeriodLabel(int months) {
    if (months == 12) return "1 year";
    if (months == 1) return "1 month";
    return months + " months";
  }

  static String formatExpiry(long expiresMillis) {
    return new SimpleDateFormat("d MMM yyyy, h:mm a", Locale.ENGLISH).format(new Date(expiresMillis));
  }

  private static void appendLog(File logFile, String to, String subject, String body) {
    if (logFile == null) return;
    logFile.getParentFile().mkdirs();
    BufferedWriter writer = null;
    try {
      writer = new BufferedWriter(new FileWriter(logFile, true));
      writer.write("----- " + new Date() + " -----\r\n");
      writer.write("To: " + to + "\r\n");
      writer.write("Subject: " + subject + "\r\n\r\n");
      writer.write(body);
      writer.write("\r\n");
    } catch (IOException ignored) {
    } finally {
      if (writer != null) {
        try {
          writer.close();
        } catch (IOException ignored) {
        }
      }
    }
  }

  private static String env(String key, String fallback) {
    String value = System.getenv(key);
    if (value != null && value.trim().length() > 0) return value.trim();
    value = System.getProperty(key);
    if (value != null && value.trim().length() > 0) return value.trim();
    return fallback;
  }
}
