package models;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import utils.DBConnect;

public class MovieLanguage {
    private Integer movieLanguageId;
    private Movie movie;
    private Language language;    
    
    public MovieLanguage() {

    }

    
    public MovieLanguage(Movie movie, Language language) {
        this.movie = movie;
        this.language = language;
    }

    public boolean saveMovieLanguage() {
        boolean flag = false;

        Connection con = DBConnect.getConnection();
        String query = "insert into movie_languages (movie_id,language_id) value (?,?)";
        
        try {
            PreparedStatement ps = con.prepareStatement(query, PreparedStatement.RETURN_GENERATED_KEYS);

            ps.setInt(1, movie.getMovieId());
            ps.setInt(2, language.getLanguageId());

            if(ps.executeUpdate() == 1) {
                flag = true;
                ResultSet rs = ps.getGeneratedKeys();
                if(rs.next()) {
                    movieLanguageId = rs.getInt(1);
                }   
            }
        } catch(SQLException e) {
            e.printStackTrace();
        }

        return flag;
    }

    public Integer getMovieLanguageId() {
        return movieLanguageId;
    }
    public void setMovieLanguageId(Integer movieLanguageId) {
        this.movieLanguageId = movieLanguageId;
    }
    public Movie getMovie() {
        return movie;
    }
    public void setMovie(Movie movie) {
        this.movie = movie;
    }
    public Language getLanguage() {
        return language;
    }
    public void setLanguage(Language language) {
        this.language = language;
    }

    

}
