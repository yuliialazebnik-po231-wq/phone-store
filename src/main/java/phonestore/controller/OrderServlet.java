package phonestore.controller;

import freemarker.template.Configuration;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import phonestore.model.*;
import phonestore.service.*;
import java.io.IOException;
import java.util.*;

@WebServlet(urlPatterns = {"/order/checkout", "/order/confirm", "/my-orders"})
public class OrderServlet extends HttpServlet {

    private final OrderService orderService = new OrderService();
    private final CartService cartService = new CartService();
    private Configuration freemarkerConfig;

    @Override
    public void init() throws ServletException {
        freemarkerConfig = (Configuration) getServletContext().getAttribute("freemarkerConfig");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        switch (req.getServletPath()) {
            case "/order/checkout" -> showCheckout(req, resp);
            case "/my-orders"      -> showMyOrders(req, resp);
            default -> resp.sendRedirect(req.getContextPath() + "/cart");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        if ("/order/confirm".equals(req.getServletPath())) confirmOrder(req, resp);
        else resp.sendRedirect(req.getContextPath() + "/cart");
    }

    private void showCheckout(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect(req.getContextPath() + "/user/login"); return;
        }
        List<CartItem> items = cartService.getCart(session);
        if (items.isEmpty()) { resp.sendRedirect(req.getContextPath() + "/cart"); return; }
        Map<String, Object> model = new HashMap<>();
        model.put("title", "Оформлення замовлення");
        model.put("cartItems", items);
        model.put("cartTotal", cartService.getTotal(session));
        render(req, resp, "order/checkout.ftl", model);
    }

    private void confirmOrder(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect(req.getContextPath() + "/user/login"); return;
        }
        try {
            Long userId = (Long) session.getAttribute("userId");
            Order order = orderService.createOrder(
                    userId,
                    cartService.getCart(session),
                    req.getParameter("shippingAddress"));
            cartService.clearCart(session);
            resp.sendRedirect(req.getContextPath() + "/my-orders?success=true&orderId=" + order.getId());
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/order/checkout?error=true");
        }
    }

    private void showMyOrders(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect(req.getContextPath() + "/user/login"); return;
        }
        Map<String, Object> model = new HashMap<>();
        model.put("title", "Мої замовлення");
        model.put("orders", orderService.getOrdersByUser((Long) session.getAttribute("userId")));
        render(req, resp, "order/my-orders.ftl", model);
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