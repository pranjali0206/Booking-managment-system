package controllers;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import models.User;
import models.City;
import models.Multiplex;

@WebServlet("/save_multiplex.do")
public class SaveMultiplexServlet extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        
        User user = (User)session.getAttribute("user");

        String nextPage = "index.do";

        //authentication
        if(user != null) {
            //authorization--------------------
            if(user.getUserType().getUserTypeId() == 3) {
                String name = request.getParameter("name");
                String manager = request.getParameter("manager");
                String email = request.getParameter("email");
                String password = request.getParameter("password");
                String contact = request.getParameter("contact");
                String address = request.getParameter("address");
                City city = new City(Integer.parseInt(request.getParameter("city_id")));

                Multiplex multiplex = new Multiplex(name, manager, email, password, city, address, contact, user);
                if(multiplex.saveMultiplex()) {
                    nextPage = "all_multiplexes.do";
                    
                } else {

                }
            } 
        } 

        response.sendRedirect(nextPage);
    }
}
