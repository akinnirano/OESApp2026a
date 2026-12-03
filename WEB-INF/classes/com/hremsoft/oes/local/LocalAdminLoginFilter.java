package com.hremsoft.oes.local;

import com.hremsoft.oes.Role;
import com.hremsoft.oes.Users;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Local sign-in used only while the school database (JPA) is not on this server.
 * A connected database skips this account and uses the existing login action.
 */
public class LocalAdminLoginFilter implements Filter {
  static final String SUPER_USERNAME = "superadmin";
  static final String SUPER_PASSWORD = "OesSuper2026";
  static final String USERNAME = "admin";
  static final String PASSWORD = "OesAdmin2026";
  static final String PARENT_USERNAME = "parent";
  static final String PARENT_PASSWORD = "OesParent2026";
  static final String STUDENT_USERNAME = "student";
  static final String STUDENT_PASSWORD = "OesStudent2026";
  static final String TEACHER_USERNAME = "teacher";
  static final String TEACHER_PASSWORD = "OesTeacher2026";

  private FilterConfig config;

  public void init(FilterConfig filterConfig) {
    this.config = filterConfig;
  }

  public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
      throws IOException, ServletException {
    HttpServletRequest req = (HttpServletRequest) request;
    HttpServletResponse res = (HttpServletResponse) response;
    try {
      req.setCharacterEncoding("UTF-8");
    } catch (java.io.UnsupportedEncodingException ignored) {}
    if ("POST".equalsIgnoreCase(req.getMethod()) && "paytoken".equals(req.getParameter("signup"))) {
      savePayment(req, res);
      return;
    }
    if ("POST".equalsIgnoreCase(req.getMethod()) && "siteaccess".equals(req.getParameter("signup"))) {
      saveSiteAccess(req, res);
      return;
    }
    if ("pinlist".equals(req.getParameter("signup"))) {
      listPins(req, res);
      return;
    }
    if ("mypin".equals(req.getParameter("signup"))) {
      myPin(req, res);
      return;
    }
    if (!"POST".equalsIgnoreCase(req.getMethod()) || databasePresent()) {
      chain.doFilter(request, response);
      return;
    }
    String username = req.getParameter("username");
    String password = req.getParameter("password");
    if (SUPER_USERNAME.equals(username) && SUPER_PASSWORD.equals(password)) {
      if (!roleMatches(req, res, "Super Admin")) return;
      Users user = new Users();
      user.setId(Integer.valueOf(5));
      user.setUsername(SUPER_USERNAME);
      user.setFirstName("Super");
      user.setLastName("Admin");
      user.setFullName("Super Admin");
      user.setEmail("superadmin@oes.local");
      user.setParentName("Greenfield International School");
      Role role = new Role();
      role.setName("Super Admin");
      user.setRoleUserFk(role);
      HttpSession session = req.getSession(true);
      session.setAttribute("pk", user);
      session.setAttribute("USER", SUPER_USERNAME);
      session.setAttribute("oesLocalAdmin", "1");
      session.setAttribute("oesSuper", "1");
      session.setAttribute("oesPaid", "1");
      res.sendRedirect(req.getContextPath() + "/new/admindash.jsp");
      return;
    }
    if (USERNAME.equals(username) && PASSWORD.equals(password)) {
      if (!roleMatches(req, res, "Administrator")) return;
      Users user = new Users();
      user.setId(Integer.valueOf(1));
      user.setUsername(USERNAME);
      user.setFirstName("Admin");
      user.setLastName("User");
      user.setFullName("Admin User");
      user.setEmail("admin@oes.local");
      user.setParentName("OES School");
      Role role = new Role();
      role.setName("Administrator");
      user.setRoleUserFk(role);
      HttpSession session = req.getSession(true);
      session.setAttribute("pk", user);
      session.setAttribute("USER", USERNAME);
      session.setAttribute("oesLocalAdmin", "1");
      attachPayment(session, USERNAME);
      res.sendRedirect(req.getContextPath() + "/new/admindash.jsp");
      return;
    }
    if (PARENT_USERNAME.equals(username) && PARENT_PASSWORD.equals(password)) {
      if (!roleMatches(req, res, "Parent")) return;
      Users user = new Users();
      user.setId(Integer.valueOf(2));
      user.setUsername(PARENT_USERNAME);
      user.setFirstName("Mary");
      user.setLastName("Okafor");
      user.setFullName("Mrs. Okafor");
      user.setEmail("mary.okafor@greenfieldschool.edu.ng");
      user.setParentName("Greenfield International School");
      Role role = new Role();
      role.setName("Parent");
      user.setRoleUserFk(role);
      HttpSession session = req.getSession(true);
      session.setAttribute("pk", user);
      session.setAttribute("USER", PARENT_USERNAME);
      session.setAttribute("oesLocalParent", "1");
      attachPayment(session, PARENT_USERNAME);
      res.sendRedirect(req.getContextPath() + "/new/parenthome.jsp");
      return;
    }
    if (STUDENT_USERNAME.equals(username) && STUDENT_PASSWORD.equals(password)) {
      if (!roleMatches(req, res, "Student")) return;
      Users user = new Users();
      user.setId(Integer.valueOf(3));
      user.setUsername(STUDENT_USERNAME);
      user.setFirstName("David");
      user.setLastName("Okafor");
      user.setFullName("David Okafor");
      user.setEmail("david.okafor@greenfieldschool.edu.ng");
      user.setParentName("Greenfield International School");
      user.setSchoolClass("JSS 2A");
      Role role = new Role();
      role.setName("Student");
      user.setRoleUserFk(role);
      HttpSession session = req.getSession(true);
      session.setAttribute("pk", user);
      session.setAttribute("USER", STUDENT_USERNAME);
      session.setAttribute("oesLocalStudent", "1");
      attachPayment(session, STUDENT_USERNAME);
      res.sendRedirect(req.getContextPath() + "/new/studenthome.jsp");
      return;
    }
    if (TEACHER_USERNAME.equals(username) && TEACHER_PASSWORD.equals(password)) {
      if (!roleMatches(req, res, "Teacher")) return;
      Users user = new Users();
      user.setId(Integer.valueOf(4));
      user.setUsername(TEACHER_USERNAME);
      user.setFirstName("James");
      user.setLastName("Kelvin");
      user.setFullName("Mr. James Kelvin");
      user.setEmail("james.kelvin@greenfieldschool.edu.ng");
      user.setParentName("Greenfield International School");
      user.setSchoolClass("Mathematics");
      Role role = new Role();
      role.setName("Teacher");
      user.setRoleUserFk(role);
      HttpSession session = req.getSession(true);
      session.setAttribute("pk", user);
      session.setAttribute("USER", TEACHER_USERNAME);
      session.setAttribute("oesLocalTeacher", "1");
      attachPayment(session, TEACHER_USERNAME);
      res.sendRedirect(req.getContextPath() + "/new/teacherhome.jsp");
      return;
    }
    if ("school".equals(req.getParameter("signup"))) {
      registerSchool(req, res);
      return;
    }
    Users stored = findStored(username, password);
    if (stored != null) {
      if (!roleMatches(req, res, "Administrator")) return;
      startAdmin(req, res, stored);
      return;
    }
    res.sendRedirect(req.getContextPath() + "/relogin.do");
  }

