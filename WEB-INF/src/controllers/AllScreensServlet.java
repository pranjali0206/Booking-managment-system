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

import com.google.gson.Gson;

@WebServlet("/all_screens.do")
public class AllScreensServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();

        Multiplex multiplex = (Multiplex)session.getAttribute("manager");

        String records = "no";

        if(multiplex != null) {
            ArrayList<Screen> screens = Screen.collectAllScreens(multiplex);

            Gson gson = new Gson();

            records = gson.toJson(screens);
        }

        response.getWriter().write(records);
    }
}
