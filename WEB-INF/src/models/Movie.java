package models;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import utils.DBConnect;

public class Movie {
    private Integer movieId;
    private User user;
    private String title;
    private Genre genre;
    private String description;
    private Integer duration;
    private Status status;
    private Certificate certificate;
    private Integer rating;
    private String thumbnail;
    private Date launchDate;
    private String director;

    public Movie() {

    }

    public Movie(Integer movieId) {
        this.movieId = movieId;
    }

    public Movie(Integer movieId, User user, String title, Genre genre, String description, Integer duration,
            Status status, Certificate certificate, Integer rating, String thumbnail, Date launchDate,
            String director) {
        this.movieId = movieId;
        this.user = user;
        this.title = title;
        this.genre = genre;
        this.description = description;
        this.duration = duration;
        this.status = status;
        this.certificate = certificate;
        this.rating = rating;
        this.thumbnail = thumbnail;
        this.launchDate = launchDate;
        this.director = director;
    }



    public static ArrayList<Movie> collectAllMovies(User user) {
        ArrayList<Movie> movies = new ArrayList<>();
        
        Connection con = DBConnect.getConnection();
        
        try {
            String query = "select * from movies as m inner join genres as g inner join certificates as c inner join status as s " + 
                                "where m.genre_id=g.genre_id and m.certificate_id=c.certificate_id and m.status_id=s.status_id and user_id=? order by launch_date desc";
            
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, user.getUserId());
            ResultSet rs = ps.executeQuery();

            while(rs.next()) {
                movies.add(new Movie(
                                rs.getInt("movie_id"), 
                                user, 
                                rs.getString("title"), 
                                new Genre(rs.getInt("genre_id"), rs.getString("genre")), 
                                rs.getString("description"), 
                                rs.getInt("duration"), 
                                new Status(rs.getInt("status_id"), rs.getString("status")), 
                                new Certificate(rs.getInt("certificate_id"), rs.getString("name")), 
                                rs.getInt("rating"), 
                                rs.getString("thumbnail"), 
                                rs.getDate("launch_date"), 
                                rs.getString("director")
                            ));
            }
        } catch(SQLException e) {
            e.printStackTrace();
        }

        return movies;
    }

    public boolean saveMovie() {
        boolean flag = false;

        try { 
            Connection con = DBConnect.getConnection();

            String query = "insert into movies (user_id,title,description,duration,genre_id,certificate_id," + 
                            "director,thumbnail,launch_date) value (?,?,?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, user.getUserId());
            ps.setString(2, title);
            ps.setString(3, description);
            ps.setInt(4, duration);
            ps.setInt(5, genre.getGenreId());
            ps.setInt(6, certificate.getCertificateId());
            ps.setString(7, director);
            ps.setString(8, thumbnail);
            ps.setDate(9, launchDate);

            if(ps.executeUpdate() == 1)
                flag = true;
        } catch(SQLException e) {
            e.printStackTrace();
        }

        return flag;
    }
    
    public Integer getMovieId() {
        return movieId;
    }
    public void setMovieId(Integer movieId) {
        this.movieId = movieId;
    }
    public User getUser() {
        return user;
    }
    public void setUser(User user) {
        this.user = user;
    }
    public String getTitle() {
        return title;
    }
    public void setTitle(String title) {
        this.title = title;
    }
    public Genre getGenre() {
        return genre;
    }
    public void setGenre(Genre genre) {
        this.genre = genre;
    }
    public String getDescription() {
        return description;
    }
    public void setDescription(String description) {
        this.description = description;
    }
    public Integer getDuration() {
        return duration;
    }
    public void setDuration(Integer duration) {
        this.duration = duration;
    }
    public Status getStatus() {
        return status;
    }
    public void setStatus(Status status) {
        this.status = status;
    }
    public Certificate getCertificate() {
        return certificate;
    }
    public void setCertificate(Certificate certificate) {
        this.certificate = certificate;
    }
    public Integer getRating() {
        return rating;
    }
    public void setRating(Integer rating) {
        this.rating = rating;
    }
    public String getThumbnail() {
        return thumbnail;
    }
    public void setThumbnail(String thumbnail) {
        this.thumbnail = thumbnail;
    }
    public Date getLaunchDate() {
        return launchDate;
    }
    public void setLaunchDate(Date launchDate) {
        this.launchDate = launchDate;
    }
    public String getDirector() {
        return director;
    }
    public void setDirector(String director) {
        this.director = director;
    }
    
    
}