  private boolean roleMatches(HttpServletRequest req, HttpServletResponse res, String actual) throws IOException {
    String requested = req.getParameter("loginRole");
    if (requested != null) requested = requested.trim();
    if (actual.equals(requested)) return true;
    String chosen = requested == null || requested.length() == 0 ? "another role" : requested;
    String notice = "This account cannot sign in as " + chosen + ". Sign in with its own role.";
    res.sendRedirect(req.getContextPath() + "/gview.do?role=" + java.net.URLEncoder.encode(actual, "UTF-8")
        + "&notice=" + java.net.URLEncoder.encode(notice, "UTF-8"));
    return false;
  }

  private void registerSchool(HttpServletRequest req, HttpServletResponse res) throws IOException {
    String username = clean(req.getParameter("username"));
    String password = req.getParameter("password") == null ? "" : req.getParameter("password");
    String first = clean(req.getParameter("firstName"));
    String last = clean(req.getParameter("lastName"));
    String email = clean(req.getParameter("email"));
    String school = clean(req.getParameter("school"));
    String ctx = req.getContextPath();
    if (username.length() < 3 || password.length() < 6 || first.length() == 0 || last.length() == 0 || school.length() == 0) {
      res.sendRedirect(ctx + "/signup.jsp?error=missing");
      return;
    }
    if (reserved(username) || findStored(username, null) != null) {
      res.sendRedirect(ctx + "/signup.jsp?error=taken");
      return;
    }
    File file = accountFile();
    if (file == null) {
      res.sendRedirect(ctx + "/signup.jsp?error=missing");
      return;
    }
    file.getParentFile().mkdirs();
    BufferedWriter writer = new BufferedWriter(new FileWriter(file, true));
    try {
      writer.write(username + "\t" + password + "\t" + first + "\t" + last + "\t" + email + "\t" + school);
      writer.newLine();
    } finally {
      writer.close();
    }
    Users user = new Users();
    user.setId(Integer.valueOf(5000 + (int) file.length()));
    user.setUsername(username);
    user.setFirstName(first);
    user.setLastName(last);
    user.setFullName(first + " " + last);
    user.setEmail(email);
    user.setParentName(school);
    startAdmin(req, res, user);
  }

