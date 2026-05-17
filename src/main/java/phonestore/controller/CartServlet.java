package phonestore.controller;

import freemarker.template.Configuration;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import phonestore.service.CartService;
import java.io.IOException;
import java.util.*;

@WebServlet(urlPatterns = {"/cart", "/cart/add", "/cart/remove", "/cart/update"})
public class CartServlet extends HttpServlet {

    private final CartService cartService = new CartService();
    private Configuration freemarkerConfig;

    @Override
    public void init() throws ServletException {
        freemarkerConfig = (Configuration) getServletContext().getAttribute("freemarkerConfig");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(true);
        Map<String, Object> model = new HashMap<>();
        model.put("title", "Кошик");
        model.put("cartItems", cartService.getCart(session));
        model.put("cartTotal", cartService.getTotal(session));
        render(req, resp, "cart/cart.ftl", model);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession(true);
        try {
            switch (req.getServletPath()) {
                case "/cart/add" -> {
                    Long phoneId = Long.parseLong(req.getParameter("phoneId"));
                    int qty = req.getParameter("quantity") != null
                            ? Integer.parseInt(req.getParameter("quantity")) : 1;
                    cartService.addToCart(session, phoneId, Math.max(1, qty));
                    String ref = req.getHeader("Referer");
                    resp.sendRedirect(ref != null ? ref : req.getContextPath() + "/catalog");
                }
                case "/cart/remove" -> {
                    cartService.removeFromCart(session, Long.parseLong(req.getParameter("phoneId")));
                    resp.sendRedirect(req.getContextPath() + "/cart");
                }
                case "/cart/update" -> {
                    cartService.updateQuantity(session,
                            Long.parseLong(req.getParameter("phoneId")),
                            Integer.parseInt(req.getParameter("quantity")));
                    resp.sendRedirect(req.getContextPath() + "/cart");
                }
            }
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/cart");
        }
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