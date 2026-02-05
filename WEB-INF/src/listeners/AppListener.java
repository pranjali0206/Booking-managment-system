package listeners;

import java.util.ArrayList;
import java.util.TreeSet;

import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

import models.Certificate;
import models.City;
import models.Genre;
import models.Language;
import utils.DBConnect;

@WebListener
public class AppListener implements ServletContextListener {
    public void contextInitialized(ServletContextEvent ev) {
        ServletContext context = ev.getServletContext();

        // -- ############# Setup BMT DB ############# --
        DBConnect.dbURL = context.getInitParameter("dburl");
        DBConnect.dbUser = context.getInitParameter("dbuser");
        DBConnect.dbPassword = context.getInitParameter("dbpassword");

        // -- ############# Collect Cities ############ --
        TreeSet<City> cities = City.collectCities();
        context.setAttribute("cities", cities);

        // -- ############# Collect Genre ############# --
        ArrayList<Genre> genres = Genre.collectAllGenres();
        context.setAttribute("genres", genres);
        
        // -- ############# Collect Certificates ###### --
        ArrayList<Certificate> certificates = Certificate.collectAllCertificates();
        context.setAttribute("certificates", certificates);
        
        // -- ############# Collect Languages ###### --
        ArrayList<Language> languages = Language.collectAllLanguages();
        context.setAttribute("languages", languages);
    }

    public void contextDestroyed(ServletContextEvent ev) {
        
    }
}