  private void startAdmin(HttpServletRequest req, HttpServletResponse res, Users user) throws IOException {
    Role role = new Role();
    role.setName("Administrator");
    user.setRoleUserFk(role);
    HttpSession session = req.getSession(true);
    session.setAttribute("pk", user);
    session.setAttribute("USER", user.getUsername());
    session.setAttribute("oesLocalAdmin", "1");
    session.setAttribute("oesSignedUpAdmin", "1");
    attachPayment(session, user.getUsername());
    res.sendRedirect(req.getContextPath() + "/new/admindash.jsp");
  }

  private void saveSiteAccess(HttpServletRequest req, HttpServletResponse res) throws IOException {
    HttpSession session = req.getSession(false);
    if (session == null || !"1".equals(String.valueOf(session.getAttribute("oesSuper")))) {
      res.sendError(403);
      return;
    }
    boolean free = "1".equals(req.getParameter("free"));
    SiteAccess.setFree(req.getServletContext(), free);
    res.setContentType("text/plain;charset=UTF-8");
    res.getWriter().write(free ? "ok\tfree" : "ok\tpay");
  }

  private void savePayment(HttpServletRequest req, HttpServletResponse res) throws IOException {
    HttpSession session = req.getSession(false);
    Users sessionUser = session == null ? null : (Users) session.getAttribute("pk");
    String username;
    if (sessionUser != null && sessionUser.getUsername() != null) {
      username = sessionUser.getUsername();
    } else {
      username = clean(req.getParameter("username"));
      String password = req.getParameter("password");
      boolean known = reserved(username) || findStored(username, null) != null;
      if (username.length() < 3 || password == null || password.length() < 6 || (known && !passwordMatches(username, password))) {
        res.sendError(403);
        return;
      }
    }
    String plan = req.getParameter("plan");
    int months;
    try {
      months = Integer.parseInt(req.getParameter("months"));
    } catch (NumberFormatException bad) {
      res.sendError(400);
      return;
    }
    if ("school".equals(plan) || "live-class".equals(plan)) {
      if (months != 1 && months != 3 && months != 6 && months != 12) {
        months = 12;
      }
    } else if (!("family".equals(plan) && (months == 1 || months == 2 || months == 3 || months == 6 || months == 12))) {
      res.sendError(400);
      return;
    }
    String reference = clean(req.getParameter("reference"));
    String email = clean(req.getParameter("email"));
    if (reference.length() < 3) {
      res.sendError(400);
      return;
    }
    String moduleLabel = clean(req.getParameter("module"));
    String schoolName = clean(req.getParameter("school"));
    String amount = clean(req.getParameter("amount"));
    String method = clean(req.getParameter("method"));
    String requestedRole = clean(req.getParameter("role")).toLowerCase();
    long expires = System.currentTimeMillis() + months * 30L * 24L * 60L * 60L * 1000L;
    File file = paymentFile();
    if (file == null) {
      res.sendError(500);
      return;
    }
    file.getParentFile().mkdirs();
    StringBuilder kept = new StringBuilder();
    if (file.isFile()) {
      BufferedReader reader = new BufferedReader(new FileReader(file));
      try {
        String line;
        while ((line = reader.readLine()) != null) {
          if (line.startsWith(username + "\t")) continue;
          kept.append(line).append("\n");
        }
      } finally {
        reader.close();
      }
    }
    String gateway = clean(req.getParameter("gateway"));
    if (gateway.length() == 0) gateway = "paystack";
    String roleName = buyerRole(session, requestedRole, plan);
    String home = homeFor(req, roleName);
    if (sessionUser == null) {
      String createdRole = openBuyer(req, username, roleName, schoolName, email);
      if (createdRole == null) {
        res.sendError(403);
        return;
      }
      roleName = createdRole;
      home = homeFor(req, roleName);
      session = req.getSession(false);
    }
    OesPinAdminStore.Record pinRecord = new OesPinAdminStore.Record();
    pinRecord.username = username;
    pinRecord.role = roleName;
    pinRecord.school = schoolName;
    pinRecord.module = moduleLabel;
    pinRecord.period = periodLabel(months);
    pinRecord.amount = amount;
    pinRecord.method = method;
    pinRecord.reference = reference;
    pinRecord.email = email;
    pinRecord.created = stamp(System.currentTimeMillis());
    pinRecord.expires = stamp(expires);
    pinRecord.plan = plan;
    pinRecord.gateway = gateway;
    String token;
    try {
      token = OesPinAdminStore.issue(pinFile(), pinRecord).pin;
    } catch (IOException failed) {
      res.sendError(500);
      return;
    }
    kept.append(username).append("\t").append(token).append("\t").append(plan).append("\t").append(months).append("\t").append(expires).append("\t").append(reference).append("\t").append(email).append("\t").append(gateway).append("\n");
    BufferedWriter writer = new BufferedWriter(new FileWriter(file, false));
    try {
      writer.write(kept.toString());
    } finally {
      writer.close();
    }
    if (session != null) attachPayment(session, username);
    File mailLog =
        config == null
            ? null
            : new File(config.getServletContext().getRealPath("/WEB-INF/local-payment-emails.log"));
    boolean emailed =
        OesPaymentPinEmail.send(
            mailLog, email, token, months, expires, reference, plan, moduleLabel, schoolName);
    res.setContentType("text/plain;charset=UTF-8");
    res.getWriter().write("ok\t" + token + "\t" + expires + "\t" + (emailed ? "1" : "0")
        + "\t" + roleName + "\t" + home + "\tActivated\t" + amount + "\t" + method + "\t" + pinRecord.created);
  }

