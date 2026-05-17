package phonestore.dao;

import org.hibernate.Session;
import org.hibernate.Transaction;
import phonestore.model.User;
import phonestore.util.HibernateUtil;

public class UserDao {

    public User findById(Long id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(User.class, id);
        }
    }

    public User findByEmail(String email) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "FROM User u WHERE u.email = :email", User.class)
                    .setParameter("email", email).uniqueResult();
        }
    }

    public User findByFirebaseUid(String firebaseUid) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                            "FROM User u WHERE u.firebaseUid = :uid", User.class)
                    .setParameter("uid", firebaseUid).uniqueResult();
        }
    }

    public User save(User user) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            User merged = session.merge(user);
            tx.commit();
            return merged;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }
}