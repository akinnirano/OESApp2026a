package com.hremsoft.oes.local;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.List;

/**
 * PinAdmin ledger for this server. Each paid account gets one activated PIN,
 * and that stored PIN is what the success page and the admin usage board show.
 */
public class OesPinAdminStore {
  private static final SecureRandom RANDOM = new SecureRandom();

  public static class Record {
    public String id = "";
    public String pin = "";
    public String username = "";
    public String role = "";
    public String status = "Activated";
    public String school = "";
    public String module = "";
    public String period = "";
    public String amount = "";
    public String method = "";
    public String reference = "";
    public String email = "";
    public String created = "";
    public String expires = "";
    public String plan = "";
    public String gateway = "";

    public String line() {
      return join(id, pin, username, role, status, school, module, period, amount, method, reference, email, created, expires, plan, gateway);
    }
  }

  public static Record issue(File file, Record incoming) throws IOException {
    List<Record> rows = read(file);
    Record kept = null;
    List<Record> rest = new ArrayList<Record>();
    for (int i = 0; i < rows.size(); i++) {
      Record row = rows.get(i);
      if (incoming.username.equals(row.username)) kept = row;
      else rest.add(row);
    }
    Record record = kept == null ? new Record() : kept;
    if (record.id.length() == 0) record.id = String.valueOf(System.currentTimeMillis());
    if (record.pin.length() != 6) record.pin = uniquePin(rows);
    record.username = incoming.username;
    record.role = incoming.role;
    record.status = "Activated";
    record.school = incoming.school;
    record.module = incoming.module;
    record.period = incoming.period;
    record.amount = incoming.amount;
    record.method = incoming.method;
    record.reference = incoming.reference;
    record.email = incoming.email;
    record.created = incoming.created;
    record.expires = incoming.expires;
    record.plan = incoming.plan;
    record.gateway = incoming.gateway;
    rest.add(record);
    write(file, rest);
    return record;
  }

  public static List<Record> list(File file) {
    try {
      return read(file);
    } catch (IOException ignored) {
      return new ArrayList<Record>();
    }
  }

  private static String uniquePin(List<Record> rows) {
    for (int attempt = 0; attempt < 40; attempt++) {
      int value = RANDOM.nextInt(900000) + 100000;
      String pin = String.valueOf(value);
      boolean used = false;
      for (int i = 0; i < rows.size(); i++) {
        if (pin.equals(rows.get(i).pin)) used = true;
      }
      if (!used) return pin;
    }
    return String.valueOf(100000 + (int) (System.currentTimeMillis() % 900000));
  }

  private static List<Record> read(File file) throws IOException {
    List<Record> rows = new ArrayList<Record>();
    if (file == null || !file.isFile()) return rows;
    BufferedReader reader = new BufferedReader(new FileReader(file));
    try {
      String line;
      while ((line = reader.readLine()) != null) {
        if (line.trim().length() == 0) continue;
        String[] parts = line.split("\t", -1);
        if (parts.length < 16) continue;
        Record record = new Record();
        record.id = parts[0];
        record.pin = parts[1];
        record.username = parts[2];
        record.role = parts[3];
        record.status = parts[4];
        record.school = parts[5];
        record.module = parts[6];
        record.period = parts[7];
        record.amount = parts[8];
        record.method = parts[9];
        record.reference = parts[10];
        record.email = parts[11];
        record.created = parts[12];
        record.expires = parts[13];
        record.plan = parts[14];
        record.gateway = parts[15];
        rows.add(record);
      }
    } finally {
      reader.close();
    }
    return rows;
  }

  private static void write(File file, List<Record> rows) throws IOException {
    if (file == null) throw new IOException("pinadmin store missing");
    File parent = file.getParentFile();
    if (parent != null) parent.mkdirs();
    BufferedWriter writer = new BufferedWriter(new FileWriter(file, false));
    try {
      for (int i = 0; i < rows.size(); i++) {
        writer.write(rows.get(i).line());
        writer.newLine();
      }
    } finally {
      writer.close();
    }
  }

  private static String join(String... values) {
    StringBuilder builder = new StringBuilder();
    for (int i = 0; i < values.length; i++) {
      if (i > 0) builder.append('\t');
      builder.append(values[i] == null ? "" : values[i]);
    }
    return builder.toString();
  }
}