  private void myPin(HttpServletRequest req, HttpServletResponse res) throws IOException {
    HttpSession session = req.getSession(false);
    Users user = session == null ? null : (Users) session.getAttribute("pk");
    res.setContentType("text/plain;charset=UTF-8");
    if (user == null || user.getUsername() == null) return;
    java.util.List<OesPinAdminStore.Record> rows = OesPinAdminStore.list(pinFile());
    for (int i = 0; i < rows.size(); i++) {
      if (user.getUsername().equals(rows.get(i).username)) {
        res.getWriter().write(rows.get(i).line());
        return;
      }
    }
  }

  private String priorRole(String username) {
    java.util.List<OesPinAdminStore.Record> rows = OesPinAdminStore.list(pinFile());
    for (int i = 0; i < rows.size(); i++) {
      if (username.equals(rows.get(i).username) && rows.get(i).role.length() > 0) return rows.get(i).role;
    }
    return "";
  }

  private void listPins(HttpServletRequest req, HttpServletResponse res) throws IOException {
    HttpSession session = req.getSession(false);
    boolean allowed = session != null && ("1".equals(String.valueOf(session.getAttribute("oesSuper")))
        || "1".equals(String.valueOf(session.getAttribute("oesLocalAdmin"))));
    if (!allowed || "1".equals(String.valueOf(session.getAttribute("oesLocalStudent")))) {
      res.sendError(403);
      return;
    }
    java.util.List<OesPinAdminStore.Record> rows = OesPinAdminStore.list(pinFile());
    res.setContentType("text/plain;charset=UTF-8");
    StringBuilder body = new StringBuilder();
    for (int i = 0; i < rows.size(); i++) body.append(rows.get(i).line()).append('\n');
    res.getWriter().write(body.toString());
  }

