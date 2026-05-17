package phonestore.service;

import phonestore.dao.PhoneDao;
import phonestore.model.Phone;
import java.util.List;

public class PhoneService {
    private final PhoneDao phoneDao = new PhoneDao();

    public List<Phone> getAllPhones() { return phoneDao.findAllActive(); }
    public List<Phone> searchPhones(String q) {
        return (q == null || q.isBlank()) ? getAllPhones() : phoneDao.search(q.trim());
    }
    public List<Phone> getByBrand(String brand) { return phoneDao.findByBrand(brand); }
    public Phone getById(Long id) { return phoneDao.findById(id); }
    public List<String> getAllBrands() { return phoneDao.findAllBrands(); }
}