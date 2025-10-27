package org.example.servlet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class GameServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String step = request.getParameter("step");
        String answer = request.getParameter("answer");

        String nextStep = "start";

        if ("start".equals(step)) {
            nextStep = answer.equals("accept") ? "bridge" : "defeat";
        } else if ("bridge".equals(step)) {
            nextStep = answer.equals("go") ? "identity" : "defeat";
        } else if ("identity".equals(step)) {
            nextStep = answer.equals("truth") ? "victory" : "defeat";
        }

        session.setAttribute("currentStep", nextStep);

        // Redirige de nuevo al JSP
        response.sendRedirect("game.jsp");
    }
}
