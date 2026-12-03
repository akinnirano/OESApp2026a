(function (global) {
  var KEY = "oes-institutions-v1";
  var selected = "";
  var bound = false;

  function esc(value) {
    return String(value == null ? "" : value).replace(/[&<>"]/g, function (ch) {
      return {"&": "&amp;", "<": "&lt;", ">": "&gt;", "\"": "&quot;"}[ch];
    });
  }

  function nid() {
    return "n" + Date.now().toString(36) + Math.floor(Math.random() * 1000).toString(36);
  }

  function emptyStore() {
    return {schools: []};
  }

  function load() {
    try {
      var parsed = JSON.parse(localStorage.getItem(KEY) || "");
      if (parsed && Array.isArray(parsed.schools)) return parsed;
    } catch (ignore) {}
    return emptyStore();
  }

  function save(data) {
    try { localStorage.setItem(KEY, JSON.stringify(data)); } catch (ignore) {}
    fillMenu();
  }

  function kindLabel(kind) {
    if (kind === "primary") return "Primary school";
    if (kind === "secondary") return "Secondary school";
    if (kind === "university") return "University";
    if (kind === "college") return "College";
    return "School";
  }

  function schoolLevel(kind) {
    return kind === "primary" || kind === "secondary";
  }

  function findById(list, id) {
    if (!list) return null;
    for (var i = 0; i < list.length; i++) if (list[i].id === id) return list[i];
    return null;
  }

  function drop(list, id) {
    if (!list) return;
    for (var i = list.length - 1; i >= 0; i--) if (list[i].id === id) list.splice(i, 1);
  }

  function locate(data, el) {
    var school = findById(data.schools, el.getAttribute("data-school"));
    if (!school) return {};
    var faculty = findById(school.faculties, el.getAttribute("data-faculty"));
    var programme = faculty ? findById(faculty.programmes, el.getAttribute("data-programme")) : null;
    var department = programme ? findById(programme.departments, el.getAttribute("data-department")) : null;
    var courses = department ? department.courses : school.courses;
    var course = findById(courses, el.getAttribute("data-course"));
    return {school: school, faculty: faculty, programme: programme, department: department, course: course};
  }

  function trim(value) {
    return String(value == null ? "" : value).replace(/^\s+|\s+$/g, "");
  }

  var ROLES = [
    {id: "superadmin", label: "Super admin"},
    {id: "administrator", label: "Administrator"},
    {id: "teacher", label: "Teacher"},
    {id: "student", label: "Student"},
    {id: "paper", label: "Paper"}
  ];

  function roleLabel(id) {
    for (var i = 0; i < ROLES.length; i++) if (ROLES[i].id === id) return ROLES[i].label;
    return "User";
  }

  function roleOptions() {
    return ROLES.map(function (role) {
      return "<option value='" + role.id + "'" + (role.id === "teacher" ? " selected" : "") + ">" + esc(role.label) + "</option>";
    }).join("");
  }

  function personRecord(name, role, schoolCode) {
    return {id: nid(), name: name, role: role, schoolCode: schoolCode};
  }

  function pairOf(form) {
    return {
      code: form.code ? String(form.code.value || "").replace(/^\s+|\s+$/g, "") : "",
      title: form.title ? String(form.title.value || "").replace(/^\s+|\s+$/g, "") : ""
    };
  }

  function withCode(pair, extra) {
    var row = {id: nid(), name: pair.title, code: pair.code, image: pair.image || ""};
    var key;
    for (key in extra) if (extra.hasOwnProperty(key)) row[key] = extra[key];
    return row;
  }

  function readImage(file, done) {
    if (!file || (file.type && file.type.indexOf("image/") !== 0)) { done(""); return; }
    var reader = new FileReader();
    reader.onerror = function () { done(""); };
    reader.onload = function () {
      var img = new Image();
      img.onerror = function () { done(""); };
      img.onload = function () {
        var max = 240;
        var scale = Math.min(1, max / Math.max(img.width || 1, img.height || 1));
        var canvas = document.createElement("canvas");
        canvas.width = Math.max(1, Math.round(img.width * scale));
        canvas.height = Math.max(1, Math.round(img.height * scale));
        canvas.getContext("2d").drawImage(img, 0, 0, canvas.width, canvas.height);
        done(canvas.toDataURL("image/jpeg", 0.72));
      };
      img.src = String(reader.result || "");
    };
    reader.readAsDataURL(file);
  }

  function setCode(target, code) {
    if (!target || !code) return false;
    target.code = code;
    return true;
  }

  function addItem(kind, form, pair) {
    var data = load();
    if (kind === "school") {
      var adminName = form.admin ? trim(form.admin.value) : "";
      if (!pair.code || !adminName) return;
      var school = withCode(pair, {kind: form.kind.value, courses: [], faculties: [], people: []});
      school.people.push(personRecord(adminName, "administrator", pair.code));
      data.schools.push(school);
      selected = school.id;
      save(data);
      return;
    }
    var place = locate(data, form);
    if (!place.school) return;
    if (kind === "set-code") {
      var setKind = form.getAttribute("data-set-kind");
      var target = null;
      if (setKind === "school") target = place.school;
      else if (setKind === "faculty") target = place.faculty;
      else if (setKind === "programme") target = place.programme;
      else if (setKind === "department") target = place.department;
      else if (setKind === "subject" || setKind === "course") target = place.course;
      else if (setKind === "topic") target = findById(place.course && place.course.topics, form.getAttribute("data-topic"));
      if (!setCode(target, pair.code)) return;
      if (setKind === "school" && target.people) {
        target.people.forEach(function (person) { person.schoolCode = pair.code; });
      }
      save(data);
      return;
    }
    if (kind === "set-image") {
      var imageKind = form.getAttribute("data-set-kind");
      var imageTarget = null;
      if (imageKind === "school") imageTarget = place.school;
      else if (imageKind === "faculty") imageTarget = place.faculty;
      else if (imageKind === "programme") imageTarget = place.programme;
      else if (imageKind === "department") imageTarget = place.department;
      else if (imageKind === "subject" || imageKind === "course") imageTarget = place.course;
      else if (imageKind === "topic") imageTarget = findById(place.course && place.course.topics, form.getAttribute("data-topic"));
      if (!imageTarget || !pair.image) return;
      imageTarget.image = pair.image;
      save(data);
      return;
    }
    if (kind === "person") {
      if (!place.school.code) return;
      var personName = form.person ? trim(form.person.value) : "";
      var role = form.role ? form.role.value : "";
      if (!personName || !roleLabel(role) || roleLabel(role) === "User") return;
      place.school.people = place.school.people || [];
      place.school.people.push(personRecord(personName, role, place.school.code));
      save(data);
      return;
    }
    if (kind === "subject" || kind === "course") {
      var list = kind === "subject" ? place.school.courses : (place.department ? place.department.courses : null);
      if (!list) return;
      list.push(withCode(pair, {topics: []}));
    } else if (kind === "topic") {
      if (!place.course) return;
      place.course.topics = place.course.topics || [];
      place.course.topics.push(withCode(pair, {}));
    } else if (kind === "faculty") {
      place.school.faculties.push(withCode(pair, {programmes: []}));
    } else if (kind === "programme") {
      if (!place.faculty) return;
      place.faculty.programmes.push(withCode(pair, {departments: []}));
    } else if (kind === "department") {
      if (!place.programme) return;
      place.programme.departments.push(withCode(pair, {courses: []}));
    }
    save(data);
  }

  function removeItem(el) {
    var data = load();
    var kind = el.getAttribute("data-remove-kind");
    if (kind === "school") {
      data.schools = data.schools.filter(function (school) { return school.id !== el.getAttribute("data-school"); });
      if (selected === el.getAttribute("data-school")) selected = "";
      save(data);
      return;
    }
    var place = locate(data, el);
    if (!place.school) return;
    if (kind === "subject") drop(place.school.courses, el.getAttribute("data-course"));
    else if (kind === "person") drop(place.school.people, el.getAttribute("data-person"));
    else if (kind === "faculty") drop(place.school.faculties, el.getAttribute("data-faculty"));
    else if (kind === "programme" && place.faculty) drop(place.faculty.programmes, el.getAttribute("data-programme"));
    else if (kind === "department" && place.programme) drop(place.programme.departments, el.getAttribute("data-department"));
    else if (kind === "course" && place.department) drop(place.department.courses, el.getAttribute("data-course"));
    else if (kind === "topic" && place.course) drop(place.course.topics, el.getAttribute("data-topic"));
    save(data);
  }

  function imageInput() {
    return "<input name='image' required type='file' accept='image/*' class='h-9 max-w-[11rem] rounded-lg border border-[#d7e2ec] bg-white px-2 text-xs' aria-label='Image'>";
  }

  function field(kind, extra, codeHint, titleHint, label) {
    return "<form class='mt-2 flex flex-wrap items-center gap-2' data-add-form='" + kind + "'" + extra + "><input name='code' required class='h-9 w-36 rounded-lg border border-[#d7e2ec] px-3 text-sm font-bold' placeholder='" + esc(codeHint) + "' aria-label='Code'><input name='title' required class='h-9 min-w-[10rem] flex-1 rounded-lg border border-[#d7e2ec] px-3 text-sm' placeholder='" + esc(titleHint) + "' aria-label='Title'>" + imageInput() + "<button class='h-9 rounded-lg bg-[#159447] px-3 text-xs font-bold text-white' type='submit'>" + esc(label) + "</button></form>";
  }

  function titled(item) {
    var image = item && item.image ? "<img src=\"" + esc(item.image) + "\" alt='' class='mr-2 inline-block h-9 w-9 rounded-lg object-cover align-middle'>" : "";
    var code = item && item.code ? "<span class='mr-2 inline-flex rounded-md bg-[#e8f8ee] px-1.5 py-0.5 align-middle text-[11px] font-extrabold tracking-wide text-[#0e6b34]'>" + esc(item.code) + "</span>" : "";
    return image + code + "<span class='align-middle'>" + esc(item && item.name ? item.name : "") + "</span>";
  }

  function codeEditor(kind, extra) {
    return "<form class='mt-2 flex flex-wrap gap-2' data-add-form='set-code' data-set-kind='" + kind + "'" + extra + "><input name='code' required class='h-8 w-36 rounded-lg border border-[#d7e2ec] px-3 text-xs font-bold' placeholder='Code' aria-label='Code'><button class='h-8 rounded-lg border border-[#d7e2ec] px-3 text-[11px] font-bold text-[#17324d]' type='submit'>Save code</button></form>";
  }

  function imageEditor(kind, extra) {
    return "<form class='mt-2 flex flex-wrap items-center gap-2' data-add-form='set-image' data-set-kind='" + kind + "'" + extra + "><input name='image' required type='file' accept='image/*' class='max-w-[12rem] text-xs' aria-label='Image'><button class='h-8 rounded-lg border border-[#d7e2ec] px-3 text-[11px] font-bold text-[#17324d]' type='submit'>Save image</button></form>";
  }

  function peopleBlock(school) {
    var code = school.code || "";
    var people = school.people || [];
    var rows = people.map(function (person) {
      var extra = " data-school='" + esc(school.id) + "' data-person='" + esc(person.id) + "'";
      var attached = person.schoolCode ? "<span class='ml-2 inline-flex rounded-md bg-[#e8f8ee] px-1.5 py-0.5 text-[11px] font-extrabold tracking-wide text-[#0e6b34]'>" + esc(person.schoolCode) + "</span>" : "<span class='ml-2 text-xs font-bold text-[#9f1239]'>Not attached</span>";
      return "<li class='flex items-center justify-between gap-2 border-t border-[#eef2f6] py-2'><span><span class='font-extrabold'>" + esc(person.name) + "</span><span class='ml-2 text-[11px] font-extrabold uppercase tracking-wide text-[#6b7f93]'>" + esc(roleLabel(person.role)) + "</span>" + attached + "</span>" + removeButton("person", extra) + "</li>";
    }).join("");
    var hasAdmin = people.some(function (person) { return person.role === "administrator" && person.schoolCode === code; });
    var note = code
      ? "<p class='m-0 mt-1 text-sm text-[#6b7f93]'>The super admin sets the role. Every person is attached to this school through code <b>" + esc(code) + "</b>.</p>"
      : "<p class='m-0 mt-1 text-sm text-[#9f1239]'>Add a school code first. People are attached through that code.</p>";
    var warn = code && !hasAdmin ? "<p class='m-0 mt-2 text-sm font-semibold text-[#9f1239]'>An administrator must be attached to this school.</p>" : "";
    var form = code ? "<form class='mt-3 flex flex-wrap items-center gap-2' data-add-form='person' data-school='" + esc(school.id) + "'><input name='person' required class='h-9 min-w-[10rem] flex-1 rounded-lg border border-[#d7e2ec] px-3 text-sm' placeholder='Person name' aria-label='Person name'><select name='role' class='h-9 rounded-lg border border-[#d7e2ec] bg-white px-2 text-sm font-semibold' aria-label='Role'>" + roleOptions() + "</select><span class='inline-flex h-9 items-center rounded-lg bg-[#e8f8ee] px-3 text-xs font-extrabold tracking-wide text-[#0e6b34]'>" + esc(code) + "</span><button class='h-9 rounded-lg bg-[#159447] px-3 text-xs font-bold text-white' type='submit'>Attach person</button></form>" : "";
    return "<section class='mt-6 border-t border-[#edf2f7] pt-4'><h3 class='m-0 text-base font-extrabold'>People</h3>" + note + warn + (rows ? "<ul class='m-0 mt-2 list-none p-0 text-sm'>" + rows + "</ul>" : "<p class='m-0 mt-2 text-sm text-[#6b7f93]'>No one is attached yet.</p>") + form + "</section>";
  }

  function removeButton(kind, extra) {
    return "<button class='rounded-lg border border-[#f3c1cb] px-2 py-1 text-[11px] font-bold text-[#e11d48]' type='button' data-remove-kind='" + kind + "'" + extra + ">Remove</button>";
  }

  function topicBlock(course, extra) {
    var topics = (course.topics || []).map(function (topic) {
      var topicExtra = extra + " data-course='" + esc(course.id) + "' data-topic='" + esc(topic.id) + "'";
      return "<li class='border-t border-[#eef2f6] py-1.5'><div class='flex items-center justify-between gap-2'><span>" + titled(topic) + "</span>" + removeButton("topic", topicExtra) + "</div>" + (topic.code ? "" : codeEditor("topic", topicExtra)) + (topic.image ? "" : imageEditor("topic", topicExtra)) + "</li>";
    }).join("");
    return "<div class='mt-2 rounded-xl bg-[#f8fafc] p-3'><p class='m-0 text-xs font-extrabold uppercase tracking-wide text-[#6b7f93]'>Topics</p>" + (topics ? "<ul class='m-0 mt-1 list-none p-0 text-sm'>" + topics + "</ul>" : "<p class='m-0 mt-1 text-xs text-[#6b7f93]'>No topics yet.</p>") + field("topic", extra + " data-course='" + esc(course.id) + "'", "Code, for example MTH/01", "Title, for example Fractions", "Add topic") + "</div>";
  }

  function courseBlock(course, kind, extra) {
    var heading = kind === "subject" ? "Subject" : "Course";
    var courseExtra = extra + " data-course='" + esc(course.id) + "'";
    return "<article class='rounded-xl border border-[#e6eef5] p-3'><div class='flex items-start justify-between gap-2'><div><p class='m-0 text-[11px] font-extrabold uppercase tracking-wide text-[#159447]'>" + heading + "</p><h4 class='m-0 text-sm font-extrabold'>" + titled(course) + "</h4>" + (course.code ? "" : codeEditor(kind, courseExtra)) + (course.image ? "" : imageEditor(kind, courseExtra)) + "</div>" + removeButton(kind, courseExtra) + "</div>" + topicBlock(course, extra) + "</article>";
  }

  function schoolTree(school) {
    var schoolAttr = " data-school='" + esc(school.id) + "'";
    if (schoolLevel(school.kind)) {
      var subjects = (school.courses || []).map(function (course) {
        return courseBlock(course, "subject", schoolAttr);
      }).join("");
      return "<h3 class='m-0 text-base font-extrabold'>Subjects</h3><p class='m-0 mt-1 text-sm text-[#6b7f93]'>In a primary or secondary school, a course is a subject. Give the subject a code, a title, and an image. Then give each topic a code, a title, and an image.</p>" + field("subject", schoolAttr, "Code, for example MTH", "Title, for example Mathematics", "Add subject") + "<div class='mt-3 grid gap-3'>" + (subjects || "<p class='m-0 text-sm text-[#6b7f93]'>No subjects yet.</p>") + "</div>";
    }
    var faculties = (school.faculties || []).map(function (faculty) {
      var facultyAttr = schoolAttr + " data-faculty='" + esc(faculty.id) + "'";
      var programmes = (faculty.programmes || []).map(function (programme) {
        var programmeAttr = facultyAttr + " data-programme='" + esc(programme.id) + "'";
        var departments = (programme.departments || []).map(function (department) {
          var departmentAttr = programmeAttr + " data-department='" + esc(department.id) + "'";
          var courses = (department.courses || []).map(function (course) {
            return courseBlock(course, "course", departmentAttr);
          }).join("");
          return "<article class='rounded-xl border border-[#e6eef5] p-3'><div class='flex items-start justify-between gap-2'><div><p class='m-0 text-[11px] font-extrabold uppercase tracking-wide text-[#6d28d9]'>Department</p><h4 class='m-0 text-sm font-extrabold'>" + titled(department) + "</h4>" + (department.code ? "" : codeEditor("department", departmentAttr)) + (department.image ? "" : imageEditor("department", departmentAttr)) + "</div>" + removeButton("department", departmentAttr) + "</div><div class='mt-3 grid gap-3'>" + (courses || "<p class='m-0 text-sm text-[#6b7f93]'>No courses yet.</p>") + "</div>" + field("course", departmentAttr, "Code, for example CSC201", "Title, for example Data Structures", "Add course") + "</article>";
        }).join("");
        return "<article class='rounded-xl bg-[#f8fafc] p-3'><div class='flex items-start justify-between gap-2'><div><p class='m-0 text-[11px] font-extrabold uppercase tracking-wide text-[#1d4ed8]'>Programme</p><h4 class='m-0 text-sm font-extrabold'>" + titled(programme) + "</h4>" + (programme.code ? "" : codeEditor("programme", programmeAttr)) + (programme.image ? "" : imageEditor("programme", programmeAttr)) + "</div>" + removeButton("programme", programmeAttr) + "</div>" + field("department", programmeAttr, "Code, for example CSC", "Title, for example Computer Science", "Add department") + "<div class='mt-3 grid gap-3'>" + departments + "</div></article>";
      }).join("");
      return "<article class='rounded-2xl border border-[#e6eef5] p-3'><div class='flex items-start justify-between gap-2'><div><p class='m-0 text-[11px] font-extrabold uppercase tracking-wide text-[#0e6b34]'>Faculty</p><h3 class='m-0 text-base font-extrabold'>" + titled(faculty) + "</h3>" + (faculty.code ? "" : codeEditor("faculty", facultyAttr)) + (faculty.image ? "" : imageEditor("faculty", facultyAttr)) + "</div>" + removeButton("faculty", facultyAttr) + "</div>" + field("programme", facultyAttr, "Code, for example BSC", "Title, for example B.Sc. Computer Science", "Add programme") + "<div class='mt-3 grid gap-3'>" + programmes + "</div></article>";
    }).join("");
    return "<h3 class='m-0 text-base font-extrabold'>Faculties</h3><p class='m-0 mt-1 text-sm text-[#6b7f93]'>Give each faculty, programme, department, course, and topic a code, a title, and an image.</p>" + field("faculty", schoolAttr, "Code, for example SCI", "Title, for example Faculty of Science", "Add faculty") + "<div class='mt-3 grid gap-3'>" + (faculties || "<p class='m-0 text-sm text-[#6b7f93]'>No faculties yet.</p>") + "</div>";
  }

  function render(root) {
    var data = load();
    var cards = data.schools.map(function (school) {
      var on = school.id === selected;
      var count = schoolLevel(school.kind) ? (school.courses || []).length : (school.faculties || []).length;
      var countLabel = schoolLevel(school.kind) ? (count === 1 ? " subject" : " subjects") : (count === 1 ? " faculty" : " faculties");
      var thumb = school.image ? "<img src=\"" + esc(school.image) + "\" alt='' class='mb-1 h-10 w-10 rounded-lg object-cover'>" : "";
      var adminLine = (school.people || []).some(function (person) { return person.role === "administrator" && person.schoolCode === school.code; })
        ? "<span class='mt-0.5 block text-xs font-bold text-[#0e6b34]'>Administrator · " + esc(school.code || "") + "</span>"
        : "<span class='mt-0.5 block text-xs font-bold text-[#9f1239]'>No administrator</span>";
      return "<button class='block w-full rounded-xl border px-3 py-2 text-left " + (on ? "border-[#159447] bg-[#f3faf6]" : "border-[#e6eef5] bg-white") + "' type='button' data-open-school='" + esc(school.id) + "'>" + thumb + "<span class='block text-[11px] font-extrabold uppercase tracking-wide text-[#159447]'>" + esc(kindLabel(school.kind)) + (school.code ? " · " + esc(school.code) : "") + "</span><span class='mt-0.5 block font-extrabold'>" + esc(school.name) + "</span>" + adminLine + "<span class='mt-0.5 block text-xs text-[#6b7f93]'>" + count + countLabel + "</span></button>";
    }).join("");
    var open = findById(data.schools, selected);
    var tree = open ? "<div class='flex flex-wrap items-start justify-between gap-2'><div><p class='m-0 text-[11px] font-extrabold uppercase tracking-wide text-[#159447]'>" + esc(kindLabel(open.kind)) + "</p><h2 class='m-0 text-xl font-extrabold'>" + titled(open) + "</h2>" + (open.code ? "" : codeEditor("school", " data-school='" + esc(open.id) + "'")) + (open.image ? "" : imageEditor("school", " data-school='" + esc(open.id) + "'")) + "</div>" + removeButton("school", " data-school='" + esc(open.id) + "'") + "</div>" + peopleBlock(open) + "<div class='mt-4'>" + schoolTree(open) + "</div>" : "<h2 class='m-0 text-lg font-extrabold'>Choose a school</h2><p class='m-0 mt-1 text-sm text-[#6b7f93]'>Open a school to attach an administrator, teachers, students, and other people through its code. The super admin sets each role.</p>";
    root.innerHTML = "<div class='grid gap-4 lg:grid-cols-[280px_1fr]'><section class='rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm'><h2 class='m-0 text-base font-extrabold'>Add a school</h2><form id='instSchoolForm' class='mt-3 grid gap-2' data-add-form='school'><label class='text-xs font-bold text-[#6b7f93]'>Type<select name='kind' class='mt-1 h-10 w-full rounded-xl border border-[#d7e2ec] bg-white px-2 text-sm font-semibold text-[#17324d]'><option value='primary'>Primary school</option><option value='secondary'>Secondary school</option><option value='university'>University</option><option value='college'>College</option></select></label><label class='text-xs font-bold text-[#6b7f93]'>Code<input name='code' required class='mt-1 h-10 w-full rounded-xl border border-[#d7e2ec] px-3 text-sm font-bold text-[#17324d]' placeholder='School code, for example SOS' aria-label='Code'></label><label class='text-xs font-bold text-[#6b7f93]'>Title<input name='title' required class='mt-1 h-10 w-full rounded-xl border border-[#d7e2ec] px-3 text-sm font-semibold text-[#17324d]' placeholder='School name' aria-label='Title'></label><label class='text-xs font-bold text-[#6b7f93]'>Administrator<input name='admin' required class='mt-1 h-10 w-full rounded-xl border border-[#d7e2ec] px-3 text-sm font-semibold text-[#17324d]' placeholder='Administrator name' aria-label='Administrator'></label><p class='m-0 text-xs text-[#6b7f93]'>The administrator is attached to this school through its code.</p><label class='text-xs font-bold text-[#6b7f93]'>Image<input name='image' required type='file' accept='image/*' class='mt-1 block w-full text-sm' aria-label='Image'></label><button class='h-10 rounded-xl bg-[#159447] text-sm font-bold text-white' type='submit'>Add school</button></form><div class='mt-4 grid gap-2'>" + (cards || "<p class='m-0 text-sm text-[#6b7f93]'>No school has been added yet.</p>") + "</div></section><section class='rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm'>" + tree + "</section></div>";
  }

  function mount(root) {
    if (!root) return;
    if (document.body.getAttribute("data-super") !== "1") {
      root.innerHTML = "<p class='m-0 text-sm text-[#6b7f93]'>Only the super admin can add schools.</p>";
      return;
    }
    render(root);
    if (root.getAttribute("data-bound") === "1") return;
    root.setAttribute("data-bound", "1");
    root.addEventListener("submit", function (event) {
      var form = event.target;
      if (!form || !form.getAttribute || !form.getAttribute("data-add-form")) return;
      event.preventDefault();
      var kind = form.getAttribute("data-add-form");
      var pair = pairOf(form);
      if (kind === "set-code") {
        if (!pair.code) return;
        addItem(kind, form, pair);
        render(root);
        return;
      }
      if (kind === "person") {
        addItem(kind, form, pair);
        render(root);
        return;
      }
      var file = form.image && form.image.files ? form.image.files[0] : null;
      if (!file) return;
      readImage(file, function (image) {
        if (!image) return;
        pair.image = image;
        if (kind !== "set-image" && (!pair.code || !pair.title)) return;
        addItem(kind, form, pair);
        render(root);
      });
    });
    root.addEventListener("click", function (event) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      var open = el && el.closest ? el.closest("[data-open-school]") : null;
      if (open) {
        selected = open.getAttribute("data-open-school");
        render(root);
        return;
      }
      var remove = el && el.closest ? el.closest("[data-remove-kind]") : null;
      if (!remove) return;
      removeItem(remove);
      render(root);
    });
    bound = true;
  }

  var userDraft = {name: "", role: "teacher", code: "", error: "", editId: ""};

  function isSuper() {
    return document.body.getAttribute("data-super") === "1";
  }

  function canManageUsers() {
    var role = document.body.getAttribute("data-role");
    if (role === "student" || role === "teacher" || role === "paper") return false;
    return isSuper() || role === "administrator" || role === "superadmin";
  }

  function knownRole(id) {
    for (var i = 0; i < ROLES.length; i++) if (ROLES[i].id === id) return true;
    return false;
  }

  function schoolByCode(data, code) {
    var want = norm(code);
    if (!want) return null;
    var schools = (data && data.schools) || [];
    for (var i = 0; i < schools.length; i++) {
      if (norm(schools[i].code) === want) return schools[i];
    }
    return null;
  }

  function findPerson(data, id) {
    var schools = (data && data.schools) || [];
    for (var i = 0; i < schools.length; i++) {
      var people = schools[i].people || [];
      for (var j = 0; j < people.length; j++) {
        if (people[j].id === id) return {school: schools[i], person: people[j]};
      }
    }
    return null;
  }

  function schoolsForUsers(data) {
    if (isSuper()) return (data.schools || []).filter(function (school) { return school.code; });
    var mine = registeredSchool(data);
    if (mine && mine.code) return [mine];
    var typed = schoolByCode(data, userDraft.code);
    return typed ? [typed] : [];
  }

  function roleOptionsFor(selected, allowSuper) {
    return ROLES.filter(function (role) {
      return allowSuper || role.id !== "superadmin";
    }).map(function (role) {
      var on = role.id === selected ? " selected" : "";
      return "<option value='" + role.id + "'" + on + ">" + esc(role.label) + "</option>";
    }).join("");
  }

  function userCodeField(schools, selectedCode, locked) {
    if (locked && schools.length) {
      var only = schools[0];
      return "<label class='text-xs font-bold text-[#6b7f93]'>School code<input name='schoolCode' required readonly value='" + esc(only.code) + "' class='mt-1 h-10 w-full rounded-xl border border-[#d7e2ec] bg-[#f7f9fc] px-3 text-sm font-extrabold tracking-wide' aria-label='School code'></label><p class='m-0 text-xs text-[#6b7f93]'>" + esc(only.name) + "</p>";
    }
    if (isSuper() && schools.length) {
      var options = schools.map(function (school) {
        var on = school.code === selectedCode ? " selected" : "";
        return "<option value='" + esc(school.code) + "'" + on + ">" + esc(school.code) + " · " + esc(school.name) + "</option>";
      }).join("");
      return "<label class='text-xs font-bold text-[#6b7f93]'>School code<select name='schoolCode' class='mt-1 h-10 w-full rounded-xl border border-[#d7e2ec] bg-white px-2 text-sm font-bold' aria-label='School code'>" + options + "</select></label>";
    }
    return "<label class='text-xs font-bold text-[#6b7f93]'>School code<input name='schoolCode' required value='" + esc(selectedCode || "") + "' class='mt-1 h-10 w-full rounded-xl border border-[#d7e2ec] px-3 text-sm font-extrabold tracking-wide' placeholder='School code' aria-label='School code'></label>";
  }

  function saveUser(form) {
    var personName = form.person ? trim(form.person.value) : "";
    var role = form.role ? form.role.value : "";
    var code = form.schoolCode ? trim(form.schoolCode.value) : "";
    userDraft.name = personName;
    userDraft.role = role || "teacher";
    userDraft.code = code;
    if (!personName) return "Enter the user's name.";
    if (!knownRole(role) || (!isSuper() && role === "superadmin")) return "Choose a role for this user.";
    var data = load();
    var mine = isSuper() ? null : registeredSchool(data);
    if (mine && mine.code && norm(mine.code) !== norm(code)) return "You can only attach users to your school code " + mine.code + ".";
    var school = schoolByCode(data, code);
    if (!school) return "No school uses that code yet.";
    if (userDraft.editId) {
      var found = findPerson(data, userDraft.editId);
      if (!found) return "That user is no longer on a school.";
      if (mine && norm(found.person.schoolCode || found.school.code) !== norm(mine.code)) return "You can only edit users on your school code.";
      found.person.name = personName;
      found.person.schoolCode = school.code;
      if (found.school.id !== school.id) {
        drop(found.school.people, found.person.id);
        school.people = school.people || [];
        school.people.push(found.person);
      }
    } else {
      school.people = school.people || [];
      school.people.push(personRecord(personName, role, school.code));
    }
    userDraft.name = "";
    userDraft.role = "teacher";
    userDraft.code = school.code;
    userDraft.editId = "";
    userDraft.error = "";
    save(data);
    return "";
  }

  function userListMarkup(schools) {
    var rows = "";
    schools.forEach(function (school) {
      (school.people || []).forEach(function (person) {
        var schoolName = isSuper() ? "<span class='mt-0.5 block text-xs text-[#6b7f93]'>" + esc(school.name) + "</span>" : "";
        rows += "<li class='flex items-center justify-between gap-3 border-t border-[#eef2f6] py-3'><span class='min-w-0'><span class='font-extrabold'>" + esc(person.name) + "</span><span class='ml-2 text-[11px] font-extrabold uppercase tracking-wide text-[#6b7f93]'>" + esc(roleLabel(person.role)) + "</span><span class='ml-2 inline-flex rounded-md bg-[#e8f8ee] px-1.5 py-0.5 text-[11px] font-extrabold tracking-wide text-[#0e6b34]'>" + esc(person.schoolCode || school.code || "") + "</span>" + schoolName + "</span><button class='h-8 shrink-0 rounded-lg border border-[#d7e2ec] px-3 text-xs font-bold text-[#17324d]' type='button' data-edit-user='" + esc(person.id) + "'>Edit</button></li>";
      });
    });
    var listNote = schools.length
      ? "<p class='m-0 text-sm text-[#6b7f93]'>" + (isSuper() ? "Every user, with the school code they are attached to." : "Users attached to " + esc(schools[0].name) + " · " + esc(schools[0].code) + ".") + "</p>"
      : "<p class='m-0 text-sm text-[#6b7f93]'>Enter a school code to see the users attached to it.</p>";
    return listNote + (rows ? "<ul class='m-0 mt-2 list-none p-0 text-sm'>" + rows + "</ul>" : "<p class='m-0 mt-3 text-sm text-[#6b7f93]'>No users are attached yet.</p>");
  }

  function renderUsers(root) {
    var data = load();
    var schools = schoolsForUsers(data);
    var mine = isSuper() ? null : registeredSchool(data);
    var locked = !!(mine && mine.code);
    var editing = userDraft.editId ? findPerson(data, userDraft.editId) : null;
    var selectedCode = userDraft.code || (locked ? mine.code : (schools[0] ? schools[0].code : ""));
    var roleField = editing
      ? "<div><p class='m-0 text-xs font-bold text-[#6b7f93]'>Role</p><p class='m-0 mt-1 text-sm font-extrabold'>" + esc(roleLabel(editing.person.role)) + "</p><p class='m-0 mt-1 text-xs text-[#6b7f93]'>This role stays fixed. The user cannot switch to another role.</p><input type='hidden' name='role' value='" + esc(editing.person.role) + "'></div>"
      : "<label class='text-xs font-bold text-[#6b7f93]'>Role<select name='role' class='mt-1 h-10 w-full rounded-xl border border-[#d7e2ec] bg-white px-2 text-sm font-semibold' aria-label='Role'>" + roleOptionsFor(userDraft.role, isSuper()) + "</select></label>";
    var heading = editing ? "Edit user" : "Create a user";
    var submit = editing ? "Save user" : "Create user";
    var cancel = editing ? "<button class='h-10 rounded-xl border border-[#d7e2ec] px-4 text-sm font-bold text-[#17324d]' type='button' data-user-cancel='1'>Cancel</button>" : "";
    var error = userDraft.error ? "<p class='m-0 text-sm font-semibold text-[#9f1239]'>" + esc(userDraft.error) + "</p>" : "";
    var note = isSuper()
      ? "Choose the school code this user belongs to. You can see every school."
      : (locked
        ? "Users you create are attached to your school through code <b>" + esc(mine.code) + "</b>."
        : "Enter the school code for the school you administer. You will only see users on that code.");
    root.innerHTML = "<div class='grid gap-4 lg:grid-cols-[320px_1fr]'><section class='rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm'><h2 class='m-0 text-base font-extrabold'>" + heading + "</h2><p class='m-0 mt-1 text-sm text-[#6b7f93]'>" + note + "</p><form class='mt-3 grid gap-2' data-user-form='1'><label class='text-xs font-bold text-[#6b7f93]'>Name<input name='person' required value='" + esc(userDraft.name) + "' class='mt-1 h-10 w-full rounded-xl border border-[#d7e2ec] px-3 text-sm font-semibold' placeholder='Full name' aria-label='Name'></label>" + roleField + userCodeField(isSuper() ? schools : (locked ? [mine] : []), selectedCode, locked) + error + "<div class='mt-1 flex flex-wrap gap-2'><button class='h-10 rounded-xl bg-[#159447] px-4 text-sm font-bold text-white' type='submit'>" + submit + "</button>" + cancel + "</div></form></section><section class='rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm'><h2 class='m-0 text-base font-extrabold'>School users</h2><div data-user-list='1'>" + userListMarkup(schools) + "</div></section></div>";
  }

  function mountUsers(root) {
    if (!root) return;
    if (!canManageUsers()) {
      root.innerHTML = "<p class='m-0 text-sm text-[#6b7f93]'>Only an administrator can create and edit users.</p>";
      return;
    }
    var data = load();
    var mine = isSuper() ? null : registeredSchool(data);
    if (mine && mine.code && !userDraft.editId && !userDraft.code) userDraft.code = mine.code;
    renderUsers(root);
    if (root.getAttribute("data-users-bound") === "1") return;
    root.setAttribute("data-users-bound", "1");
    root.addEventListener("input", function (event) {
      var input = event.target;
      if (!input || input.name !== "schoolCode" || isSuper()) return;
      var mineNow = registeredSchool(load());
      if (mineNow && mineNow.code) return;
      var form = input.form;
      userDraft.code = trim(input.value);
      if (form && form.person) userDraft.name = form.person.value;
      if (form && form.role) userDraft.role = form.role.value;
      var list = root.querySelector("[data-user-list]");
      if (list) list.innerHTML = userListMarkup(schoolsForUsers(load()));
    });
    root.addEventListener("submit", function (event) {
      var form = event.target;
      if (!form || !form.getAttribute || form.getAttribute("data-user-form") !== "1") return;
      event.preventDefault();
      userDraft.error = saveUser(form);
      renderUsers(root);
    });
    root.addEventListener("click", function (event) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      var edit = el && el.closest ? el.closest("[data-edit-user]") : null;
      if (edit) {
        var found = findPerson(load(), edit.getAttribute("data-edit-user"));
        if (!found) return;
        userDraft.editId = found.person.id;
        userDraft.name = found.person.name;
        userDraft.role = found.person.role;
        userDraft.code = found.person.schoolCode || found.school.code || "";
        userDraft.error = "";
        renderUsers(root);
        return;
      }
      var cancel = el && el.closest ? el.closest("[data-user-cancel]") : null;
      if (!cancel) return;
      userDraft.editId = "";
      userDraft.name = "";
      userDraft.role = "teacher";
      userDraft.error = "";
      renderUsers(root);
    });
  }

  function schoolsHref() {
    var path = location.pathname || "";
    if (path.indexOf("admindash.jsp") !== -1) return "#schools";
    return path.replace(/[^/]*$/, "admindash.jsp") + "#schools";
  }

  function norm(value) {
    return trim(value).toLowerCase();
  }

  function registeredSchool(data) {
    var body = document.body;
    if (!body || body.getAttribute("data-super") === "1") return null;
    var name = norm(body.getAttribute("data-full"));
    var user = norm(body.getAttribute("data-user"));
    var role = norm(body.getAttribute("data-role"));
    var loose = null;
    var schools = (data && data.schools) || [];
    for (var i = 0; i < schools.length; i++) {
      var people = schools[i].people || [];
      for (var j = 0; j < people.length; j++) {
        var personName = norm(people[j].name);
        if (!personName || (personName !== name && personName !== user)) continue;
        if (role && people[j].role === role) return schools[i];
        if (!loose) loose = schools[i];
      }
    }
    return loose;
  }

  function menuItem(name, kind, code) {
    var sub = kind || "";
    if (code) sub = sub ? sub + " · " + code : code;
    return "<button class='block w-full rounded-lg px-3 py-2 text-left font-semibold hover:bg-white/10' type='button' data-school=\"" + esc(name) + "\">" + esc(name) + (sub ? "<span class='mt-0.5 block text-[11px] font-medium text-white/70'>" + esc(sub) + "</span>" : "") + "</button>";
  }

  function fillMenu() {
    var menu = document.getElementById("schoolMenu");
    if (!menu) return;
    var label = document.getElementById("schoolLabel");
    var data = load();
    var superUser = document.body.getAttribute("data-super") === "1";
    var html = "";
    if (superUser) {
      var current = label ? trim(label.textContent) : "";
      var seen = {};
      if (current) {
        seen[current] = true;
        html += menuItem(current, "", "");
      }
      data.schools.forEach(function (school) {
        if (!school.name || seen[school.name]) return;
        seen[school.name] = true;
        html += menuItem(school.name, kindLabel(school.kind), school.code);
      });
      html += "<a class='mt-1 block rounded-lg px-3 py-2 text-left text-xs font-bold text-[#b7f7cf] hover:bg-white/10' href='" + schoolsHref() + "'>Add a school</a>";
    } else {
      var mine = registeredSchool(data);
      if (mine && mine.name) {
        html = menuItem(mine.name, kindLabel(mine.kind), mine.code);
        if (label) label.textContent = mine.name;
        var hello = document.getElementById("helloLead");
        if (hello) hello.textContent = "Here's what's happening at " + mine.name + " today.";
      } else if (label && trim(label.textContent)) {
        html = menuItem(trim(label.textContent), "", "");
      }
    }
    if (html) menu.innerHTML = html;
    if (menu.getAttribute("data-inst") === "1") return;
    menu.setAttribute("data-inst", "1");
    menu.addEventListener("click", function (event) {
      var el = event.target;
      if (el && el.nodeType !== 1) el = el.parentElement;
      var button = el && el.closest ? el.closest("[data-school]") : null;
      if (!button || !label) return;
      if (document.body.getAttribute("data-super") !== "1") {
        var only = registeredSchool(load());
        if (only && button.getAttribute("data-school") !== only.name) return;
      }
      label.textContent = button.getAttribute("data-school");
    });
  }

  global.oesInstitutions = {key: KEY, load: load, mount: mount, mountUsers: mountUsers, fillMenu: fillMenu};
})(window);
