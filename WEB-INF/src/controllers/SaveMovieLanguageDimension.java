package controllers;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import models.User;
import models.Movie;
import models.Language;
import models.MovieLanguage;
import models.MovieDimension;

@WebServlet("/save_movie_language_dimensions.do")
public class SaveMovieLanguageDimension extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();

        User user = (User)session.getAttribute("user");
        
        String result = "expired";

        if(user != null) {
            Integer languageId = Integer.parseInt(request.getParameter("language_id"));
            String[] dimensions = request.getParameterValues("dimension");
            Integer movieId = Integer.parseInt(request.getParameter("movie_id"));

            MovieLanguage movieLanguage = new MovieLanguage(new Movie(movieId), new Language(languageId));

            if(movieLanguage.saveMovieLanguage()) {
                result = "success";

                MovieDimension.saveMovieLanguageDimensions(movieLanguage, dimensions);
            } else {
                result = "failed";
            }
        }

        response.getWriter().write(result);
    }
}
