package phonestore.service;

import jakarta.servlet.http.HttpSession;
import phonestore.dao.PhoneDao;
import phonestore.model.CartItem;
import phonestore.model.Phone;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

public class CartService {

    private static final String CART_KEY = "cart";
    private final PhoneDao phoneDao = new PhoneDao();

    @SuppressWarnings("unchecked")
    public List<CartItem> getCart(HttpSession session) {
        List<CartItem> cart = (List<CartItem>) session.getAttribute(CART_KEY);
        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute(CART_KEY, cart);
        }
        return cart;
    }

    public void addToCart(HttpSession session, Long phoneId, int quantity) {
        Phone phone = phoneDao.findById(phoneId);
        if (phone == null || !phone.isActive()) return;
        List<CartItem> cart = getCart(session);
        for (CartItem item : cart) {
            if (item.getPhoneId().equals(phoneId)) {
                item.setQuantity(item.getQuantity() + quantity);
                return;
            }
        }
        cart.add(new CartItem(phone, quantity));
    }

    public void removeFromCart(HttpSession session, Long phoneId) {
        getCart(session).removeIf(i -> i.getPhoneId().equals(phoneId));
    }

    public void updateQuantity(HttpSession session, Long phoneId, int quantity) {
        if (quantity <= 0) { removeFromCart(session, phoneId); return; }
        for (CartItem item : getCart(session)) {
            if (item.getPhoneId().equals(phoneId)) { item.setQuantity(quantity); return; }
        }
    }

    public void clearCart(HttpSession session) { session.removeAttribute(CART_KEY); }

    public BigDecimal getTotal(HttpSession session) {
        return getCart(session).stream().map(CartItem::getSubtotal)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public int getItemCount(HttpSession session) {
        return getCart(session).stream().mapToInt(CartItem::getQuantity).sum();
    }
}