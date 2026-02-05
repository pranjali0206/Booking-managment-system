package controllers;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpSession;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;

import java.io.IOException;

import models.Multiplex;
import models.Screen;
import models.Level;

@WebServlet("/save_level.do")
public class SaveLevelServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();

        Multiplex multiplex = (Multiplex)session.getAttribute("manager");

        if(multiplex != null) {
            Screen screen = new Screen(Integer.parseInt(request.getParameter("screen_id")));
            Integer rows = Integer.parseInt(request.getParameter("rows"));
            Integer columns = Integer.parseInt(request.getParameter("cols"));
            Integer capacity = rows * columns - Integer.parseInt(request.getParameter("disabled_chairs_count"));

            String label = request.getParameter("level");
            String disabled = request.getParameter("disabled_chairs");

            Level level = new Level(screen, label, capacity, rows, columns, disabled);

            boolean flag = level.saveLevel();
            screen.updateCapacity(capacity);

            response.getWriter().print(flag);
        }
    }
}
