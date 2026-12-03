package com.hremsoft.oes.local;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.util.Date;
import java.util.LinkedHashSet;
import java.util.Properties;
import java.util.Set;
import javax.mail.Message;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Lecture agent. When a lesson is created, mail the class for that term and
 * session, and mail the school administrator. The message text is fixed here.
 */
public class LectureNoticeServlet extends HttpServlet {
  private static final int MAX_RECIPIENTS = 40;

  protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
    if (!signedIn(req)) {
      res.sendError(403);
      return;
    }
    req.setCharacterEncoding("UTF-8");
    String title = limit(clean(req.getParameter("title")), 160);
    String cls = limit(clean(req.getParameter("cls")), 40);
    String subjectName = limit(clean(req.getParameter("subject")), 80);
    String sessionYear = limit(clean(req.getParameter("session")), 20);
    String term = limit(clean(req.getParameter("term")), 40);
    String teacher = limit(clean(req.getParameter("by")), 80);
    if (title.length() == 0 || cls.length() == 0) {
      res.sendError(400);
      return;
    }
    String subject = "New lecture for " + cls + " — " + title;
    String body =
        "Hello,\r\n\r\n"
            + "A lecture has been created for your class.\r\n\r\n"
            + "Lecture: " + title + "\r\n"
            + "Subject: " + subjectName + "\r\n"
            + "Class: " + cls + "\r\n"
            + "Session: " + sessionYear + "\r\n"
            + "Term: " + term + "\r\n"
            + "Teacher: " + teacher + "\r\n\r\n"
            + "It has been added to the class curriculum. Sign in to OES to open the lecture.\r\n\r\n"
            + "— Online Education System (OES)\r\n";

    Set<String> recipients = new LinkedHashSet<String>();
    addAddress(recipients, req.getParameter("admin"));
    String students = req.getParameter("students");
    if (students != null) {
      String[] lines = students.split("\\r?\\n");
      for (int i = 0; i < lines.length && recipients.size() < MAX_RECIPIENTS; i++) {
        String line = lines[i].trim();
        int tab = line.indexOf('\t');
        addAddress(recipients, tab < 0 ? line : line.substring(0, tab));
      }
    }
    File log = new File(getServletContext().getRealPath("/WEB-INF/lecture-notices.log"));
    int sent = 0;
    for (String to : recipients) {
      if (deliver(log, to, subject, body)) sent++;
    }
    res.setContentType("text/plain;charset=UTF-8");
    res.getWriter().write("sent=" + sent);
  }

  private static boolean signedIn(HttpServletRequest req) {
    HttpSession session = req.getSession(false);
    return session != null && session.getAttribute("pk") != null;
  }

  private static void addAddress(Set<String> recipients, String raw) {
    if (recipients.size() >= MAX_RECIPIENTS || raw == null) return;
    String email = raw.trim().toLowerCase();
    if (email.matches("[^@\\s]+@[^@\\s]+\\.[^@\\s]+") && email.length() <= 120) recipients.add(email);
  }

  private static boolean deliver(File logFile, String to, String subject, String body) {
    String host = env("OES_SMTP_HOST", "");
    if (host.length() == 0) {
      appendLog(logFile, to, subject, body);
      return true;
    }
    try {
      Properties props = new Properties();
      props.put("mail.smtp.host", host);
      props.put("mail.smtp.port", env("OES_SMTP_PORT", "587"));
      props.put("mail.smtp.auth", env("OES_SMTP_AUTH", "true"));
      if ("true".equalsIgnoreCase(env("OES_SMTP_TLS", "true"))) {
        props.put("mail.smtp.starttls.enable", "true");
      }
      final String user = env("OES_SMTP_USER", "");
      final String pass = env("OES_SMTP_PASSWORD", "");
      Session mail =
          user.length() > 0
              ? Session.getInstance(
                  props,
                  new javax.mail.Authenticator() {
                    protected javax.mail.PasswordAuthentication getPasswordAuthentication() {
                      return new javax.mail.PasswordAuthentication(user, pass);
                    }
                  })
              : Session.getInstance(props);
      MimeMessage message = new MimeMessage(mail);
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

  private static void appendLog(File logFile, String to, String subject, String body) {
    if (logFile == null) return;
    File parent = logFile.getParentFile();
    if (parent != null) parent.mkdirs();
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

  private static String clean(String value) {
    return value == null ? "" : value.replace('\r', ' ').replace('\n', ' ').trim();
  }

  private static String limit(String value, int max) {
    return value.length() <= max ? value : value.substring(0, max);
  }

  private static String env(String key, String fallback) {
    String value = System.getenv(key);
    if (value != null && value.trim().length() > 0) return value.trim();
    value = System.getProperty(key);
    if (value != null && value.trim().length() > 0) return value.trim();
    return fallback;
  }
}
