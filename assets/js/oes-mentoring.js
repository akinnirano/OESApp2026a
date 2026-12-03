(function (global) {
  var PUBLISHED = {
    "david okafor": [
      {subject: "Mathematics", score: 78},
      {subject: "English", score: 86},
      {subject: "Basic Science", score: 84},
      {subject: "Civic Education", score: 88}
    ]
  };
  var COLORS = ["#159447", "#2563eb", "#d97706", "#7c3aed", "#0f766e", "#e11d48"];

  function read(key) {
    try {
      var parsed = JSON.parse(localStorage.getItem(key) || "null");
      return parsed || null;
    } catch (ignore) {
      return null;
    }
  }
  function esc(value) {
    return String(value == null ? "" : value).replace(/[&<>"']/g, function (ch) {
      return {"&": "&amp;", "<": "&lt;", ">": "&gt;", "\"": "&quot;", "'": "&#39;"}[ch];
    });
  }
  function scope(value) {
    var text = String(value || "").trim().toLowerCase().replace(/\s+/g, " ");
    var parts = text.match(/^([a-z]+)\s*(\d+)\s*([a-z])?$/);
    if (!parts) return {key: text, level: text};
    return {key: parts[1] + " " + parts[2] + (parts[3] || ""), level: parts[1] + " " + parts[2]};
  }
  function sameClass(studentClass, otherClass) {
    var student = scope(studentClass);
    var other = scope(otherClass);
    if (!student.key || !other.key) return false;
    return student.key === other.key || student.level === other.level;
  }
  function letter(score) {
    if (score >= 80) return "A";
    if (score >= 70) return "B";
    if (score >= 60) return "C";
    if (score >= 50) return "D";
    return "F";
  }
  function targetFor(score, classAverage) {
    var peer = classAverage ? Math.round(classAverage) : 0;
    var recommended = Math.max(75, peer);
    if (recommended > 95) recommended = 95;
    if (score >= recommended) return score;
    return recommended;
  }
  function actionFor(subject, gap, touches) {
    if (gap <= 0) return "Keep practising " + subject + " once a week so this grade holds.";
    var line = gap >= 15
      ? "Revise the last " + subject + " lessons and retake a practice paper."
      : gap >= 8
        ? "Give " + subject + " extra time this week and finish the unfinished practice."
        : "A short revision in " + subject + " can close the " + gap + " point gap.";
    if (touches < 2) line += " Open the lessons for this subject more often.";
    return line;
  }

  function advise(studentName, className) {
    var name = String(studentName || "").trim();
    var key = name.toLowerCase();
    var book = read("oes-results-v1");
    var rows = book && book.length ? book : [];
    var academics = read("oes-academics-v1") || {};
    var got = {};
    rows.forEach(function (row) {
      if (String(row.student || "").trim().toLowerCase() !== key) return;
      if (className && row.cls && !sameClass(className, row.cls)) return;
      var subject = String(row.subject || "").trim();
      if (!subject) return;
      if (!got[subject]) got[subject] = {sum: 0, count: 0};
      got[subject].sum += Number(row.score) || 0;
      got[subject].count += 1;
    });
    (PUBLISHED[key] || []).forEach(function (row) {
      if (got[row.subject]) return;
      got[row.subject] = {sum: row.score, count: 1};
    });
    (academics.tests || []).forEach(function (test) {
      var subject = String(test.subject || "").trim();
      if (!subject || got[subject]) return;
      (test.attempts || []).forEach(function (attempt) {
        if (String(attempt.student || "").trim().toLowerCase() !== key) return;
        if (!got[subject]) got[subject] = {sum: 0, count: 0};
        got[subject].sum += Number(attempt.score) || 0;
        got[subject].count += 1;
      });
    });
    var peers = {};
    rows.forEach(function (row) {
      if (className && row.cls && !sameClass(className, row.cls)) return;
      var subject = String(row.subject || "").trim();
      if (!subject) return;
      if (!peers[subject]) peers[subject] = {sum: 0, count: 0};
      peers[subject].sum += Number(row.score) || 0;
      peers[subject].count += 1;
    });
    var touches = {};
    (academics.attendance || []).forEach(function (item) {
      if (String(item.student || "").trim().toLowerCase() !== key) return;
      if (item.kind && item.kind !== "performance") return;
      var note = String(item.note || item.action || "").toLowerCase();
      Object.keys(got).forEach(function (subject) {
        if (note.indexOf(subject.toLowerCase()) >= 0) touches[subject] = (touches[subject] || 0) + 1;
      });
    });
    var subjects = Object.keys(got).map(function (subject) {
      var score = Math.round(got[subject].sum / got[subject].count);
      var peer = peers[subject] && peers[subject].count ? peers[subject].sum / peers[subject].count : 0;
      var recommended = targetFor(score, peer);
      var gap = Math.max(0, recommended - score);
      return {
        subject: subject,
        score: score,
        grade: letter(score),
        recommended: recommended,
        recommendedGrade: letter(recommended),
        gap: gap,
        touches: touches[subject] || 0,
        action: actionFor(subject, gap, touches[subject] || 0)
      };
    }).sort(function (a, b) { return b.gap - a.gap || (a.subject < b.subject ? -1 : 1); });
    var focus = subjects.filter(function (item) { return item.gap > 0; })[0] || null;
    return {student: name, subjects: subjects, focus: focus};
  }

  function lead(studentName, className) {
    var report = advise(studentName, className);
    if (!report.subjects.length) return "Recommendations appear after results are recorded for this student.";
    if (!report.focus) return "Every subject is at the recommended grade. Keep the same practice.";
    return "Focus more on " + report.focus.subject + ". The recommended grade is " + report.focus.recommendedGrade + " (" + report.focus.recommended + "%) and the score is " + report.focus.grade + " (" + report.focus.score + "%).";
  }

  function barChart(subjects) {
    var width = Math.max(320, subjects.length * 108);
    var height = 230;
    var left = 36;
    var bottom = 196;
    var top = 16;
    var plot = bottom - top;
    function y(value) { return bottom - (Math.max(0, Math.min(100, value)) / 100) * plot; }
    var grid = [0, 25, 50, 75, 100].map(function (mark) {
      var line = y(mark);
      return "<line x1='" + left + "' y1='" + line + "' x2='" + (width - 8) + "' y2='" + line + "' stroke='#e6eef5'/><text x='0' y='" + (line + 4) + "' font-size='10' fill='#6b7f93'>" + mark + "</text>";
    }).join("");
    var groups = subjects.map(function (item, index) {
      var x = left + 18 + index * ((width - left - 24) / subjects.length);
      var w = 14;
      function bar(value, color, shift) {
        var start = y(value);
        return "<rect x='" + (x + shift) + "' y='" + start + "' width='" + w + "' height='" + Math.max(0, bottom - start) + "' rx='3' fill='" + color + "'><title>" + esc(item.subject) + " " + value + "</title></rect>";
      }
      return bar(item.recommended, "#159447", 0) + bar(item.score, "#2563eb", 18) + bar(item.gap, "#d97706", 36) + "<text x='" + (x + 24) + "' y='" + (bottom + 16) + "' text-anchor='middle' font-size='10' fill='#17324d'>" + esc(item.subject.split(" ")[0]) + "</text>";
    }).join("");
    return "<svg class='w-full' viewBox='0 0 " + width + " " + height + "' role='img' aria-label='Bar chart comparing the recommended grade, the score, and the points still to gain'>" + grid + groups + "</svg>";
  }

  function pieChart(subjects) {
    var slices = subjects.filter(function (item) { return item.gap > 0; }).map(function (item, index) {
      return {label: item.subject, value: item.gap, color: COLORS[index % COLORS.length]};
    });
    if (!slices.length) slices = [{label: "On track", value: 1, color: "#159447"}];
    var total = slices.reduce(function (sum, item) { return sum + item.value; }, 0);
    var angle = -Math.PI / 2;
    var paths = slices.map(function (item) {
      var sweep = (item.value / total) * Math.PI * 2;
      var start = angle;
      angle += sweep;
      if (sweep >= Math.PI * 2 - 0.001) return "<circle cx='90' cy='90' r='72' fill='" + item.color + "'><title>" + esc(item.label) + "</title></circle>";
      var x1 = 90 + 72 * Math.cos(start);
      var y1 = 90 + 72 * Math.sin(start);
      var x2 = 90 + 72 * Math.cos(angle);
      var y2 = 90 + 72 * Math.sin(angle);
      var large = sweep > Math.PI ? 1 : 0;
      return "<path fill='" + item.color + "' d='M90 90 L" + x1.toFixed(2) + " " + y1.toFixed(2) + " A72 72 0 " + large + " 1 " + x2.toFixed(2) + " " + y2.toFixed(2) + " Z'><title>" + esc(item.label) + " " + item.value + "</title></path>";
    }).join("");
    var legend = slices.map(function (item) {
      var share = Math.round(item.value / total * 100);
      return "<li class='flex items-center justify-between gap-3 text-sm'><span class='flex items-center gap-2'><span class='h-2.5 w-2.5 rounded-full' style='background:" + item.color + "'></span>" + esc(item.label) + "</span><b>" + share + "%</b></li>";
    }).join("");
    return "<div class='flex flex-wrap items-center gap-4'><svg class='h-44 w-44' viewBox='0 0 180 180' role='img' aria-label='Pie chart of the attention each subject needs'>" + paths + "</svg><ul class='m-0 min-w-[10rem] flex-1 list-none space-y-2 p-0'>" + legend + "</ul></div>";
  }

  function summary(studentName, className) {
    var report = advise(studentName, className);
    if (!report.subjects.length) return "Recommendations appear after results are recorded.";
    if (!report.focus) return "Every subject is at the recommended grade.";
    return report.focus.subject + " needs the most attention. Score " + report.focus.score + "%, recommended " + report.focus.recommended + "%.";
  }

  function render(root, studentName, className) {
    if (!root) return;
    var report = advise(studentName, className);
    if (!report.subjects.length) {
      root.innerHTML = "<article class='rounded-2xl border border-[#edf2f7] bg-white p-5 text-sm text-[#6b7f93] shadow-sm'>Recommendations appear after results are recorded for this student.</article>";
      return;
    }
    var cards = report.subjects.map(function (item) {
      var tone = item.gap > 0 ? "text-[#d97706]" : "text-[#159447]";
      return "<article class='rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm'><p class='m-0 text-xs font-bold uppercase text-[#6b7f93]'>" + esc(item.subject) + "</p><p class='m-0 mt-2 text-sm'>Score <b>" + item.grade + " · " + item.score + "%</b></p><p class='m-0 text-sm'>Recommended <b>" + item.recommendedGrade + " · " + item.recommended + "%</b></p><p class='m-0 text-sm " + tone + "'>" + (item.gap > 0 ? item.gap + " points still to gain" : "At the recommended grade") + "</p><p class='m-0 mt-2 text-sm text-[#17324d]'>" + esc(item.action) + "</p></article>";
    }).join("");
    root.innerHTML = "<div class='grid gap-4 lg:grid-cols-2'><article class='rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm'><h2 class='m-0 text-sm font-extrabold'>Recommended grade, score, and what is left</h2><p class='m-0 mt-1 text-xs text-[#6b7f93]'>Green is the recommended grade. Blue is the score. Amber is the points still to gain.</p><div class='mt-3 overflow-x-auto'>" + barChart(report.subjects) + "</div></article><article class='rounded-2xl border border-[#edf2f7] bg-white p-4 shadow-sm'><h2 class='m-0 text-sm font-extrabold'>Where to spend attention</h2><p class='m-0 mt-1 text-xs text-[#6b7f93]'>Each slice is the share of the points still to gain.</p><div class='mt-3'>" + pieChart(report.subjects) + "</div></article></div><div class='mt-4 grid gap-3 md:grid-cols-2'>" + cards + "</div>";
  }

  global.oesMentoring = {advise: advise, render: render, lead: lead, summary: summary};
})(window);
