package controllers;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import models.Multiplex;
import models.Screen;

// ----------------- x x x x x x x x x x x x x --------------
@WebServlet("/manager.do")
public class ManagerServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        
        Multiplex multiplex = (Multiplex)session.getAttribute("manager");

        String nextPage = "home.jsp";

        if(multiplex != null) {
            session.setAttribute("user", multiplex);
            nextPage = "manager.jsp";
        }

        request.getRequestDispatcher(nextPage).forward(request, response);
    } 
}
