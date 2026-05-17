package phonestore.dao;

import org.hibernate.Session;
import phonestore.model.Phone;
import phonestore.util.HibernateUtil;
import java.util.List;

public class PhoneDao {

    public List<Phone> findAllActive() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                    "FROM Phone p WHERE p.active = true ORDER BY p.brand, p.model",
                    Phone.class).getResultList();
        }
    }

    public List<Phone> search(String query) {
        String like = "%" + query.toLowerCase() + "%";
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                    "FROM Phone p WHERE p.active = true AND (lower(p.brand) LIKE :q OR lower(p.model) LIKE :q)",
                    Phone.class).setParameter("q", like).getResultList();
        }
    }

    public List<Phone> findByBrand(String brand) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                    "FROM Phone p WHERE p.active = true AND p.brand = :brand ORDER BY p.model",
                    Phone.class).setParameter("brand", brand).getResultList();
        }
    }

    public Phone findById(Long id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Phone.class, id);
        }
    }

    public List<String> findAllBrands() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                    "SELECT DISTINCT p.brand FROM Phone p WHERE p.active = true ORDER BY p.brand",
                    String.class).getResultList();
        }
    }
}