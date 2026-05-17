package phonestore.util;

import com.google.auth.oauth2.GoogleCredentials;
import com.google.firebase.FirebaseApp;
import com.google.firebase.FirebaseOptions;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;

public class FirebaseConfig {

    private static boolean initialized = false;

    public static synchronized void initialize() {
        if (initialized) return;

        try {
            InputStream serviceAccount = null;

            // Спосіб 1 — з classpath
            serviceAccount = FirebaseConfig.class.getClassLoader()
                    .getResourceAsStream("serviceAccount.json");

            if (serviceAccount != null) {
                System.out.println("✅ Found serviceAccount.json in classpath!");
            }

            // Спосіб 2 — абсолютні шляхи
            if (serviceAccount == null) {
                String[] possiblePaths = {
                        "D:\\firebase\\serviceAccount.json",
                        System.getProperty("user.dir") + "\\serviceAccount.json",
                        System.getProperty("user.dir") + "\\src\\main\\resources\\serviceAccount.json"
                };

                System.out.println("🔍 Checking files on disk:");
                for (String path : possiblePaths) {
                    File f = new File(path);
                    System.out.println("   - Testing: [" + f.getAbsolutePath() + "] -> Exists? " + f.exists());
                    if (f.exists()) {
                        System.out.println("🔥 Found at: " + path);
                        serviceAccount = new FileInputStream(f);
                        break;
                    }
                }
            }

            if (serviceAccount == null) {
                throw new RuntimeException("serviceAccount.json not found anywhere!");
            }

            FirebaseOptions options = FirebaseOptions.builder()
                    .setCredentials(GoogleCredentials.fromStream(serviceAccount))
                    .build();

            if (FirebaseApp.getApps().isEmpty()) {
                FirebaseApp.initializeApp(options);
            }

            initialized = true;
            System.out.println("✅ Firebase initialized successfully!");

        } catch (IOException e) {
            throw new RuntimeException("Failed to initialize Firebase", e);
        }
    }
}