package phonestore.service;

import com.google.firebase.auth.FirebaseToken;
import phonestore.dao.UserDao;
import phonestore.model.User;

public class UserService {

    private final UserDao userDao = new UserDao();
    private final FirebaseAuthService firebaseAuthService = new FirebaseAuthService();

    /**
     * Звичайна реєстрація email+пароль
     */
    public User register(String name, String email, String password) {
        if (userDao.findByEmail(email) != null)
            throw new IllegalArgumentException("Email вже зареєстровано");
        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);
        user.setRole(User.UserRole.USER);
        return userDao.save(user);
    }

    /**
     * Звичайний вхід email+пароль
     */
    public User login(String email, String password) {
        User user = userDao.findByEmail(email);
        if (user == null || !password.equals(user.getPassword())) return null;
        return user;
    }

    /**
     * Вхід через Google Firebase
     */
    public User loginWithGoogle(String idToken) throws Exception {
        FirebaseToken token = firebaseAuthService.verifyToken(idToken);

        String firebaseUid = token.getUid();
        String email = token.getEmail();
        String name = token.getName();
        String photoUrl = token.getPicture();

        // Шукаємо існуючого користувача
        User user = userDao.findByFirebaseUid(firebaseUid);

        if (user == null) {
            // Перевіряємо по email
            user = userDao.findByEmail(email);
        }

        if (user == null) {
            // Новий користувач — створюємо
            user = new User();
        }

        // Оновлюємо дані
        user.setFirebaseUid(firebaseUid);
        user.setEmail(email);
        user.setName(name != null ? name : email);
        user.setPhotoUrl(photoUrl);
        user.setRole(User.UserRole.USER);

        return userDao.save(user);
    }

    public User findById(Long id) {
        return userDao.findById(id);
    }
}