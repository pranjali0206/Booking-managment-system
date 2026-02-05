package controllers;

import java.io.IOException;
import java.io.File;
import java.util.List;
import java.sql.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileUploadException;

import models.User;
import models.Movie;
import models.Genre;
import models.Certificate;

@WebServlet("/save_movie.do")
public class SaveMovieServlet extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();

        User user = (User)session.getAttribute("user");

        String resp = "expired";

        if(user != null) {
            if(ServletFileUpload.isMultipartContent(request)) {
                Movie movie = new Movie();
                movie.setUser(user);
                
                try {
                    List<FileItem> items = new ServletFileUpload(new DiskFileItemFactory()).parseRequest(request);
                    
                    FileItem tmp = null;
                    for(FileItem item : items) {
                        if(item.isFormField()) {
                            String fieldName = item.getFieldName(); 
                            String fieldValue = item.getString(); 
    
                            switch(fieldName) {
                                case "title":
                                    movie.setTitle(fieldValue);
                                    break;
                                case "genre_id":
                                    movie.setGenre(new Genre(Integer.parseInt(fieldValue)));
                                    break;
                                case "certificate_id":
                                    movie.setCertificate(new Certificate(Integer.parseInt(fieldValue)));
                                    break;
                                case "duration":
                                    movie.setDuration(Integer.parseInt(fieldValue));
                                    break;
                                case "description":
                                    movie.setDescription(fieldValue);
                                    break;
                                case "director":
                                    movie.setDirector(fieldValue);
                                    break;
                                case "launch_date":
                                    movie.setLaunchDate(Date.valueOf(fieldValue));
                                    break;
                            }
    
                            //System.out.println(fieldName + " : " + fieldValue);
                        } else {
                            String thumbnail = new java.util.Date().getTime() + "_" + item.getName();
                            tmp = item;
                            
                            movie.setThumbnail(thumbnail);
                            //System.out.println(item.getName());
                        }
                    }

                    String uploadPath = getServletContext().getRealPath("/WEB-INF/uploads");
                    String moviePath = user.getUserId()+"/movies/"+movie.getTitle();
                    File movieFolder = new File(uploadPath, moviePath);
                    movieFolder.mkdir();

                    movie.setThumbnail(moviePath + "/" + movie.getThumbnail());
                    if(movie.saveMovie()) {
                        resp = "saved";
                        
                                
                        File file = new File(uploadPath, movie.getThumbnail());
    
                        try {
                            tmp.write(file);
                        } catch(Exception e) {
                            e.printStackTrace();
                        }
                    }
                } catch(FileUploadException e) {
                    e.printStackTrace();
                }
            } 
        }
        
        response.getWriter().write(resp);
    }    
}