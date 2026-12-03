package com.hremsoft.oes.local;

/** Same 6-digit PIN algorithm as {@code oesLoginPin()} in includes/oes-paysuccess.jsp. */
public final class OesLoginPin {
  private OesLoginPin() {}

  public static String fromReference(String reference) {
    if (reference == null || reference.length() < 3) return "000000";
    int hash = (int) 2166136261L;
    String source = "OES|" + reference;
    for (int i = 0; i < source.length(); i++) {
      hash = imul(hash ^ source.charAt(i), 16777619);
    }
    long n = hash & 0xffffffffL;
    StringBuilder pin = new StringBuilder(6);
    for (int i = 0; i < 6; i++) {
      pin.append(n % 10L);
      n = (imul((int) n, 1664525) + 1013904223) & 0xffffffffL;
    }
    return pin.toString();
  }

  private static int imul(int a, int b) {
    return (int) ((long) a * (long) b);
  }
}
