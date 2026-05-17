package phonestore.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import freemarker.template.Configuration;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import phonestore.model.User;
import phonestore.service.UserService;
import java.io.IOException;
import java.util.*;

@WebServlet(urlPatterns = {
        "/user/login",
        "/user/register",
        "/user/logout",
        "/user/profile",
        "/auth/google"
})
public class UserServlet extends HttpServlet {

    private final UserService userService = new UserService();
    private final ObjectMapper objectMapper = new ObjectMapper();
    private Configuration freemarkerConfig;

    @Override
    public void init() throws ServletException {
        freemarkerConfig = (Configuration) getServletContext().getAttribute("freemarkerConfig");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        switch (req.getServletPath()) {
            case "/user/login"    -> render(req, resp, "user/login.ftl",    Map.of("title","Вхід"));
            case "/user/register" -> render(req, resp, "user/register.ftl", Map.of("title","Реєстрація"));
            case "/user/profile"  -> showProfile(req, resp);
            case "/user/logout"   -> {
                HttpSession s = req.getSession(false);
                if (s != null) s.invalidate();
                resp.sendRedirect(req.getContextPath() + "/");
            }
            default -> resp.sendError(404);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        switch (req.getServletPath()) {
            case "/user/login"    -> processLogin(req, resp);
            case "/user/register" -> processRegister(req, resp);
            case "/auth/google"   -> processGoogleLogin(req, resp);
            default -> resp.sendError(404);
        }
    }

    private void processGoogleLogin(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        try {
            // Читаємо idToken з тіла запиту
            Map<String, String> body = objectMapper.readValue(
                    req.getInputStream(), Map.class);
            String idToken = body.get("idToken");

            if (idToken == null || idToken.isBlank()) {
                resp.setStatus(400);
                resp.setContentType("application/json");
                resp.getWriter().write("{\"error\":\"idToken required\"}");
                return;
            }

            User user = userService.loginWithGoogle(idToken);

            // Зберігаємо в сесію
            HttpSession session = req.getSession(true);
            session.setAttribute("userId",    user.getId());
            session.setAttribute("userName",  user.getName());
            session.setAttribute("userEmail", user.getEmail());
            session.setAttribute("userRole",  user.getRole().name());
            session.setAttribute("photoUrl",  user.getPhotoUrl());

            resp.setContentType("application/json");
            resp.getWriter().write("{\"status\":\"ok\"}");

        } catch (Exception e) {
            e.printStackTrace();
            resp.setStatus(401);
            resp.setContentType("application/json");
            resp.getWriter().write("{\"error\":\"" + e.getMessage() + "\"}");
        }
    }

    private void processLogin(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        User user = userService.login(req.getParameter("email"), req.getParameter("password"));
        if (user == null) {
            Map<String, Object> m = new HashMap<>();
            m.put("title", "Вхід");
            m.put("error", "Невірний email або пароль");
            render(req, resp, "user/login.ftl", m);
            return;
        }
        HttpSession s = req.getSession(true);
        s.setAttribute("userId",    user.getId());
        s.setAttribute("userName",  user.getName());
        s.setAttribute("userEmail", user.getEmail());
        s.setAttribute("userRole",  user.getRole().name());
        resp.sendRedirect(req.getContextPath() + "/");
    }

    private void processRegister(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        try {
            User user = userService.register(
                    req.getParameter("name"),
                    req.getParameter("email"),
                    req.getParameter("password"));
            HttpSession s = req.getSession(true);
            s.setAttribute("userId",    user.getId());
            s.setAttribute("userName",  user.getName());
            s.setAttribute("userEmail", user.getEmail());
            s.setAttribute("userRole",  user.getRole().name());
            resp.sendRedirect(req.getContextPath() + "/");
        } catch (IllegalArgumentException e) {
            Map<String, Object> m = new HashMap<>();
            m.put("title", "Реєстрація");
            m.put("error", e.getMessage());
            render(req, resp, "user/register.ftl", m);
        }
    }

    private void showProfile(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect(req.getContextPath() + "/user/login");
            return;
        }
        render(req, resp, "user/profile.ftl", Map.of("title", "Профіль"));
    }

    private void render(HttpServletRequest req, HttpServletResponse resp,
                        String tpl, Map<String, Object> model) throws IOException, ServletException {
        resp.setContentType("text/html; charset=UTF-8");
        try {
            Map<String, Object> m = new HashMap<>();
            req.getAttributeNames().asIterator().forEachRemaining(n -> m.put(n, req.getAttribute(n)));
            m.putAll(model);
            freemarkerConfig.getTemplate(tpl).process(m, resp.getWriter());
        } catch (Exception e) { throw new ServletException(e); }
    }
}