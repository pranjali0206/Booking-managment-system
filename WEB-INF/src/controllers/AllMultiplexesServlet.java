package controllers;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import models.User;
import models.Multiplex;

@WebServlet("/all_multiplexes.do")
public class AllMultiplexesServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        
        User user = (User)session.getAttribute("user");

        String nextPage = "index.do";

        if(user != null) {
            if(user.getUserType().getUserTypeId() == 3) {
                ArrayList<Multiplex> multiplexes = Multiplex.collectAllMultiplexes(user);

                request.setAttribute("multiplexes", multiplexes);
                nextPage = "multiplex_company.jsp";
            }
        }

        request.getRequestDispatcher(nextPage).forward(request, response);
    }
 }
