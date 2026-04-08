<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="theme-color" content="#4f46e5">
    <title>Sign In — Your App</title>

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
                    },
                    animation: {
                        rise: 'rise 0.5s cubic-bezier(0.22, 1, 0.36, 1)',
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

<main class="w-full max-w-md bg-white rounded-xl shadow-[0_20px_50px_-12px_rgba(15,23,42,0.35)] p-8 sm:p-11 animate-rise" role="main">

    <div class="mx-auto mb-5 flex h-14 w-14 items-center justify-center rounded-full bg-gradient-to-br from-indigo-600 to-violet-600 shadow-lg shadow-indigo-500/40" aria-hidden="true">
        <svg class="h-6 w-6 text-white" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
            <rect x="3" y="11" width="18" height="11" rx="2"/>
            <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
        </svg>
    </div>

    <h1 class="text-center text-2xl font-bold tracking-tight">Welcome back</h1>
    <p class="mt-1.5 mb-8 text-center text-sm text-slate-500">Sign in to continue to your account</p>

    <form action="loginProcess.jsp" method="post" autocomplete="on" novalidate class="space-y-4">

        <div>
            <label for="username" class="block mb-1.5 text-xs font-medium text-slate-700">Username</label>
            <div class="relative">
                <svg class="pointer-events-none absolute left-3.5 top-1/2 -translate-y-1/2 h-[18px] w-[18px] text-slate-400" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                    <circle cx="12" cy="7" r="4"/>
                </svg>
                <input id="username" type="text" name="username" placeholder="Enter your username" required autocomplete="username" autofocus
                       class="w-full rounded-lg border border-slate-200 bg-slate-50 py-3 pl-11 pr-3 text-sm placeholder-slate-400 transition hover:border-slate-300 focus:border-indigo-500 focus:bg-white focus:outline-none focus:ring-4 focus:ring-indigo-500/15">
            </div>
        </div>

        <div>
            <label for="password" class="block mb-1.5 text-xs font-medium text-slate-700">Password</label>
            <div class="relative">
                <svg class="pointer-events-none absolute left-3.5 top-1/2 -translate-y-1/2 h-[18px] w-[18px] text-slate-400" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <rect x="3" y="11" width="18" height="11" rx="2"/>
                    <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                </svg>
                <input id="password" type="password" name="password" placeholder="Enter your password" required autocomplete="current-password"
                       class="w-full rounded-lg border border-slate-200 bg-slate-50 py-3 pl-11 pr-11 text-sm placeholder-slate-400 transition hover:border-slate-300 focus:border-indigo-500 focus:bg-white focus:outline-none focus:ring-4 focus:ring-indigo-500/15">
                <button type="button" aria-label="Show password" onclick="togglePassword(this)"
                        class="absolute right-2 top-1/2 -translate-y-1/2 rounded-md p-1.5 text-slate-400 hover:bg-indigo-50 hover:text-indigo-600 focus:outline-none focus:ring-2 focus:ring-indigo-500/30">
                    <svg id="eye" class="h-[18px] w-[18px]" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                        <circle cx="12" cy="12" r="3"/>
                    </svg>
                </button>
            </div>
        </div>

        <div class="flex items-center justify-between text-xs">
            <label class="flex select-none items-center gap-2 text-slate-500 cursor-pointer">
                <input type="checkbox" name="remember" class="h-4 w-4 accent-indigo-600">
                Remember me
            </label>
            <a href="#" class="font-medium text-indigo-600 hover:underline">Forgot password?</a>
        </div>

        <button type="submit"
                class="mt-1 w-full rounded-lg bg-gradient-to-br from-indigo-600 to-violet-700 py-3.5 text-sm font-semibold text-white shadow-lg shadow-indigo-500/40 transition hover:shadow-xl hover:shadow-indigo-500/50 active:translate-y-px focus:outline-none focus-visible:ring-4 focus-visible:ring-indigo-500/35">
            Sign in
        </button>
    </form>

    <div class="my-6 flex items-center gap-3 text-[0.7rem] uppercase tracking-widest text-slate-400">
        <span class="h-px flex-1 bg-slate-200"></span>
        or
        <span class="h-px flex-1 bg-slate-200"></span>
    </div>

    <p class="text-center text-sm text-slate-500">
        Don't have an account?
        <a href="#" class="font-medium text-indigo-600 hover:underline">Create one</a>
    </p>

    <div class="mt-7 text-center text-xs text-slate-400">© 2026 Your App. All rights reserved.</div>
</main>

<script>
    function togglePassword(btn) {
        var input = document.getElementById('password');
        var isHidden = input.type === 'password';
        input.type = isHidden ? 'text' : 'password';
        btn.setAttribute('aria-label', isHidden ? 'Hide password' : 'Show password');
        btn.querySelector('svg').innerHTML = isHidden
            ? '<path d="M17.94 17.94A10.94 10.94 0 0 1 12 20c-7 0-11-8-11-8a21.8 21.8 0 0 1 5.06-5.94"/><path d="M9.9 4.24A10.94 10.94 0 0 1 12 4c7 0 11 8 11 8a21.8 21.8 0 0 1-3.17 4.19"/><path d="M1 1l22 22"/><path d="M14.12 14.12a3 3 0 1 1-4.24-4.24"/>'
            : '<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>';
    }
</script>

</body>
</html>
