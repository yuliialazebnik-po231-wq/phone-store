package phonestore.controller;

import freemarker.template.Configuration;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import phonestore.model.Phone;
import phonestore.service.PhoneService;
import java.io.IOException;
import java.util.*;

@WebServlet(urlPatterns = {"/catalog", "/catalog/*", "/phone/*"})
public class CatalogServlet extends HttpServlet {

    private final PhoneService phoneService = new PhoneService();
    private Configuration freemarkerConfig;

    @Override
    public void init() throws ServletException {
        freemarkerConfig = (Configuration) getServletContext().getAttribute("freemarkerConfig");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if ("/phone".equals(req.getServletPath())) showDetail(req, resp);
        else showCatalog(req, resp);
    }

    private void showCatalog(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String q = req.getParameter("q");
        String brand = req.getParameter("brand");
        List<Phone> phones;
        if (q != null && !q.isBlank()) phones = phoneService.searchPhones(q);
        else if (brand != null && !brand.isBlank()) phones = phoneService.getByBrand(brand);
        else phones = phoneService.getAllPhones();

        Map<String, Object> model = new HashMap<>();
        model.put("title", "Каталог");
        model.put("phones", phones);
        model.put("brands", phoneService.getAllBrands());
        model.put("currentBrand", brand);
        model.put("searchQuery", q);
        render(req, resp, "catalog/catalog.ftl", model);
    }

    private void showDetail(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            Long id = Long.parseLong(req.getPathInfo().substring(1));
            Phone phone = phoneService.getById(id);
            if (phone == null) { resp.sendError(404); return; }
            Map<String, Object> model = new HashMap<>();
            model.put("title", phone.getFullName());
            model.put("phone", phone);
            render(req, resp, "catalog/phone-detail.ftl", model);
        } catch (NumberFormatException e) { resp.sendError(400); }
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