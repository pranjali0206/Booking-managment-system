package models;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import utils.DBConnect;

public class Genre {
    private Integer genreId;
    private String genre;

    public Genre() {
        super();
    }

    public Genre(Integer genreId) {
        this.genreId = genreId;
    }

    public Genre(Integer genreId, String genre) {
        super();

        this.genreId = genreId;
        this.genre = genre;
    }

    public static ArrayList<Genre> collectAllGenres() {
        ArrayList<Genre> genres = new ArrayList<>();

        try {
            Connection con = DBConnect.getConnection();

            String query = "select * from genres";

            PreparedStatement ps = con.prepareStatement(query);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {
                genres.add(new Genre(rs.getInt("genre_id"), rs.getString("genre")));
            }
        } catch(SQLException e) {
            e.printStackTrace();
        }

        return genres;
    }

    public void setGenreId(Integer genreId) {
        this.genreId = genreId;
    }

    public Integer getGenreId() {
        return genreId;
    }

    public void setGenre(String genre) {
        this.genre = genre;
    }

    public String getGenre() {
        return genre;
    }
}