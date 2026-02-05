package models;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import utils.DBConnect;

public class Language {
    private Integer languageId;
    private String name;

    public Language() {
        super();
    }

    public Language(Integer languageId) {
        this.languageId = languageId;
    }

    public Language(Integer languageId, String name) {
        super();

        this.languageId = languageId;
        this.name = name;
    }

    public static ArrayList<Language> collectAllLanguages() {
        ArrayList<Language> languages = new ArrayList<>();

        Connection con = DBConnect.getConnection();

        try {
            String query = "select * from languages";

            PreparedStatement ps = con.prepareStatement(query);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {
                languages.add(new Language(rs.getInt("language_id"), rs.getString("name")));
            }
        } catch(SQLException e) {
            e.printStackTrace();
        }

        return languages;
    }

    public void setLanguageId(Integer languageId) {
        this.languageId = languageId;
    }

    public Integer getLanguageId() {
        return languageId;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getName() {
        return name;
    }
}