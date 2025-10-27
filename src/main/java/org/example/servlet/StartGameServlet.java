package org.example.servlet;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/startGame")
public class StartGameServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String playerName = req.getParameter("playerName");
        if (playerName == null || playerName.trim().isEmpty()) {
            playerName = "Anónimo";
        }
        HttpSession session = req.getSession(true);
        session.setAttribute("playerName", playerName);
        session.setAttribute("currentStep", "start");

        // Forward para que el contenedor procese el JSP y EL se evalúe
        req.getRequestDispatcher("/game.jsp").forward(req, resp);
    }
}
