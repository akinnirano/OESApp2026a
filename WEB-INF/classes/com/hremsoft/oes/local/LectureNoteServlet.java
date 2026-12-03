package com.hremsoft.oes.local;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Locale;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

/** Stores a teacher's lecture notes or PDF and returns a link students can open. */
@MultipartConfig(maxFileSize = 8L * 1024 * 1024, maxRequestSize = 9L * 1024 * 1024)
public class LectureNoteServlet extends HttpServlet {
  private static final int MAX = 8 * 1024 * 1024;

  protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
    if (!signedIn(req)) {
      res.sendError(403);
      return;
    }
    Part part;
    try {
      part = req.getPart("file");
    } catch (Exception failed) {
      res.sendError(400);
      return;
    }
    if (part == null || part.getSize() <= 0 || part.getSize() > MAX) {
      res.sendError(400);
      return;
    }
    String original = fileName(part);
    String ext = extension(original);
    if (!allowed(ext)) {
      res.sendError(400);
      return;
    }
    byte[] data = read(part);
    if (data.length == 0 || data.length > MAX || !matches(ext, data)) {
      res.sendError(400);
      return;
    }
    String stored = "n" + System.currentTimeMillis() + "-" + (int) (Math.random() * 900000 + 100000) + "." + ext;
    String folder = getServletContext().getRealPath("/notes");
    if (folder == null) {
      res.sendError(500);
      return;
    }
    Path dir = Paths.get(folder);
    Files.createDirectories(dir);
    Files.write(dir.resolve(stored), data);
    String url = req.getContextPath() + "/notes/" + stored;
    res.setContentType("application/json;charset=UTF-8");
    res.getWriter().write("{\"url\":\"" + json(url) + "\",\"name\":\"" + json(original) + "\"}");
  }

  private static boolean signedIn(HttpServletRequest req) {
    HttpSession session = req.getSession(false);
    return session != null && session.getAttribute("pk") != null;
  }

  private static String fileName(Part part) {
    String header = part.getHeader("content-disposition");
    if (header == null) return "notes";
    int at = header.toLowerCase(Locale.ENGLISH).indexOf("filename=");
    if (at < 0) return "notes";
    String name = header.substring(at + 9).trim();
    if (name.startsWith("\"")) {
      int end = name.indexOf('"', 1);
      name = end > 1 ? name.substring(1, end) : name.replace("\"", "");
    } else {
      int semi = name.indexOf(';');
      if (semi > 0) name = name.substring(0, semi).trim();
    }
    name = name.replace('\\', '/');
    int slash = name.lastIndexOf('/');
    if (slash >= 0) name = name.substring(slash + 1);
    return name.length() == 0 ? "notes" : name;
  }

  private static String extension(String name) {
    int dot = name.lastIndexOf('.');
    if (dot < 0 || dot == name.length() - 1) return "";
    return name.substring(dot + 1).toLowerCase(Locale.ENGLISH);
  }

  private static boolean allowed(String ext) {
    return "pdf".equals(ext) || "txt".equals(ext) || "doc".equals(ext) || "docx".equals(ext);
  }

  private static boolean matches(String ext, byte[] data) {
    if ("pdf".equals(ext)) return data.length >= 5 && data[0] == '%' && data[1] == 'P' && data[2] == 'D' && data[3] == 'F';
    if ("txt".equals(ext)) return true;
    if ("docx".equals(ext)) return data.length >= 2 && data[0] == 'P' && data[1] == 'K';
    return data.length >= 4 && (data[0] & 0xff) == 0xD0 && (data[1] & 0xff) == 0xCF;
  }

  private static byte[] read(Part part) throws IOException {
    InputStream in = part.getInputStream();
    ByteArrayOutputStream out = new ByteArrayOutputStream();
    byte[] chunk = new byte[8192];
    int n;
    while ((n = in.read(chunk)) >= 0) {
      if (out.size() + n > MAX) return new byte[0];
      out.write(chunk, 0, n);
    }
    return out.toByteArray();
  }

  private static String json(String value) {
    return value.replace("\\", "\\\\").replace("\"", "\\\"");
  }
}