  private String openBuyer(HttpServletRequest req, String username, String roleName, String schoolName, String email) throws IOException {
    String password = req.getParameter("password") == null ? "" : req.getParameter("password");
    if (password.length() < 6) return null;
    Users existing = findStored(username, null);
    if (existing != null) {
      if (findStored(username, password) == null) return null;
      String prior = priorRole(username);
      roleName = prior.length() == 0 ? "administrator" : prior;
    } else if (!reserved(username)) {
      String first = clean(req.getParameter("firstName"));
      String last = clean(req.getParameter("lastName"));
      if (first.length() == 0) first = username;
      if (last.length() == 0) last = "User";
      File file = accountFile();
      if (file == null) return null;
      file.getParentFile().mkdirs();
      BufferedWriter writer = new BufferedWriter(new FileWriter(file, true));
      try {
        writer.write(username + "\t" + password + "\t" + first + "\t" + last + "\t" + email + "\t" + schoolName);
        writer.newLine();
      } finally {
        writer.close();
      }
      existing = new Users();
      existing.setId(Integer.valueOf(5000 + (int) file.length()));
      existing.setUsername(username);
      existing.setFirstName(first);
      existing.setLastName(last);
      existing.setFullName(first + " " + last);
      existing.setEmail(email);
      existing.setParentName(schoolName);
    } else if (!passwordMatches(username, password)) {
      return null;
    } else {
      existing = reservedUser(username);
      roleName = existing.getRoleUserFk().getName().toLowerCase();
    }
    startBuyer(req, existing, roleName);
    return roleName;
  }

  private Users reservedUser(String username) {
    Users user = new Users();
    user.setUsername(username);
    Role role = new Role();
    if (SUPER_USERNAME.equals(username)) {
      user.setId(Integer.valueOf(5));
      user.setFirstName("Super");
      user.setLastName("Admin");
      user.setFullName("Super Admin");
      role.setName("Super Admin");
    } else if (PARENT_USERNAME.equals(username)) {
      user.setId(Integer.valueOf(2));
      user.setFirstName("Parent");
      user.setLastName("User");
      user.setFullName("Parent User");
      role.setName("Parent");
    } else if (STUDENT_USERNAME.equals(username)) {
      user.setId(Integer.valueOf(3));
      user.setFirstName("David");
      user.setLastName("Okafor");
      user.setFullName("David Okafor");
      role.setName("Student");
    } else if (TEACHER_USERNAME.equals(username)) {
      user.setId(Integer.valueOf(4));
      user.setFirstName("James");
      user.setLastName("Kelvin");
      user.setFullName("Mr. James Kelvin");
      role.setName("Teacher");
    } else {
      user.setId(Integer.valueOf(1));
      user.setFirstName("Admin");
      user.setLastName("User");
      user.setFullName("Admin User");
      role.setName("Administrator");
    }
    user.setRoleUserFk(role);
    return user;
  }

