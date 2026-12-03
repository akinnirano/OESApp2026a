package com.hremsoft.oes.local;

import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URI;
import java.net.URLEncoder;
import java.util.Locale;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.xml.parsers.DocumentBuilderFactory;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;

/**
 * Book lists for the school e-library.
 * Google Books search, Scribd links, public book RSS, and PDF reading
 * stay on allow-listed hosts so this is not an open proxy.
 */
public class BookFeedServlet extends HttpServlet {
  private static final int MAX_PDF = 32 * 1024 * 1024;

  protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException {
    if (!signedIn(req)) {
      res.sendError(403);
      return;
    }
    String pdf = req.getParameter("pdf");
    if (pdf != null) {
      streamPdf(pdf, res);
      return;
    }
    String find = req.getParameter("find");
    if (find != null) {
      json(res, findPublicPdf(find));
      return;
    }
    String query = req.getParameter("q");
    if (query != null) {
      json(res, googleBooks(query));
      return;
    }
    json(res, feeds());
  }

  protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
    if (!signedIn(req)) {
      res.sendError(403);
      return;
    }
    String raw = req.getParameter("urls");
    if (raw == null) raw = "";
    String[] lines = raw.split("\\r?\\n");
    StringBuilder out = new StringBuilder();
    out.append("{\"books\":[");
    int added = 0;
    for (int i = 0; i < lines.length && added < 8; i++) {
      String line = lines[i].trim();
      if (line.length() == 0) continue;
      URI uri = scribdUri(line);
      if (uri == null) continue;
      if (added > 0) out.append(',');
      String title = scribdTitle(uri);
      out.append("{\"title\":\"").append(esc(title)).append("\",\"link\":\"").append(esc(uri.toString())).append("\",\"source\":\"Scribd\"}");
      added++;
    }
    out.append("]}");
    json(res, out.toString());
  }

  private static boolean signedIn(HttpServletRequest req) {
    return req.getSession(false) != null && req.getSession(false).getAttribute("pk") != null;
  }

  private static void json(HttpServletResponse res, String body) throws IOException {
    res.setContentType("application/json;charset=UTF-8");
    res.getWriter().write(body);
  }

  private static String feeds() {
    StringBuilder out = new StringBuilder();
    out.append("{\"feeds\":[");
    out.append(feed("New books", "Project Gutenberg", "https://www.gutenberg.org/cache/epub/feeds/today.rss", true));
    out.append(',');
    out.append(feed("Book news", "NYT Books", "https://rss.nytimes.com/services/xml/rss/nyt/Books.xml", false));
    out.append("]}");
    return out.toString();
  }

  private static String feed(String name, String source, String url, boolean gutenberg) {
    StringBuilder out = new StringBuilder();
    out.append("{\"name\":\"").append(esc(name)).append("\",\"source\":\"").append(esc(source)).append("\",\"items\":[");
    try {
      Document doc = xml(url);
      NodeList items = doc.getElementsByTagName("item");
      int count = 0;
      for (int i = 0; i < items.getLength() && count < 12; i++) {
        Element item = (Element) items.item(i);
        String title = text(item, "title");
        String link = text(item, "link");
        if (title.length() == 0 || link.length() == 0) continue;
        if (count > 0) out.append(',');
        String pdf = "";
        if (gutenberg) {
          String id = link.replaceAll(".*/", "").replaceAll("[^0-9]", "");
          if (id.length() > 0) pdf = "https://www.gutenberg.org/ebooks/" + id + ".pdf.noimages";
        }
        out.append("{\"title\":\"").append(esc(title)).append("\",\"link\":\"").append(esc(link)).append("\",\"pdf\":\"").append(esc(pdf)).append("\",\"source\":\"").append(esc(source)).append("\"}");
        count++;
      }
    } catch (Exception ignored) {}
    out.append("]}");
    return out.toString();
  }

  private static String googleBooks(String query) {
    String q = query.trim();
    if (q.length() == 0 || q.length() > 120) return "{\"error\":\"Enter a shorter search.\",\"books\":[]}";
    StringBuilder out = new StringBuilder();
    out.append("{\"books\":[");
    try {
      String url = "https://www.google.com/books/feeds/volumes?max-results=10&q=" + URLEncoder.encode(q, "UTF-8");
      Document doc = xml(url);
      NodeList entries = doc.getElementsByTagNameNS("http://www.w3.org/2005/Atom", "entry");
      int count = 0;
      for (int i = 0; i < entries.getLength() && count < 10; i++) {
        Element entry = (Element) entries.item(i);
        String title = textNs(entry, "http://www.w3.org/2005/Atom", "title");
        if (title.length() == 0) continue;
        String author = textNs(entry, "http://purl.org/dc/terms", "creator");
        String subject = textNs(entry, "http://purl.org/dc/terms", "subject");
        if (subject.length() == 0) subject = author.length() == 0 ? "General" : author;
        String link = "";
        NodeList links = entry.getElementsByTagNameNS("http://www.w3.org/2005/Atom", "link");
        for (int j = 0; j < links.getLength(); j++) {
          Element node = (Element) links.item(j);
          String rel = node.getAttribute("rel");
          String href = node.getAttribute("href");
          if (href.length() == 0) continue;
          if (rel.contains("preview")) link = href;
          else if (link.length() == 0 && "alternate".equals(rel)) link = href;
        }
        if (count > 0) out.append(',');
        out.append("{\"title\":\"").append(esc(title)).append("\",\"author\":\"").append(esc(author)).append("\",\"subject\":\"").append(esc(subject)).append("\",\"link\":\"").append(esc(link)).append("\",\"source\":\"Google Books\"}");
        count++;
      }
    } catch (Exception ex) {
      return "{\"error\":\"Google Books did not respond. Try again in a moment.\",\"books\":[]}";
    }
    out.append("]}");
    return out.toString();
  }

  private static String findPublicPdf(String title) {
    String q = title == null ? "" : title.trim();
    if (q.length() == 0 || q.length() > 180) return "{\"pdf\":\"\"}";
    try {
      String url = "https://openlibrary.org/search.json?limit=5&q=" + URLEncoder.encode(q, "UTF-8");
      JsonObject root = JsonParser.parseString(readText(url, 400000)).getAsJsonObject();
      JsonArray docs = root.has("docs") ? root.getAsJsonArray("docs") : new JsonArray();
      for (JsonElement element : docs) {
        JsonObject doc = element.getAsJsonObject();
        if (!doc.has("public_scan_b") || !doc.get("public_scan_b").getAsBoolean()) continue;
        if (!doc.has("ia") || !doc.get("ia").isJsonArray() || doc.getAsJsonArray("ia").size() == 0) continue;
        String ia = doc.getAsJsonArray("ia").get(0).getAsString();
        String pdf = archivePdf(ia);
        if (pdf.length() > 0) return "{\"pdf\":\"" + esc(pdf) + "\",\"link\":\"https://archive.org/details/" + esc(ia) + "\"}";
      }
    } catch (Exception ignored) {}
    return "{\"pdf\":\"\"}";
  }

  private static String archivePdf(String ia) throws IOException {
    if (!ia.matches("[A-Za-z0-9._-]{3,80}")) return "";
    String meta = readText("https://archive.org/metadata/" + ia, 500000);
    JsonObject root = JsonParser.parseString(meta).getAsJsonObject();
    if (!root.has("files")) return "";
    String name = "";
    long size = Long.MAX_VALUE;
    for (JsonElement element : root.getAsJsonArray("files")) {
      JsonObject file = element.getAsJsonObject();
      String fileName = file.has("name") ? file.get("name").getAsString() : "";
      if (!fileName.toLowerCase(Locale.ROOT).endsWith(".pdf")) continue;
      long fileSize = MAX_PDF + 1;
      if (file.has("size")) {
        try { fileSize = Long.parseLong(file.get("size").getAsString()); } catch (NumberFormatException ignored) {}
      }
      if (fileSize <= MAX_PDF && fileSize < size) {
        name = fileName;
        size = fileSize;
      }
    }
    if (name.length() == 0) return "";
    return "https://archive.org/download/" + ia + "/" + name;
  }

  private static URI scribdUri(String line) {
    try {
      URI uri = URI.create(line);
      String host = uri.getHost() == null ? "" : uri.getHost().toLowerCase(Locale.ROOT);
      if (!"https".equalsIgnoreCase(uri.getScheme())) return null;
      if (!host.equals("scribd.com") && !host.equals("www.scribd.com")) return null;
      if (uri.getUserInfo() != null) return null;
      return uri;
    } catch (Exception ex) {
      return null;
    }
  }

  private static String scribdTitle(URI uri) {
    String slug = uri.getPath() == null ? "" : uri.getPath();
    int slash = slug.lastIndexOf('/');
    if (slash >= 0) slug = slug.substring(slash + 1);
    slug = slug.replace('-', ' ').replace('_', ' ').replaceAll("^[0-9]+", "").trim();
    String found = "";
    try {
      String body = readText(uri.toString(), 80000);
      String marker = "property=\"og:title\" content=\"";
      int at = body.indexOf(marker);
      if (at >= 0) {
        int end = body.indexOf('"', at + marker.length());
        if (end > at) found = body.substring(at + marker.length(), end).trim();
      }
      if (found.length() == 0) {
        int start = body.toLowerCase(Locale.ROOT).indexOf("<title>");
        int end = start < 0 ? -1 : body.toLowerCase(Locale.ROOT).indexOf("</title>", start);
        if (end > start) found = body.substring(start + 7, end).replace("| Scribd", "").trim();
      }
    } catch (Exception ignored) {}
    if (!usableTitle(found)) found = slug;
    return found.length() == 0 ? "Scribd book" : found;
  }

  private static boolean usableTitle(String title) {
    if (title == null) return false;
    String lower = title.toLowerCase(Locale.ROOT);
    if (title.length() == 0 || title.length() > 180) return false;
    if (lower.contains("page not found") || lower.contains("just a moment") || lower.equals("scribd")) return false;
    return true;
  }

  private static void streamPdf(String raw, HttpServletResponse res) throws IOException {
    URI uri = allowedPdf(raw);
    if (uri == null) {
      res.sendError(400);
      return;
    }
    HttpURLConnection conn = open(uri.toString());
    int hops = 0;
    while (conn.getResponseCode() >= 300 && conn.getResponseCode() < 400 && hops < 3) {
      String location = conn.getHeaderField("Location");
      conn.disconnect();
      uri = allowedPdf(location);
      if (uri == null) {
        res.sendError(400);
        return;
      }
      conn = open(uri.toString());
      hops++;
    }
    int status = conn.getResponseCode();
    String type = conn.getContentType() == null ? "" : conn.getContentType().toLowerCase(Locale.ROOT);
    if (status != 200 || !type.contains("pdf")) {
      conn.disconnect();
      res.setContentType("text/html;charset=UTF-8");
      res.getWriter().write("<p style='font-family:sans-serif'>This title has no PDF that can be opened here.</p>");
      return;
    }
    res.setContentType("application/pdf");
    res.setHeader("Content-Disposition", "inline; filename=\"book.pdf\"");
    InputStream in = conn.getInputStream();
    OutputStream out = res.getOutputStream();
    byte[] buf = new byte[8192];
    int total = 0;
    int n;
    while ((n = in.read(buf)) >= 0) {
      total += n;
      if (total > MAX_PDF) break;
      out.write(buf, 0, n);
    }
    in.close();
    conn.disconnect();
  }

  private static URI allowedPdf(String raw) {
    if (raw == null || raw.length() == 0 || raw.length() > 500) return null;
    try {
      URI uri = URI.create(raw.trim());
      String scheme = uri.getScheme() == null ? "" : uri.getScheme().toLowerCase(Locale.ROOT);
      if (!scheme.equals("https") && !scheme.equals("http")) return null;
      if (uri.getUserInfo() != null) return null;
      String host = uri.getHost() == null ? "" : uri.getHost().toLowerCase(Locale.ROOT);
      boolean ok = host.equals("archive.org") || host.endsWith(".archive.org")
          || host.equals("gutenberg.org") || host.endsWith(".gutenberg.org")
          || host.equals("books.google.com") || host.equals("books.googleusercontent.com");
      if (!ok) return null;
      return uri;
    } catch (Exception ex) {
      return null;
    }
  }

  private static Document xml(String url) throws Exception {
    HttpURLConnection conn = open(url);
    InputStream in = conn.getInputStream();
    ByteArrayOutputStream buf = new ByteArrayOutputStream();
    byte[] chunk = new byte[4096];
    int total = 0;
    int n;
    while ((n = in.read(chunk)) >= 0 && total < 800000) {
      buf.write(chunk, 0, n);
      total += n;
    }
    in.close();
    conn.disconnect();
    DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
    factory.setNamespaceAware(true);
    factory.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true);
    return factory.newDocumentBuilder().parse(new java.io.ByteArrayInputStream(buf.toByteArray()));
  }

  private static String readText(String url, int max) throws IOException {
    HttpURLConnection conn = open(url);
    InputStream in = conn.getResponseCode() >= 400 ? conn.getErrorStream() : conn.getInputStream();
    if (in == null) return "";
    ByteArrayOutputStream buf = new ByteArrayOutputStream();
    byte[] chunk = new byte[4096];
    int total = 0;
    int n;
    while ((n = in.read(chunk)) >= 0 && total < max) {
      buf.write(chunk, 0, n);
      total += n;
    }
    in.close();
    conn.disconnect();
    return buf.toString("UTF-8");
  }

  private static HttpURLConnection open(String url) throws IOException {
    HttpURLConnection conn = (HttpURLConnection) URI.create(url).toURL().openConnection();
    conn.setConnectTimeout(8000);
    conn.setReadTimeout(20000);
    conn.setInstanceFollowRedirects(false);
    conn.setRequestProperty("User-Agent", "OES-Library/1.0");
    conn.setRequestProperty("Accept", "application/pdf,application/atom+xml,application/rss+xml,application/json,text/html,*/*");
    return conn;
  }

  private static String text(Element parent, String tag) {
    NodeList nodes = parent.getElementsByTagName(tag);
    if (nodes.getLength() == 0 || nodes.item(0).getTextContent() == null) return "";
    return nodes.item(0).getTextContent().trim();
  }

  private static String textNs(Element parent, String ns, String tag) {
    NodeList nodes = parent.getElementsByTagNameNS(ns, tag);
    if (nodes.getLength() == 0 || nodes.item(0).getTextContent() == null) return "";
    return nodes.item(0).getTextContent().trim();
  }

  private static String esc(String value) {
    if (value == null) return "";
    return value.replace("\\", "\\\\").replace("\"", "\\\"").replace("\r", " ").replace("\n", " ").replace("\t", " ");
  }
}
