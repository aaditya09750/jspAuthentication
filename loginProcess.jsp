<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%!
    private String escapeHtml(String s) {
        if (s == null) return "";
        StringBuilder out = new StringBuilder(s.length());
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            switch (c) {
                case '&':  out.append("&amp;");  break;
                case '<':  out.append("&lt;");   break;
                case '>':  out.append("&gt;");   break;
                case '"':  out.append("&quot;"); break;
                case '\'': out.append("&#39;");  break;
                default:   out.append(c);
            }
        }
        return out.toString();
    }
%>
<%
    String user = request.getParameter("username");
    String pass = request.getParameter("password");
    boolean success = "admin".equals(user) && "1234".equals(pass);
    String safeUser = escapeHtml(user);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="theme-color" content="#4f46e5">
    <title><%= success ? "Login Successful" : "Login Failed" %> — Your App</title>

    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        sans: ['Inter', 'ui-sans-serif', 'system-ui', 'sans-serif'],
                    },
                    keyframes: {
                        rise: {
                            '0%':   { opacity: '0', transform: 'translateY(16px)' },
                            '100%': { opacity: '1', transform: 'translateY(0)' },
                        },
                        pop: {
                            '0%':   { opacity: '0', transform: 'scale(0.4)' },
                            '100%': { opacity: '1', transform: 'scale(1)' },
                        },
                    },
                    animation: {
                        rise: 'rise 0.5s cubic-bezier(0.22, 1, 0.36, 1)',
                        pop:  'pop 0.45s cubic-bezier(0.34, 1.56, 0.64, 1) 0.1s both',
                    },
                },
            },
        };
    </script>

    <style type="text/tailwindcss">
        @layer base {
            body {
                background-image:
                    radial-gradient(at 20% 0%,   #6366f1 0px, transparent 50%),
                    radial-gradient(at 80% 100%, #8b5cf6 0px, transparent 50%),
                    radial-gradient(at 0% 100%,  #ec4899 0px, transparent 40%);
            }
        }
    </style>
</head>
<body class="min-h-screen font-sans antialiased text-slate-900 bg-slate-900 flex items-center justify-center p-4 sm:p-6">

<main class="w-full max-w-md bg-white rounded-2xl shadow-[0_20px_50px_-12px_rgba(15,23,42,0.35)] p-8 sm:p-11 text-center animate-rise" role="main">

    <% if (success) { %>
        <div class="mx-auto mb-5 flex h-[72px] w-[72px] items-center justify-center rounded-full bg-emerald-500 shadow-lg shadow-emerald-500/45 animate-pop" aria-hidden="true">
            <svg class="h-9 w-9 text-white" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round">
                <polyline points="20 6 9 17 4 12"/>
            </svg>
        </div>
        <h1 class="text-2xl font-bold tracking-tight">Login successful</h1>
        <p class="mt-2 mb-7 text-sm text-slate-500">
            Welcome back<%= (user != null && !user.isEmpty()) ? ", " + safeUser : "" %>! You have been signed in.
        </p>
        <div class="flex flex-col gap-2.5">
            <a href="#" class="inline-flex w-full items-center justify-center gap-2 rounded-lg bg-gradient-to-br from-indigo-600 to-violet-700 px-5 py-3.5 text-sm font-semibold text-white shadow-lg shadow-indigo-500/40 transition hover:shadow-xl hover:shadow-indigo-500/50 active:translate-y-px">
                Go to dashboard
            </a>
            <a href="login.jsp" class="inline-flex w-full items-center justify-center gap-2 rounded-lg border border-slate-200 bg-slate-50 px-5 py-3.5 text-sm font-semibold text-slate-700 transition hover:bg-slate-100">
                Back to login
            </a>
        </div>
    <% } else { %>
        <div class="mx-auto mb-5 flex h-[72px] w-[72px] items-center justify-center rounded-full bg-red-500 shadow-lg shadow-red-500/45 animate-pop" aria-hidden="true">
            <svg class="h-9 w-9 text-white" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round">
                <line x1="18" y1="6" x2="6" y2="18"/>
                <line x1="6" y1="6" x2="18" y2="18"/>
            </svg>
        </div>
        <h1 class="text-2xl font-bold tracking-tight">Login failed</h1>
        <p class="mt-2 mb-7 text-sm text-slate-500">
            The username or password you entered is incorrect. Please try again.
        </p>
        <div class="flex flex-col gap-2.5">
            <a href="login.jsp" class="inline-flex w-full items-center justify-center gap-2 rounded-lg bg-gradient-to-br from-indigo-600 to-violet-700 px-5 py-3.5 text-sm font-semibold text-white shadow-lg shadow-indigo-500/40 transition hover:shadow-xl hover:shadow-indigo-500/50 active:translate-y-px">
                Try again
            </a>
        </div>
    <% } %>
</main>

</body>
</html>
