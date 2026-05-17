package phonestore.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import phonestore.service.CartService;
import java.io.IOException;

@WebFilter("/*")
public class ViewModelFilter implements Filter {

    private final CartService cartService = new CartService();

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpReq = (HttpServletRequest) request;
        request.setAttribute("contextPath", httpReq.getContextPath());

        HttpSession session = httpReq.getSession(false);
        if (session != null && session.getAttribute("userId") != null) {
            request.setAttribute("isAuthenticated", true);
            request.setAttribute("currentUserId",    session.getAttribute("userId"));
            request.setAttribute("currentUserName",  session.getAttribute("userName"));
            request.setAttribute("currentUserEmail", session.getAttribute("userEmail"));
            request.setAttribute("currentUserRole",  session.getAttribute("userRole"));
            request.setAttribute("cartItemCount", cartService.getItemCount(session));
        } else {
            request.setAttribute("isAuthenticated", false);
            request.setAttribute("cartItemCount", 0);
        }
        chain.doFilter(request, response);
    }
}