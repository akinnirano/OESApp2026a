package com.hremsoft.oes.local;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.io.IOException;
import java.io.OutputStreamWriter;
import javax.servlet.ServletContext;

/** Super-admin switch: free for everyone, or payment required again later. */
public final class SiteAccess {
  private static final Object LOCK = new Object();

  private SiteAccess() {}

  public static boolean isFree(ServletContext app) {
    File file = file(app);
    if (file == null || !file.isFile()) return false;
    synchronized (LOCK) {
      BufferedReader reader = null;
      try {
        reader = new BufferedReader(new InputStreamReader(new FileInputStream(file), "UTF-8"));
        String line = reader.readLine();
        return line != null && "free".equals(line.trim());
      } catch (IOException ignored) {
        return false;
      } finally {
        if (reader != null) try { reader.close(); } catch (IOException ignored) {}
      }
    }
  }

  public static void setFree(ServletContext app, boolean free) throws IOException {
    File file = file(app);
    if (file == null) throw new IOException("site access path missing");
    File parent = file.getParentFile();
    if (parent != null) parent.mkdirs();
    synchronized (LOCK) {
      BufferedWriter writer = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(file, false), "UTF-8"));
      try {
        writer.write(free ? "free" : "pay");
        writer.newLine();
      } finally {
        writer.close();
      }
    }
  }

  private static File file(ServletContext app) {
    if (app == null) return null;
    String path = app.getRealPath("/WEB-INF/site-access.txt");
    return path == null ? null : new File(path);
  }
}
