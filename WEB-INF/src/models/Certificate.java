package models;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import utils.DBConnect;

public class Certificate {
    private Integer certificateId;
    private String name;

    public Certificate() {
        super();
    }

    public Certificate(Integer certificateId) {
        this.certificateId = certificateId;
    }

    public Certificate(Integer certificateId, String name) {
        super();

        this.certificateId = certificateId;
        this.name = name;
    }

    public static ArrayList<Certificate> collectAllCertificates() {
        ArrayList<Certificate> certificates = new ArrayList<>();

        try {
            Connection con = DBConnect.getConnection();

            String query = "select * from certificates";

            PreparedStatement ps = con.prepareStatement(query);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {
                certificates.add(new Certificate(rs.getInt("certificate_id"), rs.getString("name")));
            }
        } catch(SQLException e) {
            e.printStackTrace();
        }

        return certificates;
    }

    public void setCertificateId(Integer certificateId) {
        this.certificateId = certificateId;
    }

    public Integer getCertificateId() {
        return certificateId;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getName() {
        return name;
    }
}