  private void startBuyer(HttpServletRequest req, Users user, String roleName) {
    Role role = new Role();
    String label = "Student";
    if ("administrator".equals(roleName)) label = "Administrator";
    else if ("teacher".equals(roleName)) label = "Teacher";
    else if ("parent".equals(roleName)) label = "Parent";
    else if ("superadmin".equals(roleName) || "super admin".equals(roleName)) label = "Super Admin";
    role.setName(label);
    user.setRoleUserFk(role);
    HttpSession session = req.getSession(true);
    session.setAttribute("pk", user);
    session.setAttribute("USER", user.getUsername());
    session.removeAttribute("oesSuper");
    session.removeAttribute("oesLocalAdmin");
    session.removeAttribute("oesSignedUpAdmin");
    session.removeAttribute("oesLocalTeacher");
    session.removeAttribute("oesLocalParent");
    session.removeAttribute("oesLocalStudent");
    if ("administrator".equals(roleName)) {
      session.setAttribute("oesLocalAdmin", "1");
      session.setAttribute("oesSignedUpAdmin", "1");
    } else if ("teacher".equals(roleName)) {
      session.setAttribute("oesLocalTeacher", "1");
    } else if ("parent".equals(roleName)) {
      session.setAttribute("oesLocalParent", "1");
    } else if ("superadmin".equals(roleName) || "super admin".equals(roleName)) {
      session.setAttribute("oesSuper", "1");
      session.setAttribute("oesLocalAdmin", "1");
    } else {
      session.setAttribute("oesLocalStudent", "1");
    }
  }

  private String buyerRole(HttpSession session, String requested, String plan) {
    if (session != null && session.getAttribute("pk") != null) {
      if ("1".equals(String.valueOf(session.getAttribute("oesSuper")))) return "superadmin";
      if ("1".equals(String.valueOf(session.getAttribute("oesLocalTeacher")))) return "teacher";
      if ("1".equals(String.valueOf(session.getAttribute("oesLocalParent")))) return "parent";
      if ("1".equals(String.valueOf(session.getAttribute("oesLocalStudent")))) return "student";
      return "administrator";
    }
    if ("teacher".equals(requested) || "parent".equals(requested) || "student".equals(requested) || "administrator".equals(requested)) {
      return requested;
    }
    return "school".equals(plan) ? "administrator" : "student";
  }

  private String homeFor(HttpServletRequest req, String roleName) {
    String ctx = req.getContextPath();
    if ("teacher".equals(roleName)) return ctx + "/new/teacherhome.jsp";
    if ("parent".equals(roleName)) return ctx + "/new/parenthome.jsp";
    if ("student".equals(roleName)) return ctx + "/new/studenthome.jsp";
    return ctx + "/new/admindash.jsp";
  }

  private String periodLabel(int months) {
    if (months == 12) return "1 Year";
    if (months == 1) return "1 Month";
    return months + " Months";
  }

  private String stamp(long millis) {
    java.text.SimpleDateFormat format = new java.text.SimpleDateFormat("dd MMM yyyy, hh:mm a");
    return format.format(new java.util.Date(millis));
  }

  private File pinFile() {
    if (config == null) return null;
    String path = config.getServletContext().getRealPath("/WEB-INF/pinadmin.tsv");
    return path == null ? null : new File(path);
  }

