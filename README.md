# LoginApp - JSP Authentication Demo

![Java](https://img.shields.io/badge/Java-17%2B-007396?style=for-the-badge&logo=openjdk&logoColor=white)
![JSP](https://img.shields.io/badge/JSP-Jakarta-FF6F00?style=for-the-badge&logo=jakartaee&logoColor=white)
![Apache Tomcat](https://img.shields.io/badge/Tomcat-11.0.21-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)
![Tailwind CSS](https://img.shields.io/badge/TailwindCSS-PlayCDN-06B6D4?style=for-the-badge&logo=tailwindcss&logoColor=white)
![HTML5](https://img.shields.io/badge/HTML5-Semantic-E34F26?style=for-the-badge&logo=html5&logoColor=white)
![Responsive](https://img.shields.io/badge/Design-Responsive-22C55E?style=for-the-badge)

A lightweight JSP-based login application showcasing a modern, professional, and fully responsive authentication UI built with Tailwind CSS and deployed on Apache Tomcat.

**Author:** Aaditya Gunjal (Full Stack Developer)

---

## Core Features

- **Modern Login Page:** Clean, glass-card UI with gradient mesh background, Inter typography, and icon-prefixed inputs.
- **Password Visibility Toggle:** Show/hide password button with swapping eye icons for better UX.
- **Form Accessibility:** Proper `<label>` bindings, `autocomplete` hints, `autofocus`, and `focus-visible` ring states.
- **Responsive Layout:** Fluid design adapting from mobile (< 480px) to tablet and desktop via Tailwind breakpoints.
- **Animated Feedback Pages:** Success and error result cards with animated check/cross icons and entrance motion.
- **Server-Side Validation:** Credential check performed in `loginProcess.jsp` with conditional result rendering.
- **XSS-Safe Output:** Custom `escapeHtml()` helper escapes reflected username input on the result page.
- **Remember Me & Forgot Password:** Stub UI elements ready for wiring into real persistence/reset flows.
- **Reduced-Motion Support:** Respects `prefers-reduced-motion` for accessibility-conscious users.
- **Zero Build Step:** Tailwind via Play CDN and Google Fonts — drop the folder into Tomcat and go.

---

## Technology Stack

| Technology | Version | Purpose |
| ---------- | ------- | ------- |
| Java | 17+ | JSP runtime language |
| Jakarta Server Pages (JSP) | 3.x | Server-side view templating |
| Apache Tomcat | 11.0.21 | Servlet/JSP container |
| HTML5 | — | Semantic markup |
| Tailwind CSS | Play CDN (v3) | Utility-first styling |
| Inter (Google Fonts) | — | Typography |
| Vanilla JavaScript | ES5+ | Password toggle interaction |
| SVG | — | Inline icon system |

---

## Project Structure

```text
jspAuthentication/
+-- login.jsp              # Login form (Tailwind UI)
+-- loginProcess.jsp       # Credential check + success/error result
+-- README.md              # Project documentation
```

Deployed inside Tomcat:

```text
apache-tomcat-11.0.21/
+-- webapps/
|   +-- jspAuthentication/
|       +-- login.jsp
|       +-- loginProcess.jsp
|       +-- README.md
```

---

## Quick Start

### Prerequisites

- Java Development Kit (JDK 17 or higher)
- Apache Tomcat 11.0.21
- A modern web browser (Chrome, Edge, Firefox, Safari)
- Internet connection (required for Tailwind Play CDN and Google Fonts)

### Installation

1. **Install Tomcat**
   Download and extract Apache Tomcat 11.0.21 to a local directory, for example:

   ```text
   C:\apache-tomcat-11.0.21\
   ```

2. **Deploy jspAuthentication**
   Copy the `jspAuthentication` folder into the Tomcat `webapps` directory:

   ```text
   C:\apache-tomcat-11.0.21\webapps\jspAuthentication\
   ```

3. **Start Tomcat**

   Windows:

   ```powershell
   cd C:\apache-tomcat-11.0.21\bin
   .\startup.bat
   ```

   Unix/macOS:

   ```bash
   cd /path/to/apache-tomcat-11.0.21/bin
   ./startup.sh
   ```

4. **Open the app**

   ```text
   http://localhost:8080/jspAuthentication/login.jsp
   ```

### Stopping Tomcat

Windows:

```powershell
C:\apache-tomcat-11.0.21\bin\shutdown.bat
```

Unix/macOS:

```bash
/path/to/apache-tomcat-11.0.21/bin/shutdown.sh
```

---

## Usage Flow

1. **Open Login Page** — Navigate to `http://localhost:8080/jspAuthentication/login.jsp`.
2. **Enter Credentials** — Type a username and password.
3. **Toggle Visibility** — Click the eye icon to reveal or hide the password.
4. **Submit** — Click **Sign in** to POST credentials to `loginProcess.jsp`.
5. **View Result** — A success or error card is rendered based on the credential check.
6. **Navigate Back** — Use the provided action buttons to return to the login page or continue to the dashboard.

---

## Demo Credentials

| Username | Password | Result |
| -------- | -------- | ------ |
| admin | 1234 | Login successful |
| anything else | anything else | Login failed |

> These credentials are hardcoded inside `loginProcess.jsp` for demo purposes only. Replace with a real user store (database + hashed passwords) before using in production.

---

## UI & Design

- Built with **Tailwind CSS** (Play CDN) — utility-first, zero build step
- Inter font loaded from Google Fonts for crisp, modern typography
- Gradient mesh background using layered `radial-gradient` values
- Floating white card with soft shadow and entrance `animate-rise`
- Icon-prefixed inputs with `focus:ring` glow and hover states
- Animated status icons (`animate-pop`) on the result page
- Fully responsive via Tailwind `sm:` breakpoints and fluid spacing
- `prefers-reduced-motion` friendly
- Semantic HTML with proper `role`, `aria-label`, and `aria-hidden` attributes

---

## Security Notes

- **Hardcoded credentials** — demo only; do not use as-is in production.
- **Plaintext password check** — replace with hashed passwords (e.g., BCrypt) and a real user store.
- **HTML escaping** — `escapeHtml()` in `loginProcess.jsp` prevents reflected-XSS via the `username` parameter.
- **No CSRF protection** — add a token-based CSRF guard before wiring to a real backend.
- **No HTTPS enforced** — configure Tomcat with an SSL connector for production deployments.
- **No session management** — add `HttpSession` handling and logout flows if extending beyond the demo.

---

## Files Overview

### `login.jsp`

- Renders the login form with Tailwind CSS classes
- Loads Tailwind Play CDN + Inter font
- Custom `tailwind.config` extends animations (`rise`) and font family
- Vanilla JS `togglePassword()` function swaps input type and eye icon

### `loginProcess.jsp`

- Reads `username` and `password` from the POST request
- Compares against hardcoded `admin` / `1234`
- Renders a success card (green check) or error card (red cross)
- Includes a JSP declaration for the `escapeHtml()` helper
- Reuses the same Tailwind + Inter design system as the login page

---

## Customization

### Change the Credentials

Edit `loginProcess.jsp`:

```jsp
boolean success = "your_username".equals(user) && "your_password".equals(pass);
```

### Change the Brand Colors

Adjust Tailwind utility classes on the gradient brand icon, buttons, and focus rings, e.g.:

```html
<!-- from -->
bg-gradient-to-br from-indigo-600 to-violet-700
<!-- to -->
bg-gradient-to-br from-emerald-600 to-teal-700
```

### Change the Background

Edit the `@layer base` block inside the `<style type="text/tailwindcss">` tag in each JSP to tweak the `radial-gradient` stops.

### Wire to a Database

Replace the hardcoded check in `loginProcess.jsp` with a JDBC or JPA query against your user table, and hash passwords with BCrypt before comparing.

---

## Troubleshooting

**404 — `/jspAuthentication/login.jsp` not found**

- Verify the folder is placed under `webapps/jspAuthentication/`
- Confirm Tomcat is running (`http://localhost:8080` should show the Tomcat welcome page)
- Check `logs/catalina.out` or `logs/localhost.*.log` for deployment errors

**Tailwind styles not applying**

- Confirm you have internet access — the Play CDN fetches Tailwind at runtime
- Check the browser console for blocked script/network errors
- Ensure `<script src="https://cdn.tailwindcss.com"></script>` appears before `tailwind.config`

**Port 8080 already in use**

- Edit `C:\apache-tomcat-11.0.21\conf\server.xml` and change the `Connector port="8080"` value
- Restart Tomcat

**`escapeHtml` compilation errors**

- Ensure the `<%! ... %>` declaration block sits at the top of `loginProcess.jsp` before any scriptlet that calls it
- Restart Tomcat so the JSP is recompiled

**Password toggle does nothing**

- Check the browser console for JavaScript errors
- Ensure the password input has `id="password"` (the toggle function looks it up by ID)

---

## Roadmap

- Replace hardcoded credentials with a MySQL/PostgreSQL-backed user table
- Add BCrypt password hashing
- Implement session management and logout
- Add user registration flow
- Wire up "Forgot password?" with an email-based reset token
- Add CSRF protection and rate limiting
- Serve Tailwind locally via a compiled CSS file instead of the Play CDN

---

## Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Commit your changes: `git commit -m "Add your feature"`
4. Push your branch: `git push origin feature/your-feature`
5. Open a Pull Request

---

## Contact & Support

- Email: aadigunjal0975@gmail.com
- Issues: File an issue in your repository tracker

---

## Acknowledgments

- Apache Tomcat for the JSP/Servlet container
- Tailwind CSS for the utility-first styling framework
- Google Fonts for the Inter typeface
- The open-source Java and web development communities

---

## License

This project is licensed under the MIT License.
