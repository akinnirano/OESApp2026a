(function (global) {
  function esc(value) {
    return String(value == null ? "" : value).replace(/[&<>"]/g, function (ch) {
      return {"&": "&amp;", "<": "&lt;", ">": "&gt;", "\"": "&quot;"}[ch];
    });
  }
  function payload(code, name, kind) {
    return "OES|USER|" + code + "|" + name + "|" + kind;
  }
  function svg(text, px) {
    if (typeof qrcode !== "function") return "";
    var qr = qrcode(0, "M");
    qr.addData(String(text));
    qr.make();
    var count = qr.getModuleCount();
    var quiet = 2;
    var size = count + quiet * 2;
    var rects = "";
    for (var row = 0; row < count; row++) {
      for (var col = 0; col < count; col++) {
        if (qr.isDark(row, col)) rects += "<rect x='" + (col + quiet) + "' y='" + (row + quiet) + "' width='1' height='1'/>";
      }
    }
    var box = px || 96;
    return "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 " + size + " " + size + "' width='" + box + "' height='" + box + "' shape-rendering='crispEdges' role='img' aria-label='QR code'><rect width='" + size + "' height='" + size + "' fill='#ffffff'/><g fill='#17324d'>" + rects + "</g></svg>";
  }
  function cards(codes) {
    if (!codes || !codes.length) return "<p style='margin:8px 0 0;color:#6b7f93'>No user code has been created for this report yet.</p>";
    return "<div style='display:grid;grid-template-columns:repeat(auto-fill,minmax(240px,1fr));gap:12px;margin-top:12px'>" + codes.map(function (item) {
      return "<div style='display:flex;align-items:center;gap:12px;border:1px solid #e6eef5;border-radius:12px;padding:12px;background:#fff'><div>" + svg(item.payload, 88) + "</div><div style='min-width:0'><b style='display:block;word-break:break-word'>" + esc(item.name) + "</b><span style='display:block;font-weight:700;color:#159447'>" + esc(item.code) + "</span><span style='display:block;font-size:12px;color:#6b7f93'>" + esc(item.kind) + "</span></div></div>";
    }).join("") + "</div>";
  }
  function file(title, lines, codes) {
    var summary = (lines || []).map(function (line) { return "<p>" + esc(line) + "</p>"; }).join("");
    var blocks = (codes || []).map(function (item) {
      return "<div style='display:flex;align-items:center;gap:16px;border:1px solid #e6eef5;border-radius:12px;padding:12px;margin-top:12px'>" + svg(item.payload, 140) + "<div><b>" + esc(item.name) + "</b><div>" + esc(item.code) + "</div><div>" + esc(item.kind) + "</div></div></div>";
    }).join("");
    return "<!DOCTYPE html><html><head><meta charset='utf-8'><title>" + esc(title) + "</title></head><body style='font-family:sans-serif;color:#17324d'><h1>" + esc(title) + "</h1>" + summary + "<h2>User codes</h2>" + (blocks || "<p>No user code has been created for this report yet.</p>") + "</body></html>";
  }
  function download(filename, html) {
    var link = document.createElement("a");
    link.href = URL.createObjectURL(new Blob([html], {type: "text/html"}));
    link.download = filename;
    link.click();
  }
  function remember(list, code, name, kind, text) {
    var item = {code: code, name: name, kind: kind, payload: text || payload(code, name, kind)};
    for (var i = list.length - 1; i >= 0; i--) if (list[i].code === code) list.splice(i, 1);
    list.unshift(item);
    return item;
  }
  global.oesUserCode = {esc: esc, payload: payload, svg: svg, cards: cards, file: file, download: download, remember: remember};
})(window);
