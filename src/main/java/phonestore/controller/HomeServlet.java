package phonestore.controller;

import freemarker.template.Configuration;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import phonestore.model.Phone;
import phonestore.service.PhoneService;
import java.io.IOException;
import java.util.*;

@WebServlet(urlPatterns = {"", "/", "/home"})
public class HomeServlet extends HttpServlet {

    private final PhoneService phoneService = new PhoneService();
    private Configuration freemarkerConfig;

    @Override
    public void init() throws ServletException {
        freemarkerConfig = (Configuration) getServletContext().getAttribute("freemarkerConfig");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        List<Phone> featured = phoneService.getAllPhones();
        if (featured.size() > 6) featured = featured.subList(0, 6);
        Map<String, Object> model = new HashMap<>();
        model.put("title", "PhoneStore — Головна");
        model.put("featuredPhones", featured);
        render(req, resp, "home.ftl", model);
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