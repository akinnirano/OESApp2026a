(function (global) {
  var KEY = "oes-promotions-v1";
  var GRADES = ["JSS 1A", "JSS 1B", "JSS 2A", "JSS 2B", "JSS 3A", "JSS 3B", "SS 1A", "SS 1B", "SS 2A", "SS 2B", "SS 3A", "SS 3B", "Graduated"];

  function seed() {
    return [
      {id: "p-david", student: "David Okafor", from: "JSS 2A", to: "JSS 3A", status: "Ready", startedBy: "Mr. James Kelvin", note: "Ready to move up.", session: "2024/2025"},
      {id: "p-grace", student: "Grace Paul", from: "JSS 3A", to: "SS 1A", status: "Ready", startedBy: "Mr. James Kelvin", note: "", session: "2024/2025"},
      {id: "p-samuel", student: "Samuel Ade", from: "JSS 2B", to: "JSS 3B", status: "Review", startedBy: "Mr. James Kelvin", note: "Check the result before this move.", session: "2024/2025"}
    ];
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
      return Array.isArray(parsed) ? parsed : seed();
    } catch (ignore) {
      return seed();
    }
  }

  function save(rows) {
    try { localStorage.setItem(KEY, JSON.stringify(rows)); } catch (ignore) {}
  }

  function find(rows, id) {
    for (var i = 0; i < rows.length; i++) if (rows[i].id === id) return rows[i];
    return null;
  }

  function nextClass(from) {
    var match = /^(JSS|SS)\s+(\d)([A-Z])$/.exec(from || "");
    if (!match) return GRADES[0];
    var level = match[1];
    var year = parseInt(match[2], 10);
    var arm = match[3];
    if (level === "JSS" && year < 3) return "JSS " + (year + 1) + arm;
    if (level === "JSS") return "SS 1" + arm;
    if (level === "SS" && year < 3) return "SS " + (year + 1) + arm;
    return "Graduated";
  }

  function openFor(rows, student) {
    for (var i = 0; i < rows.length; i++) {
      if (rows[i].student === student && rows[i].status !== "Promoted") return rows[i];
    }
    return null;
  }

  function start(entry) {
    var rows = load();
    var open = openFor(rows, entry.student);
    if (open && open.status !== "Returned") return {ok: false, reason: "waiting", row: open};
    if (open) {
      open.from = entry.from;
      open.to = entry.to;
      open.note = entry.note || "";
      open.status = "Ready";
      open.startedBy = entry.startedBy || open.startedBy;
      save(rows);
      return {ok: true, row: open};
    }
    var row = {
      id: "p-" + Date.now(),
      student: entry.student,
      from: entry.from,
      to: entry.to,
      status: "Ready",
      startedBy: entry.startedBy || "Teacher",
      note: entry.note || "",
      session: entry.session || "2024/2025"
    };
    rows.unshift(row);
    save(rows);
    return {ok: true, row: row};
  }

  function complete(id, adminName) {
    var rows = load();
    var row = find(rows, id);
    if (!row || (row.status !== "Ready" && row.status !== "Review")) return null;
    row.status = "Promoted";
    row.completedBy = adminName || "School Administrator";
    save(rows);
    return row;
  }

  function sendBack(id) {
    var rows = load();
    var row = find(rows, id);
    if (!row || (row.status !== "Ready" && row.status !== "Review")) return null;
    row.status = "Returned";
    save(rows);
    return row;
  }

  function esc(value) {
    return String(value == null ? "" : value).replace(/[&<>"]/g, function (ch) {
      return {"&": "&amp;", "<": "&lt;", ">": "&gt;", "\"": "&quot;"}[ch];
    });
  }

  var view = {session: "2025/2026", current: "JSS 3", proposed: "SS 1", status: "All", query: "", page: 1, selected: "David Okafor", tab: "performance", note: ""};
  var summary = {ready: 124, promoted: 98, repeating: 12, pending: 14, ineligible: 20};
  var decisions = {};
  var nextChoice = {};
  var boundRoot = null;

  var NAMED = [
    {name: "David Okafor", id: "STU-2026-001", cls: "JSS 3", next: "SS 1", score: 88, attend: 96, behaviour: "Excellent", recommend: "Promote", status: "Ready"},
    {name: "Fatima Bello", id: "STU-2026-002", cls: "JSS 3", next: "SS 1", score: 82, attend: 93, behaviour: "Excellent", recommend: "Promote", status: "Ready"},
    {name: "Ibrahim Yusuf", id: "STU-2026-003", cls: "JSS 3", next: "SS 1", score: 45, attend: 78, behaviour: "Fair", recommend: "Repeat", status: "Review"},
    {name: "Chisom Eze", id: "STU-2026-004", cls: "JSS 3", next: "SS 1", score: 76, attend: 85, behaviour: "Good", recommend: "Promote", status: "Ready"},
    {name: "Amina Lawal", id: "STU-2026-005", cls: "JSS 3", next: "SS 1", score: 68, attend: 80, behaviour: "Good", recommend: "Promote", status: "Ready"},
    {name: "Peter John", id: "STU-2026-006", cls: "JSS 3", next: "SS 1", score: 52, attend: 70, behaviour: "Fair", recommend: "Repeat", status: "Review"},
    {name: "Grace Adeyemi", id: "STU-2026-007", cls: "JSS 3", next: "SS 1", score: 84, attend: 92, behaviour: "Excellent", recommend: "Promote", status: "Ready"},
    {name: "Samuel Nnamdi", id: "STU-2026-008", cls: "JSS 3", next: "SS 1", score: 61, attend: 75, behaviour: "Good", recommend: "Promote", status: "Pending"}
  ];

  function pad3(n) {
    var s = String(n);
    while (s.length < 3) s = "0" + s;
    return s;
  }

  function catalogue() {
    var list = NAMED.map(function (row) {
      var copy = {};
      var key;
      for (key in row) if (row.hasOwnProperty(key)) copy[key] = row[key];
      return copy;
    });
    var first = ["Ada", "Tunde", "Ngozi", "Ifeoma", "Kunle", "Halima", "Chinedu", "Blessing", "Yusuf", "Mary", "Emeka", "Zainab"];
    var last = ["Okonkwo", "Adeyemi", "Bello", "Lawal", "Eze", "Yusuf", "Nnamdi", "Okafor", "John", "Ade"];
    var i = 0;
    while (list.length < 124) {
      var status = list.length < 110 ? "Ready" : list.length < 120 ? "Review" : "Pending";
      list.push({
        name: first[i % first.length] + " " + last[(i * 3) % last.length] + " " + (i + 9),
        id: "STU-2026-" + pad3(9 + i),
        cls: "JSS 3",
        next: "SS 1",
        score: 55 + (i % 40),
        attend: 70 + (i % 28),
        behaviour: (55 + (i % 40)) >= 80 ? "Excellent" : "Good",
        recommend: status === "Review" ? "Repeat" : "Promote",
        status: status
      });
      i++;
    }
    list.forEach(function (person) {
      if (nextChoice[person.name]) person.next = nextChoice[person.name];
      if (!decisions[person.name]) return;
      person.status = decisions[person.name];
      if (decisions[person.name] === "Repeating") person.recommend = "Repeat";
      if (decisions[person.name] === "Promoted") person.recommend = "Promote";
    });
    return list;
  }

  function filtered(list) {
    var q = view.query.toLowerCase();
    return list.filter(function (person) {
      if (view.current && person.cls !== view.current) return false;
      if (view.proposed && person.next !== view.proposed) return false;
      if (view.status !== "All" && person.status !== view.status) return false;
      if (q && (person.name + " " + person.id).toLowerCase().indexOf(q) < 0) return false;
      return true;
    });
  }

  function findPerson(name) {
    var list = catalogue();
    for (var i = 0; i < list.length; i++) if (list[i].name === name) return list[i];
    return null;
  }

  function optionList(values, selected) {
    return values.map(function (value) {
      return "<option" + (value === selected ? " selected" : "") + ">" + esc(value) + "</option>";
    }).join("");
  }

  function statusTone(status) {
    if (status === "Ready" || status === "Promoted") return "bg-[#e8f8ee] text-[#0e6b34]";
    if (status === "Review" || status === "Pending") return "bg-[#fff6e8] text-[#b45309]";
    return "bg-[#fff1f2] text-[#e11d48]";
  }

  function recommendTone(recommend) {
    return recommend === "Repeat" ? "text-[#e11d48]" : "text-[#159447]";
  }

  function initials(name) {
    var parts = String(name || "").split(" ");
    return ((parts[0] ? parts[0].charAt(0) : "") + (parts[1] ? parts[1].charAt(0) : "")).toUpperCase();
  }

  function avatar(person, large) {
    var size = large ? "h-12 w-12 text-base" : "h-8 w-8 text-[11px]";
    if (person.name === "David Okafor") return "<img class='" + size + " rounded-full object-cover' src='" + esc(view.photo || "") + "' alt=''>";
    var hues = ["#dbeafe", "#fce7f3", "#e0f2fe", "#fef3c7", "#ede9fe", "#dcfce7"];
    var ink = ["#1d4ed8", "#be185d", "#0369a1", "#b45309", "#6d28d9", "#15803d"];
    var n = person.name.length % hues.length;
    return "<span class='" + size + " grid shrink-0 place-items-center rounded-full font-extrabold' style='background:" + hues[n] + ";color:" + ink[n] + "'>" + esc(initials(person.name)) + "</span>";
  }

  function bar(label, value, color) {
    var height = Math.max(8, Math.round((value / 150) * 128));
    return "<div class='flex flex-1 flex-col items-center justify-end'><span class='mb-1 text-xs font-extrabold text-[#17324d]'>" + value + "</span><div class='w-8 rounded-t-md sm:w-10' style='height:" + height + "px;background:" + color + "'></div><span class='mt-2 text-center text-[11px] font-semibold text-[#6b7f93]'>" + esc(label) + "</span></div>";
  }

  function statCard(icon, value, label, percent, barColor) {
    var meter = percent == null ? "" : "<div class='mt-3 h-1.5 overflow-hidden rounded-full bg-[#eef2f6]'><div class='h-full rounded-full' style='width:" + percent + "%;background:" + barColor + "'></div></div><p class='m-0 mt-1 text-right text-[11px] font-bold text-[#6b7f93]'>" + percent + "%</p>";
    return "<article class='rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm'><div class='flex items-start gap-3'><span class='grid h-10 w-10 shrink-0 place-items-center rounded-xl'>" + icon + "</span><div class='min-w-0 flex-1'><b class='block text-2xl leading-none'>" + value + "</b><span class='mt-1 block text-xs font-semibold text-[#6b7f93]'>" + label + "</span>" + meter + "</div></div></article>";
  }

  function detailPanel(person, canEdit) {
    if (!person) return "<article class='rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm'><h3 class='m-0 text-sm font-extrabold'>Student Details</h3><p class='m-0 mt-2 text-sm text-[#6b7f93]'>Choose a student to review the promotion.</p></article>";
    var tabs = [["performance", "Performance"], ["attendance", "Attendance"], ["subjects", "Subjects"], ["remarks", "Remarks"]];
    var tabBar = tabs.map(function (tab) {
      var on = view.tab === tab[0];
      return "<button class='border-b-2 px-2 pb-2 text-xs font-bold " + (on ? "border-[#159447] text-[#159447]" : "border-transparent text-[#6b7f93]") + "' type='button' data-promo-tab='" + tab[0] + "'>" + tab[1] + "</button>";
    }).join("");
    var body = "";
    if (view.tab === "attendance") {
      body = "<p class='m-0 text-sm text-[#6b7f93]'>" + esc(person.name) + " attended " + person.attend + "% of school days this session.</p>";
    } else if (view.tab === "subjects") {
      var subjects = [["Mathematics", person.score], ["English", Math.max(40, person.score - 4)], ["Basic Science", Math.min(99, person.score + 3)], ["Civic Education", Math.max(40, person.score - 2)]];
      body = subjects.map(function (subject) {
        return "<div class='flex items-center justify-between border-t border-[#eef2f6] py-2 text-sm'><span>" + esc(subject[0]) + "</span><b>" + subject[1] + "%</b></div>";
      }).join("");
    } else if (view.tab === "remarks") {
      body = "<p class='m-0 text-sm text-[#6b7f93]'>" + (person.recommend === "Repeat" ? "Scores and attendance suggest this student should repeat the class." : "Scores and attendance support promotion to the next class.") + "</p>";
    } else {
      body = "<div class='grid grid-cols-3 gap-2 text-center'><div class='rounded-xl bg-[#f8fafc] p-2'><span class='block text-[#159447]'>▤</span><span class='mt-1 block text-[11px] text-[#6b7f93]'>Average Score</span><b class='block'>" + person.score + "%</b></div><div class='rounded-xl bg-[#f8fafc] p-2'><span class='block text-[#2563eb]'>▦</span><span class='mt-1 block text-[11px] text-[#6b7f93]'>Attendance Rate</span><b class='block'>" + person.attend + "%</b></div><div class='rounded-xl bg-[#f8fafc] p-2'><span class='block text-[#d97706]'>★</span><span class='mt-1 block text-[11px] text-[#6b7f93]'>Behaviour</span><b class='block'>" + esc(person.behaviour) + "</b></div></div>";
    }
    var actions = canEdit && person.status !== "Promoted" && person.status !== "Repeating"
      ? "<div class='mt-4 grid gap-2'><button class='h-10 rounded-xl bg-[#159447] text-sm font-bold text-white' type='button' data-promo-approve='" + esc(person.name) + "'>Approve Promotion</button><button class='h-10 rounded-xl border border-[#d7e2ec] text-sm font-bold text-[#17324d]' type='button' data-promo-keep='" + esc(person.name) + "'>Keep in Current Class</button></div>"
      : "<p class='m-0 mt-4 text-sm font-semibold text-[#6b7f93]'>" + (person.status === "Promoted" ? "This promotion has been approved." : person.status === "Repeating" ? "This student stays in the current class." : "The school administrator approves this promotion.") + "</p>";
    var nextField = canEdit
      ? "<label class='text-xs font-bold text-[#6b7f93]'>Proposed class<select class='mt-1 h-10 w-full rounded-xl border border-[#d7e2ec] bg-white px-2 text-sm font-extrabold text-[#17324d]' data-promo-next='" + esc(person.name) + "' aria-label='Proposed class'>" + optionList(["JSS 2", "JSS 3", "SS 1", "SS 2", "SS 3", "Graduated"], person.next) + "</select></label>"
      : "<div class='rounded-xl bg-[#f4f8ff] p-3 text-center'><span class='block text-[11px] font-bold text-[#6b7f93]'>Proposed Class</span><b class='mt-1 block text-[#2563eb]'>" + esc(person.next) + "</b></div>";
    return "<article class='rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm'><div class='flex items-start justify-between gap-2'><h3 class='m-0 text-sm font-extrabold'>Student Details</h3><button class='grid h-7 w-7 place-items-center rounded-lg text-[#6b7f93]' type='button' data-promo-close='1' aria-label='Close student details'>×</button></div><div class='mt-3 flex items-center gap-3'>" + avatar(person, true) + "<div class='min-w-0'><b class='block'>" + esc(person.name) + "</b><span class='block text-xs text-[#6b7f93]'>Student ID: " + esc(person.id) + "</span></div><span class='ml-auto rounded-full px-2 py-1 text-[11px] font-extrabold " + statusTone(person.status) + "'>" + esc(person.status === "Ready" ? "Ready for Promotion" : person.status) + "</span></div><div class='mt-4 grid grid-cols-[1fr_auto_1fr] items-center gap-2'><div class='rounded-xl bg-[#f8fafc] p-3 text-center'><span class='block text-[11px] font-bold text-[#6b7f93]'>Current Class</span><b class='mt-1 block'>" + esc(person.cls) + "</b></div><span class='text-[#159447]'>→</span>" + nextField + "</div><div class='mt-4 flex gap-3 border-b border-[#eef2f6]'>" + tabBar + "</div><div class='mt-3'>" + body + "</div>" + actions + "</article>";
  }

  function render(root, options) {
    if (!root) return;
    options = options || {};
    view.photo = options.photo || view.photo || "";
    var canEdit = options.role !== "student";
    var list = filtered(catalogue());
    var pages = Math.max(1, Math.ceil(list.length / 8));
    if (view.page > pages) view.page = pages;
    var startAt = (view.page - 1) * 8;
    var slice = list.slice(startAt, startAt + 8);
    var selected = findPerson(view.selected);
    var whole = summary.ready || 1;
    var cards = statCard("<span class='grid h-10 w-10 place-items-center rounded-xl bg-[#e8f8ee] text-[#159447]'>☺</span>", summary.ready, "Students Ready for Promotion", null, "")
      + statCard("<span class='grid h-10 w-10 place-items-center rounded-xl bg-[#e8f8ee] text-[#159447]'>✓</span>", summary.promoted, "Promoted", Math.round((summary.promoted / whole) * 100), "#159447")
      + statCard("<span class='grid h-10 w-10 place-items-center rounded-xl bg-[#fff1f2] text-[#e11d48]'>↻</span>", summary.repeating, "Repeating", Math.round((summary.repeating / whole) * 100), "#fb7185")
      + statCard("<span class='grid h-10 w-10 place-items-center rounded-xl bg-[#fff6e8] text-[#d97706]'>◷</span>", summary.pending, "Pending Review", Math.round((summary.pending / whole) * 100), "#f5b942");
    var rows = slice.map(function (person, index) {
      var on = person.name === view.selected ? " bg-[#f3faf6]" : "";
      return "<tr class='border-t border-[#eef2f6]" + on + "'><td class='px-3 py-3 text-[#6b7f93]'>" + (startAt + index + 1) + "</td><td class='px-3 py-3'><button class='flex items-center gap-2 text-left font-bold' type='button' data-promo-open='" + esc(person.name) + "'>" + avatar(person, false) + "<span>" + esc(person.name) + "</span></button></td><td class='px-3 py-3'>" + esc(person.cls) + "</td><td class='px-3 py-3'>" + person.score + "%</td><td class='px-3 py-3'>" + person.attend + "%</td><td class='px-3 py-3 font-bold " + recommendTone(person.recommend) + "'>" + esc(person.recommend) + "</td><td class='px-3 py-3'><span class='rounded-full px-2 py-1 text-[11px] font-extrabold " + statusTone(person.status) + "'>" + esc(person.status) + "</span></td><td class='px-3 py-3'><button class='rounded-lg border border-[#d7e2ec] px-3 py-1 text-xs font-bold' type='button' data-promo-open='" + esc(person.name) + "'>View</button></td></tr>";
    }).join("");
    var pageBtns = "";
    for (var p = 1; p <= pages && p <= 5; p++) {
      pageBtns += "<button class='grid h-8 w-8 place-items-center rounded-lg text-sm font-bold " + (p === view.page ? "bg-[#159447] text-white" : "border border-[#e6eef5]") + "' type='button' data-promo-page='" + p + "'>" + p + "</button>";
    }
    var fromLabel = list.length ? startAt + 1 : 0;
    var toLabel = Math.min(startAt + 8, list.length);
    var note = view.note ? "<p class='m-0 mt-3 text-sm font-semibold text-[#159447]'>" + esc(view.note) + "</p>" : "";
    root.innerHTML = "<div class='grid items-start gap-4 xl:grid-cols-[minmax(0,1fr)_320px]'><div class='min-w-0'><div class='grid gap-3 sm:grid-cols-2 xl:grid-cols-4'>" + cards + "</div>" + note + "<article class='mt-4 overflow-hidden rounded-2xl border border-[#edf2f7] bg-white shadow-sm'><div class='flex flex-wrap items-center justify-between gap-3 px-4 py-3'><h2 class='m-0 text-base font-extrabold'>Students for Promotion</h2><button class='h-9 rounded-xl border border-[#e6eef5] px-3 text-xs font-bold' type='button' data-promo-focus='status'>Filter</button></div><div class='flex flex-wrap items-center gap-2 px-4 pb-3'><label class='text-[11px] font-bold text-[#6b7f93]'>Current Class<select class='mt-1 block h-9 rounded-lg border border-[#e6eef5] bg-white px-2 text-sm font-semibold text-[#17324d]' data-promo-filter='current' aria-label='Current class'>" + optionList(["JSS 1", "JSS 2", "JSS 3", "SS 1", "SS 2", "SS 3"], view.current) + "</select></label><label class='text-[11px] font-bold text-[#6b7f93]'>Proposed Class<select class='mt-1 block h-9 rounded-lg border border-[#e6eef5] bg-white px-2 text-sm font-semibold text-[#17324d]' data-promo-filter='proposed' aria-label='Proposed class'>" + optionList(["JSS 2", "JSS 3", "SS 1", "SS 2", "SS 3", "Graduated"], view.proposed) + "</select></label><label class='text-[11px] font-bold text-[#6b7f93]'>Promotion Status<select id='promoStatus' class='mt-1 block h-9 rounded-lg border border-[#e6eef5] bg-white px-2 text-sm font-semibold text-[#17324d]' data-promo-filter='status' aria-label='Promotion status'>" + optionList(["All", "Ready", "Review", "Pending", "Promoted", "Repeating"], view.status) + "</select></label><label class='mt-4 flex h-9 min-w-[12rem] flex-1 items-center gap-2 rounded-lg border border-[#e6eef5] px-3 text-sm text-[#6b7f93]'><span aria-hidden='true'>⌕</span><input id='promoSearch' value='" + esc(view.query) + "' class='w-full bg-transparent text-[#17324d] outline-none' placeholder='Search students...' aria-label='Search students'></label></div><div class='overflow-x-auto'><table class='w-full min-w-[46rem] text-left text-sm'><thead class='bg-[#f7f9fc] text-[11px] uppercase text-[#6b7f93]'><tr><th class='px-3 py-3'>#</th><th class='px-3 py-3'>Student Name</th><th class='px-3 py-3'>Current Class</th><th class='px-3 py-3'>Average Score</th><th class='px-3 py-3'>Attendance</th><th class='px-3 py-3'>Recommendation</th><th class='px-3 py-3'>Status</th><th class='px-3 py-3'>Action</th></tr></thead><tbody>" + (rows || "<tr><td class='px-3 py-4 text-[#6b7f93]' colspan='8'>No students match these filters.</td></tr>") + "</tbody></table></div><div class='flex flex-wrap items-center justify-between gap-3 px-4 py-3 text-sm text-[#6b7f93]'><span>Showing " + fromLabel + "–" + toLabel + " of " + list.length + " students</span><div class='flex items-center gap-1'><button class='grid h-8 w-8 place-items-center rounded-lg border border-[#e6eef5]' type='button' data-promo-page='" + Math.max(1, view.page - 1) + "' aria-label='Previous page'>‹</button>" + pageBtns + "<button class='grid h-8 w-8 place-items-center rounded-lg border border-[#e6eef5]' type='button' data-promo-page='" + Math.min(pages, view.page + 1) + "' aria-label='Next page'>›</button></div></div></article></div><div class='grid gap-4'><article class='rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm'><div class='flex items-center justify-between'><h3 class='m-0 text-sm font-extrabold'>Promotion Overview</h3><span class='rounded-lg border border-[#e6eef5] px-2 py-1 text-[11px] font-bold text-[#6b7f93]'>Bar Chart</span></div><div class='mt-4 flex h-48 items-end gap-2 border-b border-[#eef2f6] px-2 pb-0'>" + bar("Promoted", summary.promoted, "#159447") + bar("Repeating", summary.repeating, "#fb7185") + bar("Pending", summary.pending, "#f5b942") + bar("Not Eligible", summary.ineligible, "#94a3b8") + "</div></article>" + detailPanel(selected, canEdit) + "</div></div>";
    var typing = document.activeElement && document.activeElement.id === "promoSearch";
    var search = root.querySelector("#promoSearch");
    if (typing && search) {
      search.focus();
      if (search.setSelectionRange) search.setSelectionRange(view.query.length, view.query.length);
    }
    root._promoOptions = options;
    if (boundRoot === root) return;
    boundRoot = root;
    root.addEventListener("click", function (event) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      var open = el && el.closest ? el.closest("[data-promo-open]") : null;
      var pageBtn = el && el.closest ? el.closest("[data-promo-page]") : null;
      var tab = el && el.closest ? el.closest("[data-promo-tab]") : null;
      var approve = el && el.closest ? el.closest("[data-promo-approve]") : null;
      var keep = el && el.closest ? el.closest("[data-promo-keep]") : null;
      var close = el && el.closest ? el.closest("[data-promo-close]") : null;
      var focus = el && el.closest ? el.closest("[data-promo-focus]") : null;
      if (open) { view.selected = open.getAttribute("data-promo-open"); view.tab = "performance"; }
      else if (pageBtn) view.page = parseInt(pageBtn.getAttribute("data-promo-page"), 10) || 1;
      else if (tab) view.tab = tab.getAttribute("data-promo-tab");
      else if (close) view.selected = "";
      else if (focus) {
        var statusPick = root.querySelector("#promoStatus");
        if (statusPick) statusPick.focus();
        return;
      }       else if (approve || keep) {
        var live = root._promoOptions || options;
        var person = findPerson((approve || keep).getAttribute(approve ? "data-promo-approve" : "data-promo-keep"));
        if (!person || decisions[person.name]) return;
        var wasPending = person.status === "Pending";
        decisions[person.name] = approve ? "Promoted" : "Repeating";
        if (wasPending && summary.pending > 0) summary.pending -= 1;
        else if (summary.ready > 0) summary.ready -= 1;
        if (approve) summary.promoted += 1;
        else summary.repeating += 1;
        if (approve && live.onApprove) live.onApprove(person);
        if (keep && live.onKeep) live.onKeep(person);
      } else return;
      render(root, root._promoOptions || options);
    });
    root.addEventListener("change", function (event) {
      var el = event.target;
      if (!el) return;
      if (el.getAttribute("data-promo-filter")) {
        view[el.getAttribute("data-promo-filter")] = el.value;
        view.page = 1;
        render(root, root._promoOptions || options);
        return;
      }
      if (el.getAttribute("data-promo-next")) {
        nextChoice[el.getAttribute("data-promo-next")] = el.value;
        render(root, root._promoOptions || options);
      }
    });
    root.addEventListener("input", function (event) {
      if (!event.target || event.target.id !== "promoSearch") return;
      view.query = event.target.value;
      view.page = 1;
      render(root, root._promoOptions || options);
    });
  }

  function setSession(value) { view.session = value || view.session; }
  function generate(value) {
    if (value) view.session = value;
    view.page = 1;
    view.note = "Promotion list generated for " + view.session + ".";
  }

  global.oesPromotion = {
    key: KEY,
    grades: GRADES,
    load: load,
    nextClass: nextClass,
    start: start,
    complete: complete,
    sendBack: sendBack,
    esc: esc,
    render: render,
    setSession: setSession,
    generate: generate
  };
})(window);
