package com.hremsoft.oes.local;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.io.IOException;
import java.io.OutputStreamWriter;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Saves Stay Updated signups so campaigns can be built from interested customers.
 * Rows live in WEB-INF/campaign-interest.tsv and are not served as a public file.
 */
public class CampaignInterestServlet extends HttpServlet {
  private final Object lock = new Object();

  protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
    String email = clean(req.getParameter("email")).toLowerCase();
    if (!email.matches("[^@\\s]+@[^@\\s]+\\.[^@\\s]+") || email.length() > 120) {
      res.sendError(400);
      return;
    }
    String campaign = limit(clean(req.getParameter("campaign")), 80);
    if (campaign.length() == 0) campaign = "Stay Updated";
    String page = limit(clean(req.getParameter("page")), 180);
    File file = store(req);
    if (file == null) {
      res.sendError(500);
      return;
    }
    String now = new SimpleDateFormat("yyyy-MM-dd HH:mm").format(new Date());
    String status;
    synchronized (lock) {
      file.getParentFile().mkdirs();
      List<String[]> rows = read(file);
      int found = -1;
      for (int i = 0; i < rows.size(); i++) {
        String[] row = rows.get(i);
        if (row.length >= 2 && email.equals(row[0]) && campaign.equals(row[1])) found = i;
      }
      if (found < 0) {
        rows.add(new String[] {email, campaign, now, now, "1", page});
        status = "ok";
      } else {
        String[] existing = rows.get(found);
        int count = 1;
        try {
          count = Integer.parseInt(existing.length > 4 ? existing[4] : "1") + 1;
        } catch (NumberFormatException ignored) {}
        String first = existing.length > 2 && existing[2].length() > 0 ? existing[2] : now;
        String seenPage = page.length() > 0 ? page : (existing.length > 5 ? existing[5] : "");
        rows.set(found, new String[] {email, campaign, first, now, String.valueOf(count), seenPage});
        status = "already";
      }
      write(file, rows);
    }
    res.setContentType("text/plain;charset=UTF-8");
    res.getWriter().write(status);
  }

  protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
    if (!admin(req)) {
      res.sendError(403);
      return;
    }
    File file = store(req);
    List<String[]> rows = file == null ? new ArrayList<String[]>() : read(file);
    res.setContentType("text/csv;charset=UTF-8");
    res.setHeader("Content-Disposition", "attachment; filename=\"oes-campaign-interest.csv\"");
    BufferedWriter writer = new BufferedWriter(new OutputStreamWriter(res.getOutputStream(), "UTF-8"));
    try {
      writer.write("email,campaign,first_seen,last_seen,signups,page");
      writer.newLine();
      for (int i = 0; i < rows.size(); i++) {
        String[] row = rows.get(i);
        writer.write(csv(row, 0));
        writer.write(",");
        writer.write(csv(row, 1));
        writer.write(",");
        writer.write(csv(row, 2));
        writer.write(",");
        writer.write(csv(row, 3));
        writer.write(",");
        writer.write(csv(row, 4));
        writer.write(",");
        writer.write(csv(row, 5));
        writer.newLine();
      }
    } finally {
      writer.close();
    }
  }

  private boolean admin(HttpServletRequest req) {
    HttpSession session = req.getSession(false);
    if (session == null || session.getAttribute("pk") == null) return false;
    return "1".equals(String.valueOf(session.getAttribute("oesSuper")))
        || "1".equals(String.valueOf(session.getAttribute("oesLocalAdmin")));
  }

  private File store(HttpServletRequest req) {
    String path = req.getServletContext().getRealPath("/WEB-INF/campaign-interest.tsv");
    return path == null ? null : new File(path);
  }

  public static List<String[]> read(File file) throws IOException {
    List<String[]> rows = new ArrayList<String[]>();
    if (file == null || !file.isFile()) return rows;
    BufferedReader reader = new BufferedReader(new InputStreamReader(new FileInputStream(file), "UTF-8"));
    try {
      String line;
      while ((line = reader.readLine()) != null) {
        if (line.trim().length() == 0) continue;
        String[] parts = line.split("\t", -1);
        if (parts.length >= 2 && parts[0].indexOf("@") > 0) rows.add(parts);
      }
    } finally {
      reader.close();
    }
    return rows;
  }

  private void write(File file, List<String[]> rows) throws IOException {
    BufferedWriter writer = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(file, false), "UTF-8"));
    try {
      for (int i = 0; i < rows.size(); i++) {
        String[] row = rows.get(i);
        writer.write(cell(row, 0));
        writer.write("\t");
        writer.write(cell(row, 1));
        writer.write("\t");
        writer.write(cell(row, 2));
        writer.write("\t");
        writer.write(cell(row, 3));
        writer.write("\t");
        writer.write(cell(row, 4));
        writer.write("\t");
        writer.write(cell(row, 5));
        writer.newLine();
      }
    } finally {
      writer.close();
    }
  }

  private String cell(String[] row, int index) {
    return index < row.length && row[index] != null ? row[index] : "";
  }

  private String csv(String[] row, int index) {
    String value = cell(row, index);
    if (value.startsWith("=") || value.startsWith("+") || value.startsWith("-") || value.startsWith("@")) {
      value = "'" + value;
    }
    return "\"" + value.replace("\"", "\"\"") + "\"";
  }

  private String limit(String value, int max) {
    return value.length() > max ? value.substring(0, max) : value;
  }

  private String clean(String value) {
    if (value == null) return "";
    return value.replace("\t", " ").replace("\r", " ").replace("\n", " ").trim();
  }
}
