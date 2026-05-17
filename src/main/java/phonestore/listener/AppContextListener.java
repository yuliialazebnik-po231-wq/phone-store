package phonestore.listener;

import freemarker.template.Configuration;
import freemarker.template.TemplateExceptionHandler;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import phonestore.util.FirebaseConfig;

@WebListener
public class AppContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        ServletContext ctx = sce.getServletContext();

        try {
            FirebaseConfig.initialize();
            System.out.println("✅ Firebase OK");
        } catch (Exception e) {
            System.err.println("❌ Firebase FAILED: " + e.getMessage());
            e.printStackTrace();
        }

        try {
            Configuration cfg = new Configuration(Configuration.VERSION_2_3_33);
            cfg.setServletContextForTemplateLoading(ctx, "/WEB-INF/templates");
            cfg.setDefaultEncoding("UTF-8");
            cfg.setTemplateExceptionHandler(TemplateExceptionHandler.RETHROW_HANDLER);
            ctx.setAttribute("freemarkerConfig", cfg);
            System.out.println("✅ FreeMarker OK");
        } catch (Exception e) {
            System.err.println("❌ FreeMarker FAILED: " + e.getMessage());
            e.printStackTrace();
        }
    }
}