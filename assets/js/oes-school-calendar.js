(function (global) {
  var MONTHS = ["January","February","March","April","May","June","July","August","September","October","November","December"];
  var MONTHS_SHORT = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"];
  var DAYS = ["SUN","MON","TUE","WED","THU","FRI","SAT"];
  var CALS = [
    {id: "lessons", name: "Lessons", color: "#1a73e8", group: "mine"},
    {id: "tests", name: "Test", color: "#e37400", group: "mine"},
    {id: "exams", name: "Exams", color: "#174ea6", group: "mine"},
    {id: "assignments", name: "Assignment", color: "#9334e6", group: "mine"},
    {id: "birthdays", name: "Birthdays", color: "#188038", group: "mine"},
    {id: "tasks", name: "Tasks", color: "#1a73e8", group: "mine"},
    {id: "events", name: "School events", color: "#5f6368", group: "mine"},
    {id: "entrance", name: "Entrance examination", color: "#202124", group: "other"},
    {id: "holidays", name: "Holidays in Nigeria", color: "#188038", group: "other"}
  ];
  var KEY = "oes-school-calendar-v1";
  var cursor = new Date();
  var selected = iso(new Date());
  var query = "";
  var createOpen = false;
  var visible = {};
  CALS.forEach(function (cal) { visible[cal.id] = true; });

  function pad(n) { return (n < 10 ? "0" : "") + n; }
  function iso(date) { return date.getFullYear() + "-" + pad(date.getMonth() + 1) + "-" + pad(date.getDate()); }
  function parse(value) {
    var parts = String(value || "").split("-");
    return new Date(Number(parts[0]), Number(parts[1]) - 1, Number(parts[2]));
  }
  function esc(value) {
    return String(value == null ? "" : value).replace(/[&<>"]/g, function (ch) {
      return {"&": "&amp;", "<": "&lt;", ">": "&gt;", "\"": "&quot;"}[ch];
    });
  }
  function sameDay(a, b) {
    return a.getFullYear() === b.getFullYear() && a.getMonth() === b.getMonth() && a.getDate() === b.getDate();
  }
  function nthWeekday(year, month, weekday, n) {
    var date = new Date(year, month, 1);
    var seen = 0;
    while (date.getMonth() === month) {
      if (date.getDay() === weekday) {
        seen += 1;
        if (seen === n) return date.getDate();
      }
      date.setDate(date.getDate() + 1);
    }
    return 1;
  }
  function loadCustom() {
    try { return JSON.parse(localStorage.getItem(KEY) || "[]"); } catch (ignore) { return []; }
  }
  function saveCustom(items) {
    try { localStorage.setItem(KEY, JSON.stringify(items)); } catch (ignore) {}
  }
  function datedInMonth(text, year, month) {
    var lower = String(text || "").toLowerCase();
    if (lower.indexOf("today") >= 0) {
      var now = new Date();
      if (now.getFullYear() === year && now.getMonth() === month) return iso(now);
    }
    var named = lower.match(/(\d{1,2})\s+(jan|feb|mar|apr|may|jun|jul|aug|sep|oct|nov|dec)/);
    var months = {jan: 0, feb: 1, mar: 2, apr: 3, may: 4, jun: 5, jul: 6, aug: 7, sep: 8, oct: 9, nov: 10, dec: 11};
    if (named && months[named[2].slice(0, 3)] === month) return iso(new Date(year, month, Number(named[1])));
    var exact = String(text || "").match(/(\d{4})-(\d{2})-(\d{2})/);
    if (exact && Number(exact[1]) === year && Number(exact[2]) === month + 1) return exact[1] + "-" + exact[2] + "-" + exact[3];
    return "";
  }
  function academicItems(year, month) {
    if (!global.oesAcademics || !global.oesAcademics.list) return [];
    var items = [];
    global.oesAcademics.list("assignments").forEach(function (item) {
      var date = datedInMonth(item.due, year, month);
      if (!date) return;
      items.push({date: date, cal: "assignments", time: "", title: (item.title || "Assignment") + (item.cls ? " · " + item.cls : "")});
    });
    global.oesAcademics.list("exams").forEach(function (item) {
      var date = datedInMonth(item.when, year, month) || datedInMonth(item.due, year, month);
      if (!date) return;
      var clock = String(item.when || "").match(/(\d{1,2}:\d{2}\s*(?:am|pm)?)/i);
      var exam = /exam/i.test(item.title || "");
      items.push({date: date, cal: exam ? "exams" : "tests", time: clock ? clock[1].replace(/\s+/g, "").toLowerCase() : "", title: (item.title || "Test") + (item.cls ? " · " + item.cls : "")});
    });
    return items;
  }
  function builtIn(year, month) {
    var items = [
      {date: iso(new Date(year, month, nthWeekday(year, month, 4, 1))), cal: "lessons", time: "8:30am", title: "Career talk · SS 3"},
      {date: iso(new Date(year, month, nthWeekday(year, month, 3, 2))), cal: "events", time: "7:00am", title: "Staff briefing"},
      {date: iso(new Date(year, month, nthWeekday(year, month, 5, 2))), cal: "exams", time: "9:00am", title: "English exam · SS 1A"},
      {date: iso(new Date(year, month, nthWeekday(year, month, 6, 3))), cal: "birthdays", time: "", title: "Happy birthday!"},
      {date: iso(new Date(year, month, nthWeekday(year, month, 2, 3))), cal: "entrance", time: "9:00am", title: "Entrance examination"}
    ];
    var school = academicItems(year, month);
    if (!school.some(function (item) { return item.cal === "tests"; })) items.push({date: iso(new Date(year, month, nthWeekday(year, month, 4, 2))), cal: "tests", time: "10:00am", title: "Mathematics test · JSS 2A"});
    if (!school.some(function (item) { return item.cal === "assignments"; })) items.push({date: iso(new Date(year, month, nthWeekday(year, month, 1, 2))), cal: "assignments", time: "", title: "Fractions worksheet · JSS 2A"});
    var today = new Date();
    if (today.getFullYear() === year && today.getMonth() === month) {
      var day = iso(today);
      items.push({date: day, cal: "tasks", time: "", title: "1 pending task"});
      items.push({date: day, cal: "lessons", time: "8:00am", title: "Mathematics · JSS 2A"});
      items.push({date: day, cal: "lessons", time: "10:00am", title: "English · JSS 1B"});
      items.push({date: day, cal: "lessons", time: "12:00pm", title: "Basic Science · JSS 2A"});
    }
    return items.concat(school);
  }
  function eventsFor(year, month) {
    var needle = query.trim().toLowerCase();
    return builtIn(year, month).concat(loadCustom()).filter(function (item) {
      if (!visible[item.cal]) return false;
      var date = parse(item.date);
      if (date.getFullYear() !== year || date.getMonth() !== month) return false;
      if (!needle) return true;
      return (item.title + " " + (item.time || "")).toLowerCase().indexOf(needle) >= 0;
    });
  }
  function monthCells(year, month) {
    var first = new Date(year, month, 1);
    var start = new Date(year, month, 1 - first.getDay());
    var cells = [];
    for (var i = 0; i < 42; i++) {
      var day = new Date(start);
      day.setDate(start.getDate() + i);
      cells.push(day);
    }
    if (cells[35].getMonth() !== month) return cells.slice(0, 35);
    return cells;
  }
  function chip(item) {
    if (item.cal === "birthdays") return "<div class='truncate rounded bg-[#188038] px-1.5 py-0.5 text-[11px] font-semibold leading-4 text-white'>" + esc(item.title) + "</div>";
    if (item.cal === "tasks") return "<div class='truncate rounded bg-[#e8eaed] px-1.5 py-0.5 text-[11px] font-medium leading-4 text-[#3c4043]'>" + esc(item.title) + "</div>";
    if (item.cal === "tests") return "<div class='truncate rounded bg-[#fef7e0] px-1.5 py-0.5 text-[11px] font-semibold leading-4 text-[#b06000]'>" + esc((item.time ? item.time + " " : "") + item.title) + "</div>";
    if (item.cal === "exams") return "<div class='truncate rounded bg-[#e8f0fe] px-1.5 py-0.5 text-[11px] font-semibold leading-4 text-[#174ea6]'>" + esc((item.time ? item.time + " " : "") + item.title) + "</div>";
    if (item.cal === "assignments") return "<div class='truncate rounded bg-[#f3e8fd] px-1.5 py-0.5 text-[11px] font-semibold leading-4 text-[#7627bb]'>" + esc(item.title) + "</div>";
    var color = "#5f6368";
    CALS.forEach(function (cal) { if (cal.id === item.cal) color = cal.color; });
    return "<div class='flex min-w-0 items-center gap-1 text-[11px] leading-4 text-[#3c4043]'><span class='h-2 w-2 shrink-0 rounded-full border-2 bg-white' style='border-color:" + color + "'></span><span class='truncate'>" + (item.time ? "<b class='font-semibold'>" + esc(item.time) + "</b> " : "") + esc(item.title) + "</span></div>";
  }
  function dayNumber(date, month) {
    var today = sameDay(date, new Date());
    var label = date.getDate() === 1 ? MONTHS_SHORT[date.getMonth()] + " " + date.getDate() : String(date.getDate());
    var tone = today ? "bg-[#1a73e8] text-white" : date.getMonth() === month ? "text-[#3c4043]" : "text-[#dadce0]";
    var width = label.length > 2 ? "px-1.5" : "w-6";
    return "<span class='inline-flex h-6 " + width + " items-center justify-center rounded-full text-[12px] font-medium " + tone + "'>" + esc(label) + "</span>";
  }
  function gridHtml(year, month) {
    var cells = monthCells(year, month);
    var events = eventsFor(year, month);
    var head = DAYS.map(function (day) {
      return "<div class='border-b border-[#e6eef5] py-2 text-center text-[11px] font-medium tracking-wide text-[#70757a]'>" + day + "</div>";
    }).join("");
    var body = cells.map(function (date) {
      var key = iso(date);
      var mine = events.filter(function (item) { return item.date === key; });
      mine.sort(function (a, b) {
        var rank = {tasks: 0, birthdays: 1, tests: 2, exams: 3, assignments: 4, lessons: 5, events: 6, entrance: 7, holidays: 8};
        var left = rank[a.cal];
        var right = rank[b.cal];
        return (left == null ? 9 : left) - (right == null ? 9 : right);
      });
      var picked = key === selected;
      return "<button type='button' data-cal-day='" + key + "' class='flex min-h-[92px] flex-col gap-1 border-b border-r border-[#e6eef5] p-1 text-left hover:bg-[#f8fbff] " + (picked && !sameDay(date, new Date()) ? "bg-[#e8f0fe]" : "") + "'><span>" + dayNumber(date, month) + "</span><span class='flex flex-col gap-0.5'>" + mine.slice(0, 4).map(chip).join("") + (mine.length > 4 ? "<span class='text-[11px] text-[#70757a]'>+" + (mine.length - 4) + " more</span>" : "") + "</span></button>";
    }).join("");
    return "<div class='grid grid-cols-7 border-l border-t border-[#e6eef5]'>" + head + body + "</div>";
  }
  function miniHtml(year, month) {
    var first = new Date(year, month, 1);
    var start = new Date(year, month, 1 - first.getDay());
    var days = ["S","M","T","W","T","F","S"].map(function (day) {
      return "<span class='text-center text-[10px] font-semibold text-[#70757a]'>" + day + "</span>";
    }).join("");
    var cells = "";
    for (var i = 0; i < 42; i++) {
      var date = new Date(start);
      date.setDate(start.getDate() + i);
      var key = iso(date);
      var today = sameDay(date, new Date());
      var tone = today ? "bg-[#1a73e8] text-white" : date.getMonth() === month ? "text-[#3c4043] hover:bg-[#f1f3f4]" : "text-[#dadce0]";
      cells += "<button type='button' data-cal-day='" + key + "' class='mx-auto grid h-7 w-7 place-items-center rounded-full text-[12px] " + tone + "'>" + date.getDate() + "</button>";
    }
    return "<div class='mt-3 flex items-center justify-between'><button type='button' data-cal-nav='-1' class='grid h-7 w-7 place-items-center rounded-full hover:bg-[#f1f3f4]' aria-label='Previous month'>‹</button><b class='text-sm'>" + MONTHS[month] + " " + year + "</b><button type='button' data-cal-nav='1' class='grid h-7 w-7 place-items-center rounded-full hover:bg-[#f1f3f4]' aria-label='Next month'>›</button></div><div class='mt-2 grid grid-cols-7 gap-y-1'>" + days + cells + "</div>";
  }
  function checks(group) {
    return CALS.filter(function (cal) { return cal.group === group; }).map(function (cal) {
      return "<label class='flex items-center gap-2 py-1 text-sm'><input data-cal-toggle='" + cal.id + "' type='checkbox' class='h-4 w-4 rounded' style='accent-color:" + cal.color + "' " + (visible[cal.id] ? "checked" : "") + ">" + esc(cal.name) + "</label>";
    }).join("");
  }
  function canCreate() {
    return document.body.getAttribute("data-role") !== "student";
  }
  function shell() {
    var year = cursor.getFullYear();
    var month = cursor.getMonth();
    var create = canCreate() ? "<div class='relative'><button id='calCreate' type='button' class='flex h-12 items-center gap-3 rounded-2xl border border-[#e6eef5] bg-white px-4 text-sm font-semibold shadow-sm'>+ Create <span class='text-[#70757a]'>▾</span></button><form id='calCreateForm' class='" + (createOpen ? "" : "hidden ") + "absolute left-0 z-10 mt-2 w-64 rounded-2xl border border-[#e6eef5] bg-white p-3 shadow-lg'><p class='m-0 text-sm font-bold'>Add to the school calendar</p><input id='calTitle' required class='mt-2 h-9 w-full rounded-lg border border-[#e6eef5] px-2 text-sm' placeholder='Event title'><input id='calDate' required type='date' value='" + selected + "' class='mt-2 h-9 w-full rounded-lg border border-[#e6eef5] px-2 text-sm'><input id='calTime' class='mt-2 h-9 w-full rounded-lg border border-[#e6eef5] px-2 text-sm' placeholder='8:00am'><select id='calKind' class='mt-2 h-9 w-full rounded-lg border border-[#e6eef5] bg-white px-2 text-sm'>" + CALS.map(function (cal) { return "<option value='" + cal.id + "'>" + esc(cal.name) + "</option>"; }).join("") + "</select><button class='mt-2 h-9 w-full rounded-lg bg-[#1a73e8] text-sm font-bold text-white' type='submit'>Save</button></form></div>" : "";
    return "<div class='overflow-hidden rounded-2xl border border-[#e6eef5] bg-white shadow-sm'><div class='grid min-h-[680px] lg:grid-cols-[248px_1fr]'><aside class='border-b border-[#e6eef5] p-4 lg:border-b-0 lg:border-r'><div class='flex items-center gap-2 text-sm font-semibold'><span class='grid h-8 w-8 place-items-center rounded-lg bg-[#e8f0fe] text-xs font-bold text-[#1a73e8]'>" + new Date().getDate() + "</span> Calendar</div><div class='mt-4'>" + create + "</div><div id='calMini'>" + miniHtml(year, month) + "</div><label class='mt-4 flex h-10 items-center gap-2 rounded-lg bg-[#f1f3f4] px-3 text-sm text-[#70757a]'><span aria-hidden='true'>⌕</span><input id='calSearch' value='" + esc(query) + "' class='w-full bg-transparent text-sm text-[#3c4043] outline-none' placeholder='Search the school calendar'></label><p class='mb-1 mt-5 text-xs font-bold uppercase tracking-wide text-[#70757a]'>My calendars</p>" + checks("mine") + "<p class='mb-1 mt-4 text-xs font-bold uppercase tracking-wide text-[#70757a]'>Other calendars</p>" + checks("other") + "</aside><section class='min-w-0'><div class='flex flex-wrap items-center gap-2 border-b border-[#e6eef5] px-3 py-3'><b class='mr-1 text-xl'>Calendar</b><button type='button' data-cal-today class='h-9 rounded-full border border-[#e6eef5] px-4 text-sm font-semibold'>Today</button><button type='button' data-cal-nav='-1' class='grid h-9 w-9 place-items-center rounded-full text-lg hover:bg-[#f1f3f4]' aria-label='Previous month'>‹</button><button type='button' data-cal-nav='1' class='grid h-9 w-9 place-items-center rounded-full text-lg hover:bg-[#f1f3f4]' aria-label='Next month'>›</button><b id='calTitle' class='text-xl'>" + MONTHS[month] + " " + year + "</b><span class='ml-auto hidden h-9 items-center rounded-full border border-[#e6eef5] px-3 text-sm font-semibold sm:flex'>Month</span></div><div id='calGrid'>" + gridHtml(year, month) + "</div></section></div></div>";
  }
  function agenda(root) {
    var date = parse(selected);
    var items = eventsFor(date.getFullYear(), date.getMonth()).filter(function (item) { return item.date === selected; });
    var detail = document.getElementById("moduleDetail");
    if (!detail) return;
    if (!items.length) {
      detail.classList.add("hidden");
      detail.innerHTML = "";
      return;
    }
    detail.classList.remove("hidden");
    detail.innerHTML = "<h3 class='m-0 font-extrabold'>" + MONTHS[date.getMonth()] + " " + date.getDate() + ", " + date.getFullYear() + "</h3><ul class='m-0 mt-2 list-none p-0'>" + items.map(function (item) {
      return "<li class='mt-2'>" + chip(item) + "</li>";
    }).join("") + "</ul>";
  }
  function paint(root) {
    var focus = document.activeElement && document.activeElement.id;
    root.innerHTML = shell();
    agenda(root);
    var search = document.getElementById("calSearch");
    if (focus === "calSearch" && search) search.focus();
  }
  function mount(root) {
    if (!root) return;
    root.onclick = function (event) {
      var target = event.target;
      if (target && target.nodeType !== 1) target = target.parentElement;
      var button = target && target.closest ? target : null;
      var nav = button && button.closest("[data-cal-nav]");
      if (nav) {
        cursor.setMonth(cursor.getMonth() + Number(nav.getAttribute("data-cal-nav")));
        paint(root);
        return;
      }
      if (button && button.closest("[data-cal-today]")) {
        cursor = new Date();
        cursor.setDate(1);
        selected = iso(new Date());
        paint(root);
        return;
      }
      var day = button && button.closest("[data-cal-day]");
      if (day) {
        selected = day.getAttribute("data-cal-day");
        var picked = parse(selected);
        cursor = new Date(picked.getFullYear(), picked.getMonth(), 1);
        paint(root);
        return;
      }
      if (button && button.closest("#calCreate")) {
        createOpen = !createOpen;
        paint(root);
      }
    };
    root.onchange = function (event) {
      var box = event.target.closest && event.target.closest("[data-cal-toggle]");
      if (!box) return;
      visible[box.getAttribute("data-cal-toggle")] = box.checked;
      paint(root);
    };
    root.oninput = function (event) {
      if (event.target.id !== "calSearch") return;
      query = event.target.value;
      var grid = document.getElementById("calGrid");
      if (grid) grid.innerHTML = gridHtml(cursor.getFullYear(), cursor.getMonth());
      agenda(root);
    };
    root.onsubmit = function (event) {
      if (!event.target || event.target.id !== "calCreateForm") return;
      event.preventDefault();
      var items = loadCustom();
      items.push({
        date: document.getElementById("calDate").value,
        cal: document.getElementById("calKind").value,
        time: document.getElementById("calTime").value.trim(),
        title: document.getElementById("calTitle").value.trim()
      });
      saveCustom(items);
      selected = document.getElementById("calDate").value;
      var picked = parse(selected);
      cursor = new Date(picked.getFullYear(), picked.getMonth(), 1);
      createOpen = false;
      paint(root);
    };
    paint(root);
  }

  global.oesSchoolCalendar = {mount: mount};
})(window);
