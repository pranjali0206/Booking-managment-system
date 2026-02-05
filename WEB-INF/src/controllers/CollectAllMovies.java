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
import models.Movie;

import com.google.gson.Gson;

@WebServlet("/collect_all_movies.do")
public class CollectAllMovies extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();

        User user = (User)session.getAttribute("user");

        String json = "expired";

        if(user != null) {
            ArrayList<Movie> movies = Movie.collectAllMovies(user);

            json = new Gson().toJson(movies);
        }

        response.getWriter().write(json);
    }
}
