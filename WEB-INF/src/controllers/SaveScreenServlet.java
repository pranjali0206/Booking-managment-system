package controllers;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import models.Multiplex;
import models.Screen;

@WebServlet("/save_screen.do")
public class SaveScreenServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        
        Multiplex multiplex = (Multiplex)session.getAttribute("manager");

        int screenId = 0;

        if(multiplex != null) {
            String label = request.getParameter("label");

            Screen screen = new Screen(label, multiplex);
            if((screenId=screen.saveScreen()) != 0) {
                multiplex.setScreens(multiplex.getScreens()+1);
                multiplex.updateScreenCount();
            }
        }

        response.getWriter().print(screenId);
    }
}
