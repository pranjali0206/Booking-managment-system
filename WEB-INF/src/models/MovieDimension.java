package models;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import utils.DBConnect;

public class MovieDimension {
    private Integer movieDimensionId;
    private MovieLanguage movieLanguage;
    private Integer dimension;

    public static void saveMovieLanguageDimensions(MovieLanguage movieLanguage, String[] dimensions) {
        Connection con = DBConnect.getConnection();
        String query = "insert into movie_dimensions (movie_language_id,dimension) value (?,?)";

        try {
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, movieLanguage.getMovieLanguageId());

            for(String dimension : dimensions) {
                ps.setInt(2, Integer.parseInt(dimension));

                ps.executeUpdate();
            }
        } catch(SQLException e) {
            e.printStackTrace();
        }
    }

    public Integer getMovieDimensionId() {
        return movieDimensionId;
    }
    public void setMovieDimensionId(Integer movieDimensionId) {
        this.movieDimensionId = movieDimensionId;
    }
    public MovieLanguage getMovieLanguage() {
        return movieLanguage;
    }
    public void setMovieLanguage(MovieLanguage movieLanguage) {
        this.movieLanguage = movieLanguage;
    }
    public Integer getDimension() {
        return dimension;
    }
    public void setDimension(Integer dimension) {
        this.dimension = dimension;
    }
}
