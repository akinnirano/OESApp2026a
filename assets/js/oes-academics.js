(function (global) {
  var KEY = "oes-academics-v1";
  var lastNotice = "";
  var CLASS_STUDENTS = [
    {name: "Adaeze Nwosu", cls: "JSS 1A", email: "adaeze.nwosu@greenfieldschool.edu.ng"},
    {name: "Sarah James", cls: "JSS 1B", email: "sarah.james@greenfieldschool.edu.ng"},
    {name: "David Okafor", cls: "JSS 2A", email: "david.okafor@greenfieldschool.edu.ng"},
    {name: "Tunde Bakare", cls: "JSS 2B", email: "tunde.bakare@greenfieldschool.edu.ng"},
    {name: "Blessing Adeyemi", cls: "JSS 3A", email: "blessing.adeyemi@greenfieldschool.edu.ng", status: "On leave"},
    {name: "Grace Paul", cls: "JSS 3A", email: "grace.paul@greenfieldschool.edu.ng"},
    {name: "Emmanuel John", cls: "SS 1A", email: "emmanuel.john@greenfieldschool.edu.ng"},
    {name: "Ngozi Okonkwo", cls: "SS 1A", email: "ngozi.okonkwo@greenfieldschool.edu.ng"},
    {name: "Ibrahim Sule", cls: "SS 2A", email: "ibrahim.sule@greenfieldschool.edu.ng"}
  ];

  function seed() {
    return {
      curriculum: [
        {id: "c1", subject: "Mathematics", cls: "JSS 2A", topic: "Fractions", week: "Week 6", status: "Approved", by: "Mr. James Kelvin"},
        {id: "c2", subject: "English", cls: "JSS 1B", topic: "Essay writing", week: "Week 6", status: "Approved", by: "Mrs. Sarah Johnson"},
        {id: "c3", subject: "Basic Science", cls: "JSS 2A", topic: "Living things", week: "Week 6", status: "Approved", by: "Mrs. Fatima Bello"},
        {id: "c4", subject: "Civic Education", cls: "SS 1A", topic: "Citizenship", week: "Week 6", status: "Approved", by: "Mr. Chinedu Okafor"}
      ],
      lectures: [
        {id: "l1", title: "Fractions in everyday life", cls: "JSS 2A", subject: "Mathematics", topic: "Fractions", youtube: "M7lc1UVf-VE", note: "Starter lesson for week 6.", status: "Approved", by: "Mr. James Kelvin"},
        {id: "l2", title: "Living things around us", cls: "JSS 2A", subject: "Basic Science", topic: "Living things", youtube: "", note: "Waiting for the school administrator.", status: "Pending review", by: "Mr. James Kelvin"},
        {id: "l3", title: "Paragraphs that persuade", cls: "JSS 2A", subject: "English", topic: "Essay writing", youtube: "", note: "Write one paragraph and read it aloud.", status: "Approved", by: "Mrs. Sarah Johnson"},
        {id: "l4", title: "Citizens in our community", cls: "JSS 2A", subject: "Civic Education", topic: "Citizenship", youtube: "", note: "Name three duties of a good citizen.", status: "Approved", by: "Mr. Chinedu Okafor"},
        {id: "l5", title: "Crops around the school", cls: "JSS 2A", subject: "Agric Science", topic: "Crop production", youtube: "", note: "List the crops grown near the school.", status: "Approved", by: "Mr. Peter Obi"}
      ],
      health: [
        {id: "h1", student: "Grace Paul", cls: "JSS 3A", note: "Headache, resting", clinic: "Open", status: "Approved", by: "School clinic"},
        {id: "h2", student: "Samuel Ade", cls: "JSS 2B", note: "Returned to class", clinic: "Closed", status: "Approved", by: "School clinic"}
      ],
      assignments: [
        {id: "a1", title: "Fractions worksheet", cls: "JSS 2A", subject: "Mathematics", due: "Today", status: "Approved", by: "Mr. James Kelvin", submissions: {}}
      ],
      tests: [
        {id: "t1", title: "Mathematics CA", cls: "JSS 2A", subject: "Mathematics", when: "14 Jun, 10:00 AM", status: "Approved", by: "School Administrator", attempts: [], questions: [{prompt: "What is 1/2 + 1/4?", choices: ["1/4", "2/6", "3/4"], answer: "3/4"}]}
      ],
      attendance: []
    };
  }

  function load() {
    try {
      var raw = localStorage.getItem(KEY);
      if (!raw) {
        var first = seed();
        localStorage.setItem(KEY, JSON.stringify(first));
        return first;
      }
      var parsed = JSON.parse(raw);
      var base = seed();
      Object.keys(base).forEach(function (key) {
        if (!parsed[key]) parsed[key] = base[key];
      });
      if (parsed.lectures) {
        base.lectures.forEach(function (item) {
          if (!parsed.lectures.some(function (row) { return row.id === item.id; })) parsed.lectures.push(item);
        });
      }
      if (parsed.tests) {
        base.tests.forEach(function (item) {
          var found = null;
          parsed.tests.forEach(function (row) { if (row.id === item.id) found = row; });
          if (!found) parsed.tests.push(item);
          else if ((!found.questions || !found.questions.length) && item.questions) found.questions = item.questions;
        });
      }
      return parsed;
    } catch (ignore) {
      return seed();
    }
  }

  function save(data) {
    try { localStorage.setItem(KEY, JSON.stringify(data)); } catch (ignore) {}
  }

  function esc(value) {
    return String(value == null ? "" : value).replace(/[&<>"]/g, function (ch) {
      return {"&": "&amp;", "<": "&lt;", ">": "&gt;", "\"": "&quot;"}[ch];
    });
  }

  function youtubeId(value) {
    var text = String(value || "").trim();
    var match = text.match(/(?:youtu\.be\/|youtube\.com\/(?:watch\?v=|embed\/|shorts\/))([A-Za-z0-9_-]{6,})/);
    if (match) return match[1];
    if (/^[A-Za-z0-9_-]{6,}$/.test(text)) return text;
    return "";
  }

  function embed(id, title) {
    if (!id) return "<p class='m-0 text-sm text-[#6b7f93]'>Add a YouTube link or video id to preview this lecture.</p>";
    return "<div class='relative aspect-video overflow-hidden rounded-2xl bg-black'><iframe class='absolute inset-0 h-full w-full' src='https://www.youtube.com/embed/" + esc(id) + "' title='" + esc(title || "Lecture") + "' allow='accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture' allowfullscreen></iframe></div>";
  }

  function badge(status) {
    var tone = status === "Approved" || status === "Closed" ? "bg-[#e8f8ee] text-[#159447]" : status === "Returned" ? "bg-[#ffe8ee] text-[#e11d48]" : "bg-[#fff4e5] text-[#d97706]";
    return "<span class='rounded-full px-2 py-0.5 text-xs font-bold " + tone + "'>" + esc(status) + "</span>";
  }

  function kindName(view) {
    if (view === "exams") return "tests";
    return view;
  }

  function spec(view) {
    var kind = kindName(view);
    var all = {
      curriculum: {title: "Curriculum", lead: "Teachers build the scheme of work. Administrators review it before it is published.", columns: ["Subject", "Class", "Topic", "Week", "Status", ""]},
      lectures: {title: "Lectures", lead: "A teacher creates the lesson for a class, term and session, and can attach written notes or a PDF. The lecture agent emails that class and the administrator, and adds the lesson to the curriculum.", columns: ["Lecture", "Class", "Subject", "Status", ""]},
      health: {title: "Health", lead: "Clinic notes for the school. Teachers record them and administrators review them.", columns: ["Student", "Class", "Note", "Status", ""]},
      assignments: {title: "Assignments", lead: "Teachers set the work. Administrators review it, then students can submit it.", columns: ["Title", "Class", "Subject", "Due", "Status", ""]},
      tests: {title: "Tests & Exams", lead: "Teachers set the paper. Administrators review it, then students can take it.", columns: ["Paper", "Class", "Subject", "When", "Status", ""]},
      attendance: {title: "Attendance", lead: "Student actions on OES are recorded here as attendance performance, with the marks taken by teachers.", columns: ["Student", "Class", "Status", ""]}
    };
    return all[kind] || null;
  }

  function list(view) {
    return load()[kindName(view)] || [];
  }

  function rows(view) {
    return list(view).map(function (item) {
      if (view === "curriculum") return [item.subject, item.cls, item.topic, item.week, item.status, item.id];
      if (view === "lectures") return [item.title, item.cls, item.subject, item.status, item.id];
      if (view === "health") return [item.student, item.cls, item.note, item.status, item.id];
      if (view === "assignments") return [item.title, item.cls, item.subject, item.due, item.status, item.id];
      if (view === "exams") return [item.title, item.cls, item.subject, item.when, item.status + (item.attempts && item.attempts.length ? " · " + item.attempts.length + " taken" : ""), item.id];
      return [item.student, item.cls, item.status + (item.note ? " · " + item.note : (item.by ? " · " + item.by : "")), item.id];
    });
  }

  function find(view, id) {
    var items = list(view);
    for (var i = 0; i < items.length; i++) if (items[i].id === id) return items[i];
    return null;
  }

  function classes() {
    var seen = {};
    list("curriculum").forEach(function (item) { seen[item.cls] = true; });
    ["JSS 1A", "JSS 1B", "JSS 2A", "JSS 2B", "JSS 3A", "SS 1A", "SS 2A"].forEach(function (cls) { seen[cls] = true; });
    return Object.keys(seen);
  }

  function topicsFor(cls) {
    return list("curriculum").filter(function (item) { return !cls || item.cls === cls; });
  }

  function currentSession() {
    var box = document.getElementById("sessionSelect");
    return box && box.value ? box.value : "2024/2025";
  }

  function schoolAdmin() {
    return "admin@greenfieldschool.edu.ng";
  }

  function withAdministrators(students) {
    var list = students.slice();
    function add(name, email) {
      email = String(email || "").toLowerCase();
      if (email.indexOf("@") < 0) return;
      if (list.some(function (person) { return person.email.toLowerCase() === email; })) return;
      list.push({name: name, email: email});
    }
    add("School administrator", schoolAdmin());
    var role = document.body ? document.body.getAttribute("data-role") : "";
    var email = document.body ? document.body.getAttribute("data-email") : "";
    if (role === "administrator" || role === "teacher") add("Administrator", email);
    return list;
  }

  function classStudents(cls, session, term) {
    var seen = {};
    var list = [];
    function add(person) {
      if (!person || person.cls !== cls) return;
      if (person.status && /leave/i.test(person.status)) return;
      if (person.session && person.session !== session) return;
      if (person.term && person.term !== term) return;
      var email = person.email || (String(person.name || "").toLowerCase().replace(/[^a-z]+/g, ".").replace(/^\.|\.$/g, "") + "@greenfieldschool.edu.ng");
      if (!person.name || email.indexOf("@") < 0 || seen[email]) return;
      seen[email] = true;
      list.push({name: person.name, email: email});
    }
    CLASS_STUDENTS.forEach(add);
    try {
      JSON.parse(localStorage.getItem("oes-student-register-v1") || "[]").forEach(add);
    } catch (ignore) {}
    return list;
  }

  function appendCurriculum(record) {
    var data = load();
    var topic = record.title || record.topic;
    var exists = data.curriculum.some(function (item) {
      return item.lectureId === record.id || (item.cls === record.cls && item.subject === record.subject && item.topic === topic && item.session === record.session && item.term === record.term);
    });
    if (exists) return false;
    data.curriculum.unshift({
      id: "c" + Date.now(),
      subject: record.subject,
      cls: record.cls,
      topic: topic,
      week: (record.term || "") + " · " + (record.session || ""),
      session: record.session,
      term: record.term,
      status: record.status,
      by: record.by,
      lectureId: record.id
    });
    save(data);
    return true;
  }

  function notifyLecture(record, students) {
    var body = new URLSearchParams();
    body.set("title", record.title || "");
    body.set("cls", record.cls || "");
    body.set("subject", record.subject || "");
    body.set("topic", record.topic || "");
    body.set("session", record.session || "");
    body.set("term", record.term || "");
    body.set("by", record.by || "");
    body.set("admin", schoolAdmin());
    body.set("students", students.map(function (person) { return person.email + "\t" + person.name; }).join("\n"));
    var root = (typeof ctx === "string" ? ctx : "") + "/lecture-notice";
    return fetch(root, {method: "POST", headers: {"Content-Type": "application/x-www-form-urlencoded"}, body: body.toString(), credentials: "same-origin"}).then(function (res) {
      return res.text().then(function (text) { return {ok: res.ok, text: text}; });
    });
  }

  function area(name, value, placeholder) {
    return "<textarea name='" + name + "' placeholder='" + esc(placeholder || "") + "' class='mt-1 h-24 w-full rounded-xl border border-[#e6eef5] px-3 py-2 text-sm'>" + esc(value || "") + "</textarea>";
  }

  function notesLink(item) {
    if (!item || !item.fileUrl) return "";
    return "<a class='mt-3 inline-flex h-10 items-center rounded-xl border border-[#d7dde5] px-4 text-sm font-bold text-[#1a73e8]' href='" + esc(item.fileUrl) + "' target='_blank' rel='noopener'>Open " + esc(item.fileName || "notes") + "</a>";
  }

  function field(label, html) {
    return "<label class='block text-sm font-semibold'>" + label + html + "</label>";
  }

  function input(name, value, placeholder) {
    return "<input name='" + name + "' value='" + esc(value || "") + "' placeholder='" + esc(placeholder || "") + "' class='mt-1 h-10 w-full rounded-xl border border-[#e6eef5] px-3 text-sm'>";
  }

  function select(name, options, selected) {
    return "<select name='" + name + "' class='mt-1 h-10 w-full rounded-xl border border-[#e6eef5] bg-white px-3 text-sm'>" + options.map(function (option) {
      var value = typeof option === "string" ? option : option.value;
      var label = typeof option === "string" ? option : option.label;
      return "<option value='" + esc(value) + "'" + (value === selected ? " selected" : "") + ">" + esc(label) + "</option>";
    }).join("") + "</select>";
  }

  function formFields(view, item) {
    item = item || {};
    var cls = classes();
    if (view === "curriculum") {
      return field("Subject", input("subject", item.subject, "Mathematics")) + field("Class", select("cls", cls, item.cls || "JSS 2A")) + field("Topic", input("topic", item.topic, "Fractions")) + field("Week", input("week", item.week, "Week 6"));
    }
    if (view === "lectures") {
      var topics = topicsFor(item.cls || "JSS 2A");
      var topicOptions = topics.length ? topics.map(function (topic) { return {value: topic.topic + "|" + topic.subject, label: topic.subject + " · " + topic.topic}; }) : [{value: "Fractions|Mathematics", label: "Mathematics · Fractions"}];
      var attached = item.fileUrl ? "<p class='m-0 text-xs text-[#6b7f93]'>Current file: <a class='font-bold text-[#1a73e8]' href='" + esc(item.fileUrl) + "' target='_blank' rel='noopener'>" + esc(item.fileName || "Notes") + "</a>. Choose another file to replace it.</p>" : "<p class='m-0 text-xs text-[#6b7f93]'>PDF, Word, or a plain text file. Up to 8 MB.</p>";
      return field("Class", select("cls", cls, item.cls || "JSS 2A")) + field("Session", select("session", ["2023/2024", "2024/2025", "2025/2026"], item.session || currentSession())) + field("Term", select("term", ["First term", "Second term", "Third term"], item.term || "Third term")) + field("Curriculum topic", select("topic", topicOptions, item.topic ? item.topic + "|" + item.subject : topicOptions[0].value)) + field("Lecture title", input("title", item.title, "Fractions in everyday life")) + field("YouTube link or video id", input("youtube", item.youtube, "https://www.youtube.com/watch?v=")) + field("Written notes", area("note", item.note, "What the class should read or do")) + "<label class='block text-sm font-semibold'>Notes or PDF<input name='notesFile' type='file' accept='.pdf,.txt,.doc,.docx,application/pdf' class='mt-1 block w-full text-sm file:mr-3 file:rounded-lg file:border-0 file:bg-[#e8f8ee] file:px-3 file:py-2 file:text-sm file:font-bold file:text-[#159447]'></label>" + attached;
    }
    if (view === "health") {
      return field("Student", input("student", item.student, "Grace Paul")) + field("Class", select("cls", cls, item.cls || "JSS 2A")) + field("Note", input("note", item.note, "Headache, resting")) + field("Clinic", select("clinic", ["Open", "Closed"], item.clinic || "Open"));
    }
    if (view === "assignments") {
      return field("Title", input("title", item.title, "Fractions worksheet")) + field("Class", select("cls", cls, item.cls || "JSS 2A")) + field("Subject", input("subject", item.subject, "Mathematics")) + field("Due", input("due", item.due, "Friday"));
    }
    if (view === "exams") {
      return field("Paper", input("title", item.title, "Mathematics CA")) + field("Class", select("cls", cls, item.cls || "JSS 2A")) + field("Subject", input("subject", item.subject, "Mathematics")) + field("When", input("when", item.when, "14 Jun, 10:00 AM")) + field("Questions", area("questions", questionLines(item.questions), "Question | first choice | second choice | correct choice")) + "<p class='m-0 text-xs text-[#6b7f93]'>One question on each line. Put the correct choice last.</p>";
    }
    return field("Student", input("student", item.student, "David Okafor")) + field("Class", select("cls", cls, item.cls || "JSS 2A")) + field("Mark", select("status", ["Present", "Late", "Absent"], item.status || "Present"));
  }

  function studio(role, view, editing) {
    var info = spec(view);
    var teacher = role !== "administrator";
    var verb = editing ? "Update" : (view === "attendance" ? "Save mark" : (teacher ? "Send for review" : "Publish"));
    var notice = lastNotice ? "<p class='m-0 mt-3 rounded-xl bg-[#e8f8ee] px-3 py-2 text-sm font-semibold text-[#159447]'>" + esc(lastNotice) + "</p>" : "";
    return "<div class='grid items-start gap-4 lg:grid-cols-[minmax(16rem,22rem)_1fr]'><form id='academicForm' class='rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm' data-editing='" + esc(editing && editing.id || "") + "'><p class='m-0 text-xs font-bold uppercase text-[#159447]'>" + (teacher ? "Teacher" : "Administrator") + "</p><h3 class='m-0 mt-1 text-base font-extrabold'>" + (editing ? "Edit " : "New ") + esc(info.title.replace(/s$/, "").toLowerCase()) + "</h3><p class='m-0 mt-1 text-xs leading-relaxed text-[#6b7f93]'>" + esc(info.lead) + "</p><div class='mt-3 grid gap-3'>" + formFields(view, editing) + "</div><div class='mt-3 flex gap-2'><button class='h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white' type='submit'>" + verb + "</button>" + (editing ? "<button class='h-10 rounded-xl border border-[#e6eef5] px-3 text-sm font-bold' type='button' data-ac-cancel>Cancel</button>" : "") + "</div><p id='academicMsg' class='m-0 mt-2 hidden text-sm font-semibold text-[#159447]'></p></form><div id='academicPreview' class='rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm'>" + (view === "lectures" ? embed(editing && editing.youtube, editing && editing.title) : "<p class='m-0 text-sm text-[#6b7f93]'>Approved work appears on the student profile for that class. Attendance marks show on the administrator attendance list. Students can submit an assignment and take a test after it is approved.</p>") + "</div></div>" + notice;
  }

  function readForm(form, view, actor, role) {
    var data = {};
    ["subject", "cls", "topic", "week", "title", "youtube", "student", "note", "clinic", "due", "when", "status", "session", "term", "questions"].forEach(function (name) {
      var el = form.elements[name];
      if (el) data[name] = el.value.trim();
    });
    if (view === "lectures") {
      var parts = (data.topic || "").split("|");
      data.topic = parts[0] || "";
      data.subject = parts[1] || data.subject || "";
      data.youtube = youtubeId(data.youtube);
    }
    data.by = actor || (role === "administrator" ? "School Administrator" : "Teacher");
    if (view === "attendance") data.status = data.status || "Present";
    else if (view === "health") data.status = role === "administrator" ? "Approved" : "Pending review";
    else data.status = role === "administrator" || view === "attendance" ? "Approved" : "Pending review";
    if (view === "assignments") data.submissions = {};
    if (view === "exams") {
      data.questions = parseQuestions(data.questions);
      data.attempts = [];
    }
    return data;
  }

  function upsert(view, record, id) {
    var data = load();
    var key = kindName(view);
    var items = data[key];
    if (id) {
      for (var i = 0; i < items.length; i++) if (items[i].id === id) {
        record.id = id;
        record.submissions = items[i].submissions || record.submissions;
        record.attempts = items[i].attempts || record.attempts;
        if (!record.fileUrl && items[i].fileUrl) {
          record.fileUrl = items[i].fileUrl;
          record.fileName = items[i].fileName;
        }
        items[i] = record;
        save(data);
        return record;
      }
    }
    record.id = key.slice(0, 1) + Date.now();
    items.unshift(record);
    save(data);
    return record;
  }

  function remove(view, id) {
    var data = load();
    var key = kindName(view);
    data[key] = data[key].filter(function (item) { return item.id !== id; });
    save(data);
  }

  function review(view, id, decision) {
    var data = load();
    var items = data[kindName(view)] || [];
    for (var i = 0; i < items.length; i++) if (items[i].id === id) items[i].status = decision === "return" ? "Returned" : "Approved";
    save(data);
  }

  function recordAttendance(entry) {
    var data = load();
    data.attendance.unshift({
      id: "m" + Date.now(),
      student: entry.student,
      cls: entry.cls,
      status: entry.status,
      by: entry.by || "Teacher",
      when: "Today"
    });
    save(data);
  }

  function performanceStamp(date) {
    var months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    var hour = date.getHours();
    var minute = date.getMinutes();
    var suffix = hour >= 12 ? "PM" : "AM";
    hour = hour % 12 || 12;
    return date.getDate() + " " + months[date.getMonth()] + " " + date.getFullYear() + ", " + hour + ":" + (minute < 10 ? "0" : "") + minute + " " + suffix;
  }

  function logPerformance(entry) {
    if (!entry || !entry.student) return;
    var data = load();
    var action = String(entry.action || "Activity").trim();
    var detail = String(entry.detail || "").trim();
    var note = detail ? action + " · " + detail : action;
    var now = Date.now();
    var duplicate = (data.attendance || []).some(function (item) {
      return item.kind === "performance" && item.student === entry.student && item.note === note && item.at && (now - item.at) < 20000;
    });
    if (duplicate) return;
    data.attendance = data.attendance || [];
    data.attendance.unshift({
      id: "p" + now,
      student: entry.student,
      cls: entry.cls || "",
      status: "Present",
      by: "Student activity",
      note: note,
      action: action,
      kind: "performance",
      when: performanceStamp(new Date(now)),
      at: now
    });
    if (data.attendance.length > 300) data.attendance.length = 300;
    save(data);
  }

  function buttons(role, view, item) {
    if (role === "student") return "";
    var html = "";
    if (view === "lectures" && item.fileUrl) html += "<a class='mr-1 inline-block rounded-lg border border-[#d7dde5] px-2 py-1 text-xs font-bold text-[#1a73e8]' href='" + esc(item.fileUrl) + "' target='_blank' rel='noopener'>Notes</a>";
    if (view === "lectures" && item.youtube) html += "<button class='mr-1 rounded-lg border border-[#b7e7c8] px-2 py-1 text-xs font-bold text-[#159447]' type='button' data-ac-play='" + esc(item.id) + "'>Play</button>";
    if (role === "administrator" && item.status === "Pending review") {
      html += "<button class='mr-1 rounded-lg bg-[#159447] px-2 py-1 text-xs font-bold text-white' type='button' data-ac-review='approve' data-ac-id='" + esc(item.id) + "'>Approve</button>";
      html += "<button class='mr-1 rounded-lg border border-[#f3c1cb] px-2 py-1 text-xs font-bold text-[#e11d48]' type='button' data-ac-review='return' data-ac-id='" + esc(item.id) + "'>Return</button>";
    }
    if (view !== "attendance") html += "<button class='mr-1 rounded-lg border border-[#e6eef5] px-2 py-1 text-xs font-bold' type='button' data-ac-edit='" + esc(item.id) + "'>Edit</button>";
    html += "<button class='rounded-lg border border-[#f3c1cb] px-2 py-1 text-xs font-bold text-[#e11d48]' type='button' data-ac-delete='" + esc(item.id) + "'>Delete</button>";
    return html;
  }

  function actionCell(role, view, id) {
    var item = find(view, id);
    if (!item) return "";
    return "<td class='px-3 py-3 whitespace-nowrap'>" + buttons(role, view, item) + "</td>";
  }

  function statusCell(status) {
    var plain = String(status || "");
    var word = plain.split(" · ")[0];
    if (word === "Approved" || word === "Pending review" || word === "Returned") return badge(word) + (plain.indexOf(" · ") > 0 ? " <span class='text-xs text-[#6b7f93]'>" + esc(plain.slice(plain.indexOf("·"))) + "</span>" : "");
    return esc(plain);
  }

  function mount(el, role, view, actor, editing) {
    if (!el) return;
    el.classList.remove("hidden");
    el.innerHTML = studio(role, view, editing);
    var youtube = el.querySelector("[name=youtube]");
    if (youtube) youtube.addEventListener("input", function () {
      var preview = document.getElementById("academicPreview");
      if (preview) preview.innerHTML = embed(youtubeId(youtube.value), "Lecture preview");
    });
    var classBox = el.querySelector("[name=cls]");
    var topicBox = el.querySelector("[name=topic]");
    if (view === "lectures" && classBox && topicBox) classBox.addEventListener("change", function () {
      var topics = topicsFor(classBox.value);
      topicBox.innerHTML = (topics.length ? topics : [{topic: "Fractions", subject: "Mathematics"}]).map(function (topic) {
        return "<option value='" + esc(topic.topic + "|" + topic.subject) + "'>" + esc(topic.subject + " · " + topic.topic) + "</option>";
      }).join("");
    });
    el.querySelector("#academicForm").addEventListener("submit", function (event) {
      event.preventDefault();
      var form = event.target;
      var editingId = form.getAttribute("data-editing");
      var record = readForm(form, view, actor, role);
      if (view === "lectures" && !record.title) return;
      var fileInput = form.elements.notesFile;
      var file = fileInput && fileInput.files ? fileInput.files[0] : null;
      function commit() {
        var created = !editingId;
        var saved = upsert(view, record, editingId);
        if (view === "lectures" && created) {
          appendCurriculum(saved);
          var classList = classStudents(saved.cls, saved.session, saved.term);
          var pupils = withAdministrators(classList);
          lastNotice = "Lecture created for " + saved.cls + ", " + saved.term + ", " + saved.session + ". Added to the curriculum. The lecture agent is emailing " + classList.length + " student" + (classList.length === 1 ? "" : "s") + " and the administrator.";
          notifyLecture(saved, pupils).then(function (result) {
            var match = result.ok ? String(result.text || "").match(/sent=(\d+)/) : null;
            var mailed = match ? parseInt(match[1], 10) : pupils.length;
            lastNotice = result.ok
              ? "Lecture created for " + saved.cls + ", " + saved.term + ", " + saved.session + ". Added to the curriculum. The lecture agent emailed " + mailed + (mailed === 1 ? " person" : " people") + ", including the class and the administrator."
              : "Lecture created and added to the curriculum. The email could not be sent.";
            if (global.oesAcademicsRefresh) global.oesAcademicsRefresh();
          }).catch(function () {
            lastNotice = "Lecture created and added to the curriculum. The email could not be sent.";
            if (global.oesAcademicsRefresh) global.oesAcademicsRefresh();
          });
        }
        var msg = document.getElementById("academicMsg");
        if (msg) {
          msg.classList.remove("hidden");
          msg.textContent = role === "administrator" || view === "attendance" ? "Saved." : "Sent to the school administrator for review.";
        }
        if (global.oesAcademicsRefresh) global.oesAcademicsRefresh();
      }
      if (view === "lectures" && file) {
        var ext = (file.name.split(".").pop() || "").toLowerCase();
        var msg = document.getElementById("academicMsg");
        if (["pdf", "txt", "doc", "docx"].indexOf(ext) < 0 || file.size > 8 * 1024 * 1024) {
          if (msg) { msg.classList.remove("hidden"); msg.textContent = "Choose a PDF, Word, or text file up to 8 MB."; }
          return;
        }
        if (msg) { msg.classList.remove("hidden"); msg.textContent = "Uploading notes…"; }
        var body = new FormData();
        body.append("file", file, file.name);
        fetch((typeof ctx === "string" ? ctx : "") + "/lecture-note", {method: "POST", body: body, credentials: "same-origin"}).then(function (res) {
          return res.json().then(function (data) { data.ok = res.ok; return data; }, function () { return {ok: false}; });
        }).then(function (saved) {
          if (!saved.ok || !saved.url) {
            if (msg) msg.textContent = "The notes file could not be uploaded.";
            return;
          }
          record.fileUrl = saved.url;
          record.fileName = saved.name || file.name;
          commit();
        }).catch(function () {
          if (msg) msg.textContent = "The notes file could not be uploaded.";
        });
        return;
      }
      commit();
    });
  }

  function handle(event, role, view) {
    var target = event.target;
    if (target && target.nodeType !== 1) target = target.parentElement;
    if (!target || !target.closest) return false;
    if (target.closest("[data-ac-cancel]")) {
      if (global.oesAcademicsRefresh) global.oesAcademicsRefresh();
      return true;
    }
    var edit = target.closest("[data-ac-edit]");
    if (edit) {
      mount(document.getElementById("academicsStudio"), role, view, "", find(view, edit.getAttribute("data-ac-edit")));
      return true;
    }
    var drop = target.closest("[data-ac-delete]");
    if (drop) {
      remove(view, drop.getAttribute("data-ac-delete"));
      if (global.oesAcademicsRefresh) global.oesAcademicsRefresh();
      return true;
    }
    var decision = target.closest("[data-ac-review]");
    if (decision && role === "administrator") {
      review(view, decision.getAttribute("data-ac-id"), decision.getAttribute("data-ac-review"));
      if (global.oesAcademicsRefresh) global.oesAcademicsRefresh();
      return true;
    }
    var play = target.closest("[data-ac-play]");
    if (play) {
      var item = find(view, play.getAttribute("data-ac-play"));
      var preview = document.getElementById("academicPreview");
      if (item && preview) preview.innerHTML = "<h3 class='m-0 mb-3 font-extrabold'>" + esc(item.title) + "</h3>" + embed(item.youtube, item.title) + notesLink(item) + "<p class='m-0 mt-2 text-xs text-[#6b7f93]'>" + esc(item.cls) + " · " + esc(item.subject) + " · " + esc(item.topic || "") + "</p>";
      return true;
    }
    return false;
  }

  function classScope(value) {
    var text = String(value || "").trim().toLowerCase().replace(/\s+/g, " ");
    var parts = text.match(/^([a-z]+)\s*(\d+)\s*([a-z])?$/);
    if (!parts) return {key: text, level: text};
    return {key: parts[1] + " " + parts[2] + (parts[3] || ""), level: parts[1] + " " + parts[2]};
  }
  function sameClassScope(studentClass, lessonClass) {
    var student = classScope(studentClass);
    var lesson = classScope(lessonClass);
    if (!student.key || !lesson.key) return false;
    return student.key === lesson.key || student.level === lesson.level;
  }
  function forStudent(cls, student) {
    var data = load();
    function ok(item) { return sameClassScope(cls, item.cls) && item.status === "Approved"; }
    return {
      lectures: data.lectures.filter(ok),
      assignments: data.assignments.filter(ok),
      tests: data.tests.filter(ok),
      attendance: data.attendance.filter(function (item) { return item.student === student; })
    };
  }

  function profileHtml(cls, student) {
    var pack = forStudent(cls, student);
    var cards = pack.lectures.map(function (item) {
      return "<article class='overflow-hidden rounded-2xl border border-[#edf2f7] bg-white shadow-sm'><div class='p-3'><p class='m-0 text-xs font-bold uppercase text-[#159447]'>" + esc(item.cls) + " · " + esc(item.subject) + "</p><h3 class='m-0 mt-1 font-extrabold'>" + esc(item.title) + "</h3><p class='m-0 text-xs text-[#6b7f93]'>" + esc(item.topic || "") + "</p></div>" + embed(item.youtube, item.title) + "</article>";
    }).join("");
    var attend = pack.attendance.slice(0, 5).map(function (item) {
      return "<li class='flex justify-between gap-3 border-t border-[#eef2f6] py-2'><span>" + esc(item.when || "Today") + "</span><b>" + esc(item.status) + "</b></li>";
    }).join("");
    return "<h3 class='m-0 text-base font-extrabold'>Classes for " + esc(cls) + "</h3><p class='m-0 mt-1 text-sm text-[#6b7f93]'>Approved lectures, ready for this student.</p><div class='mt-3 grid gap-3 lg:grid-cols-2'>" + (cards || "<p class='text-sm text-[#6b7f93]'>No approved lecture for this class yet.</p>") + "</div>" + (attend ? "<h3 class='m-0 mt-4 text-sm font-extrabold'>Attendance</h3><ul class='m-0 list-none p-0 text-sm'>" + attend + "</ul>" : "");
  }

  function submitWork(id, student) {
    var data = load();
    for (var i = 0; i < data.assignments.length; i++) {
      if (data.assignments[i].id === id) {
        data.assignments[i].submissions = data.assignments[i].submissions || {};
        data.assignments[i].submissions[student] = "Submitted";
      }
    }
    save(data);
  }

  function questionLines(questions) {
    return (questions || []).map(function (item) {
      return [item.prompt].concat(item.choices || []).concat([item.answer]).join(" | ");
    }).join("\n");
  }
  function parseQuestions(text) {
    return String(text || "").split(/\n+/).map(function (line) {
      var parts = line.split("|").map(function (part) { return part.trim(); }).filter(function (part) { return part; });
      if (parts.length < 3) return null;
      var answer = parts[parts.length - 1];
      var choices = parts.slice(1, -1);
      if (choices.indexOf(answer) < 0 && /^[A-D]$/i.test(answer)) {
        answer = choices[answer.toUpperCase().charCodeAt(0) - 65] || answer;
      }
      return {prompt: parts[0], choices: choices, answer: answer};
    }).filter(Boolean);
  }
  function publishExam(record) {
    record = record || {};
    if (typeof record.questions === "string") record.questions = parseQuestions(record.questions);
    record.questions = record.questions || [];
    record.status = "Approved";
    record.attempts = [];
    record.subject = record.subject || "General";
    record.by = record.by || "School Administrator";
    return upsert("exams", record);
  }
  function paperHtml(item) {
    if (!item) return "<p class='m-0 text-sm text-[#6b7f93]'>This test is not available.</p>";
    var head = "<p class='m-0 text-xs font-bold uppercase text-[#159447]'>" + esc(item.subject || "Test") + " · " + esc(item.cls || "") + "</p><h3 class='m-0 mt-1 text-lg font-extrabold'>" + esc(item.title || "Test") + "</h3><p class='m-0 mt-1 text-sm text-[#6b7f93]'>" + esc(item.when || "") + (item.by ? " · Prepared by " + esc(item.by) : "") + "</p>";
    if (!item.questions || !item.questions.length) return head + "<p class='mt-3 text-sm text-[#6b7f93]'>The administrator has not added questions to this test yet.</p>";
    var body = item.questions.map(function (question, index) {
      var choices = (question.choices || []).map(function (choice) {
        return "<label class='mt-2 flex cursor-pointer items-center gap-2 rounded-xl border border-[#e6eef5] px-3 py-2'><input type='radio' name='q" + index + "' value='" + esc(choice) + "'> <span>" + esc(choice) + "</span></label>";
      }).join("");
      return "<fieldset class='mt-4'><legend class='font-semibold'>" + (index + 1) + ". " + esc(question.prompt) + "</legend>" + choices + "</fieldset>";
    }).join("");
    return head + body + "<p id='paperWarn' class='m-0 mt-3 hidden text-sm font-semibold text-[#d97706]'></p><button class='mt-4 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white' type='button' data-ac-submit-paper='" + esc(item.id) + "'>Submit test</button>";
  }
  function scoreTest(id, student, answers) {
    var data = load();
    var score = 0;
    for (var i = 0; i < data.tests.length; i++) {
      if (data.tests[i].id !== id) continue;
      var questions = data.tests[i].questions || [];
      var correct = 0;
      questions.forEach(function (question, index) {
        if (String(answers[index] || "") === String(question.answer || "")) correct += 1;
      });
      score = questions.length ? Math.round(correct / questions.length * 100) : 0;
      data.tests[i].attempts = data.tests[i].attempts || [];
      data.tests[i].attempts.push({student: student, score: score, when: "Today"});
    }
    save(data);
    return score;
  }
  function takeTest(id, student, score) {
    var data = load();
    for (var i = 0; i < data.tests.length; i++) {
      if (data.tests[i].id !== id) continue;
      data.tests[i].attempts = data.tests[i].attempts || [];
      data.tests[i].attempts.push({student: student, score: score, when: "Today"});
    }
    save(data);
  }

  var courseFilter = "all";
  var courseQuery = "";
  var courseSort = "name";
  var courseLayout = "grid";
  var courseOpen = "";
  var PROGRESS_KEY = "oes-lecture-progress-v1";
  var COVER = {
    Mathematics: "linear-gradient(145deg,#1a73e8,#8ab4f8)",
    English: "linear-gradient(145deg,#188038,#81c995)",
    "Basic Science": "linear-gradient(145deg,#0f9d8a,#7bdcb5)",
    "Civic Education": "linear-gradient(145deg,#9334e6,#d7aefb)",
    "Agric Science": "linear-gradient(145deg,#e37400,#fdd663)"
  };

  function progressAll() {
    try { return JSON.parse(localStorage.getItem(PROGRESS_KEY) || "{}"); } catch (ignore) { return {}; }
  }
  function progressSave(data) {
    try { localStorage.setItem(PROGRESS_KEY, JSON.stringify(data)); } catch (ignore) {}
  }
  function progressFor(student, id) {
    var all = progressAll();
    var key = student + "|" + id;
    if (!all[key]) {
      all[key] = {watched: id === "l1", starred: id === "l4", hidden: false};
      progressSave(all);
    }
    return all[key];
  }
  function setProgress(student, id, patch) {
    var all = progressAll();
    var key = student + "|" + id;
    var current = progressFor(student, id);
    Object.keys(patch).forEach(function (name) { current[name] = patch[name]; });
    all[key] = current;
    progressSave(all);
  }
  function courseStats(lecture, cls, student) {
    var pack = forStudent(cls, student);
    var work = pack.assignments.filter(function (item) { return item.subject === lecture.subject; });
    var papers = pack.tests.filter(function (item) { return item.subject === lecture.subject; });
    var state = progressFor(student, lecture.id);
    var total = 1 + work.length + papers.length;
    var done = state.watched ? 1 : 0;
    work.forEach(function (item) { if (item.submissions && item.submissions[student]) done += 1; });
    papers.forEach(function (item) {
      if ((item.attempts || []).some(function (attempt) { return attempt.student === student; })) done += 1;
    });
    return {total: total, done: done, percent: total ? Math.round(done / total * 100) : 0, state: state, work: work, papers: papers};
  }
  function courseCards(root, cls, student) {
    var lectures = forStudent(cls, student).lectures.slice();
    var needle = courseQuery.trim().toLowerCase();
    lectures = lectures.filter(function (item) {
      var stats = courseStats(item, cls, student);
      if (needle && (item.title + " " + item.subject).toLowerCase().indexOf(needle) < 0) return false;
      if (courseFilter === "removed") return stats.state.hidden;
      if (stats.state.hidden) return false;
      if (courseFilter === "progress") return stats.done > 0 && stats.percent < 100;
      if (courseFilter === "future") return stats.done === 0;
      if (courseFilter === "past") return stats.percent === 100;
      if (courseFilter === "starred") return stats.state.starred;
      return true;
    });
    lectures.sort(function (a, b) {
      var left = courseSort === "subject" ? a.subject : a.title;
      var right = courseSort === "subject" ? b.subject : b.title;
      return left < right ? -1 : left > right ? 1 : 0;
    });
    if (!lectures.length) return "<p class='m-0 rounded-2xl border border-[#edf2f7] bg-white p-6 text-sm text-[#6b7f93]'>No lectures in this view yet.</p>";
    var wrap = courseLayout === "list" ? "grid gap-3" : "grid gap-4 sm:grid-cols-2 xl:grid-cols-4";
    return "<div class='" + wrap + "'>" + lectures.map(function (item) {
      var stats = courseStats(item, cls, student);
      var cover = COVER[item.subject] || "linear-gradient(145deg,#17324d,#6b7f93)";
      var badge = esc(item.cls) + (item.youtube ? " Live class" : " Class");
      var body = "<p class='m-0 text-xs text-[#6b7f93]'>" + stats.done + " out of " + stats.total + " activities completed</p><div class='mt-2 h-1.5 overflow-hidden rounded-full bg-[#e6eef5]'><div class='h-full rounded-full bg-[#188038]' style='width:" + stats.percent + "%'></div></div><p class='m-0 mt-2 text-sm font-extrabold'>" + stats.percent + "% Lecture completed</p><button class='mx-auto mt-4 block h-9 rounded-lg border border-[#d7dde5] px-4 text-sm font-semibold' type='button' data-course-open='" + esc(item.id) + "'>View lecture</button>";
      var menu = "<div class='absolute right-2 top-2'><button class='grid h-8 w-8 place-items-center rounded-lg bg-white/90 text-[#3c4043]' type='button' data-course-menu='" + esc(item.id) + "' aria-label='Lecture actions'>···</button><div class='" + (root.getAttribute("data-menu") === item.id ? "" : "hidden ") + "absolute right-0 z-10 mt-1 w-40 rounded-xl border border-[#e6eef5] bg-white p-1 text-left text-sm shadow-lg'><button class='block w-full rounded-lg px-3 py-2 text-left hover:bg-[#f7f9fc]' type='button' data-course-star='" + esc(item.id) + "'>" + (stats.state.starred ? "Unstar" : "Star") + "</button><button class='block w-full rounded-lg px-3 py-2 text-left hover:bg-[#f7f9fc]' type='button' data-course-hide='" + esc(item.id) + "'>" + (stats.state.hidden ? "Restore" : "Remove from view") + "</button></div></div>";
      if (courseLayout === "list") {
        return "<article class='flex overflow-hidden rounded-2xl border border-[#edf2f7] bg-white shadow-sm'><div class='relative hidden w-40 shrink-0 sm:block' style='background:" + cover + "'>" + menu + "</div><div class='min-w-0 flex-1 p-4'><span class='rounded bg-[#f1f3f4] px-2 py-0.5 text-[11px] font-semibold'>" + badge + "</span><h3 class='m-0 mt-2 text-base font-bold'>" + esc(item.title) + "</h3>" + body + "</div></article>";
      }
      return "<article class='overflow-hidden rounded-2xl border border-[#edf2f7] bg-white shadow-sm'><div class='relative h-36' style='background:" + cover + "'>" + menu + "<span class='absolute bottom-3 left-3 rounded bg-white/95 px-2 py-0.5 text-[11px] font-semibold text-[#3c4043]'>" + badge + "</span></div><div class='p-4'><h3 class='m-0 min-h-[3rem] text-base font-bold leading-snug'>" + esc(item.title) + "</h3><div class='mt-3'>" + body + "</div></div></article>";
    }).join("") + "</div>";
  }
  function coursePlayer(cls, student) {
    if (!courseOpen) return "";
    var lecture = null;
    forStudent(cls, student).lectures.forEach(function (item) { if (item.id === courseOpen) lecture = item; });
    if (!lecture) return "";
    var stats = courseStats(lecture, cls, student);
    var steps = "<li class='flex justify-between gap-3 border-t border-[#eef2f6] py-2'><span>Watch the lecture</span><b>" + (stats.state.watched ? "Done" : "Not yet") + "</b></li>";
    stats.work.forEach(function (item) {
      steps += "<li class='flex justify-between gap-3 border-t border-[#eef2f6] py-2'><span>Assignment · " + esc(item.title) + "</span><b>" + (item.submissions && item.submissions[student] ? "Submitted" : "Due") + "</b></li>";
    });
    stats.papers.forEach(function (item) {
      var taken = (item.attempts || []).some(function (attempt) { return attempt.student === student; });
      steps += "<li class='flex justify-between gap-3 border-t border-[#eef2f6] py-2'><span>Test · " + esc(item.title) + "</span><b>" + (taken ? "Taken" : "Ready") + "</b></li>";
    });
    return "<article class='mt-4 rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm'><p class='m-0 text-xs font-bold uppercase text-[#159447]'>" + esc(lecture.subject) + " · " + esc(lecture.cls) + "</p><h3 class='m-0 mt-1 text-xl font-extrabold'>" + esc(lecture.title) + "</h3><p class='m-0 mt-1 text-sm text-[#6b7f93]'>" + esc(lecture.by || "Teacher") + " · " + esc(lecture.topic || "") + "</p><div class='mt-4'>" + embed(lecture.youtube, lecture.title) + "</div>" + notesLink(lecture) + "<p class='m-0 mt-3 text-sm'>" + esc(lecture.note || "") + "</p><ul class='m-0 mt-3 list-none p-0 text-sm'>" + steps + "</ul>" + (stats.state.watched ? "" : "<button class='mt-4 h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white' type='button' data-course-watch='" + esc(lecture.id) + "'>Mark lecture watched</button>") + "</article>";
  }
  function renderCourses(root, cls, student) {
    if (!root) return;
    var typing = document.activeElement && document.activeElement.id === "courseSearch";
    var tabs = [["all", "All"], ["progress", "In progress"], ["future", "Future"], ["past", "Past"], ["starred", "Starred"], ["removed", "Removed from view"]];
    root.innerHTML = "<div class='rounded-2xl bg-white p-4 shadow-sm sm:p-5'><p class='m-0 text-sm text-[#6b7f93]'>My lectures</p><h2 class='m-0 mt-1 text-xl font-extrabold'>Lecture overview</h2><div class='mt-4 flex gap-4 overflow-x-auto border-b border-[#e6eef5] text-sm'>" + tabs.map(function (tab) {
      var on = courseFilter === tab[0];
      return "<button class='-mb-px shrink-0 border-b-2 px-1 pb-2 font-semibold " + (on ? "border-[#1a73e8] text-[#1a73e8]" : "border-transparent text-[#3c4043]") + "' type='button' data-course-filter='" + tab[0] + "'>" + tab[1] + "</button>";
    }).join("") + "</div><div class='mt-4 flex flex-wrap items-center gap-2'><select id='courseSort' class='h-10 rounded-lg border border-[#e6eef5] bg-white px-3 text-sm' aria-label='Sort lectures'><option value='name'" + (courseSort === "name" ? " selected" : "") + ">Sort by lecture name</option><option value='subject'" + (courseSort === "subject" ? " selected" : "") + ">Sort by subject</option></select><label class='flex h-10 min-w-[12rem] flex-1 items-center gap-2 rounded-lg border border-[#e6eef5] px-3 text-sm text-[#6b7f93]'><span aria-hidden='true'>⌕</span><input id='courseSearch' value='" + esc(courseQuery) + "' class='w-full bg-transparent text-[#17324d] outline-none' placeholder='Search'></label><button class='grid h-10 w-10 place-items-center rounded-lg border " + (courseLayout === "grid" ? "border-[#1a73e8] text-[#1a73e8]" : "border-[#e6eef5]") + "' type='button' data-course-layout='grid' aria-label='Grid'>▦</button><button class='grid h-10 w-10 place-items-center rounded-lg border " + (courseLayout === "list" ? "border-[#1a73e8] text-[#1a73e8]" : "border-[#e6eef5]") + "' type='button' data-course-layout='list' aria-label='List'>☰</button></div><div class='mt-4'>" + courseCards(root, cls, student) + coursePlayer(cls, student) + "</div></div>";
    root.setAttribute("data-class", cls);
    root.setAttribute("data-student", student);
    var search = root.querySelector("#courseSearch");
    if (typing && search) search.focus();
  }
  function bindCourses(root) {
    if (!root || root.getAttribute("data-bound")) return;
    root.setAttribute("data-bound", "1");
    root.addEventListener("click", function (event) {
      var el = event.target && event.target.closest ? event.target : null;
      if (!el) return;
      var cls = root.getAttribute("data-class") || "";
      var student = root.getAttribute("data-student") || "";
      var filter = el.closest("[data-course-filter]");
      var layout = el.closest("[data-course-layout]");
      var menu = el.closest("[data-course-menu]");
      var star = el.closest("[data-course-star]");
      var hide = el.closest("[data-course-hide]");
      var open = el.closest("[data-course-open]");
      var watch = el.closest("[data-course-watch]");
      if (filter) { courseFilter = filter.getAttribute("data-course-filter"); root.removeAttribute("data-menu"); renderCourses(root, cls, student); return; }
      if (layout) { courseLayout = layout.getAttribute("data-course-layout"); renderCourses(root, cls, student); return; }
      if (menu) {
        var id = menu.getAttribute("data-course-menu");
        if (root.getAttribute("data-menu") === id) root.removeAttribute("data-menu");
        else root.setAttribute("data-menu", id);
        renderCourses(root, cls, student);
        return;
      }
      if (star) { var sid = star.getAttribute("data-course-star"); setProgress(student, sid, {starred: !progressFor(student, sid).starred}); root.removeAttribute("data-menu"); renderCourses(root, cls, student); return; }
      if (hide) { var hid = hide.getAttribute("data-course-hide"); setProgress(student, hid, {hidden: !progressFor(student, hid).hidden}); root.removeAttribute("data-menu"); renderCourses(root, cls, student); return; }
      if (open) {
        courseOpen = open.getAttribute("data-course-open");
        var opened = find("lectures", courseOpen);
        logPerformance({student: student, cls: cls, action: "Opened lecture", detail: opened ? opened.title : ""});
        renderCourses(root, cls, student);
        var player = root.querySelector("[data-course-watch], article.mt-4");
        if (player && player.scrollIntoView) player.scrollIntoView({behavior: "smooth", block: "start"});
        return;
      }
      if (watch) {
        var watchedId = watch.getAttribute("data-course-watch");
        var watched = find("lectures", watchedId);
        setProgress(student, watchedId, {watched: true});
        logPerformance({student: student, cls: cls, action: "Watched lecture", detail: watched ? watched.title : ""});
        renderCourses(root, cls, student);
      }
    });
    root.addEventListener("input", function (event) {
      if (event.target.id !== "courseSearch") return;
      courseQuery = event.target.value;
      renderCourses(root, root.getAttribute("data-class") || "", root.getAttribute("data-student") || "");
    });
    root.addEventListener("change", function (event) {
      if (event.target.id !== "courseSort") return;
      courseSort = event.target.value;
      renderCourses(root, root.getAttribute("data-class") || "", root.getAttribute("data-student") || "");
    });
  }

  var LIVE_LESSONS = [
    {time: "08:00", subject: "Mathematics", cls: "JSS 2A", status: "Ongoing", teacher: "Mr. James Kelvin"},
    {time: "10:00", subject: "English", cls: "JSS 1B", status: "Upcoming", teacher: "Mrs. Sarah Johnson"},
    {time: "12:00", subject: "Basic Science", cls: "JSS 2A", status: "Upcoming", teacher: "Mrs. Fatima Bello"},
    {time: "14:00", subject: "Civic Education", cls: "SS 1A", status: "Upcoming", teacher: "Mr. Chinedu Okafor"}
  ];
  function lessonsForClass(cls) {
    if (!cls) return [];
    var lessons = LIVE_LESSONS.filter(function (item) {
      return sameClassScope(cls, item.cls);
    }).map(function (item) {
      return {time: item.time, subject: item.subject, cls: item.cls, status: item.status, teacher: item.teacher, title: item.subject};
    });
    forStudent(cls, "").lectures.forEach(function (item) {
      lessons.push({time: item.topic || "Lecture", subject: item.subject, cls: item.cls, status: "Upcoming", teacher: item.by, title: item.title});
    });
    return lessons;
  }
  var classFilter = "all";
  var classQuery = "";
  var classLayout = "grid";
  function renderClassOverview(root, cls) {
    if (!root) return;
    var covers = {Mathematics: "/images/oes/live/math.jpg", English: "/images/oes/live/english.jpg", "Basic Science": "/images/oes/live/science.jpg", "Civic Education": "/images/oes/live/civic.jpg"};
    var needle = classQuery.trim().toLowerCase();
    var offers = lessonsForClass(cls).filter(function (item) {
      if (needle && (item.subject + " " + item.teacher + " " + item.title).toLowerCase().indexOf(needle) < 0) return false;
      if (classFilter === "progress") return item.status === "Ongoing";
      if (classFilter === "future") return item.status === "Upcoming";
      if (classFilter === "past") return item.status !== "Ongoing" && item.status !== "Upcoming";
      return true;
    });
    var tabs = [["all", "All"], ["progress", "In progress"], ["future", "Future"], ["past", "Past"]];
    var wrap = classLayout === "list" ? "grid gap-3" : "grid gap-4 sm:grid-cols-2 xl:grid-cols-4";
    var cards = offers.map(function (item) {
      var percent = item.status === "Ongoing" ? 66 : 0;
      var photo = covers[item.subject];
      var cover = photo ? "background-image:url(\"" + photo + "\");background-size:cover;background-position:center" : "background:linear-gradient(145deg,#17324d,#6b7f93)";
      var body = "<p class='m-0 text-xs text-[#6b7f93]'>" + esc(item.time) + " · " + esc(item.status === "Ongoing" ? "Ongoing" : "Upcoming") + "</p><p class='m-0 mt-1 text-xs font-semibold text-[#159447]'>" + esc(item.teacher) + "</p><div class='mt-2 h-1.5 overflow-hidden rounded-full bg-[#e6eef5]'><div class='h-full rounded-full bg-[#188038]' style='width:" + percent + "%'></div></div><p class='m-0 mt-2 text-sm font-extrabold'>" + percent + "% " + (item.status === "Ongoing" ? "Class in progress" : "Not started") + "</p>";
      var shell = "<div class='relative h-36' style='" + cover + "'><span class='absolute bottom-3 left-3 rounded bg-white/95 px-2 py-0.5 text-[11px] font-semibold text-[#3c4043]'>" + esc(item.cls) + " Live class</span></div><div class='p-4'><h3 class='m-0 text-base font-bold'>" + esc(item.title) + "</h3>" + body + "</div>";
      if (classLayout === "list") return "<article class='cursor-pointer overflow-hidden rounded-2xl border border-[#edf2f7] bg-white shadow-sm sm:flex' data-join-lesson='" + esc(item.title) + "'><div class='relative h-28 sm:h-auto sm:w-40' style='" + cover + "'></div><div class='min-w-0 flex-1 p-4'><h3 class='m-0 text-base font-bold'>" + esc(item.title) + "</h3>" + body + "</div></article>";
      return "<article class='cursor-pointer overflow-hidden rounded-2xl border border-[#edf2f7] bg-white shadow-sm' data-join-lesson='" + esc(item.title) + "'>" + shell + "</article>";
    }).join("");
    var empty = cls ? "No lesson or lecture for " + esc(cls) + " yet." : "Your class is not set, so there are no lessons to show.";
    root.innerHTML = "<div class='rounded-2xl bg-white p-4 shadow-sm sm:p-5'><p class='m-0 text-sm text-[#6b7f93]'>Live classes</p><h2 class='m-0 mt-1 text-xl font-extrabold'>Class overview</h2><p class='m-0 mt-1 text-sm text-[#6b7f93]'>" + (cls ? "All lessons and lectures for " + esc(cls) + " and that class level." : "Lessons appear here after a class is attached to this account.") + "</p><div class='mt-4 flex gap-4 overflow-x-auto border-b border-[#e6eef5] text-sm'>" + tabs.map(function (tab) {
      var on = classFilter === tab[0];
      return "<button class='-mb-px shrink-0 border-b-2 px-1 pb-2 font-semibold " + (on ? "border-[#1a73e8] text-[#1a73e8]" : "border-transparent text-[#3c4043]") + "' type='button' data-class-filter='" + tab[0] + "'>" + tab[1] + "</button>";
    }).join("") + "</div><div class='mt-4 flex flex-wrap items-center gap-2'><label class='flex h-10 min-w-[12rem] flex-1 items-center gap-2 rounded-lg border border-[#e6eef5] px-3 text-sm text-[#6b7f93]'><span aria-hidden='true'>⌕</span><input id='classLessonSearch' value='" + esc(classQuery) + "' class='w-full bg-transparent text-[#17324d] outline-none' placeholder='Search'></label><button class='grid h-10 w-10 place-items-center rounded-lg border " + (classLayout === "grid" ? "border-[#1a73e8] text-[#1a73e8]" : "border-[#e6eef5]") + "' type='button' data-class-layout='grid' aria-label='Grid'>▦</button><button class='grid h-10 w-10 place-items-center rounded-lg border " + (classLayout === "list" ? "border-[#1a73e8] text-[#1a73e8]" : "border-[#e6eef5]") + "' type='button' data-class-layout='list' aria-label='List'>☰</button></div><div class='mt-4 " + wrap + "'>" + (cards || "<p class='m-0 text-sm text-[#6b7f93]'>" + empty + "</p>") + "</div></div>";
    if (!root.getAttribute("data-class-bound")) {
      root.setAttribute("data-class-bound", "1");
      root.addEventListener("click", function (event) {
        var filter = event.target.closest("[data-class-filter]");
        var layout = event.target.closest("[data-class-layout]");
        if (filter) classFilter = filter.getAttribute("data-class-filter");
        if (layout) classLayout = layout.getAttribute("data-class-layout");
        if (filter || layout) renderClassOverview(root, root.getAttribute("data-class") || "");
      });
      root.addEventListener("input", function (event) {
        if (event.target.id !== "classLessonSearch") return;
        classQuery = event.target.value;
        renderClassOverview(root, root.getAttribute("data-class") || "");
        var box = root.querySelector("#classLessonSearch");
        if (box) { box.focus(); box.setSelectionRange(box.value.length, box.value.length); }
      });
    }
    root.setAttribute("data-class", cls || "");
  }

  global.oesAcademics = {
    spec: spec,
    rows: rows,
    list: list,
    actionCell: actionCell,
    statusCell: statusCell,
    mount: mount,
    handle: handle,
    recordAttendance: recordAttendance,
    logPerformance: logPerformance,
    forStudent: forStudent,
    profileHtml: profileHtml,
    submitWork: submitWork,
    takeTest: takeTest,
    parseQuestions: parseQuestions,
    publishExam: publishExam,
    paperHtml: paperHtml,
    scoreTest: scoreTest,
    esc: esc,
    embed: embed,
    renderCourses: function (root, cls, student) { bindCourses(root); renderCourses(root, cls, student); },
    sameClassScope: sameClassScope,
    lessonsForClass: lessonsForClass,
    renderClassOverview: renderClassOverview
  };
})(window);
