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
import models.Level;

import com.google.gson.Gson;

@WebServlet("/collect_all_levels.do")
public class CollectAllLevelsServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        
        Multiplex multiplex = (Multiplex)session.getAttribute("manager");

        if(multiplex != null) {
            int screenId = Integer.parseInt(request.getParameter("screen_id"));
            ArrayList<Level> levels = Level.collectAllLevels(screenId);

            Gson gson = new Gson();

            String json = gson.toJson(levels);

            response.getWriter().write(json);
        }
    }
}
