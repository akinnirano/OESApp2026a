<%@ page contentType="text/html" pageEncoding="utf-8" %>
<% String oesCtx = request.getContextPath(); %>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Caveat:wght@600&family=Plus+Jakarta+Sans:wght@500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="<%= oesCtx %>/assets/css/oes-footer.css?v=20260412c">
<script src="https://cdn.tailwindcss.com"></script>
<script>
  tailwind.config = {
    theme: {
      extend: {
        fontFamily: {
          sans: ['"Plus Jakarta Sans"', "Segoe UI", "sans-serif"],
          scribble: ["Caveat", "cursive"]
        },
        colors: {
          oes: {
            green: "#159447",
            dark: "#0d7a38",
            ink: "#12263f",
            muted: "#5e7084"
          }
        },
        boxShadow: {
          card: "0 16px 40px rgba(16, 42, 67, 0.10)",
          lift: "0 18px 50px rgba(16, 42, 67, 0.12)"
        }
      }
    }
  };
</script>
