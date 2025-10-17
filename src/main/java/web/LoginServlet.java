package web;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
	String user= req.getParameter("user");
	String pass = req.getParameter("pass");
	
	if("admin".equals(user) && "12345".equals(pass))
	{
		HttpSession session =req.getSession();
		session.setAttribute("username", user);
		res.sendRedirect("accueil.jsp");
	}
	else {
        req.setAttribute("erreur", "Nom d'utilisateur ou mot de passe incorrect !");
        req.getRequestDispatcher("index.jsp").forward(req, res);
    }
	}

}