  private void attachPayment(HttpSession session, String username) {
    String[] pay = findPayment(username);
    if (pay == null) return;
    session.setAttribute("oesPayToken", pay[1]);
    session.setAttribute("oesPayPlan", pay[2]);
    session.setAttribute("oesPayMonths", pay[3]);
    session.setAttribute("oesPayExpires", pay[4]);
    session.setAttribute("oesPayReference", pay[5]);
    try {
      if (Long.parseLong(pay[4]) > System.currentTimeMillis()) session.setAttribute("oesPaid", "1");
    } catch (NumberFormatException ignored) {}
  }

  private String[] findPayment(String username) {
    File file = paymentFile();
    if (file == null || !file.isFile() || username == null) return null;
    String[] found = null;
    BufferedReader reader = null;
    try {
      reader = new BufferedReader(new FileReader(file));
      String line;
      while ((line = reader.readLine()) != null) {
        String[] parts = line.split("\t", -1);
        if (parts.length >= 6 && username.equals(parts[0])) found = parts;
      }
    } catch (IOException ignored) {
      return null;
    } finally {
      if (reader != null) try { reader.close(); } catch (IOException ignored) {}
    }
    return found;
  }

  private boolean passwordMatches(String username, String password) {
    if (username == null || password == null) return false;
    if (SUPER_USERNAME.equals(username) && SUPER_PASSWORD.equals(password)) return true;
    if (USERNAME.equals(username) && PASSWORD.equals(password)) return true;
    if (PARENT_USERNAME.equals(username) && PARENT_PASSWORD.equals(password)) return true;
    if (STUDENT_USERNAME.equals(username) && STUDENT_PASSWORD.equals(password)) return true;
    if (TEACHER_USERNAME.equals(username) && TEACHER_PASSWORD.equals(password)) return true;
    return findStored(username, password) != null;
  }

  private File paymentFile() {
    if (config == null) return null;
    String path = config.getServletContext().getRealPath("/WEB-INF/local-payments.txt");
    return path == null ? null : new File(path);
  }

  private Users findStored(String username, String password) {
    File file = accountFile();
    if (file == null || !file.isFile() || username == null) return null;
    BufferedReader reader = null;
    try {
      reader = new BufferedReader(new FileReader(file));
      String line;
      while ((line = reader.readLine()) != null) {
        String[] parts = line.split("\t", -1);
        if (parts.length < 6 || !username.equals(parts[0])) continue;
        if (password != null && !password.equals(parts[1])) return null;
        Users user = new Users();
        user.setId(Integer.valueOf(5000 + (parts[0].hashCode() & 0x7fffffff) % 100000));
        user.setUsername(parts[0]);
        user.setFirstName(parts[2]);
        user.setLastName(parts[3]);
        user.setFullName(parts[2] + " " + parts[3]);
        user.setEmail(parts[4]);
        user.setParentName(parts[5]);
        return user;
      }
    } catch (IOException ignored) {
      return null;
    } finally {
      if (reader != null) try { reader.close(); } catch (IOException ignored) {}
    }
    return null;
  }

  private File accountFile() {
    if (config == null) return null;
    String path = config.getServletContext().getRealPath("/WEB-INF/local-admins.txt");
    return path == null ? null : new File(path);
  }

  private boolean reserved(String username) {
    return SUPER_USERNAME.equalsIgnoreCase(username)
        || USERNAME.equalsIgnoreCase(username)
        || PARENT_USERNAME.equalsIgnoreCase(username)
        || STUDENT_USERNAME.equalsIgnoreCase(username)
        || TEACHER_USERNAME.equalsIgnoreCase(username);
  }

  private String clean(String value) {
    if (value == null) return "";
    return value.replace("\t", " ").replace("\r", " ").replace("\n", " ").trim();
  }

  public void destroy() {}

  private boolean databasePresent() {
    try {
      Class.forName("javax.persistence.EntityManager");
      return true;
    } catch (ClassNotFoundException missing) {
      return false;
    }
  }
}
