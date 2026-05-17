package phonestore.dao;

import org.hibernate.Session;
import org.hibernate.Transaction;
import phonestore.model.Order;
import phonestore.util.HibernateUtil;
import java.util.List;

public class OrderDao {

    public Order save(Order order) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            Order merged = session.merge(order);
            tx.commit();
            return merged;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    public List<Order> findByUserId(Long userId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                    "FROM Order o WHERE o.user.id = :userId ORDER BY o.createdAt DESC",
                    Order.class).setParameter("userId", userId).getResultList();
        }
    }

    public Order findById(Long id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Order.class, id);
        }
    }
}