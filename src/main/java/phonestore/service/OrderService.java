package phonestore.service;

import phonestore.dao.OrderDao;
import phonestore.dao.PhoneDao;
import phonestore.dao.UserDao;
import phonestore.model.*;
import java.util.List;

public class OrderService {
    private final OrderDao orderDao = new OrderDao();
    private final UserDao userDao = new UserDao();
    private final PhoneDao phoneDao = new PhoneDao();

    public Order createOrder(Long userId, List<CartItem> cartItems, String shippingAddress) {
        if (cartItems == null || cartItems.isEmpty())
            throw new IllegalArgumentException("Кошик порожній");
        User user = userDao.findById(userId);
        if (user == null) throw new IllegalArgumentException("Користувача не знайдено");

        Order order = new Order();
        order.setUser(user);
        order.setShippingAddress(shippingAddress);
        order.setStatus(OrderStatus.PENDING);

        for (CartItem cartItem : cartItems) {
            Phone phone = phoneDao.findById(cartItem.getPhoneId());
            if (phone == null) continue;
            OrderItem item = new OrderItem();
            item.setOrder(order);
            item.setPhone(phone);
            item.setQuantity(cartItem.getQuantity());
            item.setUnitPrice(cartItem.getUnitPrice());
            order.getItems().add(item);
        }
        order.recalculateTotal();
        return orderDao.save(order);
    }

    public List<Order> getOrdersByUser(Long userId) { return orderDao.findByUserId(userId); }
    public Order getById(Long id) { return orderDao.findById(id); }
}